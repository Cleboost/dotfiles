{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.keyring;
    in
    {
      options.my.desktop.keyring.enable = lib.mkEnableOption "GNOME Keyring";

      config = lib.mkIf cfg.enable {
        services.gnome.gnome-keyring.enable = true;
        security.pam.services.greetd.enableGnomeKeyring = true;
      };
    };
}
