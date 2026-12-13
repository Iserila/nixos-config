{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.sakura = nixpkgs.lib.nixosSystem {
      modules = [ ./configuration.nix ];
    };
  };
}
