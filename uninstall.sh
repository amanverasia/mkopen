#!/bin/sh

set -e

CONFIG_DIR="$HOME/.config/mkopen"
SOURCE_LINE='[ -f "$HOME/.config/mkopen/mkopen.sh" ] && source "$HOME/.config/mkopen/mkopen.sh"'

cleanup_rc() {
  rc_file="$1"
  if [ -f "$rc_file" ] && grep -qF "$SOURCE_LINE" "$rc_file" 2>/dev/null; then
    grep -vF "$SOURCE_LINE" "$rc_file" | grep -vF '# mkopen' > "${rc_file}.tmp"
    mv "${rc_file}.tmp" "$rc_file"
    printf "✓ Removed from %s\n" "$rc_file"
  fi
}

cleanup_rc "$HOME/.bashrc"
cleanup_rc "$HOME/.zshrc"

if [ -d "$CONFIG_DIR" ]; then
  rm -rf "$CONFIG_DIR"
  printf "✓ Removed %s\n" "$CONFIG_DIR"
fi

printf "\n✓ mkopen uninstalled successfully\n"
