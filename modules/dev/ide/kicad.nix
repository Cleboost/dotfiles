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
      cfg = config.my.dev.ide.kicad;
    in
    {
      options.my.dev.ide.kicad.enable = lib.mkEnableOption "KiCad";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.kicad ];
      };
    };
}
