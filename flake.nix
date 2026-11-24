# SPDX-License-Identifier: MIT OR Apache-2.0
{
  description = "nixsocial — social publishing clients and services, declared per host";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      # Narrow on purpose: the scaffold has no package/build yet, and claiming a second
      # platform before something can be built would make `all-systems` prove nothing.
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      nixosModules.default = ./modules/nixsocial.nix;
      systemManagerModules.default = ./modules/nixsocial.nix;
      homeManagerModules.default = ./modules/nixsocial.nix;

      checks = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          lib = nixpkgs.lib;
          evaluated = lib.evalModules {
            modules = [
              self.nixosModules.default
              { nixsocial.enable = true; }
            ];
          };
        in
        {
          module-eval =
            assert evaluated.config.nixsocial.enable;
            pkgs.runCommand "nixsocial-module-eval" { } ''
              touch $out
            '';
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);
    };
}
