{ lib, pkgs, ... }:
{
  # Enable containers and set oci-container backend
  virtualisation.containers.enable = true;
  virtualisation.oci-containers.backend = lib.mkDefault "podman";

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    # Required for containers under podman-compose to talk to each other.
    defaultNetwork.settings.dns_enabled = true;

    autoPrune = {
      enable = true;
      dates = lib.mkDefault "weekly";
      # Filter stuff older than 30 days
      flags = lib.mkDefault [
        "-af"
        "--filter until=720h"
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    podman-compose # To replace docker-compose
  ];

  environment.sessionVariables = {
    PODMAN_COMPOSE_WARNING_LOGS = "false";
  };
}
