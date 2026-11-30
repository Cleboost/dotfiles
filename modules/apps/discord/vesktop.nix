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
      cfg = config.my.apps.vesktop;
    in
    {
      options.my.apps.vesktop.enable = lib.mkEnableOption "Vesktop";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.vesktop ];
      };
    };
}
