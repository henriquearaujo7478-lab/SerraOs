#!/bin/bash
set -eu
cd "$(dirname "$0")"
for fase in 1 2; do
 log="menu-$fase.log"
 : > "$log"
 {
   for tentativa in {1..600}; do
     if grep -q 'Escolha e pressione' "$log"; then
       printf '1\n\n2\n\n3\n\n4\n\n4\n\n0\n'
       break
     fi
     sleep .1
   done
 } | timeout 80 bash iniciar.sh > "$log" 2>&1
 for texto in "SERRA_BOOT_OK" "MemFree" "HDMI RX" "SERRA_CONTROLE_OK" "Marcador criado" "Marcador desta" "Encerrando SerraOS" "Power down"; do
    grep -F "$texto" "$log"
 done
 mapfile -t ids < <(grep -Eo '[0-9a-f]{8}-[0-9a-f-]{27}' "$log")
 [[ ${#ids[@]} == 2 && ${ids[0]} == "${ids[1]}" && ${ids[0]} != "${anterior:-}" ]]
 anterior=${ids[0]}
done
echo SERRA_MENU_OK
