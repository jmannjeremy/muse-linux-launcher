#!/usr/bin/env bash
# Installs the Muse launcher for the current user. No sudo needed.
set -euo pipefail
cd "$(dirname "$0")"

BIN_DIR="$HOME/.local/bin"
APP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$BIN_DIR" "$APP_DIR"

install -m 0755 muse "$BIN_DIR/muse"
install -m 0644 muse.desktop "$APP_DIR/muse.desktop"

# Refresh the desktop database if the tool is present.
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" || true

echo "Installed. Launch 'Muse' from your app menu, or run: muse"
echo "First launch: log in once. The dedicated profile keeps you logged in after that."
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note: $BIN_DIR is not on your PATH, so the 'muse' command may not work in a terminal."
     echo "The app-menu entry still works. To fix the command, add this to ~/.bashrc or ~/.zshrc:"
     echo "  export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
