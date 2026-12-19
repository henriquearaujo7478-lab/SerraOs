#!/bin/bash
set -eu
cd "$(dirname "$0")"
lab="$PWD/../../work/os/usr"
if ! command -v qemu-system-arm >/dev/null && [ -x "$lab/bin/qemu-system-arm" ]; then
  export PATH="$lab/bin:$PATH" LD_LIBRARY_PATH="$lab/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
fi
command -v qemu-system-arm >/dev/null || { echo "Instale qemu-system-arm no Linux para executar a placa virtual."; exit 1; }
exec bash a9.sh menu
