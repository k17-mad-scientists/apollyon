{
  inputs,
  craneLib,
  pkgs,
  lib,
  self,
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
  default = apollyon;
}
