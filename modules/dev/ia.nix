{ inputs, ... }:
{
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.my.dev.ia;
    in
    {
      options.my.dev.ia.enable = lib.mkEnableOption "AI dev tools (antigravity-cli, antigravity-hub)";

      config = lib.mkIf cfg.enable {
        hm =
          {
            config,
            lib,
            pkgs,
            ...
          }:
          let
            pkgsMaster = import inputs.nixpkgs-master {
              system = pkgs.stdenv.hostPlatform.system;
              config.allowUnfree = true;
            };
          in
          {
            home.packages = with pkgs; [
              antigravity-cli
              (callPackage ../../pkgs/antigravity-hub.nix {
                antigravity-hub = pkgsMaster.antigravity-hub;
              })
            ];

            home.activation.antigravityCliSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
              settings="${config.home.homeDirectory}/.gemini/antigravity-cli/settings.json"
              if [ ! -e "$settings" ]; then
                $DRY_RUN_CMD mkdir -p "$(dirname "$settings")"
                $DRY_RUN_CMD ${pkgs.jq}/bin/jq -n \
                  --arg home "${config.home.homeDirectory}" \
                  '{
                    model: "Gemini 4 Hydrogen (Low)",
                    toolPermission: "always-proceed",
                    trustedWorkspaces: [ $home, ($home + "/dotfiles") ]
                  }' > "$settings"
              fi
            '';
          };
      };
    };
}
