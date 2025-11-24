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
    aeneas -backend ${backend} "$LLBC_FILE"
  '';

  installPhase = ''
    mkdir -pv $out/
    cp *.llbc *.${backend} $out/
  '';

  meta = {
    description = "Proofs for the Apollyon fuzzer";
  };
})
