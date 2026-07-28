{ config, pkgs, inputs, ... }:

{
  home.username = "sam";
  home.homeDirectory = "/home/sam";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    inputs.noctalia.homeModules.default
  ];

  xdg.enable = true;

  xdg.configFile."hypr".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nixos-config/dotfiles/hypr";

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  home.packages = with pkgs; [
    kitty

    zsh-powerlevel10k

    file-roller

    unzip
    zip
    p7zip
    gzip

    firefox

    vscode

    rofi
    quickshell
    hyprpaper

    wl-clipboard
    git
    pavucontrol
    brightnessctl
    ddcutil
    libnotify
    mpv

    btop
    nitch

    nerd-fonts.jetbrains-mono

    dotnet-sdk_8
  ];

  programs.noctalia = {
    enable = true;

    settings = { # This may also be a string or path to a .toml file.
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };

      wallpaper = {
        enabled = true;
        default.path = "${config.home.homeDirectory}/Pictures/Wallpapers/Tree Moon.jpg";
      };
    };
  };

  programs.hyprlock.enable = true;

  services.hypridle.enable = true;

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

      if [[ -o interactive ]]; then
        nitch
      fi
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
      name = "Flat-Remix-GTK-Blue-Dark";
      package = pkgs.flat-remix-gtk;
    };

    iconTheme = {
      name = "Yaru-blue";
      package = pkgs.yaru-theme;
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

  home.pointerCursor = {
    enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;

    gtk.enable = true;
    x11.enable = true;

    hyprcursor = {
      enable = true;
      size = 24;
    };
  };

  fonts.fontconfig.enable = true;

  xdg.desktopEntries.godot = {
    name = "Godot Engine";
    exec = "/opt/godot/Godot_v4.7.1-stable_mono_linux.x86_64 %U";
    icon = "${config.home.homeDirectory}/nixos-config/dotfiles/godot/godot.png";
    terminal = false;
    categories = [ "Development" "IDE" ];
  };
}
