{pkgs, ...}: {
  home.packages = with pkgs; [
    translate-shell
    mpdris2
    ddcutil
    ddcutil-service
  ];
}
