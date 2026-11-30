{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.session;
    in
    {
      options.my.desktop.session.enable = lib.mkEnableOption "Desktop session scripts & base config";

      config = lib.mkIf cfg.enable {
        hm.imports = [ ./_base.nix ];
      };
    };
}
