#!/bin/sh

set -e

CONFIG_DIR="$HOME/.config/mkopen"
INSTALL_PATH="$CONFIG_DIR/mkopen.sh"
SOURCE_LINE='[ -f "$HOME/.config/mkopen/mkopen.sh" ] && source "$HOME/.config/mkopen/mkopen.sh"'

mkdir -p "$CONFIG_DIR"
cp "$(dirname "$0")/mkopen.sh" "$INSTALL_PATH"

add_to_rc() {
  rc_file="$1"
  if [ -f "$rc_file" ]; then
    if ! grep -qF "$SOURCE_LINE" "$rc_file"; then
      printf '\n# mkopen\n%s\n' "$SOURCE_LINE" >> "$rc_file"
      printf "Added to %s\n" "$rc_file"
    else
      printf "Already present in %s\n" "$rc_file"
    fi
  fi
}

add_to_rc "$HOME/.bashrc"
add_to_rc "$HOME/.zshrc"

printf '\n✓ mkopen installed successfully\n'
printf 'Source line added to: %s/.bashrc and/or %s/.zshrc\n' "$HOME" "$HOME"
printf 'Restart your shell or run: source ~/.bashrc (or ~/.zshrc)\n'
