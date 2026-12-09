#!/bin/bash
# compilar.sh - gera o programa "preguntas-biblicas" (Preguntas Biblicas para Linux) em linux/build/
# Precisa (uma vez):  sudo apt install -y build-essential pkg-config libwebkit2gtk-4.1-dev
# Estrutura copiada do Bible Quiz para Linux (GTK + WebKitGTK).
set -e
cd "$(dirname "$0")"
mkdir -p build
gcc -O2 -Wall -Wextra -c src/app_linux.c -o build/app.o $(pkg-config --cflags gtk+-3.0 webkit2gtk-4.1)
gcc -o build/preguntas-biblicas build/app.o $(pkg-config --libs gtk+-3.0 webkit2gtk-4.1)
echo "Pronto: $(pwd)/build/preguntas-biblicas"
