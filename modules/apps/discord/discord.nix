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
        };
      };
    };
}
