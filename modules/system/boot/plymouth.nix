{
  stylix.targets.plymouth.enable = false;
  boot = {
    plymouth.enable = true;

    kernelParams = [ "quiet" ];
    loader.timeout = 0;
  };
}
