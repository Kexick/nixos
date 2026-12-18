{pkgs, ...}: {
  home.packages = with pkgs; [
    xdg-utils
    libnotify
    playerctl
    mpc
    moonlight-qt
    hydralauncher
    upterm

    libheif.bin
    libheif.out
    python313Packages.nvidia-ml-py
    qt5.qtgraphicaleffects
  ];
}
