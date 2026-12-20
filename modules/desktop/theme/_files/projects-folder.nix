{
  config,
  lib,
  pkgs,
  ...
}:

let
  projectsDir = "${config.home.homeDirectory}/Projects";
  iconFile = "${projectsDir}/.nautilus-folder-icon.svg";
in
{
  home.file."Projects/.nautilus-folder-icon.svg".source = ./projects-folder.svg;

  home.activation.projectsNautilusFolderIcon = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    thumb_cache="${config.xdg.cacheHome}/thumbnails"
    if [ -n "''${DBUS_SESSION_BUS_ADDRESS:-}" ] && [ -d "${projectsDir}" ] && [ -e "${iconFile}" ]; then
      $DRY_RUN_CMD ${pkgs.glib}/bin/gio set -t unset "${projectsDir}" metadata::custom-icon-name || true
      $DRY_RUN_CMD ${pkgs.glib}/bin/gio set -t unset "${projectsDir}" metadata::custom-icon || true
      $DRY_RUN_CMD ${pkgs.glib}/bin/gio set -t string "${projectsDir}" metadata::custom-icon "file://${iconFile}" || true
      $DRY_RUN_CMD rm -rf "$thumb_cache"
      $DRY_RUN_CMD ${pkgs.util-linux}/bin/killall -q nautilus 2>/dev/null || true
    fi
  '';
}
