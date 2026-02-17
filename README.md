# mkopen

`mkopen` is a simple shell function that creates a directory and immediately changes into it.

## Why a function?

External commands cannot change the current shell's working directory. Therefore, `mkopen` must be implemented as a shell function (not a script) to work correctly.

## Installation

### One-line install

```sh
curl -fsSL https://raw.githubusercontent.com/amanverasia/mkopen/main/install.sh | sh
```

### Manual install

1. Create the config directory:
   ```sh
   mkdir -p ~/.config/mkopen
   ```

2. Download `mkopen.sh` to the config directory:
   ```sh
   curl -o ~/.config/mkopen/mkopen.sh https://raw.githubusercontent.com/amanverasia/mkopen/main/mkopen.sh
   ```

3. Add this to your `~/.bashrc` or `~/.zshrc`:
   ```sh
   # mkopen
   [ -f "$HOME/.config/mkopen/mkopen.sh" ] && source "$HOME/.config/mkopen/mkopen.sh"
   ```

4. Restart your shell or run:
   ```sh
   source ~/.bashrc  # or source ~/.zshrc
   ```

## Uninstallation

### One-line uninstall

```sh
curl -fsSL https://raw.githubusercontent.com/amanverasia/mkopen/main/uninstall.sh | sh
```

### Manual uninstall

1. Remove the config directory:
   ```sh
   rm -rf ~/.config/mkopen
   ```

2. Remove the mkopen source block from your `~/.bashrc` and/or `~/.zshrc`.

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
