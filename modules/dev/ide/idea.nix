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
      cfg = config.my.dev.ide.idea;
    in
    {
      options.my.dev.ide.idea.enable = lib.mkEnableOption "IntelliJ IDEA & Java toolchain";

      config = lib.mkIf cfg.enable {
        hm.home.packages = with pkgs; [
          jetbrains.idea
          jdk21
          maven
          gradle
        ];
      };
    };
}
