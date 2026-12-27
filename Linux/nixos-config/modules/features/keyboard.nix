{
  flake.nixosModules.keyboard = {
    # Configure keymap in X11, and reuse it for the console
    services.xserver.xkb = {
      layout = "us";
      variant = "";
      options = "ctrl:nocaps";
    };
    console.useXkbConfig = true;
  };
}
