{...}: {
  # services.journald.extraConfig = ''
  #   SystemMaxUse=500M
  #   SystemFileSize=50M
  #   MaxRetentionSec=1week
  # '';
  services.journald.settings.Journal = {
    SystemMaxUse = "500M";
    SystemMaxFileSize = "50M";
    MaxRetentionSec = "1month";
  };
  systemd.coredump.settings.Coredump = {
    Storage = "external";
    ProcessSizeMax = "500M";
  };
  security.pam.loginLimits = [
    {
      domain = "*";
      type = "soft";
      item = "nofile";
      value = "524288";
    }
    {
      domain = "*";
      type = "hard";
      item = "nofile";
      value = "524288";
    }
  ];
}
