{
  # Non-work apps, like -Personal in the Windows setup scripts.
  flake.nixosModules.appsPersonal = { pkgs, ... }: {
    home-manager.users.andrewcotter.home.packages = with pkgs; [
      anki
      brave
      discord
      dropbox
      heroic # Epic Games launcher
      qbittorrent
      signal-desktop
      tor-browser
      transmission_4-gtk
    ];
  };
}
