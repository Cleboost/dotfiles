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
      cfg = config.my.apps.rquickshare;
    in
    {
      options.my.apps.rquickshare.enable = lib.mkEnableOption "rquickshare";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = [ pkgs.rquickshare ];

          xdg.dataFile."dev.mandre.rquickshare/.settings.json" = {
            force = true;
            text = builtins.toJSON {
              autostart = false;
              visibility = 0;
              startminimized = true;
              realclose = false;
            };
          };
        };
      };
    };
}
