{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.wireplumber;
    in
    {
      options.my.desktop.wireplumber.enable = lib.mkEnableOption "WirePlumber Bluetooth config";

      config = lib.mkIf cfg.enable {
        hm.xdg.configFile."wireplumber/wireplumber.conf.d/10-bluetooth.conf".text = ''
          monitor.bluez.properties = {
            bluez5.enable-sbc-xq = true
            bluez5.enable-msbc = true
            bluez5.enable-hw-volume = true
            bluez5.auto-switch-profile = false
          }

          monitor.bluez.rules = [
            {
              matches = [ { device.name = "~bluez_card.*" } ]
              actions = {
                update-props = { bluez5.auto-switch-profile = false }
              }
            }
          ]
        '';
      };
    };
}
