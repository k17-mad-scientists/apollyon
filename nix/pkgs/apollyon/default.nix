{
  pkg-config,
  craneLib,
  cargoArtifacts,
  ...
}: let
  src = craneLib.cleanCargoSource (craneLib.path ../../../.);

  commonArgs = {
    inherit src;

    strictDeps = true;

    nativeBuildInputs = [
      pkg-config
    ];
  };
in
  craneLib.buildPackage (commonArgs
    // {
      inherit cargoArtifacts;
      pname = "apollyon";
      doCheck = false;
      CARGO_PROFILE = "release";
    })
