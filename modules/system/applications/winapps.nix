{ pkgs, inputs, ... }:
let
  winappsPkgs = inputs.winapps.packages."${pkgs.stdenv.hostPlatform.system}";
in
{
  environment.systemPackages = with winappsPkgs; [
    winapps
    winapps-launcher
  ];
}
