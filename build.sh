#!/bin/sh
set -e
cd "$(dirname "$0")"
BLOOD_CC="${BLOOD_CC:-$HOME/.local/bin/wgpu-clang}" blood build terminal_blood.main -o bloodterm
install -m 755 bloodterm "$HOME/.local/bin/bloodterm"
mkdir -p "$HOME/.local/share/applications"
sed "s|^Exec=.*|Exec=$HOME/.local/bin/bloodterm|" packaging/bloodterm.desktop > "$HOME/.local/share/applications/bloodterm.desktop"
update-desktop-database -q "$HOME/.local/share/applications" 2>/dev/null || true
mkdir -p "$HOME/.local/share/icons/hicolor/scalable/apps"
cp assets/icons/bloodterm.svg "$HOME/.local/share/icons/hicolor/scalable/apps/bloodterm.svg"
gtk-update-icon-cache -q -t "$HOME/.local/share/icons/hicolor" 2>/dev/null || true
mkdir -p "$HOME/.config/bloodterm/plugins"
for p in themes markdown; do
  if [ ! -e "$HOME/.config/bloodterm/plugins/$p" ]; then
    cp -R "plugins/$p" "$HOME/.config/bloodterm/plugins/$p"
  fi
done
chmod +x "$HOME/.config/bloodterm/plugins/markdown/bin/cat" 2>/dev/null || true
