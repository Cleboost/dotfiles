{ inputs, ... }:
{
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.rustmius;
    in
    {
      options.my.apps.rustmius.enable = lib.mkEnableOption "Rustmius";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [
          inputs.rustmius.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      };
    };
}
