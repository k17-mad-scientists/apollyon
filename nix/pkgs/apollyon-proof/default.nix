{
  stdenvNoCC,
  aeneas,
  backend ? "lean",
  fd,
  ...
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "apollyon-proof";
  version = "0.1.0";

  src = ../../..;

  nativeBuildInputs = [
    aeneas
    fd
  ];
  doUnpack = false;

  buildPhase = ''
    charon cargo --preset=aeneas # Generate the serialised .llbc
    LLBC_FILE="$(
      fd \
        -e llbc \
        -t file
    )" # Find the llbc file

    # Aeneas may report errors for unsupported patterns but still generate
    # partial files. We allow this and verify the output file exists
    aeneas -backend ${backend} "$LLBC_FILE" || true

    # Verify that the translation was generated
    if [ ! -f "Apollyon.${backend}" ]; then
      echo "Error: Aeneas failed to generate Apollyon.${backend}"
      exit 1
    fi
  '';

  installPhase = ''
    mkdir -pv $out/
    cp *.llbc *.${backend} $out/
  '';

  meta = {
    description = "Proofs for the Apollyon fuzzer";
  };
})
