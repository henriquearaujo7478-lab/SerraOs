# 47LM6200-SA • inventário para o porte do Linux

Fonte principal: [manual de serviço MFL67402906, chassi LJ22E](https://device.report/m/7f2241e9c9215e58fdd9216fd457a2427e99877b58ad39d7b33c902c2d891585), diagrama de blocos 5, folhas DDR e eMMC e seção de IR. O manual cobre variantes. Não é a lista de materiais montados nesta unidade.

| Bloco | Evidência e função | Validação pendente |
|---|---|---|
| SoC | LGE2112 no IC105, referências MT5369 e alvo mtk5369_A1 no pacote LG. O código MediaTek indica ARMv7 Cortex-A9 de um núcleo. | Revisão e configuração exatas da placa, clocks, interrupções e memória |
| Memória | Quatro DDR3 de 2 Gbit sugerem 1 GiB. O diagrama indica eMMC de 4 GB e EEPROM de 256 Kbit. A folha 81 inclui eMMC de 2 e 4 GB. | Componente efetivo e regiões reservadas, sem sobrescrever calibração |
| HDMI | Quatro entradas, multiplexação e comunicação DDC. Um transmissor de vídeo não substitui o receptor HDMI. | Reconhecer conexão e desconexão em cada porta, imagem 1080p, áudio e troca de fonte |
| Painel | A tabela do modelo 47LM6200-SA especifica LC470EUE-SEF1, Full HD FPR. A família LM6200 usa LVDS. | Revisão instalada, mapeamento, temporização, alimentação e iluminação exatos. Não aplicar parâmetros por semelhança |
| Áudio | Saída I²S do SoC e alternativas de amplificador NTP7500 ou STA380. Há também saída óptica. | Confirmar amplificador, roteamento, volume e mudo, sincronismo após troca de fonte |
| Comandos | P4102 identifica linhas KEY1, KEY2 e IR. Magic Remote aparece separado. | Mapear eventos por botão, repetição, volume, entradas, ligar e retorno de espera |
| Sintonia | O diagrama cita TDSH-T151F e T101F e demodulação ISDB-T. As peças não foram vinculadas especificamente à variante brasileira. | Confirmar módulo da variante brasileira, canais e áudio |
| Conectividade | Ethernet, três portas USB e opção Wi-Fi no diagrama | Validar PHY, dispositivos USB e retomada |
| Vídeo e 3D | Exibição, decodificação e composição são etapas diferentes | Faltam caminho de aceleração, sincronismo e validação dos modos 3D |

## Código disponível e lacunas

O [Kconfig](https://github.com/p0i5k/linux-3.10.27/blob/692812d206fe1b968b1ae369a63b28034e061224/arch/arm/mach-mt53xx/Kconfig#L38-L48) descreve o SoC. Na [árvore pública](https://github.com/p0i5k/linux-3.10.27/tree/692812d206fe1b968b1ae369a63b28034e061224) de 46.430 entradas, os nomes de drivers MT53xx encontrados cobrem NOR, relógio e UART. Não há caminhos nomeados LJ22E, NTP7500 ou STA380. Pesquisa por nome não exclui código genérico ou embutido. A origem do código é Sony. Não é evidência de compatibilidade com a LG.

A [placa de reposição anunciada](https://lplacas.online/produto/placa-principal-eax64434210-ebt61915407-para-tv-lg-42lm6200-47lm6200-55lm6200/) EAX64434210 / EBT61915407 é uma pista comercial de família, não uma identificação da unidade. O painel nominal foi identificado. Fonte, T-Con, eventuais substituições e revisão da placa seguem sem confirmação. Não é necessário abrir a TV para esta pesquisa.

## Teste

O comando check-tv lista nós expostos pelo Linux, sem acionar periféricos. Na placa virtual V2P-CA9 nenhum dos nós procurados foi encontrado. O código 2 indica ausência de validação física. SERRA_TEST_OK confirma apenas o teste do ambiente virtual. Nenhum driver foi homologado. Para teste em aparelho real, ainda faltam documentação de inicialização reversível, recuperação e uma bancada compatível que preserve a TV de uso diário.

## Revisão de áudio, HDMI e controle

O [manual LJ22E, folha de circuito 54](https://manuals.plus/m/7f2241e9c9215e58fdd9216fd457a2427e99877b58ad39d7b33c902c2d891585.pdf) identifica IC5400 como NTP-7500L. Esse detalhe é mais específico do que a indicação genérica NTP7500 ou STA380 do diagrama de família. Não confirma o componente efetivamente montado. O mesmo manual situa a seleção das quatro entradas HDMI dentro do SoC. Suporte à saída de vídeo de uma placa virtual não substitui esse bloco.

No [Kconfig dos codecs ASoC do Linux 6.12](https://github.com/torvalds/linux/blob/v6.12/sound/soc/codecs/Kconfig), a busca pelos nomes NTP-7500 e STA380 não encontrou correspondência. STA32X e STA350 estão presentes, mas não há evidência suficiente para tratá-los como substitutos. No [índice dos mapas de controle IR](https://github.com/torvalds/linux/blob/v6.12/drivers/media/rc/keymaps/Makefile) não encontrei um mapa identificado explicitamente por LG. Isso não exclui suporte por um decodificador genérico. Receptor, mapeamento do controle e botões locais precisam de validações separadas.

O Gmail confirmou o envio do pedido de código-fonte à LG. A confirmação de envio não comprova recebimento nem disponibilidade dos fontes.

## Revisão por variante • painel e controle

A tabela de módulos do [manual de serviço LJ22E](https://device.report/m/7f2241e9c9215e58fdd9216fd457a2427e99877b58ad39d7b33c902c2d891585) distingue LC470EUE-SEF1 para 47LM6200-SA, LC470EUE-SEM1 para 47LS5700-SB e LC470EUG-PEF1 para as 47LM64/67. A semelhança dos nomes não autoriza intercâmbio. A tabela de vídeo da página 8 lista 1920 × 1080 progressivo a 59,94 e 60 Hz. Isso descreve o sinal aceito, não a frequência elétrica do painel. O [catálogo secundário](https://www.ciklon.org/en/blogs/technical-information/lg-lcd-tv-displays-2012) usa o rótulo 120Hz(T). Não há confirmação de entrada 1080p120 ou de margem de overclock.

O esquema Renesas MICOM identifica o IC3000 como R5F100GEAFB, família [RL78/G13](https://www.renesas.com/en/products/rl78-g13/part-details/r5f100geafb-10). KEY1 e KEY2 aparecem no circuito desse controlador e no bloco IR & KEY. O esquema também associa controle de energia e reset do amplificador a esse subsistema. O programa original do microcontrolador deve permanecer intacto. Falta identificar como o sistema principal recebe cada evento. A [documentação rc-core](https://cdn.kernel.org/doc/html/latest/driver-api/media/rc-core.html) separa recepção de sinais, códigos decodificados e mapeamento de teclas. Sem confirmar qual representação chega ao Linux da LG, um mapa de teclas isolado não resolve o problema.

A folha do sintonizador que identifica TU6504 como TDSH-T151F tem título regional EU & CHINA. Há opções BR_TW_CN_TUNER na documentação, mas ainda falta a lista de montagem da placa brasileira. Não selecionar o driver pelo componente daquela folha.

### Critérios antes de testar um sistema substituto

1. Confirmar a revisão de placa e módulo por documentação de montagem e obter suporte específico para a LJ22E.
2. Comprovar inicialização reversível e recuperação em equipamento de bancada equivalente.
3. Validar imagem no painel, estabilidade de iluminação, saída de espera e retomada.
4. Em cada HDMI, validar detecção, áudio, imagem 1080p60, reconexão e mudança de fonte.
5. Confirmar saída estéreo, mudo, volume e ausência de ruído nas mudanças de fonte.
6. Verificar separadamente botões físicos, controle IR, teclado USB e retorno de espera.

Os itens acima são critérios em aberto. A máquina virtual não reproduz esses circuitos.

## Comparação com a Vizio e teste sem NEON

O [mt5369_defconfig da Vizio](https://github.com/unitedcolorsofg/vizio_oss/blob/74270002d874391148119b48882db6816e7deedc/linux-3.0/arch/arm/configs/mt5369_defconfig) seleciona ARMv7, EABI, VFPv3, sem SMP e sem NEON. O uso de ARCH_MT5396 junto com MACH_MT5369 é coerente com o [registro de máquina da árvore Sony](https://github.com/p0i5k/linux-3.10.27/blob/692812d206fe1b968b1ae369a63b28034e061224/arch/arm/mach-mt53xx/core.c#L1759-L1760). Compartilhar infraestrutura de kernel entre modelos não garante pinagem, mapa de memória ou periféricos iguais. A configuração não determina a ABI de ponto flutuante do NetCast nem prova ausência física de NEON.

- O [DirectFB MT53](https://github.com/unitedcolorsofg/vizio_oss/blob/74270002d874391148119b48882db6816e7deedc/directfb/MediaTek/DirectFB/systems/mt53/mt53.c#L233-L270) procura /dev/fb0 ou /dev/fb/0 e exige operações específicas como FBIO_INIT. Desenhar menus é uma etapa separada de receber HDMI e inicializar o painel. O inventário apenas consulta nomes e metadados.
- O [PCM da MediaTek](https://github.com/unitedcolorsofg/vizio_oss/blob/74270002d874391148119b48882db6816e7deedc/linux-3.0/sound/drivers/mtk/alsa_pcm.c#L42-L66) usa cabeçalhos específicos sob MT85XX_DEFAULT_CODE. No outro ramo declara funções externas para iniciar a reprodução e controlar a fila de áudio. Ainda falta localizar implementações compatíveis e validar a saída no amplificador LG.
- A configuração inclui evdev, USB MediaTek e framebuffer. Falta comprovar como o microcontrolador da LJ22E entrega eventos de teclas e IR ao Linux.

O comando ./a9.sh test agora usa Cortex-A9 com NEON e VFP-D32 desativados. O log sem-neon.log registra VFPv3-D16 e SERRA_TEST_OK. O teste cobre somente o arranque e os comandos exercitados na VExpress virtual. Os 512 MiB são uma escolha de bancada. O arquivo bancada.log registra a comparação anterior com NEON habilitado.

## Inicialização de uma sessão nativa na LJ22E

O [manual de serviço MFL67402906](https://device.report/m/7f2241e9c9215e58fdd9216fd457a2427e99877b58ad39d7b33c902c2d891585) cita “Serial boot” e caminhos de ROM para NAND ou eMMC no contexto ICE. A anotação de engenharia não comprova disponibilidade, autorização de imagens próprias ou reversibilidade na placa comercial. A seção 8, USB DOWNLOAD, trata de arquivos EPK. Não há nessa seção um procedimento de boot avulso de Linux por USB ou Ethernet.

A [configuração Vizio](https://github.com/unitedcolorsofg/vizio_oss/blob/74270002d874391148119b48882db6816e7deedc/linux-3.0/arch/arm/configs/mt5369_defconfig#L364-L372) inclui root=/dev/ram na linha padrão e permite parâmetros do carregador. BLK_DEV_INITRD está habilitado, USE_OF e KEXEC estão desativados. O suporte a uma raiz em RAM pressupõe que o carregador já iniciou o kernel certo. A configuração não identifica o carregador da LG. O DTB da VExpress e o kernel Alpine da bancada não servem como pacote de placa LJ22E.

A [LG descreve em separado o teste USB de aplicativos](https://webostv.developer.lge.com/assets/netcast/NetCast-Deploying_and_Testing_App_on_Real_TV.pdf). A menção a Marmalade/Unity no guia não comprova suporte no modelo. O [anúncio do Marmalade](https://appdevelopermagazine.com/marmalade-extends-smart-tv-support-with-latest-sdk-update/) cita NetCast 4.0 e o [FAQ LG](https://webostv.developer.lge.com/more/netcast/netcast-faq) associa a linha 2012 ao NetCast 3.0. Nenhum desses fluxos documenta substituição do kernel.

Para avançar, procurar documentação da LG de carregamento temporário na revisão comercial, requisitos de imagem, suporte do kernel à placa e procedimento de restauração verificado. A confirmação de fontes GPL por si só não libera um teste real. Não conectar interfaces internas, mudar a placa ou instalar o EPK para tentar esse teste.

## Comparação com NetCast Plus

O [NetCast Plus](https://github.com/ddagunts/ncplus) relata Linux e Debian executando diretamente no painel de uma TV NetCast 4.5 com software 04.03.10. A família alvo é MT5398 de dois núcleos. O autor lista HDMI de entrada e sintonizador entre as funções indisponíveis. Não foi encontrada uma versão documentada para MT5369, LJ22E ou 47LM6200-SA. Não usar o pacote desse projeto na LG em estudo.

A [tabela oficial da LG](https://webostv.developer.lge.com/more/netcast/platform-specifications) distingue as plataformas M12 e H12 de 2012. O perfil M12 tem Linux, Cortex-A9 de um núcleo a 900 MHz, 1 GB de RAM e recomendação gráfica de 1280 × 720 para aplicativos. É uma hipótese coerente com a placa e o pacote, sem confirmação do clock da unidade. A resolução recomendada não limita o painel Full HD.

A nova verificação de work/oficial.zip por verificar_lg.py confirmou os dois hashes registrados em FIRMWARE.md. Nenhuma leitura da memória interna da TV foi realizada.
