#!/bin/bash
set -eu
cd "$(dirname "$0")"
args='console=ttyAMA0 rdinit=/init panic=-1 quiet'
if [ "${1:-}" = test ]; then args="$args serra.test"; fi
exec qemu-system-arm -machine virt -cpu cortex-a15 -m 512M -smp 1 -nic none -nodefaults -display none -serial stdio -monitor none -no-reboot -kernel build/vmlinuz-lts -initrd build/serra.cpio.gz -append "$args"
