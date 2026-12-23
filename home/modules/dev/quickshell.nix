{pkgs, ...}: {
  home.packages = with pkgs; [
    qt6.qtdeclarative
    qt6.qttools
    qt6.qtdoc
    qt6.qtbase
    (quickshell.overrideAttrs (old: {
      postPatch =
        (old.postPatch or "")
        + ''
          substituteInPlace src/wayland/session_lock.cpp --replace-fail \
            'this->window = new QsQuickWindowBase();' \
            'this->window = new QsQuickWindowBase();
             auto format = this->window->requestedFormat();
             format.setOption(QSurfaceFormat::ResetNotification);
             this->window->setFormat(format);'
        '';
    }))
  ];
}
