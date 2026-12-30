{ inputs, ... }:
{
  # File manager from the Noctalia team. Blur is set in niri/config.kdl.
  flake.nixosModules.luciole = {
    services.gvfs.enable = true; # Trash and network folders

    home-manager.users.andrewcotter = {
      imports = [ inputs.luciole.homeModules.default ];

      # Defaults only. Changes made in Luciole's own settings win over these.
      programs.luciole = {
        enable = true;
        settings.browser = {
          view_mode = "grid";
          background_opacity = 0.75;
        };
      };

      # Turn on Noctalia's built-in Luciole theme, colored from the wallpaper.
      xdg.configFile."noctalia/luciole.toml".text = ''
        [theme.templates]
        builtin_ids = [ "luciole" ]
      '';
    };
  };
}
