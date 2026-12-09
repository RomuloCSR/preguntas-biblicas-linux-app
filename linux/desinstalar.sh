#!/bin/bash
# =============================================================================
# desinstalar.sh - quita Preguntas Bíblicas del menú y de la computadora
# Cómo usar: haga clic derecho y elija "Ejecutar como un programa".
# O, en la Terminal:  ~/.local/share/preguntas-biblicas-app/desinstalar.sh
# Sin contraseña (sin sudo). No toca la carpeta que usted descargó.
# Borra ~/.local/share/preguntas-biblicas-app, el acceso directo
# ~/.local/share/applications/preguntas-biblicas.desktop, el progreso guardado
# ~/.local/share/preguntas-biblicas (y la caché ~/.cache/preguntas-biblicas).
# (Copiado del script del Bible Quiz; en el repositorio: linux/desinstalar.sh)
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
    { echo "== $(date '+%Y-%m-%d %H:%M:%S') desinstalar.sh ($1)"; echo "$2"; echo; } >> "$LOG" 2>/dev/null || true
}
trap 'avisar erro "Error: no se terminó de quitar. En la Terminal, ejecute ~/.local/share/preguntas-biblicas-app/desinstalar.sh para ver por qué."' ERR

if [ -z "$HOME" ] || [ ! -d "$HOME" ]; then
    trap - ERR; avisar erro "Error: no se encontró la carpeta personal (HOME)."; exit 1
fi
DESTINO="$HOME/.local/share/preguntas-biblicas-app"
DADOS="$HOME/.local/share/preguntas-biblicas"
CACHE="$HOME/.cache/preguntas-biblicas"
ATALHO="$HOME/.local/share/applications/preguntas-biblicas.desktop"

rm -f "$ATALHO"
for p in "$DESTINO" "$DADOS" "$CACHE"; do
    case "$p" in
        */.local/share/preguntas-biblicas-app|*/.local/share/preguntas-biblicas|*/.cache/preguntas-biblicas) rm -rf "$p" ;;
        *) trap - ERR; avisar erro "Error: carpeta inesperada, no se borró nada."; exit 1 ;;
    esac
done

trap - ERR
avisar info "¡Listo! Preguntas Bíblicas se quitó del menú y de la computadora.
La carpeta que usted descargó (PreguntasBiblicas) no se borró."
if [ -t 0 ] && [ -z "$PREGUNTAS_SIN_PAUSA" ]; then
    read -r -p "Presione ENTER para cerrar..." _ || true
fi
