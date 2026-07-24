{ config, pkgs, ... }:

{
  home.username = "sam";
  home.homeDirectory = "/home/sam";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  home.packages = with pkgs; [
    # Terminal
    kitty

    # File manager
    thunar

    # Browser
    firefox

    # Editor
    vscode

    # Hyprland ecosystem
    waybar
    rofi
    hyprpaper
    hyprlock
    hypridle

    # Utilities
    wl-clipboard
    blueman
    git

    # CLI tools
    btop
    fastfetch
  ];

  programs.git = {
    enable = true;
    userName = "Samsel100";
    userEmail = "samtorn123@gmail.com";
  };

  programs.zsh.enable = true;
}
