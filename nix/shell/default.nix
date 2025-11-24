{
  perSystem =
    {
      pkgs,
      config,
      craneLib,
      ...
    }:
    let
      valeConfigured = pkgs.callPackage ./vale { };
    in
    {
      devShells.default = craneLib.devShell {
        inherit (config) checks;
        packages = with pkgs; [
          nixd
          statix
          deadnix
          nixfmt
          alejandra

          cargo-audit
          cargo-expand
          cargo-nextest
          bacon
          rust-analyzer

          valeConfigured
        ];
      };
    };
}
