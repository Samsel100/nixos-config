{ pkgs, ... }:

{
  let
    dotfiles = "${config.home.homeDirectory}/nixos-config/dotfiles";
  in
  {
    xdg.configFile = {
      "hypr".source =
        config.lib.file.mkOutOfStoreSymlink "${dotfiles}/hypr";

    #   "kitty".source =
    #     config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kitty";

    #   "cava".source =
    #     config.lib.file.mkOutOfStoreSymlink "${dotfiles}/cava";

    #   "quickshell".source =
    #     config.lib.file.mkOutOfStoreSymlink "${dotfiles}/quickshell";
    };
  }
}