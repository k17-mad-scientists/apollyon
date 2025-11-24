# Verification with Aeneas

Verification is done with the help of [Aeneas](https://github.com/AeneasVerif/aeneas). It translates Rust into languages such as Lean, which enables theorems to directly use them in their definition or proof.

## Using Aeneas

### Building with Nix

The `apollyon-proof` derivation, defined in `../nix/pkgs/apollyon-proof`, builds the Lean translation of the codebase, which can be imported in other Lean modules.

### Manual building

The development shell, defined in `../nix/shell`, provides the Aeneas toolchain for manual use. For instructions on how to set up and use the development shell, see [NIX.md](./NIX.md).

Then, run

```bash
charon cargo --preset=aeneas
```

to generate the LLBC file, and then

```bash
aeneas -backend lean <LLBC file>
```

to compile it into Lean. Alternatively, the `backend` option accepts the following:

- `fstar`,
- `coq`, and
- `hol4`.
