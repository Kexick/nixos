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
  # Make the driver return freed video memory at once instead of keeping it
  # for reuse.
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
    };
    # Save video memory after systemd has frozen user.slice. The stock
    # nvidia-suspend.service does it before the freeze, while programs still
    # use the GPU, and they often crashed after resume (Xid 31).
    # This makes the crashes rarer but does not fully prevent them.
    etc."systemd/system-sleep/nvidia" = {
      source = pkgs.writeShellScript "nvidia-system-sleep" ''
        export PATH="${lib.makeBinPath [pkgs.coreutils pkgs.kbd]}:$PATH"
        case "$1:$2" in
          pre:suspend | pre:hibernate)
            # Let the GPU finish the work queued before the freeze.
            sleep 0.3
            exec "${nvidia_x11.out}/bin/nvidia-sleep.sh" "$2"
            ;;
        esac
        exec "${nvidia_x11.out}/lib/systemd/system-sleep/nvidia" "$@"
      '';
    };
  };

  systemd.services = {
    nvidia-suspend.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/true";
    nvidia-hibernate.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/true";
  };

  nixpkgs.config.nvidia.acceptLicense = true;
  services.xserver.videoDrivers = ["nvidia"];
}
