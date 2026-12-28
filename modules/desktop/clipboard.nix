{
  lib,
  pkgs,
  ...
}: let
  watcher = type: {
    description = "Clipboard history (${type})";
    partOf = ["graphical-session.target"];
    after = ["graphical-session.target"];
    wantedBy = ["graphical-session.target"];
    unitConfig.ConditionEnvironment = "WAYLAND_DISPLAY";
    startLimitIntervalSec = 0;
    serviceConfig = {
      ExecStart = "${lib.getExe' pkgs.wl-clipboard "wl-paste"} --type ${type} --watch ${lib.getExe pkgs.cliphist} store";
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
in {
  systemd.user.services = {
    cliphist-text = watcher "text";
    cliphist-image = watcher "image";
  };

  environment.systemPackages = with pkgs; [
    wl-clipboard
    cliphist
  ];
}
