#!/bin/bash
# =============================================================================
# instalar-menu.sh - agrega Preguntas Bíblicas al menú de aplicaciones
# Cómo usar: haga clic derecho en este archivo y elija "Ejecutar como un programa".
# O, en la Terminal, dentro de esta carpeta: ./instalar-menu.sh
# Sin contraseña (sin sudo). Puede ejecutarlo de nuevo cuantas veces quiera.
# Solo toca ~/.local/share/preguntas-biblicas-app y el acceso directo
# ~/.local/share/applications/preguntas-biblicas.desktop.
# El progreso queda en ~/.local/share/preguntas-biblicas (no se borra aquí).
# (Copiado del script del Bible Quiz; en el repositorio: linux/instalar-menu.sh)
# =============================================================================
set -e

TITULO="Preguntas Bíblicas"
LOG="${HOME:-/tmp}/preguntas-biblicas-instalar.log"
avisar() {
    if [ "$1" = erro ]; then echo "$2" >&2; else echo "$2"; fi
    if [ -t 0 ] || [ -t 1 ]; then return 0; fi
    if [ -n "$DISPLAY$WAYLAND_DISPLAY" ] && command -v zenity >/dev/null 2>&1; then
        if [ "$1" = erro ]; then
            zenity --error --title="$TITULO" --no-wrap --text="$2" >/dev/null 2>&1 && return 0
        else
            zenity --info --title="$TITULO" --no-wrap --text="$2" >/dev/null 2>&1 && return 0
        fi
    fi
    if [ -n "$DISPLAY$WAYLAND_DISPLAY" ] && command -v notify-send >/dev/null 2>&1; then
        notify-send --app-name="$TITULO" "$TITULO" "$2" >/dev/null 2>&1 && return 0
    fi
    { echo "== $(date '+%Y-%m-%d %H:%M:%S') instalar-menu.sh ($1)"; echo "$2"; echo; } >> "$LOG" 2>/dev/null || true
}
trap 'avisar erro "Error: la instalación no terminó. Abra la Terminal en esta carpeta y ejecute ./instalar-menu.sh para ver por qué."' ERR

cd "$(dirname "$(readlink -f "$0")")"
ORIGEM="$(pwd)"
if [ -z "$HOME" ] || [ ! -d "$HOME" ]; then
    trap - ERR; avisar erro "Error: no se encontró la carpeta personal (HOME)."; exit 1
fi
if [ ! -f "$ORIGEM/preguntas-biblicas" ] || [ ! -f "$ORIGEM/ui/index.html" ]; then
    trap - ERR; avisar erro "Error: ejecute este archivo desde dentro de la carpeta PreguntasBiblicas (la de la descarga)."; exit 1
fi

DESTINO="$HOME/.local/share/preguntas-biblicas-app"
MENU="$HOME/.local/share/applications"
ATALHO="$MENU/preguntas-biblicas.desktop"

mkdir -p "$DESTINO"
if [ "$ORIGEM" != "$(readlink -f "$DESTINO")" ]; then
    rm -rf "$DESTINO/ui"
    cp -f "$ORIGEM/preguntas-biblicas" "$ORIGEM/preguntas-biblicas.png" "$DESTINO/"
    cp -r "$ORIGEM/ui" "$DESTINO/"
    for f in LEAME.txt instalar-menu.sh desinstalar.sh; do
        if [ -f "$ORIGEM/$f" ]; then cp -f "$ORIGEM/$f" "$DESTINO/"; fi
    done
fi
find "$DESTINO" -type d -exec chmod 755 {} +
find "$DESTINO" -type f -exec chmod 644 {} +
chmod 755 "$DESTINO/preguntas-biblicas"
for f in instalar-menu.sh desinstalar.sh; do
    if [ -f "$DESTINO/$f" ]; then chmod 755 "$DESTINO/$f"; fi
done

# StartupWMClass igual al id de GtkApplication en src/app_linux.c
mkdir -p "$MENU"
cat > "$ATALHO" <<EOF
[Desktop Entry]
Type=Application
Version=1.5
Name=Preguntas Bíblicas
GenericName=Preguntas de la Biblia
Comment=Preguntas Bíblicas: 1338 preguntas de los 66 libros, sin internet
Exec="$DESTINO/preguntas-biblicas"
Path=$DESTINO
Icon=$DESTINO/preguntas-biblicas.png
Terminal=false
Categories=Education;Game;
Keywords=Biblia;Preguntas;Quiz;
StartupNotify=true
StartupWMClass=br.app.biblialivre.preguntasbiblicas
EOF
chmod 644 "$ATALHO"

FALTA=""
if command -v ldd >/dev/null 2>&1 && ldd "$DESTINO/preguntas-biblicas" 2>/dev/null | grep -q "not found"; then
    FALTA="

Falta una parte en este sistema. Abra la Terminal y ejecute (solo una vez; pide la contraseña de la computadora):
  sudo apt install -y libwebkit2gtk-4.1-0"
fi

trap - ERR
avisar info "¡Listo! Busque \"Preguntas Bíblicas\" en el menú de aplicaciones.
Instalado en: $DESTINO
Para quitar: ejecute $DESTINO/desinstalar.sh$FALTA"
if [ -t 0 ] && [ -z "$PREGUNTAS_SIN_PAUSA" ]; then
    read -r -p "Presione ENTER para cerrar..." _ || true
fi
