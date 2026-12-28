{pkgs, ...}: {
  # polkitd can't see the Home Manager profile, so KeePassXC's policy
  # for Quick Unlock is installed system-wide, separately from the app
  environment.systemPackages = [
    (pkgs.runCommand "keepassxc-polkit-policy" {} ''
      mkdir -p $out/share/polkit-1
      cp -r ${pkgs.keepassxc}/share/polkit-1/actions $out/share/polkit-1/
    '')
  ];
}
