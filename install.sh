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
  if [ -d "$HOME/projects/fresh" ]; then
    REPO_DIR="$HOME/projects/fresh"
  elif [ -d "$HOME/Projects/fresh" ] || { [ -d "$HOME/Projects" ] && [ ! -d "$HOME/projects" ]; }; then
    REPO_DIR="$HOME/Projects/fresh"
  else
    REPO_DIR="$HOME/projects/fresh"
  fi
  if [ ! -d "$REPO_DIR" ]; then
    echo "📦 Cloning fresh to $REPO_DIR..."
    mkdir -p "$(dirname "$REPO_DIR")"
    git clone https://github.com/suhaibbinyounis/fresh.git "$REPO_DIR"
  elif [ ! -f "$REPO_DIR/bin/fresh" ]; then
    echo "✖ $REPO_DIR exists but does not look like a fresh checkout. Move it aside or remove it, then rerun the installer."
    exit 1
  elif git -C "$REPO_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    if [ -n "$(git -C "$REPO_DIR" status --porcelain)" ]; then
      echo "✖ $REPO_DIR has local changes. Commit or stash them before updating with the curl installer."
      exit 1
    fi
    echo "⬆️ Updating existing checkout in $REPO_DIR..."
    git -C "$REPO_DIR" pull --ff-only
  else
    echo "✖ $REPO_DIR contains fresh files but is not a Git checkout. Update it manually or move it aside before rerunning the curl installer."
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
