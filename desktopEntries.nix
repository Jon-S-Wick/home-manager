{ pkgs, ... }:

{
  xdg.desktopEntries.asus = {
    name = "Asus";
    exec = "${pkgs.asusctl}/bin/asusctl";
    terminal = false;
  };
  xdg.desktopEntries.teams = {
    name = "Teams for Linux";
    exec = "${pkgs.teams-for-linux}/bin/teams-for-linux --minimized";
    terminal = false;
  };
  xdg.desktopEntries.thunderbird = {
    name = "Thunderbird";
    exec = "${pkgs.thunderbird}/bin/thunderbird";
    terminal = false;
  };
  xdg.desktopEntries.kdeconnect = {
    name = "KDE Connect";
    exec = "${pkgs.kdePackages.kdeconnect-kde}/bin/kdeconnect-indicator";
    terminal = false;
  };
  xdg.desktopEntries.igv = {
    name = "IGV";
    genericName = "Integrative Genomics Viewer";
    comment = "Interactive genome browser";
    exec = "${pkgs.igv}/bin/igv";
    icon = "applications-science";
    terminal = false;
    categories = [
      "Science"
      "Biology"
      "Java"
    ];
    settings.Keywords = "IGV;genome;browser;bioinformatics;";
  };
  xdg.autostart.enable = true;
  xdg.autostart.entries = [
    "${pkgs.thunderbird}/share/applications/thunderbird.desktop"
    "${pkgs.kdePackages.kdeconnect-kde}/share/applications/org.kde.kdeconnect.daemon.desktop"
    "${pkgs.kdePackages.kdeconnect-kde}/share/applications/org.kde.kdeconnect.nonplasma.desktop"
  ];
}
