{
  lib,
  apollyon,
  craneLib,
  commonArgs,
  cargoArtifacts,
  src,
  advisory-db,
  ...
}:
let
  inherit (lib) fold;
  defaultCheckArgs = {
    inherit
      craneLib
      commonArgs
      cargoArtifacts
      src
      advisory-db
      ;
  };

  mkCheck = name: {
    "apollyon-${name}" = import (./. + "/${name}.nix") defaultCheckArgs;
  };

  checkNames = [
    "clippy"
    "doc"
    "fmt"
    "audit"
    # "deny" # TODO: enable this once licensing is decided
    "nextest"
  ];
in
fold (curr: acc: acc // mkCheck curr) { inherit apollyon; } checkNames
