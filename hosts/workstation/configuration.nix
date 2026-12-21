{
  config,
  pkgs,
  inputs,
  user,
  meta,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default

    ../../modules/system/common.nix
    ../../modules/system/docker.nix
    ../../modules/system/fonts.nix
    ../../modules/system/applications/firefox.nix
    ../../modules/system/applications/steam.nix
    ../../modules/system/applications/via.nix
    ../../modules/system/applications/winapps.nix
    ../../modules/system/desktop/plasma.nix
    ../../modules/system/hardware/audio.nix
    ../../modules/system/hardware/graphics/nvidia.nix
    ../../modules/system/services/ssh.nix
  ];

  # Set latest kernel
  boot.kernelPackages = pkgs.linuxPackages_6_18;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "pdb-workstation"; # Define your hostname.
  # Enable networking
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [ networkmanager-openvpn ];
  };

  # Do not enable bluetooth (at least for now)
  hardware.bluetooth.enable = false;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${user.username} = {
    isNormalUser = true;
    description = user.name;
    extraGroups = [
      "docker"
      "podman"
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.zsh;
  };
  # Enable zsh as it is the default shell
  programs.zsh.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    sharedModules = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];

    users = {
      ${user.username} = import ./home.nix;
    };
    # also pass the inputs to home-manager modules
    extraSpecialArgs = {
      inherit inputs user meta;
    };
  };

  # Nixpkgs config
  nixpkgs.config = {
    # Allow unfree packages
    allowUnfree = true;
  };

  environment.systemPackages = with pkgs; [
    kdePackages.kamera # For camera communication in KDE Plasma

    # GUI for the onedrive client
    onedrivegui

    # Add gparted for visual partition management
    gparted

    # Oversteer for steering wheel management
    oversteer

    # Easy temporary firewall management
    nixos-firewall-tool
  ];

  # Add oversteer to udev
  services.udev.packages = with pkgs; [ oversteer ];

  # Enable nix-ld for csharp development
  programs.nix-ld.enable = true;

  # List services that you want to enable:

  # Enable Onedrive synchronisation service
  # TODO: With the GUI is this still needed?
  services.onedrive = {
    enable = true;
    package = pkgs.unstable.onedrive;
  };

  # Configure vm for `nixos-rebuild build-vm`
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 1024 * 4;
      cores = 4;
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
