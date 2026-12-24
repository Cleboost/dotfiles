_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.termius;
    in
    {
      options.my.apps.termius.enable = lib.mkEnableOption "Termius";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.termius ];
      };
    };
}
