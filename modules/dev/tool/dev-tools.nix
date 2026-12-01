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
      cfg = config.my.dev.tools;
    in
    {
      options.my.dev.tools.enable = lib.mkEnableOption "Core dev tools (gcc, gnumake, pkg-config, nixd)";

      config = lib.mkIf cfg.enable {
        hm.home.packages = with pkgs; [
          # C/C++ (fournit `cc` pour Cargo/Rust)
          gcc
          gnumake
          pkg-config
          openssl.dev

          # Nix
          nixd
          nix-update
          nixpkgs-review
        ];
      };
    };
}
