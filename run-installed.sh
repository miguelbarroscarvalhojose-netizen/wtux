#!/bin/sh
# run-installed.sh - inicia o WTUX instalado (build/wtux-hd.qcow2) no QEMU.
# Usa KVM para desempenho nativo (Ryzen 7).
set -eu

TOP=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DISK="$TOP/build/wtux-hd.qcow2"

exec qemu-system-x86_64 \
  -enable-kvm \
  -cpu host \
  -m 2G \
  -smp 4 \
  -drive file="$DISK",format=qcow2,if=virtio \
  -vga virtio \
  -display gtk \
  -netdev user,id=net0 \
  -device virtio-net-pci,netdev=net0 \
  -name "WTUX 0.2.0" \
  "$@"
