#!/bin/bash
# empacotar.sh - gera release-1.1/PreguntasBiblicas-Linux.tar.gz (pasta PreguntasBiblicas com o
# programa preguntas-biblicas, ui/, icone, instalar-menu.sh, desinstalar.sh e LEAME.txt).
# A pasta ui/ e copiada de ui/ (raiz do repositorio) a cada vez (nao duplique a mao).
# Uso (WSL, na raiz do repositorio):  bash linux/empacotar.sh [nome.tar.gz]
set -e
cd "$(dirname "$0")"
NOME="${1:-PreguntasBiblicas-Linux.tar.gz}"
SAIDA="$(cd .. && pwd)/release-1.1"  # raiz deste repositorio
mkdir -p "$SAIDA"

# Compila numa pasta do Linux (no disco do Windows as permissoes nao funcionam)
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp -r src compilar.sh "$TMP/"
sed -i 's/\r$//' "$TMP/compilar.sh"
bash "$TMP/compilar.sh"

P="$TMP/pacote/PreguntasBiblicas"
mkdir -p "$P"
cp "$TMP/build/preguntas-biblicas" "$P/"
cp -r ../ui "$P/"
cp preguntas-biblicas.png "$P/"
cp instalar-menu.sh "$P/instalar-menu.sh"
cp desinstalar.sh "$P/desinstalar.sh"
sed -i 's/\r$//' "$P/instalar-menu.sh" "$P/desinstalar.sh"

cat > "$P/LEAME.txt" <<'EOF'
Preguntas Bíblicas - Sabiduría y Conocimiento - App para Linux 1.1

PARA ABRIR
Haga doble clic en "preguntas-biblicas" (si pregunta, elija "Ejecutar").
O, en la Terminal, dentro de esta carpeta:  ./preguntas-biblicas
No necesita internet.

PARA AGREGARLA AL MENÚ DE APLICACIONES (sin contraseña)
Haga clic derecho en "instalar-menu.sh" y elija "Ejecutar como un programa".
O, en la Terminal, dentro de esta carpeta:  ./instalar-menu.sh
Después busque "Preguntas Bíblicas" en el menú.

PARA QUITARLA DEL MENÚ Y DE LA COMPUTADORA
En la Terminal:  ~/.local/share/preguntas-biblicas-app/desinstalar.sh

SI NO ABRE
Instale la parte que falta (solo una vez):
  sudo apt install -y libwebkit2gtk-4.1-0
Si dice que el archivo no es ejecutable, en la Terminal, dentro de esta carpeta:
  chmod +x preguntas-biblicas instalar-menu.sh desinstalar.sh

NECESITA
Ubuntu 24.04 o más nuevo, u otro Linux parecido.

Texto bíblico: Reina-Valera 1909 (ortografía actualizada) · Dominio público
Solo se actualizó la ortografía; las palabras y el sentido no cambiaron.
Proyecto del texto: https://github.com/RomuloCSR/reina-valera-1909-ortografia-actualizada
Proyecto abierto: https://github.com/RomuloCSR/preguntas-biblicas-linux-app
Sitio: https://www.biblialivre.app.br/preguntas-biblicas/
Gratis, sin anuncios y sin recoger datos.
¿Encontró un error? Avise solo por GitHub, en la pestaña Issues.
Donativos voluntarios al ministerio por PayPal: rocosari@gmail.com
EOF

find "$P" -type d -exec chmod 0755 {} +
find "$P" -type f -exec chmod 0644 {} +
chmod 0755 "$P/preguntas-biblicas" "$P/instalar-menu.sh" "$P/desinstalar.sh"

rm -f "$SAIDA/$NOME"
tar --sort=name --owner=0 --group=0 --numeric-owner -czf "$SAIDA/$NOME" -C "$TMP/pacote" PreguntasBiblicas
ls -l "$SAIDA/$NOME"
sha256sum "$SAIDA/$NOME"
