_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.dev.rust;
    in
    {
      options.my.dev.rust.enable =
        lib.mkEnableOption "Rust toolchain (cargo, rustc, clippy, rustfmt, rust-analyzer, just, nix-ld)";

      config = lib.mkIf cfg.enable {
        programs.nix-ld.enable = true;

        hm.home.packages = with pkgs; [
          cargo
          rustc
          clippy
          rustfmt
          rust-analyzer
          just
        ];
      };
    };
}
