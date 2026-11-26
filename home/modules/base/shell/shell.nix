{pkgs, ...}: {
  programs.zsh = {
    enable = true;
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    initContent = ''
      source ~/.p10k.zsh
      export PATH="$HOME/bin:$PATH"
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
      gc = "sudo nix-collect-garbage -d";
      hfr = "nh home switch -q";
      nfr = "nh os switch -q";
      gens = "sudo nix-env --list-generations -p /nix/var/nix/profiles/system";
    };
  };
}
