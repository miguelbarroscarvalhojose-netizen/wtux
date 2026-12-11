<img width="1024" height="1024" alt="image_b1bd6e05" src="https://github.com/user-attachments/assets/bfc08f5d-1430-4ab9-8b07-fc1f53662062" />
<div align="center">

  <img src="COLE_AQUI_O_LINK_DA_SUA_LOGO" alt="WTUX Logo" width="180" />

  <h1>WTUX v0.3.0</h1>

  <p>
    <strong>An independent, minimalist Linux distribution inspired by Gentoo and KISS.</strong>
  </p>

  <p>
    <em>"Don't touch what you don't know."</em>
  </p>

</div>

---

### Philosophy

**WTUX** arrives like **molten metal**, and your computer is the mold.

Instead of shipping a rigid, pre-bloated operating system with hidden layers, WTUX provides a clean, adaptable `x86_64` base meant to be compiled, tuned, and shaped until it fits your exact hardware.

---

### Features (v0.3.0)

* **Package Management:** Multi-category KISS repository (`sys-apps`, `sys-kernel`, `app-misc`, `net-misc`, `x11-base`, `x11-wm`).
* **Minimalist Base:** Linux Kernel `6.12.121`, BusyBox, glibc runtime, and Dropbear SSH.
* **Graphical Environment:** Lightweight X11 (`Xfbdev` / `xorg-server`) with **IceWM** (`startx`).
* **Self-Contained Media:** Hybrid bootable Live ISO (`wtux-x86_64.iso`) bundling the Stage3 tarball (`wtux-stage3.tar.xz`) and installation manual (`/root/INSTALL.txt`).

---

### Repository Layout

```text
wtux/
├── config/       # Kernel & system configuration files
├── docs/         # Documentation and static site files
├── packages/     # Multi-category KISS build recipes
├── scripts/      # Stage3, initramfs, and hybrid ISO builders
└── run-wtux*.sh  # QEMU testing helpers (serial & GUI)
```

---

### Quick Start (QEMU)

```sh
# Build Stage3, initramfs, and bootable ISO
./scripts/build-stage3.sh
./scripts/build-initramfs.sh
./scripts/build-iso.sh

# Boot the LiveCD in QEMU with graphical framebuffer
./run-wtux-gui.sh
```

Inside the live environment:

```sh
kiss l        # List installed packages
kiss s "*"    # Search repository packages
startx        # Launch IceWM
```

---

### Downloads & Releases

Grab the latest `wtux-x86_64.iso`, `wtux-stage3.tar.xz`, and SHA-256 checksums from the **Releases** section on the right.
---

<div align="center">
  <strong>Languages / Idiomas:</strong>
  <a href="README.md">English</a> •
  <a href="README.pt-BR.md">Português (Brasil)</a> •
  <a href="README.es.md">Español</a>
</div>
