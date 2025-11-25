{
  lib,
  apollyon,
  craneLib,
  commonArgs,
  cargoArtifacts,
  src,
  advisory-db,
  apollyon-proof ? null,
  inputs' ? null,
  pkgs ? null,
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

  # Lean check needs different parameters than Cargo-based checks
  leanCheckArgs = {
    inherit
      lib
      apollyon-proof
      inputs'
      ;
    inherit (pkgs)
      stdenvNoCC
      lean
      ;
  };

  mkCheck = name:
    if name == "lean" then
      { "apollyon-${name}" = import (./. + "/${name}.nix") leanCheckArgs; }
    else
      { "apollyon-${name}" = import (./. + "/${name}.nix") defaultCheckArgs; };

  checkNames = [
    "clippy"
    "doc"
    "fmt"
    "audit"
    # "deny" # TODO: enable this once licensing is decided
    "nextest"
    "lean"
  ];
in
fold (curr: acc: acc // mkCheck curr) { inherit apollyon; } checkNames
