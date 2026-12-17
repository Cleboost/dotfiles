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
      jsonFormat = pkgs.formats.json { };

      mergedSettings = lib.recursiveUpdate {
        defaultAutoPull = true;
        idleCompaction = "onReturn";
        linkedEnvironmentsEnabled = cfg.linkedEnvironments;
        removeAgentCreditsOnMerge = true;
        sourceControlWritingStyle = {
          mode = "conventional_commits";
        };
        providerInstances = {
          antigravity = {
            driver = "antigravity";
            enabled = true;
          };
        };
      } cfg.settings;

      mergedClientSettings = lib.recursiveUpdate {
        notificationMode = "notifications";
        inAppNotificationsEnabled = true;
      } cfg.clientSettings;

      mergedDesktopSettings = lib.recursiveUpdate (lib.optionalAttrs cfg.networkAccessible {
        serverExposureMode = "network-accessible";
      }) cfg.desktopSettings;

      settingsFile = jsonFormat.generate "t3code-settings.json" mergedSettings;
      clientSettingsFile = jsonFormat.generate "t3code-client-settings.json" mergedClientSettings;
      desktopSettingsFile = jsonFormat.generate "t3code-desktop-settings.json" mergedDesktopSettings;
    in
    {
      options.my.dev.t3code = {
        enable = lib.mkEnableOption "T3 Code (minimal web GUI for coding agents)";

        linkedEnvironments = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enable Linked Environments (Settings -> Labs) to connect PCs together.";
        };

        networkAccessible = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Expose the T3 Code desktop server on the local network for peer linking.";
        };

        settings = lib.mkOption {
          inherit (jsonFormat) type;
          default = { };
          description = "Extra settings merged into ~/.t3/userdata/settings.json.";
        };

        clientSettings = lib.mkOption {
          inherit (jsonFormat) type;
          default = { };
          description = "Extra settings merged into ~/.t3/userdata/client-settings.json.";
        };

        desktopSettings = lib.mkOption {
          inherit (jsonFormat) type;
          default = { };
          description = "Extra settings merged into ~/.t3/userdata/desktop-settings.json.";
        };
      };

      config = lib.mkIf cfg.enable {
        hm =
          {
            config,
            lib,
            ...
          }:
          {
            home.packages = [ pkgs.t3code ];

            home.activation.t3codeConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
              t3_dir="${config.home.homeDirectory}/.t3/userdata"
              $DRY_RUN_CMD mkdir -p "$t3_dir"

              merge_t3_json() {
                local target="$1"
                local patch="$2"
                if [ -s "$target" ] && ${pkgs.jq}/bin/jq -e . "$target" >/dev/null 2>&1; then
                  local tmp
                  tmp="$(mktemp)"
                  ${pkgs.jq}/bin/jq -s '.[0] * .[1]' "$target" "$patch" > "$tmp" && mv "$tmp" "$target"
                else
                  install -m 644 "$patch" "$target"
                fi
              }

              $DRY_RUN_CMD merge_t3_json "$t3_dir/settings.json" "${settingsFile}"
              ${lib.optionalString (mergedClientSettings != { }) ''
                $DRY_RUN_CMD merge_t3_json "$t3_dir/client-settings.json" "${clientSettingsFile}"
              ''}
              ${lib.optionalString (mergedDesktopSettings != { }) ''
                $DRY_RUN_CMD merge_t3_json "$t3_dir/desktop-settings.json" "${desktopSettingsFile}"
              ''}
            '';
          };
      };
    };
}
