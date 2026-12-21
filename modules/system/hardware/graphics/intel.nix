{ pkgs, ... }:
{
  imports = [
    ./common.nix
  ];

  hardware.graphics = {
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };

  services.xserver.videoDrivers = [ "modesetting" ];
}
