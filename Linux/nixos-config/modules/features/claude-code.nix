{ inputs, ... }:
{
  flake.nixosModules.claudeCode = { pkgs, ... }: {
    nixpkgs.overlays = [ inputs.claude-code.overlays.default ];
    home-manager.users.andrewcotter.home.packages = [ pkgs.claude-code ];
  };
}
