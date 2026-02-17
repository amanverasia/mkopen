#!/bin/sh

set -e

CONFIG_DIR="$HOME/.config/mkopen"
INSTALL_PATH="$CONFIG_DIR/mkopen.sh"
SOURCE_LINE='[ -f "$HOME/.config/mkopen/mkopen.sh" ] && source "$HOME/.config/mkopen/mkopen.sh"'

detect_shell() {
  if [ -n "$ZSH_VERSION" ]; then
    echo "zsh"
  elif [ -n "$BASH_VERSION" ]; then
    echo "bash"
  elif [ -n "$FISH_VERSION" ]; then
    echo "fish"
  elif echo "$SHELL" | grep -q "zsh"; then
    echo "zsh"
  elif echo "$SHELL" | grep -q "bash"; then
    echo "bash"
  elif echo "$SHELL" | grep -q "fish"; then
    echo "fish"
  else
    echo "unknown"
  fi
}

SHELL_TYPE=$(detect_shell)
RC_FILE=""

case "$SHELL_TYPE" in
  zsh)
    RC_FILE="$HOME/.zshrc"
    ;;
  bash)
    RC_FILE="$HOME/.bashrc"
    ;;
  fish)
    printf "fish is not supported yet. Please add this to your ~/.config/fish/config.fish:\n"
    printf 'function mkopen; mkdir -p $argv[1]; and cd $argv[1]; end\n'
    exit 0
    ;;
  *)
    printf "Could not detect your shell. Please manually add mkopen to your shell config.\n"
    exit 1
    ;;
esac

mkdir -p "$CONFIG_DIR"
curl -fsSL https://raw.githubusercontent.com/amanverasia/mkopen/main/mkopen.sh -o "$INSTALL_PATH"

if ! grep -qF "$SOURCE_LINE" "$RC_FILE" 2>/dev/null; then
  printf '\n# mkopen\n%s\n' "$SOURCE_LINE" >> "$RC_FILE"
  printf "✓ Installed and added to %s\n" "$RC_FILE"
else
  printf "✓ Already installed in %s\n" "$RC_FILE"
fi

printf "\nRestart your shell or run: source %s\n" "$(basename "$RC_FILE")"
