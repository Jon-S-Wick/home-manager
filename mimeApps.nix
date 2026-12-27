{ ... }:

{
  xdg.mimeApps.enable = true;
  xdg.mimeApps.defaultApplications = {
    # Browser
    "text/html" = "vivaldi-stable.desktop";
    "x-scheme-handler/http" = "vivaldi-stable.desktop";
    "x-scheme-handler/https" = "vivaldi-stable.desktop";
    "x-scheme-handler/ftp" = "vivaldi-stable.desktop";
    "x-scheme-handler/about" = "vivaldi-stable.desktop";
    "x-scheme-handler/unknown" = "vivaldi-stable.desktop";
    "x-scheme-handler/spotify" = "spotify.desktop";

    # File manager and terminal
    "inode/directory" = "io.github.soyeb_jim285.HyprFM.desktop";
    "application/x-terminal-emulator" = "com.mitchellh.ghostty.desktop";

    # Images
    "image/jpeg" = "imv.desktop";
    "image/png" = "imv.desktop";
    "image/gif" = "imv.desktop";
    "image/webp" = "imv.desktop";
    "image/svg+xml" = "imv.desktop";
    "image/avif" = "imv.desktop";
    "image/bmp" = "imv.desktop";
    "image/tiff" = "imv.desktop";
    "image/*" = "imv.desktop";

    # Video
    "video/mp4" = "vlc.desktop";
    "video/x-matroska" = "vlc.desktop";
    "video/webm" = "vlc.desktop";
    "video/ogg" = "vlc.desktop";
    "video/quicktime" = "vlc.desktop";
    "video/*" = "vlc.desktop";

    # Audio (local playback; stream links stay with Spotify)
    "audio/mpeg" = "vlc.desktop";
    "audio/ogg" = "vlc.desktop";
    "audio/flac" = "vlc.desktop";
    "audio/wav" = "vlc.desktop";
    "audio/x-m4a" = "vlc.desktop";
    "audio/mp4" = "vlc.desktop";
    "audio/*" = "vlc.desktop";

    # Documents
    "application/pdf" = "zotero.desktop";
    "text/plain" = "nvim.desktop";
    "text/csv" = [
      "onlyoffice-desktopeditors.desktop"
      "calc.desktop"
    ];
    "text/markdown" = "obsidian.desktop";

    # Office: OnlyOffice primary, LibreOffice as fallback
    "application/msword" = [
      "onlyoffice-desktopeditors.desktop"
      "writer.desktop"
    ];
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = [
      "onlyoffice-desktopeditors.desktop"
      "writer.desktop"
    ];
    "application/vnd.ms-excel" = [
      "onlyoffice-desktopeditors.desktop"
      "calc.desktop"
    ];
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = [
      "onlyoffice-desktopeditors.desktop"
      "calc.desktop"
    ];
    "application/vnd.ms-powerpoint" = [
      "onlyoffice-desktopeditors.desktop"
      "impress.desktop"
    ];
    "application/vnd.openxmlformats-officedocument.presentationml.presentation" = [
      "onlyoffice-desktopeditors.desktop"
      "impress.desktop"
    ];
    "application/vnd.oasis.opendocument.text" = [
      "onlyoffice-desktopeditors.desktop"
      "writer.desktop"
    ];
    "application/vnd.oasis.opendocument.spreadsheet" = [
      "onlyoffice-desktopeditors.desktop"
      "calc.desktop"
    ];
    "application/vnd.oasis.opendocument.presentation" = [
      "onlyoffice-desktopeditors.desktop"
      "impress.desktop"
    ];

    # Mail and conferencing
    "x-scheme-handler/mailto" = "org.gnome.Geary.desktop";
    "x-scheme-handler/zoommtg" = "zoom.desktop";
    "x-scheme-handler/msteams" = "teams-for-linux.desktop";

    # App-specific schemes
    "x-scheme-handler/obsidian" = "obsidian.desktop";
    "x-scheme-handler/bitwarden" = "bitwarden.desktop";
  };
}
