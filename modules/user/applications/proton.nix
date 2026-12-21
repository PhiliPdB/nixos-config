{ pkgs, ... }:
{
  home.packages = with pkgs; [
    unstable.proton-pass
    proton-vpn
  ];
}
