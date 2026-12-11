<div align="center">

  <img src="docs/logo.png" alt="WTUX Logo" width="180" />

  <h1>WTUX v0.3.0</h1>

  <p>
    <strong>Una distribución Linux independiente y minimalista inspirada en Gentoo y KISS.</strong>
  </p>

  <p>
    <em>"No toques lo que no sabes."</em>
  </p>

  <p>
    <a href="README.md">English</a> •
    <a href="README.pt-BR.md">Português (Brasil)</a> •
    <strong>Español</strong>
  </p>

</div>

---

### Filosofía

**WTUX** llega como **metal fundido**, y tu computadora es el molde.

En lugar de ofrecer un sistema rígido y sobrecargado con capas ocultas, WTUX proporciona una base `x86_64` limpia y adaptable, diseñada para ser compilada, optimizada y moldeada hasta adaptarse perfectamente a tu hardware.

---

### Características (v0.3.0)

* **Gestión de Paquetes:** Repositorio KISS multicategoría (`sys-apps`, `sys-kernel`, `app-misc`, `net-misc`, `x11-base`, `x11-wm`).
* **Base Minimalista:** Kernel Linux `6.12.121`, BusyBox, glibc runtime y servidor SSH Dropbear.
* **Entorno Gráfico:** Servidor X11 ligero (`Xfbdev` / `xorg-server`) con **IceWM** (`startx`).
* **Medio Autocontenido:** Live ISO híbrida arrancable (`wtux-x86_64.iso`) que incluye el tarball Stage3 (`wtux-stage3.tar.xz`) y el manual de instalación (`/root/INSTALL.txt`).

---

### Estructura del Repositorio

```text
wtux/
├── config/       # Archivos de configuración del Kernel y del sistema
├── docs/         # Documentación, logotipo y sitio estático
├── packages/     # Recetas de compilación KISS multicategoría
├── scripts/      # Scripts generadores de Stage3, initramfs e ISO híbrida
└── run-wtux*.sh  # Scripts de prueba en QEMU (serial y gráfico)
```

---

### Inicio Rápido (QEMU)

```sh
# Generar Stage3, initramfs e ISO arrancable
./scripts/build-stage3.sh
./scripts/build-initramfs.sh
./scripts/build-iso.sh

# Arrancar el LiveCD en QEMU con framebuffer gráfico
./run-wtux-gui.sh
```

Dentro del entorno en vivo:

```sh
kiss l        # Listar paquetes instalados
kiss s "*"    # Buscar paquetes en el repositorio
startx        # Iniciar IceWM
```

---

### Descargas y Versiones

Descarga la última versión de `wtux-x86_64.iso`, `wtux-stage3.tar.xz` y las sumas SHA-256 en la sección **Releases** a la derecha.

---

<div align="center">
  <strong>Languages / Idiomas:</strong>
  <a href="README.md">English</a> •
  <a href="README.pt-BR.md">Português (Brasil)</a> •
  <strong>Español</strong>
</div>
