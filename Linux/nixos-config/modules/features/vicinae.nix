{
  # Raycast-style launcher. niri/config.kdl starts it and binds Alt+Space.
  flake.nixosModules.vicinae = { pkgs, ... }: {
    home-manager.users.andrewcotter = {
      home.packages = [ pkgs.vicinae ];

      # Imported by ~/.config/vicinae/settings.json, which stays writable so
      # Vicinae's own settings window works. Changes made there win over these.
      xdg.configFile."vicinae/style.json".text =
        let
          theme = {
            name = "noctalia";
            icon_theme = "oxygen";
          };
        in
        builtins.toJSON {
          font.normal.family = "Open Sans";
          theme = {
            light = theme;
            dark = theme;
          };
          launcher_window = {
            opacity = 0.65;
            rounding = 12;
          };
        };

      # Generate the theme from the wallpaper palette.
      xdg.configFile."noctalia/vicinae.toml".text = ''
        [theme.templates.user.vicinae]
        input_path = "/home/andrewcotter/nixos-config/modules/features/vicinae/theme.toml"
        output_path = "$XDG_DATA_HOME/vicinae/themes/noctalia.toml"
        post_hook = "vicinae theme set noctalia || true"
      '';
    };
  };
}
