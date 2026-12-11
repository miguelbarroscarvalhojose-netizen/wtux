#!/usr/bin/env bash
set -e

KERNEL_VER="6.12.121"
BUSYBOX_VER="1.36.1"
WORK_DIR="$HOME/wtux"

K_HOST="cdn.kernel.org"
K_PATH="pub/linux/kernel/v6.x/linux-${KERNEL_VER}.tar.xz"
B_HOST="busybox.net"
B_PATH="downloads/busybox-${BUSYBOX_VER}.tar.bz2"

echo "=== [1/6] Criando estrutura do wtux em $WORK_DIR ==="
mkdir -p "$WORK_DIR"/{src,build,rootfs}
cd "$WORK_DIR/src"

echo "=== [2/6] Baixando Kernel Linux $KERNEL_VER e BusyBox $BUSYBOX_VER ==="
[ ! -f "linux-${KERNEL_VER}.tar.xz" ] && wget --show-progress "https://${K_HOST}/${K_PATH}"
[ ! -f "busybox-${BUSYBOX_VER}.tar.bz2" ] && wget --show-progress "https://${B_HOST}/${B_PATH}"

echo "=== [3/6] Extraindo fontes ==="
[ ! -d "linux-${KERNEL_VER}" ] && tar -xf "linux-${KERNEL_VER}.tar.xz"
[ ! -d "busybox-${BUSYBOX_VER}" ] && tar -xf "busybox-${BUSYBOX_VER}.tar.bz2"

echo "=== [4/6] Configurando e compilando o Kernel (isso leva alguns minutos) ==="
cd "$WORK_DIR/src/linux-${KERNEL_VER}"
make defconfig
make -j$(nproc) bzImage
cp arch/x86/boot/bzImage "$WORK_DIR/build/wtux-bzImage"

echo "=== [5/6] Configurando e compilando BusyBox estático ==="
cd "$WORK_DIR/src/busybox-${BUSYBOX_VER}"
make defconfig
sed -i 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' .config
sed -i 's/CONFIG_TC=y/# CONFIG_TC is not set/' .config
make -j$(nproc)
make CONFIG_PREFIX="$WORK_DIR/rootfs" install

echo "=== [6/6] Montando identidade do wtux e empacotando initramfs ==="
cd "$WORK_DIR/rootfs"
mkdir -p proc sys dev etc tmp root var/log

echo "wtux" > etc/hostname
cat << 'OSREL' > etc/os-release
NAME="wtux"
VERSION="0.1-seco"
ID=wtux
PRETTY_NAME="wtux 0.1 (Seco no Osso)"
OSREL

cat << 'INIT' > init
#!/bin/sh
mount -t proc none /proc
mount -t sysfs none /sys
mount -t devtmpfs none /dev

hostname -F /etc/hostname
clear
cat << 'BANNER'
=========================================
          _               
__      _| |_ _   ___  __ 
\ \ /\ / / __| | | \ \/ / 
 \ V  V /| |_| |_| |>  <  
  \_/\_/  \__|\__,_/_/\_\ 
                          
  wtux 0.1 - Linux seco no osso
=========================================
BANNER

export PS1='[\u@wtux \W]# '
exec setsid cttyhack /bin/sh
INIT

chmod +x init

find . -print0 | cpio --null -ov --format=newc | gzip -9 > "$WORK_DIR/build/wtux-initramfs.cpio.gz"

cat << 'RUN' > "$WORK_DIR/run-wtux.sh"
#!/usr/bin/env bash
qemu-system-x86_64 \
  -kernel "$HOME/wtux/build/wtux-bzImage" \
  -initrd "$HOME/wtux/build/wtux-initramfs.cpio.gz" \
  -m 512M \
  -append "console=ttyS0 quiet" \
  -nographic
RUN
chmod +x "$WORK_DIR/run-wtux.sh"

echo "=== PRONTO! Para ligar o wtux, rode: ~/wtux/run-wtux.sh ==="
