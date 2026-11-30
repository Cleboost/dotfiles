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
      cfg = config.my.dev.ide.termius;
    in
    {
      options.my.dev.ide.termius.enable = lib.mkEnableOption "Termius";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.termius ];
      };
    };
}
