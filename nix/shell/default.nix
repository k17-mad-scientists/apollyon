{
  perSystem =
    {
      pkgs,
      config,
      craneLib,
      ...
    }:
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
        ];
      };
    };
}
