{ ... }:
{
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.dev.platformio;
    in
    {
      options.my.dev.platformio.enable = lib.mkEnableOption "PlatformIO";

      config = lib.mkIf cfg.enable {
        services.udev.packages = [ pkgs.platformio-core.udev ];
        hm.home.packages = [ pkgs.platformio ];
      };
    };
}
