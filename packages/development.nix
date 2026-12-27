{ pkgs, inputs, ... }:

[
  # Development Tools
  pkgs.vscode
  pkgs.rstudio
  pkgs.jdt-language-server
  pkgs.jupyter
  pkgs.opencode
  pkgs.racket
  pkgs.matlab
  pkgs.wrangler
  inputs.nixvim.packages.${pkgs.stdenv.hostPlatform.system}.nvim
  inputs.psysonic.packages.${pkgs.stdenv.hostPlatform.system}.psysonic
  inputs.hyprfm.packages.${pkgs.stdenv.hostPlatform.system}.default
  pkgs.ollama-cuda

  # User CLI/dev tools moved from system config
  pkgs.ffmpeg-full
  pkgs.exiftool
  pkgs.rclone
  pkgs.qbittorrent
  pkgs.zoom-us
  pkgs.btop-cuda
  pkgs.nvtopPackages.full
  pkgs.gimp

  # Version Control & CLI Tools
  pkgs.fastfetch
  pkgs.speedtest-cli
  pkgs.uv
  pkgs.mamba-cpp
  pkgs.conda
  pkgs.gh
  pkgs.ripgrep
  pkgs.fd
  pkgs.jq
  pkgs.lazygit
  pkgs.yazi
]
