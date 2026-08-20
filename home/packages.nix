{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kitty
    file-roller
    firefox
    libreoffice
    discord
    localsend
    loupe
    prismlauncher
    audacity
    cider-2
    obsidian

    quickshell
    wl-clipboard
    git
    pavucontrol
    brightnessctl
    ddcutil
    libnotify
    mpv
    unzip
    zip
    p7zip
    gzip
    appimage-run
    hyprpicker
    python3

    ffmpegthumbnailer
    unar
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide
    socat
    xwayland-satellite

    neovim
    yazi
    zsh-powerlevel10k
    btop
    nitch
    fastfetch
    cava
    terminaltexteffects

    nerd-fonts.jetbrains-mono

    dotnet-sdk_8
  ];
}