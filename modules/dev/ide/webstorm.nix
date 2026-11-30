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
      cfg = config.my.dev.ide.webstorm;
    in
    {
      options.my.dev.ide.webstorm.enable = lib.mkEnableOption "JetBrains WebStorm";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.jetbrains.webstorm ];
      };
    };
}
