#!/usr/bin/env bash
# Makes the one GTA VI icon for wherever this folder is (run it again after moving the folder, and
# once on a new PC): "GTA VI" on the Desktop and in the applications menu, both opening the start
# menu (Quick Play: the everyday settings, Play, and "All settings" for the rest; F10 or View + Menu
# on the pad opens the in-game menu). Also the `victory-gta6` command in ~/.local/bin.
# Since the 2026-12-01 tidy there is one build and one icon; the older icons are in
# ~/GTA VI Backups/2026-12-01/icons.
set -euo pipefail
here="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
launcher="$here/victory-gta6"
menu="$here/gta6-menu"
desktop="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
apps="$HOME/.local/share/applications"
mkdir -p "$desktop" "$apps" "$HOME/.local/bin"
chmod +x "$launcher" "$menu" "$here/victory-rdna4-metrics" "$here/victory-ab-report"

icon() {  # file
    cat > "$1" <<EOF
[Desktop Entry]
Type=Application
Name=GTA VI
Comment=Pick your settings and play (F10 in game for the in-game menu)
Exec="$menu" --quick
Icon=applications-games
Terminal=false
Categories=Game;
EOF
    chmod +x "$1"
    gio set "$1" metadata::trusted true 2>/dev/null || true
}

icon "$desktop/GTA VI.desktop"
icon "$apps/victory-gta6.desktop"

ln -sfn "$launcher" "$HOME/.local/bin/victory-gta6"
ln -sfn "$here/victory-ab-report" "$HOME/.local/bin/victory-ab-report"
echo "GTA VI icon made for $menu"
