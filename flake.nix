{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  inputs.home-manager.url = "github:nix-community/home-manager/release-26.11";
  inputs.home-manager.inputs.nixpkgs.follows = "nixpkgs";
  inputs.firefox-addons.url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
  inputs.firefox-addons.inputs.nixpkgs.follows = "nixpkgs";

  outputs = { nixpkgs, home-manager, firefox-addons, ... }: {
    nixosConfigurations.sakura = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.extraSpecialArgs = { inherit firefox-addons; };
          home-manager.users.iserila = import ./home.nix;
        }
      ];
    };
  };
}
