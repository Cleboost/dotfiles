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
      cfg = config.my.apps.discord;
    in
    {
      options.my.apps.discord.enable = lib.mkEnableOption "Discord";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = [ pkgs.discord ];
          xdg.mimeApps.defaultApplications."x-scheme-handler/discord" = "discord.desktop";
          xdg.configFile."hypr/autostart/discord.lua" = lib.mkIf config.my.desktop.hyprland.enable {
            text = ''
              hl.on("hyprland.start", function()
                  hl.exec_cmd("discord")
              end)
            '';
          };
        };
      };
    };
}
