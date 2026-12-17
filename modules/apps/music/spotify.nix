_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.spotify;
    in
    {
      options.my.apps.spotify.enable = lib.mkEnableOption "Spotify";

      config = lib.mkIf cfg.enable {
        my.desktop.hyprland.autostart = [ "spotify" ];
        hm.home.packages = [ pkgs.spotify ];
      };
    };
}
