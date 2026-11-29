#!/bin/bash
set -e

INSTALL_DIR="$HOME/.local/bin"
mkdir -p "$INSTALL_DIR"

# Detect a checked-out installer. When piped from curl, BASH_SOURCE may refer
# to stdin; do not treat the caller's working directory as the repository.
SOURCE_FILE="${BASH_SOURCE[0]:-}"
SCRIPT_DIR=""
case "$SOURCE_FILE" in
  install.sh|*/install.sh)
    if [ -f "$SOURCE_FILE" ]; then
      SCRIPT_DIR="$(cd "$(dirname "$SOURCE_FILE")" 2>/dev/null && pwd)"
    fi
    ;;
esac

if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/bin/fresh" ]; then
  REPO_DIR="$SCRIPT_DIR"
else
  REPO_DIR="$HOME/projects/fresh"
  if [ ! -d "$REPO_DIR" ]; then
    echo "📦 Cloning fresh to $REPO_DIR..."
    mkdir -p "$HOME/projects"
    git clone https://github.com/suhaibbinyounis/fresh.git "$REPO_DIR"
  elif [ ! -f "$REPO_DIR/bin/fresh" ]; then
    echo "✖ $REPO_DIR exists but does not look like a fresh checkout. Move it aside or remove it, then rerun the installer."
    exit 1
  fi
fi

chmod +x "$REPO_DIR/bin/fresh"

# Create symlinks
ln -sf "$REPO_DIR/bin/fresh" "$INSTALL_DIR/fresh"
ln -sf "$REPO_DIR/bin/fresh" "$INSTALL_DIR/sysupdate"

echo "✔ Successfully installed 'fresh' and 'sysupdate' to $INSTALL_DIR"

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
  echo ""
  echo "⚠️  Note: $INSTALL_DIR is not currently in your \$PATH."
  echo "   For zsh, add it to ~/.zprofile so login shells can find it:"
  echo "   echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zprofile"
  echo "   source ~/.zprofile"
fi

echo ""
echo "✨ Ready! Run 'fresh' or 'sysupdate' from anywhere in your terminal."
