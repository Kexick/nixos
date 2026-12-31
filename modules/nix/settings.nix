{
  systemd.services.nix-daemon.environment = {
    https_proxy = "http://127.0.0.1:1083";
    no_proxy = "cache.nixos.org,mirror.yandex.ru";
  };
  nix = {
    channel.enable = false;
    settings = {
      cores = 0;
      max-jobs = 4;
      http-connections = 50;
      max-substitution-jobs = 20;
      connect-timeout = 5;
      stalled-download-timeout = 20;
      download-attempts = 3;
      fallback = true;

      trusted-users = ["root"];

      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
  nixpkgs.config.allowUnfree = true;
}
