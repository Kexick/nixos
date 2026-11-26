{
  pkgs,
  lib,
  inputs,
  ...
}: {
  services.greetd = {
    enable = true;
  };

  services.displayManager.regreet = {
    enable = true;

    font = {
      name = "DejaVu Sans";
      size = 14;
    };
  };

  environment.systemPackages = with pkgs; [
    orchis-theme
    gnome-themes-extra
  ];

  environment.etc = {
    "greetd/regreet.toml".text = lib.mkForce ''
      [background]
      fit = "Cover"
      path = "/etc/greetd/wall.png"
    '';

    "greetd/etc".text = ''
      XDG_SESSION_TYPE=wayland
      XDG_CURRENT_DESKTOP=wayland
    '';

    "greetd/wall.png".source = inputs.self + "/assets/wallpapers/frutiger_eco.jpg";
  };
}
