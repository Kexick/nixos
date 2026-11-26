{pkgs, ...}: {
  home.packages = with pkgs; [
    tree
    fzf
    fd
    ripgrep
    calc
    atool
    python313Packages.nvidia-ml-py
    fastfetch
    cava
    chafa
    yt-dlp
    ffmpeg
    ffmpegthumbnailer
    ydotool
    imagemagick
    win2xcur
  ];
}
