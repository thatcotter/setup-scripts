{
  # Terminal tools, set up through Home Manager so they hook into bash.
  flake.nixosModules.shellTools = {
    programs.git = {
      enable = true;
      lfs.enable = true;
    };

    home-manager.users.andrewcotter.programs = {
      bat.enable = true;
      fzf.enable = true; # Ctrl+R history, Ctrl+T files, Alt+C folders
      tmux.enable = true;
      direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
