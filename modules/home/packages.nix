{ pkgs, inputs, ... }:

let
  asepritePkgs = import inputs.nixpkgs-aseprite {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfreePredicate = pkg:
      builtins.elem (pkgs.lib.getName pkg) [ "aseprite" ];
  };
in
{
  home.packages = with pkgs; [
    kitty
    file-roller
    firefox
    libreoffice
    webcord
    localsend
    loupe
    prismlauncher
    audacity
    cider-2
    obsidian
    freetube
    signal-desktop
    quodlibet
    obs-studio
    asepritePkgs.aseprite

    wl-clipboard
    git
    pavucontrol
    brightnessctl
    playerctl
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
    uv
    tree
    rclone
    linecast
    neovim
    nix-search-tv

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

    yazi
    btop
    nitch
    fastfetch
    cava
    terminaltexteffects
    cmatrix

    nerd-fonts.jetbrains-mono

    dotnet-sdk_8
    omnisharp-roslyn
  ];
}
