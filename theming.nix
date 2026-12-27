{
  pkgs,
  inputs,
  ...
}:
{
  stylix = {
    enable = true;
    targets.hyprland.enable = true;
    targets.tmux.enable = true;
    targets.ghostty.enable = true;

    # Edited catppuccin
    base16Scheme = {
      base00 = "#242120"; # Default Background
      # base01 = "#cb9168"; # Lighter Background (Used for status bars, line number and folding marks)
      base01 = "#36312f"; # Lighter Background (Used for status bars, line number and folding marks)
      base02 = "#8ba37e"; # Selection Background
      base03 = "#45475a"; # Comments, Invisibles, Line Highlighting
      base04 = "#a69680"; # Dark Foreground (Used for status bars)
      base05 = "#e5dec9"; # Default Foreground, Caret, Delimiters, Operators
      base06 = "#272423"; # Light Foreground (Not often used)
      base07 = "#b4befe"; # Light Background (Not often used)
      base08 = "#8ba37e"; # Variables, XML Tags, Markup Link Text, Markup Lists, Diff Deleted
      base09 = "#fab387"; # Integers, Boolean, Constants, XML Attributes, Markup Link Url
      base0A = "#f9e2af"; # Classes, Markup Bold, Search Text Background
      base0B = "#a6e3a1"; # Strings, Inherited Class, Markup Code, Diff Inserted
      base0C = "#94e2d5"; # Support, Regular Expressions, Escape Characters, Markup Quotes
      base0D = "#e0f6dd"; # Functions, Methods, Attribute IDs, Headings, Accent color
      base0E = "#cba6f7"; # Keywords, Storage, Selector, Markup Italic, Diff Changed
      base0F = "#f2cdcd"; # Deprecated, Opening/Closing Embedded Language Tags, e.g. <?php ?>
    };
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 20;
    };
    icons = {
      enable = true;
      package = pkgs.morewaita-icon-theme;
      light = "MoreWaita";
      dark = "MoreWaita";
    };

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.hack;
        # name = "JetBrains Mono Nerd Font";
      };
      sansSerif = {
        package = inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-pro-nerd;
        name = "SFProDisplay Nerd Font";
      };
      serif = {
        package = inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-pro-nerd;
        name = "SFProDisplay Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 13;
        desktop = 13;
        popups = 13;
        terminal = 13;
      };
    };

    image = ./train_and_lake.png;
    targets.hyprland.hyprpaper.enable = false;
    targets.obsidian.enable = false;
  };
}
