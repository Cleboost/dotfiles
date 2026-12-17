_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.qbittorrent;
      autostartCmd = pkgs.writeShellScript "qbittorrent-autostart" ''
        i=0
        while [ "$i" -lt 100 ]; do
          if ${pkgs.systemd}/bin/busctl --user get-property \
            org.kde.StatusNotifierWatcher \
            /StatusNotifierWatcher \
            org.kde.StatusNotifierWatcher \
            IsStatusNotifierHostRegistered 2>/dev/null | ${pkgs.gnugrep}/bin/grep -q true; then
            break
          fi
          ${pkgs.coreutils}/bin/sleep 0.1
          i=$((i + 1))
        done
        exec ${lib.getExe pkgs.qbittorrent} --no-splash
      '';
    in
    {
      options.my.apps.qbittorrent.enable = lib.mkEnableOption "qBittorrent";

      config = lib.mkIf cfg.enable {
        my.desktop.hyprland.autostart = [ "${autostartCmd}" ];

        hm =
          {
            config,
            lib,
            pkgs,
            ...
          }:
          {
            home.packages = [ pkgs.qbittorrent ];

            xdg.configFile."qBittorrent/themes/catppuccin-mocha.qbtheme".source = ./catppuccin-mocha.qbtheme;

            home.activation.qbittorrentTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
              conf="${config.xdg.configHome}/qBittorrent/qBittorrent.conf"
              theme="${config.xdg.configHome}/qBittorrent/themes/catppuccin-mocha.qbtheme"
              $DRY_RUN_CMD mkdir -p "$(dirname "$conf")"
              $DRY_RUN_CMD ${pkgs.crudini}/bin/crudini --set "$conf" Preferences 'General\UseCustomUITheme' true
              $DRY_RUN_CMD ${pkgs.crudini}/bin/crudini --set "$conf" Preferences 'General\CustomUIThemePath' "$theme"
              $DRY_RUN_CMD ${pkgs.crudini}/bin/crudini --set "$conf" Preferences 'General\SystrayEnabled' true
              $DRY_RUN_CMD ${pkgs.crudini}/bin/crudini --set "$conf" Preferences 'General\CloseToTray' true
              $DRY_RUN_CMD ${pkgs.crudini}/bin/crudini --set "$conf" GUI 'StartUpWindowState' Hidden
            '';
          };
      };
    };
}
