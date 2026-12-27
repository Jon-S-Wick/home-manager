{ pkgs, ... }:

[
  # System & Core Utilities
  pkgs.coreutils
  pkgs.pkg-config
  pkgs.libiconv
  pkgs.zlib
  pkgs.xz
  pkgs.bzip2
  pkgs.qt6.qtwebengine
  pkgs.qt6.qtwayland
  pkgs.libdrm
  pkgs.mesa
  pkgs.glib
  # Fonts
  pkgs.nerd-fonts.lilex
  pkgs.nerd-fonts.open-dyslexic
  pkgs.nerd-fonts.hack
  pkgs.morewaita-icon-theme
  # Terminal & Shell
  pkgs.ghostty
  pkgs.bun
  pkgs.nodejs
]
