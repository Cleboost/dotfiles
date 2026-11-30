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
      cfg = config.my.apps.media;
    in
    {
      options.my.apps.media.enable = lib.mkEnableOption "Media apps (lollypop, pdfcraft, feh, mpv)";

      config = lib.mkIf cfg.enable {
        hm = {
          home.packages = with pkgs; [
            lollypop
            pdfcraft
            feh
            mpv
          ];

          xdg.mimeApps = {
            enable = true;
            defaultApplications = {
              "audio/mpeg" = "org.gnome.Lollypop.desktop";
              "audio/x-mpeg" = "org.gnome.Lollypop.desktop";
              "audio/mp3" = "org.gnome.Lollypop.desktop";
              "audio/x-mp3" = "org.gnome.Lollypop.desktop";
              "audio/ogg" = "org.gnome.Lollypop.desktop";
              "audio/flac" = "org.gnome.Lollypop.desktop";
              "audio/wav" = "org.gnome.Lollypop.desktop";
              "audio/x-vorbis+ogg" = "org.gnome.Lollypop.desktop";
              "audio/opus" = "org.gnome.Lollypop.desktop";

              "application/pdf" = "ai.storyteller.pdfcraft.desktop";

              "image/png" = "feh.desktop";
              "image/jpeg" = "feh.desktop";
              "image/webp" = "feh.desktop";

              "video/mp4" = "mpv.desktop";
              "video/x-matroska" = "mpv.desktop";
              "video/webm" = "mpv.desktop";
            };
          };
        };
      };
    };
}
