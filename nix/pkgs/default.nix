{
  inputs',
  craneLib,
  pkgs,
  commonArgs,
  cargoArtifacts,
  ...
}:
let
  inherit (pkgs) callPackage;
in
rec {
  apollyon = callPackage ./apollyon {
    inherit
      craneLib
      pkgs
      commonArgs
      cargoArtifacts
      ;
  };
  apollyon-proof = callPackage ./apollyon-proof {
    inherit (inputs'.aeneas.packages) aeneas;
  };
  default = apollyon;
}
