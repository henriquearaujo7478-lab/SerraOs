# Serra OS • protótipo Linux ARM de bancada

Alvo executável atual: QEMU Versatile Express A9, um núcleo, 512 MiB, sem disco ou rede. O alvo secundário virt usa Cortex-A15. A memória é uma escolha de teste. Não é firmware LG. Não copiar para LG_DTV nem gravar na TV.

## Reproduzir em Linux

Requer Clang com alvo ARM, ld.lld, Bash, curl, sha256sum, bsdtar, cpio, gzip, dtc e qemu-system-arm. Testado com QEMU 11.1.4. O ZIP inclui scripts, fontes do ambiente e logs. O build baixa os binários externos do [Alpine Linux ARMv7](https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/armv7/netboot/) e o [BusyBox estático](https://dl-cdn.alpinelinux.org/alpine/v3.22/main/armv7/). Os hashes locais fixam os arquivos testados. Se o espelho trocar uma versão, o build interrompe. Não ignore diferenças.

    bash build.sh
    bash a9.sh test
    bash a9.sh

O teste imprime SERRA_BOOT_OK e SERRA_TEST_OK antes de desligar. No console interativo, use serra status, serra dispositivos e serra desligar. bash run.sh test exercita o segundo alvo. O initramfs está em build/serra.cpio.gz. O kernel Linux 6.12.115 é pré-compilado pelo Alpine. O código próprio é o processo inicial, comandos, montagem, preparação da descrição virtual e testes. O console é administrativo e isolado para desenvolvimento. Os dados somem ao desligar.

O DTB de referência do Alpine não inicializou os temporizadores SP804 no teste. O script usa o clock fixo de 1 MHz do mesmo DTB nos dois temporizadores da placa virtual. Os identificadores numéricos só valem para o arquivo verificado. Não reutilizar esse DTB na LG.

## O que sabemos da 47LM6200-SA

O pacote LG 06.04.04 aponta para MT5369. O [Kconfig MediaTek divulgado em código de origem Sony](https://github.com/p0i5k/linux-3.10.27/blob/master/arch/arm/mach-mt53xx/Kconfig#L38-L48) indica Cortex-A9 de um núcleo, CPU_V7 e código compartilhado com MT5396. O [outro repositório](https://github.com/yath/mediatek-linux-3.10/blob/master/arch/arm/mach-mt53xx/Kconfig#L38-L48) tem Kconfig idêntico, portanto não constitui confirmação independente. Esses arquivos não identificam a LJ22E. Não se confirmou a revisão da placa física. O Linux do Alpine não é o kernel da LG.

O ambiente de console não integra a interface web, aceleração, HDMI, controle remoto, som, sintonizador ou painel da LG. Um boot no QEMU testa a CPU virtual e o ambiente inicial. Não valida periféricos, bootloader ou restauração da TV. Não foi localizado um pacote completo de suporte da LJ22E para a revisão brasileira.

## Próxima dependência verificável

[Consulta de código aberto à LG](https://opensource.lge.com/inquiry). Texto sugerido, não enviado:

Solicito o código-fonte correspondente aos componentes de software livre da LG 47LM6200-SA brasileira, plataforma GP4, versão 06.04.04, revisão 85331, identificada no pacote como mtk5369_A1. Poderiam fornecer o kernel Linux com patches e configuração, arquivos de suporte à placa LJ22E, scripts de compilação, versões das ferramentas e drivers disponíveis sob licenças abertas? Se houver um pacote compartilhado com outros modelos, peço a indicação do arquivo e da configuração que correspondem à variante SA.

Separadamente, consultar o [suporte do produto](https://www.lg.com/br/suporte/suporte-ao-producto/cs-47LM6200.AWZ/) sobre recuperação documentada depois de uma falha de inicialização. Sem essa confirmação, manter os testes na emulação.

## Sessão descartável no Cortex-A9 virtual

Após bash build.sh, execute bash teste-ram.sh com GNU timeout. Dois processos QEMU independentes usam o mesmo kernel e initramfs, sem disco. O primeiro grava e relê marcadores em /etc (raiz em memória), /run e /tmp (tmpfs). O segundo exige a ausência dos três. Os logs ram-criar.log e ram-conferir.log ficam no computador. O teste não mede suspensão, apagamento seguro de RAM ou retorno ao NetCast.

O [initramfs do Linux](https://docs.kernel.org/filesystems/ramfs-rootfs-initramfs.html) resolve onde executar o sistema após carregar o kernel. Ainda falta um mecanismo documentado na LJ22E que carregue esse kernel uma única vez sem alterar a memória persistente. O [teste USB da LG](https://webostv.developer.lge.com/assets/netcast/NetCast-Deploying_and_Testing_App_on_Real_TV.pdf) é específico para aplicativos empacotados pela LG. A disponibilidade atual desse serviço permanece incerta.

### Power no ciclo de bancada

O build inclui src/power.S, filtro ARM32 para registros Linux input_event de 16 bytes em little endian. Em bash teste-ram.sh, src/test-power injeta registros sintéticos. O filtro distingue EOF, registro truncado e pressionamento de KEY_POWER. A primeira máquina virtual só passa se reconhecer o pressionamento após ignorar soltura, repetição, outra tecla e outro tipo de evento. O init chama serra desligar no caminho de sucesso. O teste externo exige a mensagem Power down e inicia uma segunda máquina limpa. A execução interativa não monitora dispositivos físicos.

O [esquema LJ22E](https://device.report/m/7f2241e9c9215e58fdd9216fd457a2427e99877b58ad39d7b33c902c2d891585) identifica DDR MAIN 1.5V, POWER_ON/OFF2_1 e +3.5V_ST. É preciso confirmar se Power provoca desligamento do SoC ou retenção de estado e se o MICOM entrega o evento ao Linux antes disso. A [convenção EV_KEY](https://docs.kernel.org/input/event-codes.html#ev-key) é uma hipótese de integração. A máquina virtual não mede a energia da placa nem testa retorno ao NetCast.

### Diagnóstico de controle do NetCast Plus

src/controle.c adapta a leitura de eventos de [evdump.c](https://github.com/ddagunts/ncplus/blob/main/src/tools/evdump.c) sob licença MIT (LICENSE-ncplus). O programa estático ARMv7 usa apenas a entrada padrão e mostra teclas de navegação, volume, canal e energia reconhecidas. Não grava dados nem envia comandos. No console virtual, serra controle executa uma amostra sintética. O teste de duas sessões exige SERRA_CONTROLE_OK nos dois boots. A origem dos eventos na LJ22E ainda é desconhecida.

O [NetCast Plus original](https://github.com/ddagunts/ncplus) foi testado em NetCast 4.5 com 04.03.10 e usa drivers MT5398. Não incluímos seu carregador, os drivers da placa ou o pacote USB. Este laboratório não inicia na LG e não deve ser copiado para LG_DTV.
