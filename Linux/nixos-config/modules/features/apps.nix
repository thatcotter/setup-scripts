{ inputs, ... }:
{
  flake.nixosModules.apps = { pkgs, ... }: {
    home-manager.users.andrewcotter.home.packages = with pkgs; [
      blender
      brave
      inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
      micro
      neovim
      nodejs
      nixd
      nixfmt
      wget
      zed-editor
    ];
  };
}
