{
  config,
  lib,
  pkgs,
  ...
}: let
  nvidia_x11 = config.hardware.nvidia.package;
in {
  boot.extraModprobeConfig = ''
    options nvidia NVreg_PreserveVideoMemoryAllocations=1 NVreg_TemporaryFilePath=/var/tmp
  '';
  boot.kernelParams = ["pcie_port_pm=off"];
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-hyprland.json".text = builtins.toJSON {
    rules = [
      {
        pattern = {
          feature = "procname";
          matches = ".Hyprland-wrapped";
        };
        profile = "Hyprland VidMem";
      }
    ];
    profiles = [
      {
        name = "Hyprland VidMem";
        settings = [
          {
            key = "GLVidHeapReuseRatio";
            value = 0;
          }
        ];
      }
    ];
  };
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      open = false;
      nvidiaSettings = true;
      videoAcceleration = true;
      modesetting.enable = true;
      powerManagement.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    };
  };

  environment = {
    sessionVariables = {
      LIBVA_DRIVER_NAME = "nvidia";
      NVD_BACKEND = "direct";
      MOZ_DISABLE_RDD_SANDBOX = "1";
    };
    etc."systemd/system-sleep/nvidia" = {
      source = pkgs.writeShellScript "nvidia-system-sleep" ''
        export PATH="${lib.makeBinPath [pkgs.coreutils pkgs.kbd]}:$PATH"
        exec "${nvidia_x11.out}/lib/systemd/system-sleep/nvidia" "$@"
      '';
    };
  };

  systemd.services = {
    nvidia-suspend = {
      before = ["systemd-suspend-then-hibernate.service"];
      wantedBy = ["systemd-suspend-then-hibernate.service"];
    };

    nvidia-resume = {
      after = ["systemd-suspend-then-hibernate.service"];
      wantedBy = ["systemd-suspend-then-hibernate.service"];
    };
  };

  nixpkgs.config.nvidia.acceptLicense = true;
  services.xserver.videoDrivers = ["nvidia"];
}
