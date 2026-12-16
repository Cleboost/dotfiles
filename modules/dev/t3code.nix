_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.dev.t3code;
    in
    {
      options.my.dev.t3code.enable = lib.mkEnableOption "T3 Code (minimal web GUI for coding agents)";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.t3code ];
      };
    };
}
