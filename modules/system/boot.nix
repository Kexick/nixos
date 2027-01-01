{
  pkgs,
  lib,
  inputs,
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
    timeout = 1;
    grub = {
      splashImage = null;
      backgroundColor = "#000000";
      enable = true;
      device = "nodev";
      gfxmodeEfi = "2560x1440";
      efiSupport = true;
      useOSProber = true;
      theme = evangelion + "/themes/ramiel/1440p";
      configurationLimit = 10;
    };
  };

  boot = {
    consoleLogLevel = 0;
    kernelModules = lib.genAttrs ["nvidia" "nvidia_modeset" "nvidia_drm"] (_: lib.mkForce false); # loaded by nvidia-load, so the boot does not wait for them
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
      "libahci.ignore_sss=1" # probe SATA ports in parallel
      "plymouth.use-simpledrm"
      "video=DP-1:2560x1440@200"
    ];

    initrd = {
      supportedFilesystems = ["btrfs"];
      includeDefaultModules = false; # small initrd: add a driver here if the root disk changes
      availableKernelModules = ["nvme" "xhci_pci" "usbhid" "hid_generic"];
    };

    tmp = {
      useTmpfs = true;
    };

    plymouth = {
      enable = true;
      theme = "runner";
      showDelay = 0;
      themePackages = [
        (pkgs.runCommand "plymouth-theme-runner" {} ''
          dir=$out/share/plymouth/themes/runner
          mkdir -p $dir
          install -m644 ${inputs.self + "/assets/plymouth/runner"}/* $dir
          substituteInPlace $dir/runner.plymouth --replace-fail @out@ $out
        '')
      ];
    };
  };

  # loads nvidia in parallel with the boot, GateU waits for it
  systemd.services.nvidia-load = {
    wantedBy = ["sysinit.target"];
    unitConfig.DefaultDependencies = false;
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.kmod}/bin/modprobe -a nvidia nvidia_modeset nvidia_drm";
    };
  };
}
