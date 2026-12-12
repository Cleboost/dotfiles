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
        hm = {
          home.packages = [ pkgs.spotify ];
          # xdg.configFile."hypr/autostart/spotify.lua" = lib.mkIf config.my.desktop.hyprland.enable {
          #   text = ''
          #     hl.on("hyprland.start", function()
          #         hl.exec_cmd("spotify")
          #     end)
          #   '';
          # };
        };
      };
    };
}
