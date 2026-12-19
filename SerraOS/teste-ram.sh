#!/bin/bash
set -eu
cd "$(dirname "$0")"
for fase in criar conferir; do
  log="ram-$fase.log"
  timeout 30 bash a9.sh "$fase" > "$log" 2>&1
  grep -q SERRA_RAM_OK "$log"
  grep SERRA_CONTROLE_OK "$log"
  grep -q SERRA_TEST_OK "$log"
  if [ "$fase" = criar ]; then
    grep SERRA_POWER_NEGATIVOS_OK "$log"
    grep SERRA_POWER_PRESS_OK "$log"
    grep "Power down" "$log"
  fi
  case "$fase" in criar) prefixo="Criado e lido";; conferir) prefixo=Ausente;; esac
  for dir in /run /tmp /etc; do
    grep -F "$prefixo $dir/serra-sessao" "$log"
  done
done
echo SERRA_CICLO_RAM_OK
