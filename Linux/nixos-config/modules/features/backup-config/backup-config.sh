# Copy the committed NixOS config and app settings into the setup-scripts repo,
# show what changed, then commit and push after confirmation.
# Usage: backup-config [commit message]

src="${BACKUP_SRC:-$HOME/nixos-config}"
dest="${BACKUP_DEST:-$HOME/setup-scripts}"
message="${*:-Update NixOS config}"

die() { echo "backup-config: $*" >&2; exit 1; }
confirm() {
  local reply
  read -r -p "$1 [y/N] " reply || return 1
  [[ "$reply" == [yY]* ]]
}

[ -e "$src/.git" ] || die "$src is not a git repo"
[ -e "$dest/.git" ] || die "$dest is missing. Clone it with: gh repo clone thatcotter/setup-scripts $dest"

if [ -n "$(git -C "$src" status --porcelain)" ]; then
  git -C "$src" status --short
  die "commit your changes in $src first"
fi
if [ -n "$(git -C "$dest" status --porcelain)" ]; then
  git -C "$dest" status --short
  die "$dest has uncommitted changes. Commit or discard them first"
fi

cd "$dest"
git switch -q main
git pull -q --ff-only

# The repo was clean above, so this only discards changes made by this script.
finished=
trap '[ -n "$finished" ] || git reset -q --hard' EXIT

rm -rf Linux/nixos-config
mkdir -p Linux/nixos-config
git -C "$src" archive HEAD | tar -x -C Linux/nixos-config

copy_setting() {
  if [ -f "$1" ]; then
    mkdir -p "$(dirname "$2")"
    cp -L "$1" "$2"
  else
    echo "Skipping $1 (not found)"
  fi
}
copy_setting "$HOME/.local/state/noctalia/settings.toml" Linux/dotfiles/noctalia/settings.toml
copy_setting "$HOME/.config/alacritty/alacritty.toml" Linux/dotfiles/alacritty/alacritty.toml
copy_setting "$HOME/.config/vicinae/settings.json" Linux/dotfiles/vicinae/settings.json

git add -A Linux

if git diff --cached --quiet; then
  echo "No changes since the last backup."
else
  git --no-pager diff --cached --stat

  # The repo is public, so look for common key formats in added lines.
  if git diff --cached | grep -E '^\+' | grep -E 'PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{20}|github_pat_|tskey-|sk-[A-Za-z0-9_-]{20}|AKIA[0-9A-Z]{16}'; then
    confirm "The lines above look like secrets, and this repo is public. Continue anyway?" || die "cancelled, nothing was saved"
  fi

  confirm "Commit and push this as \"$message\"?" || die "cancelled, nothing was saved"
  git commit -q -m "$message"
fi
finished=1

if [ -n "$(git log '@{upstream}..HEAD' --oneline)" ]; then
  git push -q || die "push failed. The backup is committed in $dest, so run backup-config again to retry"
  echo "Pushed to GitHub."
fi
