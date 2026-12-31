{ pkgs, lib, ... }:

{
    systemd.services.minecraft-server = {
        wantedBy = lib.mkForce [];
    };

    services.minecraft-server = {
        enable = true;
        eula = true;
        openFirewall = true;
        declarative = true;

        serverProperties = {
            level-name = "world";
            server-port = 25565;
            difficulty = "hard";
            gamemode = "survival";
            max-players = 5;
            motd = "The Village";
            online-mode = true;
            white-list = false;
            view-distance = 32;
            simulation-distance = 8;
        };

        jvmOpts = "-Xms2G -Xmx20G";
    };
}