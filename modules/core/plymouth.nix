{ ... }:
{
  flake.modules.nixos.core =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.core.plymouth;
      plymouth-asus-teuf = pkgs.callPackage ../../pkgs/plymouth-asus-teuf.nix { };
    in
    {
      options.my.core.plymouth.enable = lib.mkEnableOption "ASUS TEUF Gaming Plymouth boot splash";

      config = lib.mkIf cfg.enable {
        boot = {
          plymouth = {
            enable = true;
            theme = "asus-teuf";
            themePackages = [ plymouth-asus-teuf ];
          };

          # Silent boot so kernel/systemd logs don't overwrite the splash
          consoleLogLevel = 0;
          kernelParams = [
            "quiet"
            "splash"
            "boot.shell_on_fail"
            "udev.log_priority=3"
            "rd.systemd.show_status=auto"
          ];
        };
      };
    };
}
