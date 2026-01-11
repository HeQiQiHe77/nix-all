{
  description = "Declarative global package management with Nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      # Manager libraries
      bunLib = import ./managers/bun;
      recordLib = import ./managers/record;
    in
    {
      # Modules for different platforms
      darwinModules.default = ./modules/darwin.nix;
      homeManagerModules.default = ./modules/home-manager.nix;
      nixosModules.default = ./modules/nixos.nix;

      # Export libraries for direct use
      lib = {
        bun = bunLib;
        record = recordLib;
      };
    } // flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        
        # CLI tool
        nix-all = pkgs.writeShellScriptBin "nix-all" (builtins.readFile ./cli/nix-all);
      in
      {
        packages = {
          default = nix-all;
          nix-all = nix-all;
        };

        apps.default = {
          type = "app";
          program = "${nix-all}/bin/nix-all";
        };
      }
    );
}
