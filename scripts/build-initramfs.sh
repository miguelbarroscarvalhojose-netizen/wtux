#!/bin/sh
# build-initramfs.sh - empacota rootfs/ em build/wtux-initramfs.cpio.gz
# Nao altera rootfs/. Uso: scripts/build-initramfs.sh [raiz] [saida]
set -eu

TOP=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
ROOT=${1:-"$TOP/rootfs"}
OUT=${2:-"$TOP/build/wtux-initramfs.cpio.gz"}

[ -x "$ROOT/init" ] || { echo "erro: $ROOT/init ausente ou nao executavel" >&2; exit 1; }

mkdir -p "$(dirname -- "$OUT")"
cd "$ROOT"
find . -print0 | cpio --null -o --format=newc -R 0:0 2>/dev/null | gzip -9 > "$OUT"
echo "initramfs: $OUT ($(wc -c < "$OUT") bytes)"
