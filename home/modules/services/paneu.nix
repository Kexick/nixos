{config, ...}: {
  systemd.user.services.quickshell = {
    Unit = {
      Description = "Quickshell";
      PartOf = ["hyprland-session.target"];
      After = ["hyprland-session.target"];
      Conflicts = ["atoll.service"];
    };
    Service = {
      ExecStart = "${config.home.profileDirectory}/bin/qs";
      Environment = ["__EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json"];
      Restart = "on-failure";
      RestartSec = 1;
      RestartPreventExitStatus = 255;
    };
  };
}
