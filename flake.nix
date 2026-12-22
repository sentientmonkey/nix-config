{
  description = "My nix configuration flake";

  inputs = {
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/*";
    home-manager = {
      url = "https://flakehub.com/f/nix-community/home-manager/*";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "https://flakehub.com/f/nix-darwin/nix-darwin/*";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      determinate,
      home-manager,
      nix-darwin,
      ...
    }:
    {
      homeConfigurations = {
        "scott-linux" = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };

          modules = [
            ./home
            ./home/linux
          ];
        };
        "scott-darwin" = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            system = "aarch64-darwin";
            config.allowUnfree = true;
          };

          modules = [
            ./home
            ./home/darwin
          ];
        };
      };

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./nixos
          determinate.nixosModules.default
          home-manager.nixosModules.home-manager
          { home-manager.users.scott = import ./home/linux; }
          { home-manager.users.scott = import ./home; }
          { home-manager.users.scott.nixpkgs.config.allowUnfree = true; }
        ];
      };

      darwinConfigurations = {
        "Scotts-MacBook-Air" = nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";

          modules = [
            ./macos
            home-manager.darwinModules.home-manager
            { home-manager.users.scott = import ./home/darwin; }
            { home-manager.users.scott = import ./home; }
            { home-manager.users.scott.nixpkgs.config.allowUnfree = true; }
          ];

          specialArgs = { inherit inputs; };
        };
      };
    };
}
