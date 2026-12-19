#!/usr/bin/env bash
# aplicar_serra.sh - cria a camada de instalacao em uma branch nova
set -euo pipefail

cd "$(dirname "$0")"
[ -d .git ] || { echo "rode dentro do clone do SerraOs"; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "arvore suja, commite ou descarte antes"; exit 1; }
BR=serra/instalacao
git switch -c "$BR"

mkdir -p tools sonda docs

cat > tools/analisar_epk.py <<'PY'
#!/usr/bin/env python3
"""Analise somente-leitura de pacote .epk. Nao escreve nada."""
import argparse, hashlib, math, sys

MAGICS = {
    b"EPK1": "magic EPK1", b"EPK2": "magic EPK2", b"EPK3": "magic EPK3",
    b"\x1f\x8b": "gzip", b"\xfd7zXZ": "xz", b"BZh": "bzip2",
    b"hsqs": "squashfs LE", b"sqsh": "squashfs BE", b"\x28\xcd\x3d\x45": "cramfs",
    b"\x27\x05\x19\x56": "uImage U-Boot", b"\xd0\x0d\xfe\xed": "FDT/DTB",
    b"ANDROID!": "android boot", b"\x7fELF": "ELF", b"UBI#": "UBI",
    b"\x5d\x00\x00": "lzma", b"\x02\x21\x4c\x18": "lz4", b"SECURED": "texto SECURED",
}
CH = 65536

def ent(b):
    if not b: return 0.0
    c = [0] * 256
    for x in b: c[x] += 1
    n = len(b)
    return -sum((k / n) * math.log2(k / n) for k in c if k)

def cls(e):
    if e >= 7.9: return "CIFRADO/COMPRIMIDO"
    if e >= 7.0: return "denso"
    if e >= 5.0: return "misto"
    return "estruturado/texto"

def main():
    p = argparse.ArgumentParser()
    p.add_argument("epk")
    a = p.parse_args()
    h = hashlib.sha256(); total = 0; regs = []; mags = []; head = b""
    with open(a.epk, "rb") as f:
        while True:
            b = f.read(CH)
            if not b: break
            if total < 262144: head += b
            h.update(b)
            e = ent(b); c = cls(e)
            if regs and regs[-1][2] == c: regs[-1][1] += len(b)
            else: regs.append([total, len(b), c, e])
            for m, d in MAGICS.items():
                i = b.find(m)
                while i != -1:
                    mags.append((total + i, d)); i = b.find(m, i + 1)
            total += len(b)
    print(f"arquivo : {a.epk}")
    print(f"tamanho : {total}")
    print(f"sha256  : {h.hexdigest()}")
    print("\n== mapa de entropia ==")
    for off, ln, c, e in regs:
        if ln >= 4096 or off == 0:
            print(f"0x{off:08x}  {ln:>10}  {e:4.2f}  {c}")
    print("\n== magics ==")
    for off, d in mags[:80]: print(f"0x{off:08x}  {d}")
    if len(mags) > 80: print(f"... +{len(mags)-80}")
    print("\n== strings do cabecalho ==")
    cur = b""; ini = 0
    for i, x in enumerate(head):
        if 32 <= x < 127:
            if not cur: ini = i
            cur += bytes([x])
        else:
            if len(cur) >= 6: print(f"0x{ini:08x}  {cur.decode('ascii')}")
            cur = b""
    print("\n== candidatos a assinatura ==")
    for off, ln, c, e in regs:
        if c == "CIFRADO/COMPRIMIDO" and off < 1048576 and 128 <= ln <= 8192:
            print(f"0x{off:08x}  {ln} bytes  entropia {e:.2f}")
    print("\n== alinhamento do primeiro payload ==")
    for off, d in mags:
        if d not in ("magic EPK1", "magic EPK2", "magic EPK3", "texto SECURED"):
            print(f"{d} em 0x{off:x} (mod 4096 = {off % 4096}, mod 131072 = {off % 131072})")
            break
    print("\n== leitura ==")
    print("assinatura antes do payload  -> cobertura local, header+assinatura preservaveis")
    print("ultimos 256 bytes densos     -> cobertura total do arquivo")
    print("tudo denso a partir de 0x400 -> payload cifrado")
    print("comparar com binwalk -e e epk2extract; divergencia = formato nao padrao")

if __name__ == "__main__":
    sys.exit(main())
PY

cat > sonda/install.sh <<'SH'
#!/bin/sh
# sonda Serra - somente leitura. Nao altera flash nem configuracao.
log=
for m in $(awk '$3=="vfat"||$3=="msdos"||$3=="exfat"{print $2}' /proc/mounts); do
    if [ -w "$m" ]; then log="$m/serra_sonda.log"; break; fi
