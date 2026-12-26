{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  inputs.nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.home-manager.url = "github:nix-community/home-manager/release-26.11";
  inputs.home-manager.inputs.nixpkgs.follows = "nixpkgs";
  inputs.firefox-addons.url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
  inputs.firefox-addons.inputs.nixpkgs.follows = "nixpkgs";
  inputs.lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
  inputs.lanzaboote.inputs.nixpkgs.follows = "nixpkgs";
  inputs.stylix.url = "github:nix-community/stylix/release-26.11";
  inputs.stylix.inputs.nixpkgs.follows = "nixpkgs";
  inputs.dbdelve.url = "github:ShayanAbbas1/dbdelve";
  inputs.dbdelve.inputs.nixpkgs.follows = "nixpkgs";
  inputs.sonora.url = "github:sonorahq/sonora/stable";
  inputs.sonora.inputs.nixpkgs.follows = "nixpkgs";

  outputs =
    { nixpkgs, ... }@inputs:
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;

      nixosConfigurations.sakura = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./hosts/sakura ];
      };
    };
}
