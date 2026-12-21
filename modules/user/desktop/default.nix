{ user, ... }:
{
  imports = [
    ./gtk.nix
  ];

  # Set user icon
  home.file = {
    ".face.icon".source = user.profileImage;
  };
}
