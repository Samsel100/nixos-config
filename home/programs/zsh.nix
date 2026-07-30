{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    shellAliases = {
      la = "ls -A";
      nupdate = "cd ~/nixos-config && nix flake update";
      nswitch = "sudo nixos-rebuild switch --flake ~/nixos-config";
      nupgrade = "cd ~/nixos-config && nix flake update && sudo nixos-rebuild switch --flake .";
      ngc = "sudo nix-env --delete-generations +3 && sudo nix-collect-garbage";
      ngc-all = "sudo nix-collect-garbage -d";
      nconfig = "code ~/nixos-config";
    };

    oh-my-zsh = {
      enable = true;
      theme = "";
      plugins = [
        "git"
        "sudo"
      ];
    };

    initContent = ''
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      function y() {
        local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd

        command yazi "$@" --cwd-file="$tmp"

        IFS= read -r -d "" cwd < "$tmp"
        if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ]; then
          builtin cd -- "$cwd"
        fi

        command rm -f -- "$tmp"
      }

      if [[ -o interactive ]]; then
        nitch
      fi
    '';

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];
  };
}