done
[ -n "$log" ] || log=/tmp/serra_sonda.log
exec >>"$log" 2>&1
echo "=== inicio $(date 2>/dev/null) ==="
grep -E '^(Uid|Gid)' /proc/self/status
echo "--- identidade ---"
cat /proc/version; uname -a; cat /proc/cpuinfo; cat /proc/cmdline
tr -d '\000' </proc/device-tree/model 2>/dev/null || echo "sem device-tree"
echo "--- memoria ---"
grep -E 'MemTotal|MemAvailable' /proc/meminfo
echo "--- montagens ---"
cat /proc/mounts; df -h
echo "--- armazenamento ---"
cat /proc/mtd 2>/dev/null; cat /proc/partitions; ls -l /dev/block 2>/dev/null
echo "--- raiz ---"
ls -la /; ls -la /etc; ls -la /etc/init.d 2>/dev/null
echo "--- aplicativos ---"
for d in /lgapps /mnt/lgapps /usr/lgapps /var/lgapps /home/lgapps; do
    echo "## $d"; ls -la "$d" 2>/dev/null; ls -la "$d/installed" 2>/dev/null
done
echo "--- entrada e console ---"
ls -l /dev/input 2>/dev/null; ls /sys/class/tty 2>/dev/null | tr '\n' ' '; echo
echo "--- processos ---"
ps 2>/dev/null || ls /proc | grep -E '^[0-9]+$'
echo "--- ferramentas ---"
for b in busybox devmem mtd_debug flash_erase flashcp insmod rmmod ipkg opkg lua python python3 tar wget curl nc scp; do
    command -v "$b" >/dev/null 2>&1 && echo "TEM $b"
done
echo "--- kernel recente ---"
dmesg 2>/dev/null | tail -40
sync
echo "=== fim ==="
cp "$log" /tmp/serra_sonda_ultima.log 2>/dev/null
SH

cat > docs/INSTALACAO.md <<'MD'
# Instalação • portões de risco

Nenhum passo grava flash sem prova do anterior. Abortar no primeiro desvio.

## Portão 0 • recuperação (obrigatório antes de tudo)

Prova que a TV aceita EPK por USB forçado, usando o arquivo oficial intacto.

1. Pendrive FAT32, MBR, partição única. Copiar o .epk oficial para `LG_DTV/`.
2. TV fora da tomada, pendrive inserido, segurar power no corpo da TV e reconectar.
3. Observar se entra em atualização. Versão igual pode ou não gerar oferta — recusa não é falha.
4. Repetir sem pendrive e confirmar retorno ao normal.

Registrar: entrou em update? concluiu? voltou sozinha?

- Funcionou → portões 1 a 4 liberados.
- Falhou 3 vezes → parar no portão 3, nada de rootfs.

## Portão 1 • install.sh

Copiar `sonda/install.sh` para a raiz do pendrive. Ligar, esperar 60 s, desligar, ler
`serra_sonda.log` no PC. Repetir com o arquivo em `LG_DTV/install.sh`.
Log ausente = sem execução automática. Anotar e seguir para o portal.

## Portão 2 • InStart

Segurar Settings no painel por ~5 s. Senha 0000, depois 0413.
Somente leitura: versão, contadores, Developer Mode, Hotel Mode.

## Portão 3 • extração

`binwalk -e` e `epk2extract` em cópia. Rodar `tools/analisar_epk.py`.

| Pergunta | Resposta |
|---|---|
| Assinatura cobre header ou arquivo? | |
| Payload cifrado? | |
| Onde ficam kernel e rootfs? | |
| Partições e ordem de boot? | |

Assinatura local + payload em claro = EPK modificado viável.
Assinatura total = rootfs secundária sem tocar no EPK.

## Portão 4 • initramfs com kernel da LG

Extrair o kernel do EPK, initramfs próprio, teste por rede ou partição de dados.
Aceite: painel, HDMI, áudio, controle, retorno ao NetCast.

## Regras

- Uma variável por teste.
- Nunca regravar bootloader antes do portão 0 confirmado.
- Fotografar todos os ajustes antes.
- Cópia do EPK oficial fora do pendrive de trabalho.
MD

python3 - <<'PY'
from pathlib import Path
p = Path("SerraOS/src/init"); s = p.read_text()
def rep(a, b):
    global s
    assert a in s, a
    s = s.replace(a, b, 1)
rep('exec </dev/console >/dev/console 2>&1',
    'con=\n'
    'for c in /dev/ttyS0 /dev/ttyS1 /dev/ttyAMA0 /dev/ttyMT0; do\n'
    '    [ -e "$c" ] && { con=$c; break; }\n'
    'done\n'
    '[ -n "$con" ] || con=/dev/console\n'
    'exec <"$con" >"$con" 2>&1')
rep('echo "Placa: $(tr -d \'\\000\' </proc/device-tree/model)"',
    'model=$(tr -d \'\\000\' </proc/device-tree/model 2>/dev/null)\n'
    '[ -n "$model" ] || model=desconhecido\n'
    'echo "Placa: $model"')
rep('[ -e /sys/class/tty/ttyAMA0 ] || fail console\n', '')
rep('\npoweroff -f\nfi', '\npoweroff || poweroff -f\nfi')
p.write_text(s)
print("init: patch aplicado")
PY

chmod +x tools/analisar_epk.py sonda/install.sh
python3 -m py_compile tools/analisar_epk.py
sh -n sonda/install.sh
git add tools sonda docs SerraOS/src/init
git commit -m "instalacao: sonda install.sh, analisador de EPK, portoes e init portavel"
echo
echo "branch pronta: $BR"
echo "envie com:  git push -u origin $BR"
