{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.hyprland;
    in
    {
      options.my.desktop.hyprland.enable = lib.mkEnableOption "Hyprland compositor";

      config = lib.mkIf cfg.enable {
        programs.hyprland = {
          enable = true;
          withUWSM = true;
        };
        hm.imports = [ ./_module.nix ];
      };
    };
}
