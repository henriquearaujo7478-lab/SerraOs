# Serra • análise somente leitura do pacote 06.04.04

O ZIP fornecido contém um único arquivo, GP4_ATSC_BB_MP_BR_Ginga_SU4_mtk5369_A1_RevNo85331_V06.04.04_usb_V2_SECURED.epk. O teste de CRC do ZIP passou. A data interna de 16/12/2016, a versão e o tamanho arredondado em KiB coincidem com o [cadastro brasileiro 47LM6200.AWZ](https://www.lg.com/br/suporte/suporte-ao-producto/cs-47LM6200.AWZ/). A lista de aplicabilidade da LG Brasil inclui explicitamente 47LM6200-SA. Baixei a [cópia oficial vinculada pela LG](https://gscs-b2c.lge.com/downloadFile?fileId=R91ZdhYP4Zq8fuc41CeNMg) e confirmei igualdade integral com o ZIP fornecido por comparação byte a byte (cmp, código 0) e SHA-256. A comparação identifica a distribuição pública, sem verificar assinatura criptográfica ou ler a instalação da TV.

A [mesma lista na LG Argentina](https://www.lg.com/ar/soporte/producto/lg-42LM6200-SA.KWGWLWK) confirma a variante. A única mudança publicada para 06.04.04 é a desativação do Skype. Não há indicação de modernização do navegador nessa nota.

| Objeto | Bytes | SHA-256 local |
|---|---:|---|
| ZIP | 342732529 | 059d44f0f0312bbcb00ae533332cec3419acdf633213aa83c123101731e5ff27 |
| EPK | 344702677 | 68c7e6b3e2679534a1d38935c1e07b14a1bcb9e89cbb645cd11299250cefcaab |

## Revisão das hipóteses anteriores

O nome aponta para GP4, BR, Ginga, mtk5369 A1 e revisão 85331. A referência mtk5369 diz respeito ao alvo declarado pelo pacote. O [manual de serviço LJ22E](https://device.report/m/7f2241e9c9215e58fdd9216fd457a2427e99877b58ad39d7b33c902c2d891585) contém IC105 LGE2112 e sinais MT5369_MCLKI e MT5369_TS_CLK. As referências coexistem no esquema e não provam chips incompatíveis nem equivalência exata. O manual descreve dados de configuração específicos da unidade. Não localizei recuperação completa após falha de inicialização ou backup integral restaurável para a SA. Não selecionar toolchain ou drivers por nenhum dos dois dados isolados. O nome inclui usb e SECURED, sem comprovar suporte ao canal de atualização pela rede.

O EPK contém os textos EPK3 e 02.06.000. Este último é coerente com o SDK 02.06 informado. Não foram encontrados os textos literais 47LM6200 ou Linux version seguidos, neste último caso, de espaço. Isso não prova incompatibilidade nem ausência de Linux. Permanecem indeterminados kernel, ABI, drivers, bootloader e restauração. Não houve execução, alteração, envio à TV ou inclusão do firmware no projeto.

## Decisão

Manter a instalação atual. A versão declarada pela TV é a mesma do pacote. Para testar o Serra pela LAN, servir apenas a interface pelo procedimento do README e abrir a página no navegador da TV. A edição local WebContent continua sendo fonte de aplicativo, sem autorização de instalação confirmada.

## Resultado da nova conferência

O ZIP original deixou de estar no caminho de Downloads. Rodei verificar_lg.py com a cópia oficial anteriormente comparada byte a byte. Tanto o ZIP quanto o EPK passaram. O utilitário compara hashes locais e não verifica assinaturas da LG. Para reproduzir, use `python3 verificar_lg.py "caminho/do/arquivo.zip"`.

O [guia em português da LG](https://gscs-b2c.lge.com/open/downloadFile?fileId=KRSWD000008875-b1-a1.pdf) e o [guia multilíngue](https://gscs-b2c.lge.com/open/downloadFile?fileId=hUpO8rLuGGEyemqlXVOw) explicam que versões iguais ou inferiores não geram oferta de atualização USB. O pacote 06.04.04 não atualiza uma TV que já informa essa versão. A data de 2016 pertence à revisão de software. A documentação [NetCast 3.0](https://webostv.developer.lge.com/more/netcast/platform-specifications) refere-se à geração 2012.

Acesse /#sistema no servidor do Serra ou Ajustes → Televisão e controles → Sistema LG e versão. A leitura usa modelName, swVersion e SDKVersion quando expostos. O diagnóstico não grava nem transmite esses identificadores. O navegador pode ocultá-los. A comparação usa a versão informada para o projeto e não consulta automaticamente novas ofertas da LG.

O [procedimento de aplicativo](https://webostv.developer.lge.com/assets/netcast/NetCast-Deploying_and_Testing_App_on_Real_TV.pdf) distingue WebContent do pacote processado pela LG. O [portal App Test](https://developer.lge.com/apptest/retrieveApptestOSList.dev) apresentou uma etapa de login. Não foi confirmada a aceitação de novos testes NetCast. Nenhum pacote foi submetido, instalado ou convertido em firmware.
