{...}: {
  imports = [
    ./shell/shell.nix
    ./shell/tmux.nix
    ./shell/ssh.nix
    ./shell/tui/yazi.nix
    ./shell/cli/packages.nix
    ./shell/cli/btop.nix
  ];
}
