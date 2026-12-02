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
      cfg = config.my.gaming.tools;
    in
    {
      options.my.gaming.tools.enable =
        lib.mkEnableOption "Gaming tools (gamescope, prismlauncher, protontricks)";

      config = lib.mkIf cfg.enable {
        hm.home.packages = with pkgs; [
          gamescope
          prismlauncher
          protontricks
        ];
      };
    };
}
