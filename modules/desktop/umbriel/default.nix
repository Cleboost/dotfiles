_: {
  flake.modules.nixos.default =
    {
      config,
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.desktop.umbriel;
      umbrielPkgs = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      options.my.desktop.umbriel = {
        enable = lib.mkEnableOption "Umbriel compositor";
      };

      config = lib.mkIf cfg.enable {
        programs.umbriel = {
          enable = true;
          package = umbrielPkgs.default;
          portalPackage = umbrielPkgs.xdg-desktop-portal-umbriel;
        };

        xdg.portal.config.umbriel.default = [
          "umbriel"
          "gtk"
        ];

        hm.imports = [ ./_module.nix ];
      };
    };
}
