_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.chrome;
    in
    {
      options.my.apps.chrome.enable = lib.mkEnableOption "Google Chrome";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = [ pkgs.google-chrome ];

          xdg.mimeApps.defaultApplications = {
            "text/html" = "google-chrome.desktop";
            "x-scheme-handler/http" = "google-chrome.desktop";
            "x-scheme-handler/https" = "google-chrome.desktop";
            "x-scheme-handler/about" = "google-chrome.desktop";
            "x-scheme-handler/unknown" = "google-chrome.desktop";
          };
        };
        my.desktop.hyprland.autostart = [ "[workspace 1 silent] google-chrome-stable" ];
      };
    };
}
