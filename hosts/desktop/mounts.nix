{...}: let
  subvol = name: extraOptions: {
    device = "/dev/disk/by-uuid/f3bc4a81-97e1-4615-90a5-441ca5b15bba";
    fsType = "btrfs";
    options = ["subvol=${name}" "noatime"] ++ extraOptions;
  };
in {
  fileSystems = {
    "/mnt/hdd0" = {
      device = "/dev/disk/by-uuid/ee10421e-66bd-44d3-852b-7d38a6a5911a";
      fsType = "ext4";
      options = ["noatime" "nofail" "noauto" "x-systemd.automount" "x-systemd.device-timeout=1s" "x-systemd.idle-timeout=10min"];
    };

    "/mnt/ssd0" = {
      device = "/dev/disk/by-uuid/fd0de497-1744-4724-8e6e-a7ee7fe63320";
      fsType = "ext4";
      options = ["commit=60" "noatime" "nofail" "noauto" "x-systemd.automount" "x-systemd.device-timeout=1s" "x-systemd.idle-timeout=10min"];
    };

    "/" = subvol "@" ["compress=zstd:6" "discard=async"];

    "/home" = subvol "@home" [];
    "/nix" = subvol "@nix" [];
    "/var/log" = subvol "@log" [];
    "/games" = subvol "@games" [];
    "/games/prefix" = subvol "@games/prefix" [];
  };

  swapDevices = [
    {
      device = "/dev/disk/by-label/swap";
    }
  ];

  boot.resumeDevice = "/dev/disk/by-label/swap";

  # "/mnt/hdd1" = {
  # 	device = "/dev/disk/by-uuid/B038304438300C3A";
  # 	fsType = "ntfs3";
  # 	options = [ "uid=1000" "gid=100" "umask=022" "noatime" ];
  # 	};

  services.btrfs.autoScrub = {
    enable = true;
    interval = "monthly";
    fileSystems = ["/"];
  };
}
