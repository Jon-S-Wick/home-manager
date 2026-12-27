{ pkgs, ... }:

[
  # Wayland & Desktop
  pkgs.waydroid
  pkgs.adguardhome
  pkgs.iwgtk

  # Screenshot & Clipboard
  pkgs.cliphist
  pkgs.swappy
  pkgs.slurp
  pkgs.grimblast

  # Document Processing
  pkgs.texliveFull
  pkgs.texlivePackages.platex-tools

  # Bioinformatics
  pkgs.samtools

  # Other
  pkgs.pwvucontrol
]
