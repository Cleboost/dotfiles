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
      cfg = config.my.apps;
    in
    {
      options.my.apps = {
        blender.enable = lib.mkEnableOption "Blender";
        blockbench.enable = lib.mkEnableOption "Blockbench";
      };

      config = {
        hm.home.packages =
          lib.optional cfg.blockbench.enable pkgs.blockbench
          ++ lib.optional cfg.blender.enable pkgs.blender;
      };
    };
}
