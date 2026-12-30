{lib, ...}: {
  nix.settings = {
    substituters = lib.mkAfter [
      "https://mirror.yandex.ru/nixos"
    ];
  };
}
