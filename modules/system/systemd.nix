{...}: {
  systemd = {
    sleep.settings.Sleep = {
      AllowSuspend = "yes";
      AllowHibernation = "yes";
      AllowSuspendThenHibernate = "no";
      SuspendState = "mem";
    };
    oomd.enable = true;
  };
}
