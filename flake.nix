{
  description = "apollyon - a fuzzer";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    crane.url = "github:ipetkov/crane";
    aeneas.url = "github:AeneasVerif/aeneas";
    lean4-nix.url = "github:lenianiva/lean4-nix";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    advisory-db = {
      url = "github:rustsec/advisory-db";
      flake = false;
    };
    babel = {
      url = "github:dysthesis/babel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix.url = "github:numtide/treefmt-nix";
  };

  outputs =
    inputs@{
      flake-parts,
      crane,
      nixpkgs,
      babel,
      advisory-db,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      imports = [
        ./nix/shell
        ./nix/formatters

        inputs.treefmt-nix.flakeModule
      ];
      perSystem =
        {
          self,
          inputs',
          pkgs,
          system,
          ...
        }:
        let
          inherit (babel) mkLib;
          lib = mkLib nixpkgs;
          craneLib = crane.mkLib pkgs;
          # Common arguments can be set here to avoid repeating them later
          # NOTE: changes here will rebuild all dependency crates
          src = craneLib.cleanCargoSource ./.;
          commonArgs = {
            inherit src;
            strictDeps = true;

            buildInputs = pkgs.lib.optionals pkgs.stdenv.isDarwin [
              pkgs.libiconv
            ];
          };

          cargoArtifacts = craneLib.buildDepsOnly commonArgs;
        in
        rec {
          _module.args = {
            inherit craneLib;
            pkgs = import inputs.nixpkgs {
              inherit system;
              overlays = [
                inputs.rust-overlay.overlays.default
                (inputs.lean4-nix.readToolchainFile ./proofs/lean-toolchain)
              ];
            };
          };
          checks = import ./nix/checks {
            inherit (packages) apollyon apollyon-proof;
            inherit (pkgs) lib;
            inherit
              craneLib
              cargoArtifacts
              commonArgs
              src
              advisory-db
              pkgs
              inputs'
              ;
            lean4-nix = inputs.lean4-nix;
            aeneas = inputs.aeneas;
          };

          packages = import ./nix/pkgs {
            inherit
              craneLib
              pkgs
              self
              inputs'
              lib
              crane
              commonArgs
              cargoArtifacts
              ;
          };
        };
    };
}
