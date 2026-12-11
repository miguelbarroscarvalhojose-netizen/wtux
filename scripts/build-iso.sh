#!/bin/sh
# build-iso.sh - gera iso/wtux-x86_64.iso (BIOS + UEFI) com GRUB.
#
# Requer: grub-mkrescue, xorriso, mtools, kernel e initramfs ja construidos.
set -eu

TOP=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
KERNEL=${KERNEL:-"$TOP/build/wtux-bzImage"}
INITRD=${INITRD:-"$TOP/build/wtux-initramfs.cpio.gz"}
STAGE3=${STAGE3:-"$TOP/stage3/x86_64/wtux-stage3.tar.xz"}
ISO="$TOP/iso/wtux-x86_64.iso"
ROOT="$TOP/build/iso-root"

[ -f "$KERNEL" ] || { echo "erro: kernel ausente ($KERNEL)" >&2; exit 1; }

# Garante que o initramfs reflita o rootfs atual.
sh "$TOP/scripts/build-initramfs.sh"

rm -rf "$ROOT"
mkdir -p "$ROOT/boot/grub" "$TOP/iso"
cp "$KERNEL" "$ROOT/boot/wtux-bzImage"
cp "$INITRD" "$ROOT/boot/wtux-initramfs.cpio.gz"
cp "$TOP/config/grub.cfg" "$ROOT/boot/grub/grub.cfg"
cp "$TOP/rootfs/root/INSTALL.txt" "$ROOT/INSTALL.txt"
[ -f "$STAGE3" ] && cp "$STAGE3" "$ROOT/wtux-stage3.tar.xz"

echo "gerando $ISO ..."
grub-mkrescue -o "$ISO" "$ROOT" -- -volid WTUX

( cd "$TOP/iso" && sha256sum wtux-x86_64.iso > wtux-x86_64.iso.sha256 )

echo "iso: $ISO ($(wc -c < "$ISO") bytes)"
cat "$TOP/iso/wtux-x86_64.iso.sha256"
