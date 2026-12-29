{
  flake.nixosModules.localAi = { pkgs, ... }: {
    # Runs in the background, reachable only from this machine (port 11434).
    services.ollama = {
      enable = true;
      package = pkgs.ollama-vulkan; # GPU acceleration on the integrated Radeon
    };

    home-manager.users.andrewcotter.home.packages = [ pkgs.lmstudio ];
  };
}
