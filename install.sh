#!/usr/bin/env bash
# Enlaza las configs de este repo en ~/.config.
# Uso: ./install.sh            -> instala todo
#      ./install.sh ghostty    -> instala solo los paquetes indicados
# Si ya existe un archivo real en el destino, se guarda como <archivo>.bak-<fecha>.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=("$@")
if [ ${#PACKAGES[@]} -eq 0 ]; then
    PACKAGES=(ghostty fastfetch)
fi

for pkg in "${PACKAGES[@]}"; do
    [ -d "$REPO/$pkg" ] || { echo "No existe el paquete: $pkg" >&2; exit 1; }
    while IFS= read -r -d '' src; do
        rel="${src#"$REPO/$pkg/"}"
        dest="$HOME/$rel"
        mkdir -p "$(dirname "$dest")"
        if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
            echo "ok      $dest"
            continue
        fi
        if [ -e "$dest" ] || [ -L "$dest" ]; then
            backup="$dest.bak-$(date +%Y%m%d-%H%M%S)"
            mv "$dest" "$backup"
            echo "backup  $backup"
        fi
        ln -s "$src" "$dest"
        echo "link    $dest -> $src"
    done < <(find "$REPO/$pkg" -type f -print0)
done
