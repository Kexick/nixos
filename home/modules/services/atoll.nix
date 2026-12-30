{
  config,
  inputs,
  ...
}: {
  imports = [inputs.atoll.homeModules.default];

  programs.atoll.enable = true;

  systemd.user.services.atoll = {
    Unit = {
      Description = "Ocean Shell";
      PartOf = ["hyprland-session.target"];
      After = ["hyprland-session.target"];
      Conflicts = ["quickshell.service"];
    };
    Service = {
      ExecStart = "${config.programs.atoll.package}/bin/atoll run";
      # Programs started from the launcher outlive a restart of the panel.
      KillMode = "process";
      Restart = "on-failure";
      RestartSec = 1;
      # Another atoll holds the screen already.
      RestartPreventExitStatus = 4;
    };
  };
}
