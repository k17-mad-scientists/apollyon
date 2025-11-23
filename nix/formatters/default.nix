{
  perSystem = _: {
    treefmt = {
      projectRootFile = "flake.nix"; # Anchor for treefmt to determine root
      programs = {
        # Markdown
        mdformat.enable = true;
        prettier.enable = true;

        # Nix
        nixfmt.enable = true;

        # Rust
        rustfmt.enable = true;
      };
    };
  };
}
