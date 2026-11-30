{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.hardware.keychron;
    in
    {
      options.my.hardware.keychron.enable = lib.mkEnableOption "Keychron udev rules";

      config = lib.mkIf cfg.enable {
        services.udev.extraRules = ''
          KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", MODE="0660", GROUP="input", TAG+="uaccess"
          SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess"
        '';
      };
    };
}
