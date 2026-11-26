# Linux-Config

Mis configs de Linux (Debian + KDE Plasma).

| Paquete     | Archivo                              |
|-------------|--------------------------------------|
| `ghostty`   | `~/.config/ghostty/config.ghostty`   |
| `fastfetch` | `~/.config/fastfetch/config.jsonc`   |

## Instalación

```bash
git clone https://github.com/Bernard2806/Linux-Config.git
cd Linux-Config
./install.sh              # todo
./install.sh fastfetch    # solo un paquete
```

`install.sh` crea symlinks desde `~/.config` hacia el repo y respalda cualquier archivo que ya exista (`*.bak-<fecha>`).
La estructura también es compatible con GNU Stow: `stow ghostty fastfetch`.

## Requisitos

- **Ghostty**: fuente [JetBrains Mono](https://www.jetbrains.com/lp/mono/) (`fonts-jetbrains-mono` en Debian).
- **fastfetch**: el logo usa `/usr/share/icons/hicolor/256x256/emblems/emblem-debian.png` (paquete `desktop-base` en Debian)
  y el protocolo de imágenes de kitty, que funciona en Ghostty y kitty.
