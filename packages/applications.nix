{ pkgs, ... }:

let
  # Fix NVIDIA EGL errors on Wayland for Chromium browsers
  nvidiaChromiumFix = [ "--disable-gpu-compositing" ];
  wrappedVivaldi = pkgs.symlinkJoin {
    name = "vivaldi";
    paths = [ pkgs.vivaldi ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram "$out/bin/vivaldi" --add-flags "${builtins.concatStringsSep " " nvidiaChromiumFix}"
    '';
  };
  wrappedBrave = pkgs.symlinkJoin {
    name = "brave";
    paths = [ pkgs.brave ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram "$out/bin/brave" --add-flags "${builtins.concatStringsSep " " nvidiaChromiumFix}"
    '';
  };
in
[
  # Browsers
  wrappedVivaldi
  wrappedBrave

  # Communication
  pkgs.teams-for-linux
  pkgs.discord
  pkgs.geary
  pkgs.thunderbird
  pkgs.kdePackages.kdeconnect-kde

  # Android & Mobile
  pkgs.localsend
  pkgs.scrcpy
  pkgs.android-tools

  # Office & Productivity
  pkgs.onlyoffice-desktopeditors
  pkgs.libreoffice
  pkgs.wpsoffice-cn
  pkgs.obsidian
  pkgs.via
  pkgs.feishin

  # Media & Graphics
  pkgs.vlc
  pkgs.fiji
  pkgs.pymol
  pkgs.igv
  pkgs.spicetify-cli
  pkgs.lutris
  pkgs.lunar-client
]
