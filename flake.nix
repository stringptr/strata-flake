{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  nixConfig = {
    extra-substituters = [
      "https://stringptr.cachix.org"
    ];

    extra-trusted-public-keys = [
      "stringptr.cachix.org-1:QqkadKBexul9n15fldZGqAoxos14/5PfHVoL6O91EKk="
    ];
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAll = f: nixpkgs.lib.genAttrs systems (s: f nixpkgs.legacyPackages.${s});
    in
    {
      packages = forAll (pkgs: {
        default = pkgs.callPackage ./default.nix { };
        strata = pkgs.callPackage ./default.nix { };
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
