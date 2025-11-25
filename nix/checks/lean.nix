{
  stdenvNoCC,
  lib,
  lean,
  apollyon-proof,
  inputs',
  ...
}:
stdenvNoCC.mkDerivation {
  pname = "apollyon-lean-check";
  version = "0.1.0";

  src = ../../proofs;

  nativeBuildInputs = [
    lean
  ];

  buildInputs = [
    apollyon-proof
  ];

  # Disable fixup phase as we don't need binary stripping/patching
  dontFixup = true;

  configurePhase = ''
    runHook preConfigure

    # Set up the Lean project directory
    export HOME=$TMPDIR
    mkdir -p .lake/aeneas/backends

    # Link Aeneas lean backend from flake input
    cp -r ${inputs'.aeneas.packages.aeneas}/share/aeneas/backends/lean .lake/aeneas/backends/

    # Copy the generated Apollyon.lean from apollyon-proof
    cp ${apollyon-proof}/Apollyon.lean ./

    # Initialize lake packages
    lake update

    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild

    # Build the Lean project
    # This will:
    # 1. Type-check all Lean files
    # 2. Verify imports resolve correctly
    # 3. Prove all theorems (or fail if any theorem cannot be proven)
    lake build

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    # Create output directory with verification results
    mkdir -p $out
    echo "Lean verification successful" > $out/result.txt

    # Copy build artifacts for inspection if needed
    cp -r build $out/build || true

    runHook postInstall
  '';

  meta = with lib; {
    description = "Formal verification of Apollyon fuzzer using Lean theorem prover";
    longDescription = ''
      This check verifies that the Aeneas-generated Lean translation of the
      Apollyon fuzzer compiles and that all theorems about its correctness
      properties can be proven.

      The check ensures:
      - Generated Lean code is syntactically valid
      - All types check correctly
      - All theorems are provable
      - Dependencies (Aeneas) resolve properly
    '';
    license = licenses.unfree; # TODO: Update when project license is decided
  };
}
