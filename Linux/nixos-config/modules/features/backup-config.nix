{
  # `backup-config`: copy this config to the setup-scripts repo and push it.
  flake.nixosModules.backupConfig = { pkgs, ... }: {
    home-manager.users.andrewcotter.home.packages = [
      (pkgs.writeShellApplication {
        name = "backup-config";
        runtimeInputs = with pkgs; [ git gnutar ];
        text = builtins.readFile ./backup-config/backup-config.sh;
      })
    ];
  };
}
