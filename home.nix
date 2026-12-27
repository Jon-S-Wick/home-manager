{
  inputs,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./theming.nix

    ./programs/thunar.nix
    ./programs/hyprland/default.nix
    ./var.nix
    ./programs/shell/default.nix
    ./programs/wofi/default.nix
    ./scripts/default.nix

    ./programs/spicetify.nix
    ./programs/opencode.nix

    ./packages.nix
    ./desktopEntries.nix
    ./mimeApps.nix
    ./wireplumber.nix
  ];
  home.pointerCursor.enable = true;

  home.username = "jonwick";
  home.homeDirectory = "/home/jonwick";
  services.network-manager-applet.enable = true;
  nixpkgs.config.allowUnfree = true;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    # Keep noctalia's own build (5.2.1) instead of nixpkgs' (5.2.0).
    package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;

    # Optional
    # compositor = "niri";
    # theme = "default";
  };

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.
  gtk.iconTheme.name = "MoreWaita";

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.rofi.settings.font = "SF Pro Display Nerd Font 13";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
