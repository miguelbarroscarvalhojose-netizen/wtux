#!/bin/sh
# run-wtux.sh - inicia o LiveCD WTUX no QEMU (console serial).
# NIC e1000 em rede NAT do usuario para validar o DHCP.
exec qemu-system-x86_64 \
  -kernel "$HOME/wtux/build/wtux-bzImage" \
  -initrd "$HOME/wtux/build/wtux-initramfs.cpio.gz" \
  -m 512M \
  -smp 2 \
  -netdev user,id=net0 \
  -device e1000,netdev=net0 \
  -append "console=ttyS0 quiet" \
  -nographic
