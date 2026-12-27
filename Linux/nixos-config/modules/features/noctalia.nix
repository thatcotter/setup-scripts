{ inputs, ... }:
{
  flake.nixosModules.noctalia = { pkgs, ... }: {
    environment.systemPackages = [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    # Generate niri's focus ring gradient from the wallpaper palette.
    # niri/config.kdl includes the output file.
    home-manager.users.andrewcotter.xdg.configFile."noctalia/templates.toml".text = ''
      [theme.templates.user.niri_colors]
      input_path = "/home/andrewcotter/nixos-config/modules/features/noctalia/niri-colors.kdl"
      output_path = "$XDG_CONFIG_HOME/niri/colors.kdl"
    '';
  };
}
