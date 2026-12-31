{ config, pkgs, inputs, ... }:

let
  nixosPlymouth = pkgs.runCommand "nixos-plymouth-theme" {} ''
    mkdir -p $out/share/plymouth/themes/nixos

    cp ${../../assets/plymouth/nixos.plymouth} \
      $out/share/plymouth/themes/nixos/nixos.plymouth

    cp ${../../assets/plymouth/nixos.script} \
      $out/share/plymouth/themes/nixos/nixos.script

    cp ${../../assets/plymouth/nixos-logo.png} \
      $out/share/plymouth/themes/nixos/nixos-logo.png
  '';
in
{
  imports = [
    inputs.umbriel.nixosModules.default
  ];

  networking.networkmanager.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 53317 7777 ];
    allowedUDPPorts = [ 53317 7777 ];
  };

  boot = {
    plymouth = {
      enable = true;

      theme = "nixos";
      themePackages = [ nixosPlymouth ];
    };

    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    loader = {
      timeout = 0;

      systemd-boot = {
        enable = true;
        configurationLimit = 4;
      };

      efi.canTouchEfiVariables = true;
    };
  };

  hardware.i2c.enable = true;

  time.timeZone = "Europe/Amsterdam";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "nl_NL.UTF-8";
    LC_IDENTIFICATION = "nl_NL.UTF-8";
    LC_MEASUREMENT = "nl_NL.UTF-8";
    LC_MONETARY = "nl_NL.UTF-8";
    LC_NAME = "nl_NL.UTF-8";
    LC_NUMERIC = "nl_NL.UTF-8";
    LC_PAPER = "nl_NL.UTF-8";
    LC_TELEPHONE = "nl_NL.UTF-8";
    LC_TIME = "nl_NL.UTF-8";
  };

  services.xserver = {
    enable = true;

    xkb = {
      layout = "us";
      variant = "";
    };
  };

  services.printing = {
    enable = true;
    drivers = with pkgs; [
    ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  users.users.sam = {
    isNormalUser = true;
    description = "Sam Torn";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  users.defaultUserShell = pkgs.zsh;
  programs.zsh.enable = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];

    substituters = [
      "https://noctalia.cachix.org"
    ];

    trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];

    trusted-users = [ "root" "@wheel" ];
  };


  nixpkgs.config.allowUnfree = true;

  services.displayManager = {
    autoLogin = {
      enable = true;
      user = "sam";
    };

    sddm = {
      enable = true;
      wayland.enable = true;
    };

    defaultSession = "umbriel";
  };

  security.sudo.extraConfig = ''
    Defaults pwfeedback
  '';

  programs.umbriel.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  hardware.graphics.enable = true;

  programs.xfconf.enable = true;

  services.gvfs.enable = true;
  services.tumbler.enable = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      fontconfig
      libX11
      wayland
      libxkbcommon

      vulkan-loader
      libGL
      libXcursor
      libXi
      libXrandr
      libXrender
      libXext
      libXfixes
      alsa-lib
      pulseaudio
    ];
  };

  environment.systemPackages = with pkgs; [
    gcc
    tree-sitter
  ];

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };

  services.blueman.enable = true;

  system.stateVersion = "26.05";
}