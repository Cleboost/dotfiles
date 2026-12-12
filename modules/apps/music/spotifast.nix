_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.spotifast;
    in
    {
      options.my.apps.spotifast.enable = lib.mkEnableOption "Spotifast";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = [ pkgs.spotifast ];
          xdg.configFile."hypr/autostart/spotifast.lua" = lib.mkIf config.my.desktop.hyprland.enable {
            text = ''
              hl.on("hyprland.start", function()
                  hl.exec_cmd("spotifast")
              end)
            '';
          };
        };
      };
    };
}
