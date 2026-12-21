{ pkgs, inputs, ... }:
let
  dotfilesDir = inputs.self.outputs.dotfiles.default;
in
{
  # Usefull user scripts
  home.packages = with pkgs; [
    (writeScriptBin "nr" (builtins.readFile (dotfilesDir + /scripts/nix-run.sh)))
    (writeScriptBin "nsh" (builtins.readFile (dotfilesDir + /scripts/nix-shell.sh)))
  ];
}
