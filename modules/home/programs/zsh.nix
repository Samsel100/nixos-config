{ pkgs, host, ... }:

let
  commonAliases = {
    la = "ls -A";
    nupdate = "cd ~/nixos-config && nix flake update";

    ngc = "sudo nix-env --delete-generations +3 && sudo nix-collect-garbage";
    ngc-all = "sudo nix-collect-garbage -d";

    gsync = "rclone bisync ~/Documents/GoogleDrive gdrive: -P";

    cls = "printf \"\\033c\"";
    ns = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
  };

  hostAliases = {
    nswitch = "sudo nixos-rebuild switch --flake ~/nixos-config#${host}";
  };
in
{
  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    shellAliases = commonAliases // hostAliases;

    oh-my-zsh = {
      enable = true;
      theme = "";
      plugins = [
        "git"
        "sudo"
      ];
    };

    initContent = ''
      function y() {
        local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd

        command yazi "$@" --cwd-file="$tmp"

        IFS= read -r -d "" cwd < "$tmp"
        if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ]; then
          builtin cd -- "$cwd"
        fi

        command rm -f -- "$tmp"
      }

      function nupgrade() {
        local config="$HOME/nixos-config"

        if [[ -n "$(git -C "$config" status --porcelain)" ]]; then
          echo "Committing git tree..."
          git -C "$config" add -A
          git -C "$config" commit -m "Upgrade attempt" || return 1
        fi

        noctalia msg caffeine-enable || return 1

        cd "$config"
        nix flake update
        nswitch

        local result=$?

        noctalia msg caffeine-disable

        return $result
      }

      if [[ -o interactive ]]; then
        nitch
      fi
    '';
  };
}