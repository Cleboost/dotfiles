_: {
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.hyprland;
    in
    {
      options.my.desktop.hyprland = {
        enable = lib.mkEnableOption "Hyprland compositor";
        autostart = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Commands to autostart on Hyprland startup";
        };
      };

      config = lib.mkIf cfg.enable {
        programs.hyprland = {
          enable = true;
          withUWSM = true;
        };
        hm.imports = [ ./_module.nix ];
      };
    };
}
