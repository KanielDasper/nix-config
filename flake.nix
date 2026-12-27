{
  description = "Nix configuration";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };
  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
    in
    {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./nixos/configuration.nix ];
        };
      };
    };
}
