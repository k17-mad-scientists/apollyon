{
  perSystem = {
    pkgs,
    config,
    craneLib,
    inputs',
    lib,
    ...
  }: let
    valeConfigured = pkgs.callPackage ./vale {};
    # Exclude the lean check from dev shell checks due to lean4-nix dependency resolution issues
    # The lean check can still be run via `nix build .#checks.x86_64-linux.apollyon-lean`
    devShellChecks = lib.filterAttrs (name: _: name != "apollyon-lean") config.checks;
  in {
    devShells.default = craneLib.devShell {
      checks = devShellChecks;
      packages = with pkgs; [
        # Nix
        nixd
        statix
        deadnix
        nixfmt
        alejandra

        # Rust
        cargo-audit
        cargo-expand
        cargo-nextest
        bacon
        rust-analyzer
        cargo-wizard

        # Prose
        valeConfigured

        # Theorem proving
        inputs'.aeneas.packages.aeneas
        lean
      ];
    };
  };
}
