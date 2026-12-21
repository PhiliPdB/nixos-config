{ pkgs, inputs, ... }:
let
  dotfilesDir = inputs.self.outputs.dotfiles.default;
in
{
  imports = [
    ./direnv.nix
  ];

  home.packages = with pkgs; [
    (writeScriptBin "sf" (builtins.readFile (dotfilesDir + /scripts/setup-flake.sh)))
  ];
}
