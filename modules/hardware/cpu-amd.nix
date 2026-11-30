{ ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.hardware.cpu-amd;
    in
    {
      options.my.hardware.cpu-amd.enable = lib.mkEnableOption "AMD CPU microcode & KVM";

      config = lib.mkIf cfg.enable {
        boot.kernelModules = lib.mkAfter [ "kvm-amd" ];
        hardware.cpu.amd.updateMicrocode = lib.mkDefault true;
      };
    };
}
