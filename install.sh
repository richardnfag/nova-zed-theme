#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_THEME="$SCRIPT_DIR/themes/nova-dark.json"
DST_DIR="$HOME/.config/zed/themes"
DST_THEME="$DST_DIR/nova-dark.json"
SETTINGS="$HOME/.config/zed/settings.json"

mkdir -p "$DST_DIR"
cp "$SRC_THEME" "$DST_THEME"

if [ -f "$SETTINGS" ]; then
  if grep -q '"dark"' "$SETTINGS"; then
    sed -i 's|"dark"\s*:\s*"[^"]*"|"dark": "Nova Dark"|' "$SETTINGS"
  else
    echo 'Warning: could not find "theme.dark" in settings.json; update it manually to "Nova Dark".' >&2
  fi
else
  echo 'Warning: ~/.config/zed/settings.json not found; set dark theme to "Nova Dark" manually.' >&2
fi

echo "Zed theme installed at: $DST_THEME"
echo "Available themes: Nova Dark, Nova Dark (Blurred)"
