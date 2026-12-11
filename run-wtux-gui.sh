#!/bin/sh
# run-wtux-gui.sh - inicia o LiveCD WTUX no QEMU com janela gráfica e framebuffer (/dev/fb0)
exec qemu-system-x86_64 \
  -kernel "$HOME/wtux/build/wtux-bzImage" \
  -initrd "$HOME/wtux/build/wtux-initramfs.cpio.gz" \
  -m 512M \
  -smp 2 \
  -vga std \
  -netdev user,id=net0 \
  -device e1000,netdev=net0 \
  -append "console=tty1 quiet"
