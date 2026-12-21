_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.my.gaming.cordial;
    in
    {
      options.my.gaming.cordial.enable =
        lib.mkEnableOption "Cordial (open-source Roblox client via Flatpak)";

      config = lib.mkIf cfg.enable {
        services.flatpak = {
          enable = true;
          remotes = [
            {
              name = "cordial";
              location = "https://luohoa97.github.io/cordial/cordial.flatpakrepo";
            }
          ];
          packages = [
            {
              appId = "io.github.luohoa97.Cordial";
              origin = "cordial";
            }
          ];
        };
      };
    };
}
