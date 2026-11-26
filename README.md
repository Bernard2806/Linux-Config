# Linux-Config

Mis configs de Linux. Las uso en Debian 13 (KDE Plasma y XFCE), pero sirven en cualquier distro.
Son de uso libre: si te gustan, llevátelas.

| Paquete     | Archivo                              | Qué es                                        |
|-------------|--------------------------------------|-----------------------------------------------|
| `ghostty`   | `~/.config/ghostty/config.ghostty`   | Terminal Ghostty con el tema "Debian Crimson" |
| `fastfetch` | `~/.config/fastfetch/config.jsonc`   | fastfetch con el logo de Debian y colores rojos |

## Instalación rápida

```bash
git clone https://github.com/Bernard2806/Linux-Config.git ~/Linux-Config
cd ~/Linux-Config
./install.sh              # todo
./install.sh fastfetch    # solo un paquete
```

`install.sh` crea symlinks desde `~/.config` hacia el repo, así que cualquier cambio queda en el repo.
Si ya existe un archivo en el destino, primero lo renombra a `*.bak-<fecha>`. Se puede correr varias veces sin romper nada.
La estructura también es compatible con GNU Stow: `stow ghostty fastfetch`.

> Cloná el repo en el disco principal (por ejemplo `~/Linux-Config`). Si lo dejás en un disco secundario
> que a veces no se monta, Ghostty y fastfetch arrancan sin config.

## Checklist: máquina nueva con Debian 13

- [ ] Instalar dependencias:
      ```bash
      sudo apt install git fastfetch fonts-jetbrains-mono
      ```
- [ ] Instalar Ghostty. **No está en los repos de Debian**: bajar el `.deb` para Debian 13 desde
      [mkasberg/ghostty-ubuntu → Releases](https://github.com/mkasberg/ghostty-ubuntu/releases) y:
      ```bash
      sudo apt install ./ghostty_*.deb
      ```
- [ ] Verificar que la GPU tenga **OpenGL 3.3 o superior** (Ghostty no arranca sin eso):
      ```bash
      glxinfo | grep "OpenGL version"    # glxinfo viene en mesa-utils
      ```
- [ ] Clonar el repo y correr `./install.sh` (ver arriba).
- [ ] Comprobar que exista el logo de fastfetch (viene en `desktop-base`, que trae cualquier Debian con escritorio):
      ```bash
      ls /usr/share/icons/hicolor/256x256/emblems/emblem-debian.png
      ```
- [ ] Abrir Ghostty y correr `fastfetch` para ver que todo se vea bien.

## Notas por escritorio

### KDE Plasma (Wayland)
- Funciona todo, incluido el blur del fondo (`background-blur`).

### XFCE (X11 / xfwm4)
- [ ] **Blur**: no funciona en xfwm4. Ghostty ignora `background-blur` sin dar error, así que no hay que tocar nada.
- [ ] **Transparencia** (`background-opacity`): funciona si el compositor de xfwm4 está activado.
      Viene activado por defecto; si no, está en *Ajustes del gestor de ventanas → Compositor*.
- [ ] **Ghostty como terminal por defecto**: *Ajustes → Aplicaciones preferidas → Utilidades → Emulador de terminal*.
      Si no aparece en la lista, elegir "Otro" y escribir `ghostty`.
- [ ] fastfetch detecta solo el escritorio y el gestor de ventanas (va a mostrar XFCE / Xfwm4).

## Detalles a tener en cuenta

- **Logo de fastfetch**: usa el protocolo de imágenes de kitty (`kitty-direct`), así que solo se ve en **Ghostty o kitty**.
  En `xfce4-terminal`, Konsole, etc. la imagen no aparece.
- **Versión de fastfetch**: la config está probada con la 2.40.4, que es la que trae Debian 13.
- **Atajos de Ghostty** incluidos: `Ctrl+Shift+T` nueva pestaña, `Ctrl+Shift+W` cerrar pestaña,
  `Ctrl+Shift+Enter` nueva ventana, `Ctrl+Shift+R` recargar config.
- **SSH**: `shell-integration-features = ssh-env,ssh-terminfo` instala el terminfo de Ghostty en los servidores remotos
  para que los colores y las teclas anden bien por SSH.

## Neovim (no está en este repo)

Uso la config de Neovim de Fazt: [fazt/dotfiles → nvim](https://github.com/fazt/dotfiles/tree/master/nvim).
No la copio acá porque ese repo no tiene licencia. Para instalar solo la parte de Neovim:

```bash
git clone --filter=blob:none --sparse https://github.com/fazt/dotfiles.git ~/fazt-dotfiles
git -C ~/fazt-dotfiles sparse-checkout set nvim
ln -sfn ~/fazt-dotfiles/nvim ~/.config/nvim    # si ya hay un ~/.config/nvim real, movelo antes
nvim                                           # lazy.nvim instala los plugins solo
```

- [ ] `image.nvim` necesita ImageMagick (`sudo apt install imagemagick`) y, como el logo de fastfetch, solo muestra imágenes en Ghostty o kitty.

## Ideas pendientes

- [ ] Ajustes distintos en cada máquina: agregar `config-file = ?local.ghostty` al final de `config.ghostty`
      y poner en `~/.config/ghostty/local.ghostty` lo propio de cada PC (fuente, tamaño de ventana, etc.).
      El `?` hace que Ghostty no falle si ese archivo no existe. `local.ghostty` no se sube al repo.
