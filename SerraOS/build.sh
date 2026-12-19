#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
cd build
base=https://dl-cdn.alpinelinux.org/alpine/v3.22
[ -f vmlinuz-lts ] || curl -fsSL "$base/releases/armv7/netboot/vmlinuz-lts" -o vmlinuz-lts
[ -f bb.apk ] || curl -fsSL "$base/main/armv7/busybox-static-1.37.0-r21.apk" -o bb.apk
[ -f a9.dtb ] || curl -fsSL "$base/releases/armv7/netboot/dtbs-lts/vexpress-v2p-ca9.dtb" -o a9.dtb
sha256sum -c ../SHA256SUMS
d=$(mktemp -d)
mkdir -p "$d"/{bin,dev,sys,proc,run,tmp,etc,sbin}
bsdtar -xOf bb.apk bin/busybox.static > "$d/bin/busybox"
cp ../src/init "$d/init"
cp ../src/serra "$d/bin/serra"
cp ../src/check-tv "$d/bin/check-tv"
clang --target=armv7-linux-gnueabi -mcpu=cortex-a9 -c ../src/power.S -o power.o
ld.lld -static -s -o "$d/bin/serra-power" power.o
cp ../src/test-power "$d/bin/test-power"
clang --target=armv7-linux-gnueabi -mcpu=cortex-a9 -mfloat-abi=soft -marm -Os -ffreestanding -fomit-frame-pointer -fno-stack-protector -Wall -Werror -c ../src/controle.c -o controle.o
ld.lld -static -s -o "$d/bin/serra-controle" controle.o
cp ../src/test-controle "$d/bin/test-controle"
cp ../src/menu "$d/bin/menu"
chmod 755 "$d" "$d/init" "$d/bin/"*
(cd "$d"; find . -print0 | sort -z | cpio --null -o -H newc --owner=0:0) | gzip -n > serra.cpio.gz
# Somente a placa virtual VExpress: referência fixa de 1 MHz para o SP804.
dtc -q -I dtb -O dts a9.dtb > base.dts
sed '/timer@1[12]000 {/,/};/s/clocks = .*/clocks = <0x04 0x04 0x05>;/' base.dts | dtc -q -I dts -O dtb -o virt-a9.dtb
