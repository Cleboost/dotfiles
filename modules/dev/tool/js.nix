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
      cfg = config.my.dev.js;
    in
    {
      options.my.dev.js.enable = lib.mkEnableOption "JavaScript/TypeScript toolchain (bun, nodejs)";

      config = lib.mkIf cfg.enable {
        hm.home.packages = with pkgs; [
          bun
          nodejs_22
        ];
      };
    };
}
