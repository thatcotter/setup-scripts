# setup-scripts
Setup scripts for automating getting up and running with new machines


## MacOS
Clone this repo, then cd into the macOS folder using the terminal. From there, start the setup process by entering
```
bash ./0-macSetup.sh
```

[Setting up zsh with p10k](https://github.com/kasuskasus1/ohmyzsh_powerlevel10k)

[Vim Configuration](https://www.freecodecamp.org/news/vimrc-configuration-guide-customize-your-vim-editor/)

## Windows
- clone this repo, then from an **admin** terminal run `powershell -ExecutionPolicy Bypass -File .\Windows\setup.ps1` (winget, debloat, apps)
- from a new **non-admin** terminal run `powershell -ExecutionPolicy Bypass -File .\Windows\scoop-setup.ps1`
- add `-Personal` to both commands on a personal machine to also install the non-work apps (games, torrents, etc.) and remove OneDrive
- Todo: add komorebi / whkd / yasb configs
- Todo: add steps for https://github.com/ChrisTitusTech/winutil

### Manual installs
Not available on winget or scoop:
- [ ] [TouchDesigner](https://derivative.ca/download)
- [ ] [Max](https://cycling74.com/downloads)
- [ ] [Ableton Live](https://www.ableton.com/en/account/) (installer is in your account)
- [ ] [VB-CABLE](https://vb-audio.com/Cable/)
- [ ] [DaVinci Resolve](https://www.blackmagicdesign.com/products/davinciresolve)
- [ ] [Protokol](https://hexler.net/protokol)

## Linux (NixOS)
`Linux/nixos-config` is my NixOS flake (niri + Noctalia, on a Framework 13 AMD). `Linux/dotfiles` has app settings that aren't managed by Nix.

On a fresh NixOS install, from the root of this repo:

1. Copy the config to `~/nixos-config`. It has to live there, because some modules link to that path.
   ```
   cp -r Linux/nixos-config ~/nixos-config
   ```
2. Replace the hardware config with one for the new machine (disk IDs are different on every install):
   ```
   nixos-generate-config --show-hardware-config > ~/nixos-config/modules/hosts/framework/_hardware-configuration.nix
   ```
3. If the username isn't `andrewcotter`, update it throughout `~/nixos-config`.
4. Build it, then reboot:
   ```
   sudo nixos-rebuild switch --flake ~/nixos-config#framework --option experimental-features "nix-command flakes"
   ```
5. Restore the app settings while Noctalia isn't running, for example from a GNOME session:
   ```
   mkdir -p ~/.local/state/noctalia ~/.config/alacritty ~/.config/vicinae
   cp Linux/dotfiles/noctalia/settings.toml ~/.local/state/noctalia/
   cp Linux/dotfiles/alacritty/alacritty.toml ~/.config/alacritty/
   cp Linux/dotfiles/vicinae/settings.json ~/.config/vicinae/
   ```

6. Install the Rust compiler:
   ```
   rustup default stable
   ```

Wallpapers aren't included. Noctalia looks for them in `~/Pictures/wallpaper`.
