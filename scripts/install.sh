#!/usr/bin/env bash
# Per-user install from the tarball (no root): ~/.local/bin + autostart.
set -euo pipefail
cd "$(dirname "$0")"
install -Dm755 src/claude-usage-tray ~/.local/bin/claude-usage-tray
install -Dm644 data/claude-usage-tray.svg ~/.local/share/icons/hicolor/scalable/apps/claude-usage-tray.svg
install -Dm644 data/claude-usage-tray.desktop ~/.local/share/applications/claude-usage-tray.desktop
install -Dm644 data/claude-usage-tray.desktop ~/.config/autostart/claude-usage-tray.desktop
sed -i "s|^Exec=.*|Exec=$HOME/.local/bin/claude-usage-tray|" \
  ~/.local/share/applications/claude-usage-tray.desktop ~/.config/autostart/claude-usage-tray.desktop
echo "Installed. Start it now with: ~/.local/bin/claude-usage-tray &"
