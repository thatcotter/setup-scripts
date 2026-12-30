{
  flake.nixosModules.theme = { pkgs, ... }: {
    fonts.packages = with pkgs; [
      open-sans
      nerd-fonts.fira-code
      nerd-fonts.anonymice
    ];
    fonts.fontconfig.defaultFonts.sansSerif = [ "Open Sans" ];

    home-manager.users.andrewcotter = {
      home.pointerCursor = {
        # name = "Oxygen_Blue";
        # package = pkgs.kdePackages.oxygen;
        # name = "Bibata_Ghost";
        # package = pkgs.bibata-cursors-translucent;
        name = "volantes_light_cursors";
        package = pkgs.volantes-cursors;
        size = 24;
        gtk.enable = true;
      };

      gtk = {
        enable = true;
        iconTheme = {
          name = "oxygen";
          package = pkgs.kdePackages.oxygen-icons;
        };
        font = {
          name = "Open Sans";
          size = 11;
        };
      };
    };
  };
}
