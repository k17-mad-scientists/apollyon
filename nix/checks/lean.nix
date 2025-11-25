{
  lib,
  apollyon-proof,
  lean4-nix,
  pkgs,
  inputs',
  aeneas,
  ...
}:
let
  lake = lean4-nix.lake { inherit pkgs; };

  # Extract the backends/lean subdirectory from Aeneas source
  # lean4-nix doesn't handle the `subDir` field from lake-manifest.json,
  # so we need to extract the subdirectory and build Aeneas from it
  aeneasLeanSrc = pkgs.runCommand "aeneas-lean-src" {} ''
    cp -r ${aeneas}/backends/lean $out
    chmod -R +w $out
  '';

  # Build the Aeneas Lean library from the extracted subdirectory
  aeneasLean = lake.mkPackage {
    src = aeneasLeanSrc;
    roots = ["Aeneas" "AeneasMeta"];
  };

  # Create a modified source with lake-manifest.json that excludes the Aeneas dependency
  # and includes the generated Apollyon.lean file from apollyon-proof
  # This works around lean4-nix not supporting the subDir field
  proofsWithModifiedManifest = pkgs.runCommand "proofs-modified" {} ''
    cp -r ${../../proofs} $out
    chmod -R +w $out

    # Copy the generated Apollyon.lean file from apollyon-proof
    if [ -f ${apollyon-proof}/Apollyon.lean ]; then
      cp ${apollyon-proof}/Apollyon.lean $out/
    fi

    # Read the manifest and filter out the Aeneas dependency
    ${pkgs.jq}/bin/jq '.packages |= map(select(.name != "aeneas"))' \
      $out/lake-manifest.json > $out/lake-manifest.json.tmp
    mv $out/lake-manifest.json.tmp $out/lake-manifest.json
  '';

  # Build the Lean verification project
  leanPkg = lake.mkPackage {
    src = proofsWithModifiedManifest;
    roots = ["Proofs" "Apollyon"];
    # Provide default Lean deps plus our manually-built Aeneas
    deps = with pkgs.lean; [Init Std Lean aeneasLean];
  };
in
# The check succeeds if the Lean package builds successfully
# This verifies that:
# 1. The generated Apollyon.lean file is valid Lean code
# 2. All imports resolve correctly
# 3. All theorems are provable
leanPkg.modRoot
