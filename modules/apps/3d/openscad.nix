_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.openscad;
    in
    {
      options.my.apps.openscad.enable = lib.mkEnableOption "OpenSCAD";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.openscad-unstable ];
      };
    };
}
