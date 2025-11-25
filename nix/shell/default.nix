{
  perSystem =
    {
      pkgs,
      config,
      craneLib,
      inputs',
      ...
    }:
    let
      valeConfigured = pkgs.callPackage ./vale { };
    in
    {
      devShells.default = craneLib.devShell {
        inherit (config) checks;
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
