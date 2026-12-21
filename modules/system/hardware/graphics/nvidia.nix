{ lib, ... }:
{
  imports = [
    ./common.nix
  ];

  services.xserver.videoDrivers = lib.mkDefault [ "nvidia" ];
  hardware.nvidia = {
    open = lib.mkDefault true;
    # Fixes issues with hibernation
    powerManagement.enable = lib.mkDefault true;
  };
}
