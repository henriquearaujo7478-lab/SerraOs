# SerraOS

Protótipo Linux ARMv7 e interface para NetCast. O alvo Linux testado é QEMU VExpress-A9. A compatibilidade com LG 47LM6200-SA permanece sem validação.

## Estrutura
- SerraOS/ contém os fontes nativos, scripts e testes.
- USBApps/ e WebContent/ contêm a interface e seu gerador.
- SerraTV/ contém o menu e o código de hospedagem.
- docs/ reúne as pesquisas de firmware e NetCast.

Leia SerraOS/README.md para dependências e compilação. O kernel e o BusyBox são baixados pelo script de fontes externos. Os drivers proprietários da LG não estão incluídos.

Este projeto não é firmware instalável na TV.
