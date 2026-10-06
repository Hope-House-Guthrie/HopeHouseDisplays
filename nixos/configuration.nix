{ constants, ... }:
{
  imports = [
    ./modules/display
    ./modules/nix.nix
    ./modules/ssh.nix
    ./modules/users.nix
    ./hardware-configuration.nix
  ];

  i18n.defaultLocale = "en_US.UTF-8";
  system.stateVersion = "26.05";

  networking = {
    inherit (constants.network.lan) hostName;
    networkmanager.enable = true;
  };
}
