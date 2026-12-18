{pkgs, ...}: {
  programs.eww = {
    enable = true;
  };

  home.packages = with pkgs; [
    translate-shell
    mpdris2
    ddcutil
    ddcutil-service
    pipewire
    dbus
  ];
}
