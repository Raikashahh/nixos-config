{
  description = "Raikashah flakes config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs = inputs@{ nixpkgs, home-manager, ... }: {
      nixosConfigurations.Raikashah = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
	   {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.raikashah = ./home.nix;
            home-manager.backupFileExtension = "backup";
          }
        ];
      };
    };
  }


