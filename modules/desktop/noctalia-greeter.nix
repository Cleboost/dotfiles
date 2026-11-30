{ inputs, ... }:
{
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.desktop.noctalia-greeter;
    in
    {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];

      options.my.desktop.noctalia-greeter.enable = lib.mkEnableOption "Noctalia greeter";
    };
}
