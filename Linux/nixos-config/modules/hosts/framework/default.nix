{self, inputs, ...}:
{
  flake.nixosConfigurations.framework = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules =  [
      ./_configuration.nix
      ./_hardware-configuration.nix
      inputs.nixos-hardware.nixosModules.framework-amd-ai-300-series

      self.nixosModules.nix
      self.nixosModules.user
      self.nixosModules.locale
      self.nixosModules.keyboard
      self.nixosModules.audio
      self.nixosModules.desktop
      self.nixosModules.gnome
      self.nixosModules.homeManager
      self.nixosModules.niri
      self.nixosModules.noctalia
      self.nixosModules.vicinae
      self.nixosModules.luciole
      self.nixosModules.steam
      self.nixosModules.claudeCode
      self.nixosModules.nixLd
      self.nixosModules.tailscale
      self.nixosModules.theme
      self.nixosModules.apps
      self.nixosModules.appsPersonal
      self.nixosModules.shellTools
      self.nixosModules.backupConfig
      self.nixosModules.docker
      self.nixosModules.localAi
    ];
  };
}
