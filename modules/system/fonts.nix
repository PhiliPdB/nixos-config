{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    corefonts
    fira-code
    fira-code-symbols
    nerd-fonts.dejavu-sans-mono
    nerd-fonts.fira-code
    noto-fonts
    noto-fonts-color-emoji
    open-sans
    roboto
    vista-fonts
  ];
}
