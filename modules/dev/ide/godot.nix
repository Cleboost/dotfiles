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
      cfg = config.my.dev.ide.godot;
    in
    {
      options.my.dev.ide.godot.enable = lib.mkEnableOption "Godot 4";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.godot_4 ];
      };
    };
}
