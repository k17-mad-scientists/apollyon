# Nix setup for development

This document describes how to set up the [Nix package manager](https://nixos.org/), along with [direnv](https://direnv.net/), to set up the development tooling.

## Install the Nix package manager

Follow the installation directions in the [official Nix website](https://nixos.org/download/) to install the Nix package manager.

As an alternative, some system package managers distribute Nix as well.

## Install the direnv shell extension

[direnv](https://direnv.net/) is a shell extension that loads and unloads environment variables depending on the current directory. Using it in conjunction with Nix allows the shell to load per-project tooling.

Most system package manager provides direnv. For example, macOS users should enter the following command:

```bash
brew install direnv
```

### Hooking direnv into the shell

After installing direnv, one can follow the [upstream documentation](https://direnv.net/docs/hook.html) on hooking it into the shell.

Afterwards, entering the project directory for the first time will prompt the user to whitelist it by entering

```bash
direnv allow
```

This will allow direnv to hook into Nix and load the tooling defined in `nix/shell/default.nix` into the shell.

### Hooking direnv into VSCode

This [VSCode plugin](https://github.com/direnv/direnv-vscode) can be used to integrate direnv with VSCode in order to make available 
