{ ... }:
{
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.hardware;
      nvPkg = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    in
    {
      options.my.hardware = {
        nvidia-desktop.enable = lib.mkEnableOption "Nvidia desktop (Titan X Pascal / legacy 580)";
        nvidia-hybrid.enable = lib.mkEnableOption "Nvidia hybrid (AMD iGPU + Nvidia Prime Offload)";
      };

      config = lib.mkMerge [
        (lib.mkIf cfg.nvidia-desktop.enable {
          services.xserver.videoDrivers = [ "nvidia" ];
          hardware.graphics.enable = true;

          hardware.nvidia = {
            modesetting.enable = true;
            open = false;
            nvidiaSettings = true;
            package = nvPkg;
          };

          environment.etc."X11/xorg.conf.d/20-nvidia-coolbits.conf".text = ''
            Section "Device"
              Identifier "Nvidia Card"
              Driver "nvidia"
              Option "Coolbits" "4"
            EndSection
          '';

          environment.systemPackages = [
            pkgs.xhost
            (pkgs.callPackage ../../pkgs/gpu-fan.nix {
              nvidiaSmi = nvPkg.bin;
              nvidiaSettings = nvPkg.settings;
            })
            (pkgs.callPackage ../../pkgs/nvidia-gaming.nix {
              nvidiaSmi = nvPkg.bin;
            })
          ];
        })

        (lib.mkIf cfg.nvidia-hybrid.enable {
          services.xserver.videoDrivers = [ "nvidia" ];
          hardware.graphics.enable = true;

          hardware.nvidia = {
            modesetting.enable = true;
            powerManagement.enable = true;
            powerManagement.finegrained = true;
            open = false;
            nvidiaSettings = true;
            prime = {
              offload = {
                enable = true;
                enableOffloadCmd = true;
              };
              amdgpuBusId = "PCI:6:0:0";
              nvidiaBusId = "PCI:1:0:0";
            };
          };
        })
      ];
    };
}
