_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.gaming.tools;
    in
    {
      options.my.gaming.tools.enable =
        lib.mkEnableOption "Gaming tools (beammp-launcher, gamescope, prismlauncher, protontricks)";

      config = lib.mkIf cfg.enable {
        hm.home.packages = with pkgs; [
          beammp-launcher
          gamescope
          prismlauncher
          protontricks
        ];
      };
    };
}
