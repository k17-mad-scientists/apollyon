# Nix tooling

This directory contains parts of the Nix flake. The entrypoint of the flake is
`flake.nix`, which imports the relevant subdirectories defined here.

- `formatters/` defines the configuration for [treefmt-nix](https://github.com/numtide/treefmt-nix), which, in turn, defines the programs enabled and configured to format the entire project.
- `pkgs/` defines the packages built by Nix, including the fuzzer itself.
- `checks/` defines checks `nix flake check` runs, enforcing code quality.
- `shell/` defines the development shell used for this project, including the tooling installed and loaded.
