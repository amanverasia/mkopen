#!/bin/sh

set -e

CONFIG_DIR="$HOME/.config/mkopen"
SOURCE_LINE='[ -f "$HOME/.config/mkopen/mkopen.sh" ] && source "$HOME/.config/mkopen/mkopen.sh"'

remove_from_rc() {
  rc_file="$1"
  if [ -f "$rc_file" ]; then
    if grep -qF "$SOURCE_LINE" "$rc_file"; then
      temp_file="$(mktemp)"
      grep -vF "$SOURCE_LINE" "$rc_file" > "$temp_file"
      grep -vF '# mkopen' "$temp_file" > "$rc_file"
      rm -f "$temp_file"
      printf "Removed from %s\n" "$rc_file"
    else
      printf "Not present in %s\n" "$rc_file"
    fi
  fi
}

remove_from_rc "$HOME/.bashrc"
remove_from_rc "$HOME/.zshrc"

rm -rf "$CONFIG_DIR"

printf '\n✓ mkopen uninstalled successfully\n'
