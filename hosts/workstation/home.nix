{ user, pkgs, ... }:
{
  imports = [
    ../../modules/user/git.nix
    ../../modules/user/gpg.nix
    ../../modules/user/nix-scripts.nix
    ../../modules/user/applications/btop.nix
    ../../modules/user/applications/konsole.nix
    ../../modules/user/applications/office.nix
    ../../modules/user/applications/proton.nix
    ../../modules/user/desktop
    ../../modules/user/desktop/plasma.nix
    ../../modules/user/development
    ../../modules/user/development/lua.nix
    ../../modules/user/development/nix.nix
    ../../modules/user/terminal
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = user.username;
  home.homeDirectory = "/home/${user.username}";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.11"; # Please read the comment before changing.

  # Set plasma options
  cfg.plasma = {
    pinnedItems = [
      "preferred://filemanager"
      "preferred://browser"
      "applications:steam.desktop"
    ];
  };

  cfg.gpg.pinentryPkg = pkgs.pinentry-qt;

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    # Chat apps
    unstable.discord-canary
    unstable.element-desktop
    unstable.signal-desktop

    # Photo related
    digikam # Management
    rawtherapee # Editing
    unstable.rapidraw
    gimp-with-plugins

    # vscode if really needed
    unstable.vscode

    # Uncategorized
    obsidian
    vlc
  ];

  # Set btop package to include CUDA
  programs.btop.package = (pkgs.btop.override { cudaSupport = true; });

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
