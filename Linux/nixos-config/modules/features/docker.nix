{
  flake.nixosModules.docker = {
    virtualisation.docker.enable = true;
    # Lets you run docker without sudo. Note: this is equivalent to root access.
    users.users.andrewcotter.extraGroups = [ "docker" ];
  };
}
