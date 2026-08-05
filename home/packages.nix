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

    neovim
    yazi
    zsh-powerlevel10k
    btop
    nitch
    cava
    terminaltexteffects

    nerd-fonts.jetbrains-mono

    dotnet-sdk_8
  ];
}