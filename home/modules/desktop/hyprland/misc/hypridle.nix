{
  services.hypridle = {
    enable = true;
    systemdTarget = "hyprland-session.target";
    settings = {
      general = {
        inhibit_sleep = 3;
        lock_cmd = "qs ipc call session lock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "sleep 1; hyprctl dispatch 'hl.dsp.dpms({ action = \"on\"}) '";
      };
      listener = [
        {
          timeout = 300;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 600;
          on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"off\"}) '";
          on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\"}) '";
        }
        {
          timeout = 1200;
          on-timeout = "systemctl suspend --check-inhibitors=yes";
        }
      ];
    };
  };
}
