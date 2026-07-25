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
    kitty

    zsh-powerlevel10k

    thunar
    thunar-archive-plugin
    file-roller

    unzip
    zip
    p7zip
    gzip

    firefox

    vscode

    waybar
    rofi
    hyprpaper
    hyprlock
    hypridle

    wl-clipboard
    blueman
    git
    pavucontrol

    btop
    fastfetch

    nerd-fonts.jetbrains-mono

    quickshell
  ];

  programs.git = {
    enable = true;
    settings.user.name = "Samsel100";
    settings.user.email = "samtorn123@gmail.com";
  };

  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    shellAliases = {
      la = "ls -A";
      nupdate = "cd ~/nixos-config && nix flake update";
      nswitch = "sudo nixos-rebuild switch --flake ~/nixos-config";
      nupgrade = "cd ~/nixos-config && nix flake update && sudo nixos-rebuild switch --flake .";
      ngc = "sudo nix-env --delete-generations +3 && sudo nix-collect-garbage";
      ngc-all = "sudo nix-collect-garbage -d";
      nconfig = "code ~/nixos-config";
    };

    oh-my-zsh = {
      enable = true;
      theme = "";
      plugins = [
        "git"
        "sudo"
      ];
    };

    initContent = ''
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
    '';

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];
  };

  gtk = {
    enable = true;

    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 10;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  fonts.fontconfig.enable = true;
}
