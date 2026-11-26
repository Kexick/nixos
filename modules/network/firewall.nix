{...}: {
  networking = {
    firewall = {
      enable = true;
      allowPing = false;
    };
    nftables.enable = true;
  };
  networking.firewall.interfaces.wlp36s0 = {
    allowedUDPPorts = [53 67];
    allowedTCPPorts = [53];
  };
}
