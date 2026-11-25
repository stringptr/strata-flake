{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.strata = {
    url = "github:lgse/strata";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  nixConfig = {
    extra-substituters = [
      "https://stringptr.cachix.org"
    ];

    extra-trusted-public-keys = [
      "stringptr.cachix.org-1:QqkadKBexul9n15fldZGqAoxos14/5PfHVoL6O91EKk="
    ];
  };

  outputs =
    {
      self,
      nixpkgs,
      strata,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      packages = nixpkgs.lib.genAttrs systems (system: {
        default = strata.packages.${system}.default;
        strata = strata.packages.${system}.strata;
      });

      nixosModules = {
        default = import ./modules/nixos.nix { flake = self; };
        strata = self.nixosModules.default;
      };

      homeManagerModules = {
        default = import ./modules/home-manager.nix { flake = self; };
        strata = self.homeManagerModules.default;
      };
    };
}
