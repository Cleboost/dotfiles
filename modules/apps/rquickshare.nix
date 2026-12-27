_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.rquickshare;
    in
    {
      options.my.apps.rquickshare.enable = lib.mkEnableOption "rquickshare";

      config = lib.mkIf cfg.enable {
        nixpkgs.overlays = [
          (_final: prev: {
            rquickshare = prev.rquickshare.overrideAttrs (old: {
              preBuild = (old.preBuild or "") + ''
                bluerDir=$(echo "$NIX_BUILD_TOP"/rquickshare-*-vendor/source-registry-0/bluer-0.17.3)
                if [ -d "$bluerDir" ]; then
                  chmod -R +w "$bluerDir"
                  # Workaround for rust-lang/rust#148922 (never-type fallback in bluer 0.17.3)
                  substituteInPlace "$bluerDir/src/adapter.rs" \
                    --replace-fail 'self.call_method("SetDiscoveryFilter"' 'self.call_method::<_, ()>("SetDiscoveryFilter"' \
                    --replace-fail 'self.call_method("StartDiscovery"' 'self.call_method::<_, ()>("StartDiscovery"' \
                    --replace-fail 'self.call_method("RemoveDevice"' 'self.call_method::<_, ()>("RemoveDevice"'
                  substituteInPlace "$bluerDir/src/adv.rs" \
                    --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterAdvertisement"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterAdvertisement"'
                  substituteInPlace "$bluerDir/src/agent.rs" \
                    --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterAgent"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterAgent"' \
                    --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RequestDefaultAgent"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RequestDefaultAgent"'
                  substituteInPlace "$bluerDir/src/gatt/local.rs" \
                    --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterApplication"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterApplication"' \
                    --replace-fail '.method_call(MANAGER_INTERFACE, "RegisterApplication"' '.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterApplication"'
                  substituteInPlace "$bluerDir/src/gatt/remote.rs" \
                    --replace-fail 'self.call_method("WriteValue"' 'self.call_method::<_, ()>("WriteValue"' \
                    --replace-fail 'self.call_method("StartNotify"' 'self.call_method::<_, ()>("StartNotify"'
                  substituteInPlace "$bluerDir/src/mesh/management.rs" \
                    --replace-fail 'self.call_method("AddNode"' 'self.call_method::<_, ()>("AddNode"'
                  substituteInPlace "$bluerDir/src/mesh/network.rs" \
                    --replace-fail 'self.call_method("Join"' 'self.call_method::<_, ()>("Join"'
                  substituteInPlace "$bluerDir/src/mesh/node.rs" \
                    --replace-fail 'self.call_method("Publish"' 'self.call_method::<_, ()>("Publish"' \
                    --replace-fail 'self.call_method("Send"' 'self.call_method::<_, ()>("Send"' \
                    --replace-fail 'self.call_method("DevKeySend"' 'self.call_method::<_, ()>("DevKeySend"' \
                    --replace-fail 'self.call_method("AddAppKey"' 'self.call_method::<_, ()>("AddAppKey"'
                  substituteInPlace "$bluerDir/src/monitor.rs" \
                    --replace-fail 'proxy.method_call(MANAGER_INTERFACE, "RegisterMonitor"' 'proxy.method_call::<(), _, _, _>(MANAGER_INTERFACE, "RegisterMonitor"'
                  substituteInPlace "$bluerDir/src/rfcomm/profile.rs" \
                    --replace-fail '.method_call(' '.method_call::<(), _, _, _>('
                fi
              '';
            });
          })
        ];

        my.desktop.hyprland.autostart = [ "rquickshare" ];
        hm = {
          home.packages = [ pkgs.rquickshare ];

          xdg.dataFile."dev.mandre.rquickshare/.settings.json" = {
            force = true;
            text = builtins.toJSON {
              autostart = false;
              visibility = 0;
              startminimized = true;
              realclose = false;
            };
          };
        };
      };
    };
}
