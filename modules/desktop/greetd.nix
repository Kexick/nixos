{
  lib,
  inputs,
  ...
}: {
  imports = [inputs.gateu.nixosModules.default];

  programs.gateu = {
    enable = true;
    background = inputs.self + "/assets/wallpapers/frutiger_eco.jpg";
  };
  systemd.services.greetd.serviceConfig = {
    Restart = lib.mkForce "always";
    RestartSec = 1;
  };
}
