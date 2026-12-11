_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.apps.spotify;
    in
    {
      options.my.apps.spotify.enable = lib.mkEnableOption "Spotifast";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = [ pkgs.spotifast ];
        };
      };
    };
}
