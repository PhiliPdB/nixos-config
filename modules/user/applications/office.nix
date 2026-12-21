{ pkgs, ... }:
{
  home.packages = with pkgs; [
    libreoffice-qt

    hunspell
    hunspellDicts.en_GB-ize
    hunspellDicts.nl_NL
  ];
}
