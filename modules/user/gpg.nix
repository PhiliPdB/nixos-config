{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.cfg.gpg = {
    pinentryPkg = lib.mkPackageOption pkgs "pinentry" {
      default = "pinentry-tty";
    };
  };

  config = {
    programs.gpg.enable = true;

    services.gpg-agent = {
      enable = true;
      pinentry.package = config.cfg.gpg.pinentryPkg;
      enableSshSupport = true;
    };
  };
}
