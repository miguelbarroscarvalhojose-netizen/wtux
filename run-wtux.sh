#!/usr/bin/env bash
qemu-system-x86_64 \
  -kernel "$HOME/wtux/build/wtux-bzImage" \
  -initrd "$HOME/wtux/build/wtux-initramfs.cpio.gz" \
  -m 512M \
  -append "console=ttyS0 quiet" \
  -nographic
