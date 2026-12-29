{ inputs, ... }:
{
  # Apps shared with the Windows and macOS setup scripts, plus Linux extras.
  # Non-work apps are in apps-personal.nix.
  flake.nixosModules.apps = { pkgs, ... }: {
    # Installed at system level so browser integration and system unlock work.
    programs._1password.enable = true;
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "andrewcotter" ];
    };

    home-manager.users.andrewcotter.home.packages = with pkgs; [
      # Dev / CLI
      bottom
      cmake
      fastfetch
      ffmpeg
      gcc # linker for Rust, and C/C++ builds
      gh
      lazydocker
      nixd
      nixfmt
      nodejs
      pnpm
      python3
      rustup # run once: rustup default stable
      speedtest-cli
      wget
      yt-dlp

      # Editors / dev GUI
      github-desktop
      # jetbrains-toolbox # 404: pinned version no longer hosted, retry after updating nixpkgs
      micro
      neovim
      postman
      vscode
      zed-editor

      # Browsers
      google-chrome
      inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default

      # Creative / AV
      blender
      freecad
      godot
      handbrake
      obs-studio
      openscad
      prusa-slicer
      supercollider
      unityhub
      vcv-rack
      vlc

      # Hardware
      arduino-ide
      impression # USB image writer, in place of balenaEtcher

      # Productivity / comms
      libreoffice
      obsidian
      slack
      typora
    ];
  };
}
