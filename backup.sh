#!/usr/bin/env bash

set -e

# Directory where the script lives
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Backing up configs to: $SCRIPT_DIR"
echo

backup_file() {
  local source="$1"

  if [[ -f "$source" ]]; then
    local filename
    filename="$(basename "$source")"
    local backup="$SCRIPT_DIR/${filename}.backup"

    # Remove old backup if exists
    if [[ -f "$backup" ]]; then
      rm "$backup"
      echo "Removed old backup: $backup"
    fi

    cp "$source" "$backup"
    echo "Backed up: $source → $backup"
  else
    echo "Skipped (not found): $source"
  fi
}

# -------------------------
# ZSH CONFIG FILES
# -------------------------
backup_file "$HOME/.zshrc"
backup_file "$HOME/.zprofile"
backup_file "$HOME/.zshenv"
backup_file "$HOME/.zlogin"
backup_file "$HOME/.zlogout"

# -------------------------
# GIT CONFIG FILES
# -------------------------
backup_file "$HOME/.gitconfig"

# Global git ignore (if configured)
GIT_IGNORE_GLOBAL="$(git config --global core.excludesfile 2>/dev/null || true)"
if [[ -n "$GIT_IGNORE_GLOBAL" ]]; then
  backup_file "$GIT_IGNORE_GLOBAL"
fi

echo
echo "Backup completed successfully."
