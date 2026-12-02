{ inputs, ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.luciole;
    in
    {
      imports = [ inputs.luciole.nixosModules.default ];

      options.my.desktop.luciole.enable = lib.mkEnableOption "Luciole";

      config = lib.mkIf cfg.enable {
        programs.luciole.enable = true;
        services.gvfs.enable = true;
      };
    };
}
