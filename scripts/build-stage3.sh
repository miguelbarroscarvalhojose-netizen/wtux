#!/bin/sh
# build-stage3.sh - gera o tarball oficial Stage3 x86_64.
#
# Os arquivos sao gravados com owner/grupo 0 (root) sem exigir privilegios,
# para que a extracao no sistema instalado resulte em permissoes corretas.
set -eu

TOP=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
ARCH=${ARCH:-x86_64}
ROOT=${1:-"$TOP/rootfs"}
OUTDIR="$TOP/stage3/$ARCH"
OUT="$OUTDIR/wtux-stage3.tar.xz"

[ -x "$ROOT/usr/bin/kiss" ] || { echo "erro: KISS ausente em $ROOT/usr/bin" >&2; exit 1; }

# Estrutura minima esperada em um sistema instalavel.
for d in boot dev etc home mnt media opt proc root run srv sys tmp \
         usr/bin usr/sbin usr/lib usr/local/bin usr/local/sbin usr/local/lib \
         var/cache var/lib var/log var/spool var/tmp \
         var/db/kiss/installed var/db/kiss/choices var/db/kiss/repo \
         etc/kiss/repo; do
    mkdir -p "$ROOT/$d"
done

# Normaliza permissoes (nao toca em conteudo, apenas modo).
find "$ROOT" -type d -exec chmod 755 {} +
find "$ROOT/etc" -type f -exec chmod 644 {} +
chmod 600 "$ROOT/etc/shadow"
find "$ROOT/root" -type f -exec chmod 644 {} +
chmod 700 "$ROOT/root"
find "$ROOT/etc/kiss/repo" -type f -name build -exec chmod 755 {} +

for f in "$ROOT/init" "$ROOT/bin/busybox" "$ROOT/usr/bin/kiss" \
         "$ROOT/usr/share/udhcpc/default.script"; do
    [ -e "$f" ] && chmod 755 "$f"
done
find "$ROOT/etc/init.d" -type f -exec chmod 755 {} +

mkdir -p "$OUTDIR"
echo "empacotando $ROOT -> $OUT"
tar -C "$ROOT" --numeric-owner --owner=0 --group=0 --sort=name \
    -cJf "$OUT" .

( cd "$OUTDIR" && sha256sum wtux-stage3.tar.xz > SHA256SUMS )

echo "stage3: $OUT ($(wc -c < "$OUT") bytes)"
cat "$OUTDIR/SHA256SUMS"
