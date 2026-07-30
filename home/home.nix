{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default

    ./packages.nix
    ./links.nix

    ./programs/git.nix
    ./programs/zsh.nix
    ./programs/noctalia.nix
    ./programs/hyprland.nix
    ./programs/hypridle.nix
    ./programs.hyprlock.nix

    ./desktop/gtk.nix
    ./desktop/cursor.nix
    ./desktop/fonts.nix
    ./desktop/entries.nix
  ];

  home.username = "sam";
  home.homeDirectory = "/home/sam";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  home.sessionVariables.NIXOS_OZONE_WL = "1";

  xdg.enable = true;
}
