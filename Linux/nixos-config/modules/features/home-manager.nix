{ inputs, ... }:
{
  flake.nixosModules.homeManager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.backupFileExtension = "backup";
    home-manager.extraSpecialArgs = { inherit inputs; };

    home-manager.users.andrewcotter = {
      home.username = "andrewcotter";
      home.homeDirectory = "/home/andrewcotter";
      home.stateVersion = "26.05";

      programs.bash = {
        enable = true;
        shellAliases.rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#framework";
      };
    };
  };
}
