#!/usr/bin/env bash
# Copy the live ~/.config entries back into this repo (run before committing).
# Skip entries that are already symlinked here (install.sh --link mode).

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for src in "$REPO_DIR/configs"/*; do
    name="$(basename "$src")"
    live="$HOME/.config/$name"

    [[ -e "$live" ]] || continue
    if [[ -L "$live" ]]; then
        echo "skip $name (symlinked to the repo already)"
        continue
    fi

    rm -rf "$src"
    cp -a "$live" "$src"
    echo "synced $name"
done

if [[ -f "$HOME/wallpaper.jpg" ]]; then
    cp -f "$HOME/wallpaper.jpg" "$REPO_DIR/assets/wallpaper.jpg"
fi

if [[ -d "$REPO_DIR/home" ]]; then
    while IFS= read -r -d '' src; do
        name="$(basename "$src")"
        live="$HOME/$name"

        [[ -e "$live" ]] || continue
        if [[ -L "$live" ]]; then
            echo "skip $name (symlinked to the repo already)"
            continue
        fi

        cp -a "$live" "$src"
        echo "synced $name"
    done < <(find "$REPO_DIR/home" -maxdepth 1 -type f -print0)
fi

echo
echo "Done. Now: git add -A && git commit -m 'update dotfiles'"
