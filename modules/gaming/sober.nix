_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.my.gaming.sober;
    in
    {
      options.my.gaming.sober.enable = lib.mkEnableOption "Sober (Roblox client via Flatpak)";

      config = lib.mkIf cfg.enable {
        services.flatpak = {
          enable = true;
          remotes = [
            {
              name = "flathub";
              location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
            }
          ];
          packages = [
            "org.vinegarhq.Sober"
          ];
        };
      };
    };
}
