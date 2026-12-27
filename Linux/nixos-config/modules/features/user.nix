{
  flake.nixosModules.user = {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users."andrewcotter" = {
      isNormalUser = true;
      description = "andrewcotter";
      extraGroups = [ "networkmanager" "wheel" ];
      # packages = with pkgs; [
      #  thunderbird
      # ];
    };
  };
}
