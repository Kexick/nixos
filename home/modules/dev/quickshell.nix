{pkgs, ...}: {
  home.packages = with pkgs; [
    quickshell
    qt6.qtdeclarative
    qt6.qttools
    qt6.qtdoc
    qt6.qtbase
  ];
}
