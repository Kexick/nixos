{
  config,
  lib,
  modulesPath,
  ...
}: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot = {
    initrd.kernelModules = ["ntsync"];
    kernelModules = ["kvm-amd"];
    extraModulePackages = [];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/A8BD-3FF6";
    fsType = "vfat";
    options = ["fmask=0077" "dmask=0077" "nofail"]; # nofail: do not wait for /boot
  };

  networking.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
