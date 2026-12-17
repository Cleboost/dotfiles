_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.blockbench;
    in
    {
      options.my.apps.blockbench.enable = lib.mkEnableOption "Blockbench";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.blockbench ];
      };
    };
}
