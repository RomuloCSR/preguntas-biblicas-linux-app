#!/bin/bash
# Teste no WSLg: extrai o pacote, abre o preguntas-biblicas, salva o print de cada tela e fecha sozinho.
# Tambem testa o instalar-menu.sh e o desinstalar.sh numa pasta pessoal de teste.
# Uso (PowerShell, na raiz do repositorio): wsl -e bash linux/testar-wslg.sh
set -e
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"  # raiz deste repositorio, onde quer que esteja
CAP="$RAIZ/release-1.0/_capturas"
T="$HOME/kc-preguntas-biblicas-linux-app-teste"
rm -rf "$T"; mkdir -p "$T" "$CAP"
tar -xzf "$RAIZ/release-1.0/PreguntasBiblicas-Linux.tar.gz" -C "$T"
cd "$T/PreguntasBiblicas"
ls -l
export DISPLAY="${DISPLAY:-:0}" WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-0}" XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/mnt/wslg/runtime-dir}"
echo "== ldd (faltando):"; ldd ./preguntas-biblicas | grep "not found" || echo "nada faltando"
tela() { PREGUNTAS_CAPTURA="$CAP/linux-$1.png" timeout 40 ./preguntas-biblicas "$2" 2>/dev/null || echo "FALHOU $1"; }
tela 01-inicio         '?tema=claro#inicio'
tela 02-por-libro      '?tema=claro#livros'
tela 03-pregunta       '?tema=claro&q=MAT-002#quiz/livro-40'
tela 04-pista-abierta  '?tema=claro&q=MAT-002&dica=1#quiz/livro-40'
tela 05-correcta       '?tema=claro&q=MAT-002&resp=certa#quiz/livro-40'
tela 06-incorrecta     '?tema=claro&q=GEN-001&resp=errada#quiz/geral'
tela 07-resultado      '?tema=claro&fim=24#quiz/livro-40'
tela 08-oscuro         '?tema=escuro&q=REV-001#quiz/nt'
tela 09-color-verde    '?tema=claro&cor=verde#inicio'
tela 10-acerca-de      '?tema=claro&sobre=1#inicio'
echo "== sem parametro (guarda no ~/.local/share/preguntas-biblicas):"
tela 11-abrir-normal ''
find "$HOME/.local/share/preguntas-biblicas" -type f | head -5
echo "== instalar-menu.sh / desinstalar.sh numa HOME de teste"
H="$T/home"; mkdir -p "$H"
HOME="$H" PREGUNTAS_SIN_PAUSA=1 ./instalar-menu.sh </dev/null >/dev/null
test -x "$H/.local/share/preguntas-biblicas-app/preguntas-biblicas" && grep -q '^Name=Preguntas Bíblicas$' "$H/.local/share/applications/preguntas-biblicas.desktop" && echo "INSTALAR_OK"
HOME="$H" PREGUNTAS_SIN_PAUSA=1 "$H/.local/share/preguntas-biblicas-app/desinstalar.sh" </dev/null >/dev/null
test ! -e "$H/.local/share/preguntas-biblicas-app" && test ! -e "$H/.local/share/applications/preguntas-biblicas.desktop" && echo "DESINSTALAR_OK"
