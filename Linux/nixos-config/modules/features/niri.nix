{
  flake.nixosModules.niri = { pkgs, ... }: {
    # System level
    programs.niri.enable = true;
    environment.systemPackages = with pkgs; [ alacritty fuzzel xwayland-satellite];

    # User level, via Home Manager. Links to the repo itself (not a store copy),
    # so niri live-reloads on save without a rebuild.
    home-manager.users.andrewcotter = { config, ... }: {
      xdg.configFile."niri/config.kdl".source =
        config.lib.file.mkOutOfStoreSymlink
          "/home/andrewcotter/nixos-config/modules/features/niri/config.kdl";
    };
  };
}
