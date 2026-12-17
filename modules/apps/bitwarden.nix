_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.bitwarden;
    in
    {
      options.my.apps.bitwarden.enable = lib.mkEnableOption "Bitwarden desktop";

      config = lib.mkIf cfg.enable {
        hm =
          { config, lib, ... }:
          let
            sshAuthSock = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
          in
          {
            home = {
              packages = [ pkgs.bitwarden-desktop ];
              sessionVariables.SSH_AUTH_SOCK = sshAuthSock;

              activation.bitwardenSshAgent = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
                BW_DATA="$HOME/.config/Bitwarden/data.json"
                if [ -f "$BW_DATA" ]; then
                  TMP_FILE="$(mktemp)"
                  ${pkgs.jq}/bin/jq '
                    .global_desktopSettings_sshAgentEnabled = true
                    | with_entries(
                        if (.key | test("^user_.*_desktopSettings_sshAgentRememberAuthorizations$"))
                        then .value = "rememberUntilLock"
                        elif (.key | test("^user_.*_vaultTimeoutSettings_vaultTimeout$"))
                        then .value = "never"
                        else .
                        end
                      )
                  ' "$BW_DATA" > "$TMP_FILE" && mv "$TMP_FILE" "$BW_DATA"
                fi
              '';
            };

            systemd.user.sessionVariables.SSH_AUTH_SOCK = sshAuthSock;
          };
      };
    };
}
