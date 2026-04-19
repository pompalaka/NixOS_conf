{
  description = "Fill's NixOS Flake";

  inputs = {
    # Берем самую свежую ветку
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    
    # Home Manager для твоих конфигов
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        
        # Подключаем Home Manager как модуль системы
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.fill = import ./home.nix;
          # Передаем inputs в home.nix, если понадобятся (например, для zen-browser)
          home-manager.extraSpecialArgs = { inherit inputs; };
        }
      ];
    };
  };
}
