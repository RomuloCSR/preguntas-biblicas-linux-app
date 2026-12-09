# Preguntas Bíblicas – App para Computadora Linux

Preguntas de la Biblia gratis para su computadora Linux: 1338 preguntas de los 66 libros de la Biblia.

## 🐧 [DESCARGAR PARA LINUX (haga clic aquí)](https://github.com/RomuloCSR/preguntas-biblicas-linux-app/releases/latest/download/PreguntasBiblicas-Linux.tar.gz)

**Gratis • Sin anuncios • Funciona sin internet • No pide contraseña • Siempre la versión más nueva**

**Compártalo:** copie este enlace y envíelo:

```
https://github.com/RomuloCSR/preguntas-biblicas-linux-app/releases/latest/download/PreguntasBiblicas-Linux.tar.gz
```

---

## Cómo usar (Ubuntu 24.04 o más nuevo)

1. Haga clic en **DESCARGAR PARA LINUX** arriba. Se descarga el archivo `PreguntasBiblicas-Linux.tar.gz`.
2. En la carpeta *Descargas*, haga clic derecho en el archivo → **Extraer aquí**.
3. Abra la carpeta `PreguntasBiblicas` y haga **doble clic** en `preguntas-biblicas` (si pregunta, elija **Ejecutar**).
4. **Para agregarla al menú de aplicaciones** (sin contraseña): clic derecho en `instalar-menu.sh` → **Ejecutar como un programa**. Después busque **Preguntas Bíblicas** en el menú.

> **Si no abre**, abra la Terminal y ejecute esto una vez (pide la contraseña de la computadora):
> `sudo apt install -y libwebkit2gtk-4.1-0`
>
> Si dice que el archivo no es ejecutable, en la Terminal, dentro de la carpeta `PreguntasBiblicas`:
> `chmod +x preguntas-biblicas instalar-menu.sh desinstalar.sh`

**Para quitarla del menú y de la computadora**, en la Terminal: `~/.local/share/preguntas-biblicas-app/desinstalar.sh`

### ¿Es seguro?

Sí. Linux puede preguntar antes de ejecutar un programa descargado. Eso es normal con cualquier programa descargado.

* `instalar-menu.sh` no pide contraseña y solo toca su propia carpeta (`~/.local/share`).
* Funciona sin internet y no recoge datos.
* Todo el código está abierto en esta página, para que cualquiera lo compruebe.

---

## Qué hace la app

* **1338 preguntas** de los 66 libros de la Biblia.
* Juegue **General**, **Antiguo Testamento**, **Nuevo Testamento** o **por libro**.
* **3 respuestas** y una es correcta. Si tiene dudas, el botón 💡 **Pista** muestra el versículo.
* Después de responder, lea el **versículo** y el **aprendizaje**.
* **Resultado** al final de cada ronda y un próximo desafío, siempre un poco más grande.
* Las preguntas salen **sin repetir**, y su progreso se guarda en la computadora.
* **4 colores** y modo **claro u oscuro**.
* El botón **Recomendar la app** copia la invitación para pegarla en WhatsApp o en un correo.
* **Texto bíblico:** Reina-Valera 1909 (ortografía actualizada) · Dominio público. Solo se actualizó la ortografía del texto de 1909 (por ejemplo, «fué» pasó a «fue»); las palabras y el sentido no cambiaron. Proyecto: [reina-valera-1909-ortografia-actualizada](https://github.com/RomuloCSR/reina-valera-1909-ortografia-actualizada).
* **Gratis, sin anuncios, sin registro, sin recoger datos y funciona sin internet.**

## Enlaces

* **Juegue en el sitio:** [biblialivre.app.br/preguntas-biblicas](https://www.biblialivre.app.br/preguntas-biblicas/)
* **Preguntas Bíblicas para celular Android:** [preguntas-biblicas-celular-android-apk](https://github.com/RomuloCSR/preguntas-biblicas-celular-android-apk)
* **Preguntas Bíblicas para Windows:** [preguntas-biblicas-windows-app](https://github.com/RomuloCSR/preguntas-biblicas-windows-app)

**¿Encontró un error?** Avise solo por GitHub, en la pestaña [Issues](https://github.com/RomuloCSR/preguntas-biblicas-linux-app/issues). Escriba el libro, la pregunta y lo que está mal.

**Donativos voluntarios al ministerio por PayPal:** rocosari@gmail.com

---

## Para desarrolladores

Todo lo que la app necesita está en este repositorio; no lee nada de otras carpetas.

| Carpeta / archivo | Qué es |
|---|---|
| `ui/` | la pantalla del quiz (HTML, CSS y JavaScript); `ui/dados/perguntas.js` se genera, no lo edite a mano |
| `linux/src/app_linux.c` | la ventana de Linux (GTK 3 + WebKitGTK 4.1) que abre `ui/index.html` |
| `linux/compilar.sh` / `linux/empacotar.sh` | compila `preguntas-biblicas` / genera `release-1.1/PreguntasBiblicas-Linux.tar.gz` |
| `linux/instalar-menu.sh` / `linux/desinstalar.sh` | van en el paquete con el mismo nombre |
| `linux/testar-wslg.sh` | prueba en WSLg: abre cada pantalla, guarda una captura, prueba instalar y desinstalar |
| `dados/preguntas-es/` | las preguntas, un archivo JSON por libro (01-GEN a 66-REV) |
| `dados/site/` | `livros.js` (nombres de los libros) y `todas.js` (pista, referencia y texto del versículo), copiados del sitio |
| `ferramentas/gerar_dados.py` / `ferramentas/conferir_dados.py` | genera / comprueba `ui/dados/perguntas.js` desde `dados/` |
| `ferramentas/gerar-icones.ps1` | copia `ui/imagens/icone.png` a `linux/preguntas-biblicas.png` |
| `ferramentas/teste-sorteio.html` | prueba del sorteo de preguntas y del flujo de la pantalla (ábralo en un navegador) |

**Compilar y comprobar** (en la raíz del repositorio; en Windows por WSL Ubuntu). Necesita una vez:
`sudo apt install -y build-essential pkg-config libwebkit2gtk-4.1-dev`

```powershell
wsl -e sh -c "python3 -B ferramentas/gerar_dados.py && python3 -B ferramentas/conferir_dados.py"
wsl -e bash linux/empacotar.sh
wsl -e bash linux/testar-wslg.sh
```

La comprobación debe decir `RESULTADO: OK, iguais`. El paquete va a `release-1.1/PreguntasBiblicas-Linux.tar.gz` y las capturas a
`release-1.1/_capturas/` (los dos fuera de git). La app guarda sus datos en `~/.local/share/preguntas-biblicas`.

## Licencia

El código y las preguntas están bajo la [GNU GPL v3](LICENSE). Los versículos vienen de un texto de dominio público (Reina-Valera 1909, ortografía actualizada, CC0).
