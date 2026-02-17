# mkopen

`mkopen` is a simple shell function that creates a directory and immediately changes into it.

## Why a function?

External commands cannot change the current shell's working directory. Therefore, `mkopen` must be implemented as a shell function (not a script) to work correctly.

## Installation

```sh
curl -fsSL https://raw.githubusercontent.com/amanverasia/mkopen/main/install.sh | sh
```

The installer automatically detects your shell (bash or zsh) and adds mkopen to the appropriate config file.

## Uninstallation

```sh
curl -fsSL https://raw.githubusercontent.com/amanverasia/mkopen/main/uninstall.sh | sh
```

## Usage

```sh
mkopen new-project
```

This is equivalent to:
```sh
mkdir -p new-project && cd new-project
```

## Examples

```sh
mkopen ~/projects/my-app
mkopen docs/api
mkopen test/subdir
```
