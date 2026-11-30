{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.theme;
    in
    {
      options.my.desktop.theme.enable = lib.mkEnableOption "Desktop theme, cursors, Qt & wallpapers";

      config = lib.mkIf cfg.enable {
        hm.imports = [ ./_files ];
      };
    };
}
