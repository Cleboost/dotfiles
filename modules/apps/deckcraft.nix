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
      cfg = config.my.apps.deckcraft;
    in
    {
      options.my.apps.deckcraft.enable = lib.mkEnableOption "DeckCraft";

      config = lib.mkIf cfg.enable {
        hm.home.packages = [ pkgs.deckcraft ];
      };
    };
}
