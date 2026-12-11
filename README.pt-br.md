<div align="center">

  <img src="docs/logo.png" alt="WTUX Logo" width="180" />

  <h1>WTUX v0.3.0</h1>

  <p>
    <strong>Uma distribuição Linux independente e minimalista inspirada no Gentoo e no KISS.</strong>
  </p>

  <p>
    <em>"Não mexa no que você não sabe."</em>
  </p>

  <p>
    <a href="README.md">English</a> •
    <strong>Português (Brasil)</strong> •
    <a href="README.es.md">Español</a>
  </p>

</div>

---

### Filosofia

O **WTUX** chega como **metal derretido**, e o seu computador é o molde.

Em vez de entregar um sistema rígido, pesado e cheio de camadas escondidas, o WTUX oferece uma base `x86_64` limpa e adaptável, feita para ser compilada, otimizada e moldada até se encaixar perfeitamente no seu hardware.

---

### Recursos (v0.3.0)

* **Gerenciamento de Pacotes:** Repositório KISS multi-categoria (`sys-apps`, `sys-kernel`, `app-misc`, `net-misc`, `x11-base`, `x11-wm`).
* **Base Minimalista:** Kernel Linux `6.12.121`, BusyBox, glibc runtime e servidor SSH Dropbear.
* **Ambiente Gráfico:** Servidor X11 leve (`Xfbdev` / `xorg-server`) com **IceWM** (`startx`).
* **Mídia Autocontida:** Live ISO híbrida bootável (`wtux-x86_64.iso`) já embutindo o tarball Stage3 (`wtux-stage3.tar.xz`) e o manual de instalação (`/root/INSTALL.txt`).

---

### Estrutura do Repositório

```text
wtux/
├── config/       # Arquivos de configuração do Kernel e do sistema
├── docs/         # Documentação, logo e site estático
├── packages/     # Receitas de compilação KISS multi-categoria
├── scripts/      # Scripts geradores do Stage3, initramfs e ISO híbrida
└── run-wtux*.sh  # Scripts de teste no QEMU (serial e gráfico)
```

---

### Início Rápido (QEMU)

```sh
# Gerar Stage3, initramfs e ISO bootável
./scripts/build-stage3.sh
./scripts/build-initramfs.sh
./scripts/build-iso.sh

# Iniciar o LiveCD no QEMU com framebuffer gráfico
./run-wtux-gui.sh
```

Dentro do ambiente ao vivo:

```sh
kiss l        # Listar pacotes instalados
kiss s "*"    # Buscar pacotes no repositório
startx        # Iniciar o IceWM
```

---

### Downloads & Releases

Baixe a última versão do `wtux-x86_64.iso`, `wtux-stage3.tar.xz` e os checksums SHA-256 na seção **Releases** à direita.

---

<div align="center">
  <strong>Languages / Idiomas:</strong>
  <a href="README.md">English</a> •
  <strong>Português (Brasil)</strong> •
  <a href="README.es.md">Español</a>
</div>
