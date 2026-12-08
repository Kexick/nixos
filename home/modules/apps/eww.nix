{pkgs, ...}: {
  programs.eww = {
    enable = true;
  };

  home.packages = with pkgs; [
    translate-shell
    ffmpegthumbnailer
    ffmpeg
    mpd
    mpc
    mpdris2
    kdePackages.kdeconnect-kde
    kdePackages.krfb
    ddcutil
    ddcutil-service
    pipewire
    dbus
  ];
}
