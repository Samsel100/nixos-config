{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kitty
    file-roller
    firefox
    vscode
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

    ffmpegthumbnailer
    unar
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide

    yazi
    zsh-powerlevel10k
    btop
    nitch
    cava

    nerd-fonts.jetbrains-mono

    dotnet-sdk_8
  ];
}