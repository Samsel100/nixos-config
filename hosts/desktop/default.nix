{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/common.nix
    ../../modules/nixos/minecraft-server.nix
  ];

  networking.hostName = "Desktop-Sam";
}