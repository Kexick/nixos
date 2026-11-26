{...}: {
  home = {
    username = "kexick";
    homeDirectory = "/home/kexick";
    stateVersion = "25.05";
    backupFileExtension = "bkp";
    overwriteBackup = true;
  };
  news.display = "silent";

  imports = [
    ./modules/apps/default.nix
    ./modules/base/default.nix
    ./modules/dev/default.nix
    ./modules/desktop/default.nix
    ./modules/gaming/packages.nix
    ./modules/services/default.nix
  ];
}
