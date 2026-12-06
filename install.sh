#!/usr/bin/env bash
# Dotfiles installer for the Hyprland rice.
#
#   ./install.sh                # install packages + copy configs
#   ./install.sh --no-packages  # configs only
#   ./install.sh --link         # symlink configs into ~/.config instead of copying
#
# Existing ~/.config entries are backed up to ~/.config-backup-<timestamp> first.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/configs"
ASSET_SRC="$REPO_DIR/assets"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

INSTALL_PACKAGES=1
LINK_MODE=0

for arg in "$@"; do
    case "$arg" in
        --no-packages) INSTALL_PACKAGES=0 ;;
        --link)         LINK_MODE=1 ;;
        -h|--help)
            echo "Usage: $0 [--no-packages] [--link]"
            echo "  --no-packages  skip package installation"
            echo "  --link         symlink configs into ~/.config instead of copying"
            exit 0
            ;;
        *) echo "Unknown option: $arg" >&2; exit 1 ;;
    esac
done

if [[ $EUID -eq 0 ]]; then
    echo "Don't run this as root." >&2
    exit 1
fi

# ---------------------------------------------------------------- packages
if [[ $INSTALL_PACKAGES -eq 1 ]]; then
    if command -v pacman >/dev/null 2>&1; then
        echo "==> Installing packages from packages.txt ..."
        mapfile -t pkgs < <(grep -vE '^[[:space:]]*(#|$)' "$REPO_DIR/packages.txt")
        sudo pacman -S --needed "${pkgs[@]}"
    else
        echo "==> pacman not found, skipping package installation."
    fi
fi

# ----------------------------------------------------------------- configs
echo "==> Installing configs into $HOME/.config ..."
mkdir -p "$HOME/.config"

for src in "$CONFIG_SRC"/*; do
    name="$(basename "$src")"
    dest="$HOME/.config/$name"

    if [[ -e "$dest" || -L "$dest" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/$name"
    fi

    if [[ $LINK_MODE -eq 1 ]]; then
        ln -s "$src" "$dest"
    else
        cp -a "$src" "$dest"
    fi
done

# ------------------------------------------------------------------ assets
if [[ -f "$ASSET_SRC/wallpaper.jpg" && ! -e "$HOME/wallpaper.jpg" ]]; then
    cp "$ASSET_SRC/wallpaper.jpg" "$HOME/wallpaper.jpg"
    echo "==> Placed wallpaper at $HOME/wallpaper.jpg"
fi

# --------------------------------------------------------------- home files
if [[ -d "$REPO_DIR/home" ]]; then
    echo "==> Installing home dotfiles (.bashrc etc.) ..."
    while IFS= read -r -d '' src; do
        name="$(basename "$src")"
        dest="$HOME/$name"

        if [[ -e "$dest" || -L "$dest" ]]; then
            mkdir -p "$BACKUP_DIR"
            mv "$dest" "$BACKUP_DIR/$name"
        fi

        if [[ $LINK_MODE -eq 1 ]]; then
            ln -s "$src" "$dest"
        else
            cp -a "$src" "$dest"
        fi
    done < <(find "$REPO_DIR/home" -maxdepth 1 -type f -print0)
fi

# ------------------------------------------------ hardcoded path fixup
# Configs were written with /home/khang baked in; rewrite for the current user.
if [[ $LINK_MODE -eq 0 && "$HOME" != "/home/khang" ]]; then
    echo "==> Rewriting /home/khang -> $HOME in installed configs ..."
    for src in "$CONFIG_SRC"/*; do
        name="$(basename "$src")"
        grep -rlZ '/home/khang' "$HOME/.config/$name" 2>/dev/null |
            xargs -0 -r sed -i "s|/home/khang|$HOME|g" || true
    done
fi

# Make helper scripts executable
if [[ $LINK_MODE -eq 0 ]]; then
    chmod +x "$HOME/.config/hypr/"*.sh "$HOME/.config/hypr/"*.py 2>/dev/null || true
fi

# ------------------------------------------------------------------ notes
echo
if [[ -d "$BACKUP_DIR" ]]; then
    echo "Done! Old configs backed up to: $BACKUP_DIR"
else
    echo "Done! (nothing needed backing up)"
fi
echo
echo "Post-install checklist:"
echo "  - enable services: NetworkManager, bluetooth, power-profiles-daemon"
if command -v plasmalogin >/dev/null 2>&1; then
    echo "    sudo systemctl enable NetworkManager bluetooth power-profiles-daemon"
fi
echo "  - log out and start a Hyprland session"
echo "  - if something looks off: hyprctl configerrors"
