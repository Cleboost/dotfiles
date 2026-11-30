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
      cfg = config.my.gaming.mangohud;
    in
    {
      options.my.gaming.mangohud.enable = lib.mkEnableOption "MangoHud";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.mangohud ];
      };
    };
}
