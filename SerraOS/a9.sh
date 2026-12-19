#!/bin/bash
set -eu
cd "$(dirname "$0")"
args='console=ttyAMA0 rdinit=/init panic=-1 earlycon=pl011,0x10009000'
if [ "${1:-}" = menu ]; then args="$args serra.menu quiet"; fi
if [ "${1:-}" = test ]; then args="$args serra.test"; fi
case "${1:-}" in criar|conferir) args="$args serra.test serra.ram=$1" ;; esac
exec qemu-system-arm -machine vexpress-a9 -cpu cortex-a9,neon=off,vfp-d32=off -audio none -dtb build/virt-a9.dtb -m 512M -smp 1 -nic none -nodefaults -display none -serial stdio -monitor none -no-reboot -kernel build/vmlinuz-lts -initrd build/serra.cpio.gz -append "$args"
