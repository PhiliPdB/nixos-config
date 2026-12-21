{ pkgs, ... }:
{
  # Enable steam
  programs.steam = {
    enable = true;

    # Setup the firewall
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;

    gamescopeSession.enable = true;
  };
  # Enable gamemode
  programs.gamemode.enable = true;

  # Install proton
  environment.systemPackages = with pkgs; [
    protonup-qt
  ];

  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATH = "\${HOME}/.steam/root/compatibilitytools.d";
  };
}
