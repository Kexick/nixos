{
  pkgs,
  config,
  ...
}: {
  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    initContent = ''
      source ~/.p10k.zsh
      export PATH="$HOME/bin:$PATH"
      export NH_ELEVATION_STRATEGY="program:pkexec"
      noti() {
        local icon="${pkgs.nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake.png"
        "$@"
        local code=$?
        if (( code == 0 )); then
          notify-send -a nh -i "$icon" "Done" "$*"
        else
          notify-send -u critical -a nh -i dialog-error "Failed ($code)" "$*"
        fi
        return $code
      }
    '';

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];
    oh-my-zsh = {
      enable = true;
      plugins = [
        "sudo"
        "fancy-ctrl-z"
        "fzf"
        "colored-man-pages"
      ];
    };

    shellAliases = {
      dot = "git --git-dir=$HOME/.dotfiles --work-tree=$HOME";
      gc = "noti nh clean all --keep 5 --keep-since 7d";
      hfr = "noti nh home switch -q";
      nfr = "noti nh os switch -q";
      gens = "sudo nix-env --list-generations -p /nix/var/nix/profiles/system";
    };
  };
}
