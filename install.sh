
#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config-backup/$(date +%Y%m%d-%H%M%S)"

echo "=== WM Dotfiles Installer ==="

# Install .config files
if [[ -d "$SCRIPT_DIR/.config" ]]; then
    while IFS= read -r -d '' source; do
        relative="${source#"$SCRIPT_DIR/"}"
        target="$HOME/$relative"

        mkdir -p "$(dirname "$target")"

        if [[ -e "$target" || -L "$target" ]]; then
            backup="$BACKUP_DIR/$relative"
            mkdir -p "$(dirname "$backup")"
            cp -a "$target" "$backup"
            echo "[BACKUP] $relative"
        fi

        cp -a "$source" "$target"
        echo "[INSTALLED] $relative"

    done < <(find "$SCRIPT_DIR/.config" -type f -print0)
fi

# Install .Xresources
if [[ -f "$SCRIPT_DIR/.Xresources" ]]; then
    if [[ -e "$HOME/.Xresources" ]]; then
        mkdir -p "$BACKUP_DIR"
        cp -a "$HOME/.Xresources" "$BACKUP_DIR/.Xresources"
    fi

    cp -a "$SCRIPT_DIR/.Xresources" "$HOME/.Xresources"
    echo "[INSTALLED] .Xresources"
fi

# Make scripts executable
chmod +x "$HOME/.config/bspwm/bspwmrc" 2>/dev/null || true
chmod +x "$HOME/.config/rofi/launchers/type-4/launcher.sh" 2>/dev/null || true
chmod +x "$HOME/.config/rofi/powermenu/type-3/powermenu.sh" 2>/dev/null || true
chmod +x "$HOME/.config/polybar/scripts/"*.sh 2>/dev/null || true

echo
echo "Installation completed!"

if [[ -d "$BACKUP_DIR" ]]; then
    echo "Backups: $BACKUP_DIR"
fi

echo "Log out and log in again to apply all changes."

