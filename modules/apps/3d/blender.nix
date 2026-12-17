_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.blender;
    in
    {
      options.my.apps.blender.enable = lib.mkEnableOption "Blender";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.blender ];
      };
    };
}
