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
      cfg = config.my.desktop.nautilus;
    in
    {
      options.my.desktop.nautilus.enable = lib.mkEnableOption "Nautilus file manager";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = [ pkgs.nautilus ];
          xdg.mimeApps.defaultApplications."inode/directory" = "org.gnome.Nautilus.desktop";
          home.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";
          xdg.dataFile."locale/fr/LC_MESSAGES/nautilus-open-any-terminal.mo".source =
            ./nautilus/nautilus-open-any-terminal.mo;
        };
      };
    };
}
