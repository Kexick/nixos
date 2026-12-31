{config, ...}: {
  xdg = {
    enable = true;
    terminal-exec = {
      enable = true;
      settings.default = ["foot.desktop"];
    };
    mimeApps = {
      enable = true;
      defaultApplications = let
        browser = "firefox.desktop";
        video = "mpv.desktop";
        audio = "mpv.desktop";
        text = "dev.zed.Zed.desktop";
        fm = "yazi.desktop";
        archive = "yazi.desktop";
      in {
        "text/html" = browser;
        "x-scheme-handler/http" = browser;
        "x-scheme-handler/https" = browser;
        "x-scheme-handler/about" = browser;
        "x-scheme-handler/unknown" = browser;

        "application/pdf" = browser;

        "image/png" = browser;
        "image/jpeg" = browser;
        "image/gif" = browser;
        "image/webp" = browser;
        "image/svg+xml" = browser;

        "video/mp4" = video;
        "video/x-matroska" = video;
        "video/webm" = video;

        "audio/mpeg" = audio;
        "audio/flac" = audio;
        "audio/ogg" = audio;

        "text/plain" = text;
        "text/xml" = text;
        "application/xml" = text;
        "application/json" = text;

        "inode/directory" = fm;

        "application/zip" = archive;
        "application/x-tar" = archive;
        "application/x-7z-compressed" = archive;
      };
    };
    userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = true;

      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Documents/Pictures";
      videos = "${config.home.homeDirectory}/Documents/Videos";
      templates = "${config.home.homeDirectory}/Documents/Templates";
      publicShare = "${config.home.homeDirectory}/Documents/Public";
    };
  };
}
