{
  lib,
  apollyon-proof,
  lean4-nix,
  pkgs,
  ...
}:
let
  # Build the Lean verification project using lean4-nix
  leanPkg = (lean4-nix.lake { inherit pkgs; }).mkPackage {
    src = ../../proofs;
    # Specify the root modules to build
    roots = ["Proofs"];
    # The package will automatically handle Lake dependencies via lake-manifest.json
  };
in
# The check succeeds if the Lean package builds successfully
# This verifies that:
# 1. The generated Apollyon.lean file is valid Lean code
# 2. All imports resolve correctly
# 3. All theorems are provable
leanPkg.modRoot
