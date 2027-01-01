{
  description = "Main flake";

  inputs = {
    nixpkgs.url = "github:NixOs/nixpkgs/nixpkgs-unstable";
    # nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland/tags/v0.57.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noshare-cover = {
      url = "github:MoonTiwzy/noshare-cover";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.hyprland.follows = "hyprland";
    };

    yazi-plugins = {
      url = "github:Kexick/yazi-plugins";
      flake = false;
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    gateu = {
      url = "github:Kexick/gateu/atoll";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.atoll.follows = "atoll";
    };

    atoll = {
      url = "git+file:///home/kexick/Projects/atoll?ref=main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    home-manager,
    nixpkgs,
    sops-nix,
    ...
  }: let
    system = "x86_64-linux";
    lib = nixpkgs.lib;
    moduleLib = import ./lib/autoimport.nix {inherit lib;};
    mkHost = name:
      lib.nixosSystem {
        inherit system;

        modules = [
          ./hosts/${name}
          sops-nix.nixosModules.sops
          {networking.hostName = name;}
        ];
        specialArgs = {
          inherit
            moduleLib
            inputs
            ;
        };
      };
  in {
    nixosConfigurations = lib.genAttrs ["desktop"] mkHost;

    checks.${system}.home = inputs.self.homeConfigurations.kexick.activationPackage;
    homeConfigurations.kexick = home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      extraSpecialArgs = {inherit inputs;};
      modules = [
        ./home/home.nix
      ];
    };
  };
}
