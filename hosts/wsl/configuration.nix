{
  pkgs,
  inputs,
  user,
  meta,
  ...
}:

{
  imports = [
    inputs.home-manager.nixosModules.default

    ../../modules/system/common.nix
  ];

  wsl = {
    enable = true;
    defaultUser = user.username;

    wslConf = {
      automount.options = "metadata";
    };
  };

  # User config
  users.users.${user.username} = {
    # NOTE: Other config is also managed by NixOS-WSL
    shell = pkgs.zsh;
  };
  # Enable zsh as it is the default shell
  programs.zsh.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users = {
      ${user.username} = import ./home.nix;
    };
    extraSpecialArgs = {
      inherit inputs user meta;
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable nix-ld for vscode server and csharp development
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    # Setup clipboard for neovim
    xclip
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
