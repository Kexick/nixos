{
  pkgs,
  inputs,
  config,
  lib,
  ...
}: let
  evangelion = pkgs.fetchFromGitHub {
    owner = "Aleph1-9012";
    repo = "Evangelion";
    hash = "sha256-+HmGT+4WBjx7qUpzGrHzKsYp2QppE1QAULZQ1Ose1p8=";
    rev = "d6af3266f8e2b9759a180101939d8a2130baef7e";
  };
in {
  boot.loader = {
    systemd-boot.enable = false;
    efi.canTouchEfiVariables = true;
    efi.efiSysMountPoint = "/boot";
    timeout = 3;
    grub = {
      splashImage = null;
      backgroundColor = "#000000";
      enable = true;
      device = "nodev";
      gfxmodeEfi = "2560x1440";
      efiSupport = true;
      useOSProber = true;
      theme = evangelion + "/themes/ramiel/1440p";
    };
  };

  boot = {
    kernelParams = [
      "quiet"
      "splash"
      "udev.log_priority=3"
      "boot.shell_on_fail"
      "rd.systemd.show_status=false"
      "systemd.show_status=false"
      "vt.global_cursor_default=0"
      "nvidia_drm.modeset=1"
      "nvidia_drm.fbdev=1"
    ];

    initrd = {
      supportedFilesystems = ["btrfs"];
      kernelModules = [
        "tun"
        "xhci_pci"
        "ehci_pci"
        "uhci_hcd"
        "usb_storage"
        "nvidia"
        "nvidia_modeset"
        "nvidia_uvm"
        "nvidia_drm"
      ];
    };

    tmp = {
      useTmpfs = true;
    };

    plymouth = {
      enable = true;
      theme = "spinner";
      showDelay = 3;
      themePackages = with pkgs; [nixos-bgrt-plymouth];
    };
  };
}
