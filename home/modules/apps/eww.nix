{pkgs, ...}: {
  home.packages = with pkgs; [
    translate-shell
    ddcutil
    ddcutil-service
  ];
}
