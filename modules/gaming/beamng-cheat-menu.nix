_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.my.gaming.beamngCheatMenu;
      menuSrc = ./beamng-radial-cheat-menu;
      menuRepo = "${config.hm.home.homeDirectory}/dotfiles/modules/gaming/beamng-radial-cheat-menu";
    in
    {
      options.my.gaming.beamngCheatMenu = {
        enable = lib.mkEnableOption "Radial Cheat Menu → BeamNG lua (cheatMenuu + codeCheatMenu)";
        installPaths = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          example = [
            "/mnt/games/SteamLibrary/steamapps/common/BeamNG.drive"
            "/home/cleboost/.local/share/Steam/steamapps/common/BeamNG.drive"
          ];
          description = "Absolute paths to BeamNG.drive folders (one per Steam library).";
        };
      };

      config = lib.mkIf cfg.enable {
        hm.home.activation.beamngRadialCheatMenu = config.hm.lib.dag.entryAfter [ "writeBoundary" ] ''
          set -eu
          menuDir="${menuRepo}"
          if [ ! -f "$menuDir/cheatMenuu.lua" ]; then
            menuDir=${menuSrc}
          fi
          srcGe="$menuDir/cheatMenuu.lua"
          srcVe="$menuDir/codeCheatMenu.lua"
          srcModScript="$menuDir/modScript.lua"

          deploy_lua() {
            src="$1"
            dest="$2"
            mkdir -p "$(dirname "$dest")"
            if [ -L "$dest" ]; then
              $DRY_RUN_CMD rm -f "$dest"
            fi
            $DRY_RUN_CMD cp -f "$src" "$dest"
          }

          deploy_dir() {
            src="$1"
            dest="$2"
            if [ -d "$src" ]; then
              mkdir -p "$dest"
              for f in "$src"/*.lua; do
                [ -f "$f" ] || continue
                deploy_lua "$f" "$dest/$(basename "$f")"
              done
            fi
          }

          userBeamNG="${config.hm.home.homeDirectory}/.local/share/BeamNG/BeamNG.drive/current"
          if [ -d "$userBeamNG" ]; then
            mkdir -p "$userBeamNG/scripts"
            $DRY_RUN_CMD ln -sfn "$srcModScript" "$userBeamNG/scripts/modScript.lua"
            deploy_lua "$srcGe" "$userBeamNG/lua/ge/extensions/cheatMenuu.lua"
            deploy_dir "$menuDir/cheatMenu" "$userBeamNG/lua/ge/extensions/cheatMenu"
            echo "beamng cheat menu: deployed GE lua + modScript → user folder"
          fi

          for root in ${lib.concatStringsSep " " (map (p: "\"${p}\"") cfg.installPaths)}; do
            if [ ! -d "$root/lua" ]; then
              echo "beamng cheat menu: skip (no lua): $root"
              continue
            fi
            deploy_lua "$srcGe" "$root/lua/ge/extensions/cheatMenuu.lua"
            deploy_dir "$menuDir/cheatMenu" "$root/lua/ge/extensions/cheatMenu"
            deploy_lua "$srcVe" "$root/lua/vehicle/extensions/auto/codeCheatMenu.lua"
            if [ -d "$root/scripts" ] || mkdir -p "$root/scripts"; then
              deploy_lua "$srcModScript" "$root/scripts/modScript.lua"
            fi
            echo "beamng cheat menu: copied lua → $root"
          done
        '';
      };
    };
}
