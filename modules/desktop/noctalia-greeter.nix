{ inputs, ... }:
{
  flake.modules.nixos.default =
    { lib, ... }:
    {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];

      options.my.desktop.noctalia-greeter.enable = lib.mkEnableOption "Noctalia greeter";
    };
}
