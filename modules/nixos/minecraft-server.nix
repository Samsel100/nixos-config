{ pkgs, lib, ... }:

{
    services.minecraft-server = {
        enable = true;
        eula = true;
        openFirewall = true;
        declarative = true;

        serverProperties = {
            server-port = 25565;
            difficulty = "hard";
            gamemode = "survival";
            max-players = 5;
            motd = "The Village";
            online-mode = true;
            white-list = false;
            view-distance = 20;
            simulation-distance = 8;
        };
    };
}