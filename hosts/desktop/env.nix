{...}: {
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;xcb";
    _JAVA_AWT_WM_NONREPARENTING = "1";
    NIXOS_OZONE_WL = "1";
    WLR_NO_HARDWARE_CURSORS = "1";
    VK_LAYER_WSI_WAYLAND_NO_DMABUF = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
  };
}
