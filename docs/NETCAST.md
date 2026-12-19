# Serra local • alvo 47LM6200-SA com 06.04.04

## O que foi construído

WebContent/index.html é uma aplicação web local para avaliação no ambiente NetCast. Abra o arquivo extraído no Firefox sem servidor. O catálogo inclui apenas media/Teste.mp4. O menu e o diagnóstico dispensam internet. YouTube e páginas externas continuam dependendo de rede e de um motor compatível. As teclas do controle só funcionam quando entregues ao aplicativo. A aplicação não toma o lugar de HOME, não inicia com a TV e não escreve na flash do sistema.

Para reconstruir, execute python3 netcast.py na pasta do projeto. Usa a biblioteca padrão e gera WebContent e Serra-NetCast-fonte.zip a partir de index.html e media/Teste.mp4. O ZIP contém index.html na raiz. É entrada de desenvolvimento, não é pacote USB nem atualização.

## Validação

No Firefox Linux em 1280 × 720 foram verificados catálogo sem HTTP, endereço relativo do vídeo, tela de diagnóstico e retorno com uma função simulada. Isso não comprova reprodução na TV, instalação ou disponibilidade do plugin. Na TV, o resultado esperado em Ajustes → Diagnóstico da TV é comparar modelName, swVersion e SDKVersion com o menu LG. Ausência de uma propriedade pode indicar restrição do ambiente. Nenhum identificador individual é lido pelo diagnóstico. Voltar no início tenta NetCastBack quando exposto.

## Publicação e limites

O [guia da LG](https://webostv.developer.lge.com/assets/netcast/NetCast-Deploying_and_Testing_App_on_Real_TV.pdf) descreve o fluxo Downloadable/Packaged, página inicial index.html e processamento do ZIP pelo [USB App Test](https://developer.lge.com/apptest/retrieveApptestOSList.dev). Apenas o pacote devolvido pela LG seria candidato ao teste em My Apps → USB de 2012. Não foi possível confirmar a aceitação de novas submissões. Nenhum arquivo foi enviado. Não copie o ZIP para LG_DTV.

O [manual de APIs](https://webostv.developer.lge.com/assets/netcast/NetCast-API.pdf) documenta o plugin application/x-netcast-info. O [FAQ](https://webostv.developer.lge.com/more/netcast/netcast-faq) descreve a função de retorno. O SDK 02.06 informado não demonstra suporte a executar binários Linux arbitrários.

O [OpenLGTV](https://openlgtv.github.io/) reúne estudos de famílias distintas. Não foi localizado um port de sistema substituto com drivers e recuperação comprovados para esta placa e versão. Não foi feita análise binária do firmware. Para avançar na substituição seriam necessários fontes correspondentes do kernel e da placa, inventário de componentes proprietários de vídeo, áudio, sintonizador e HDMI, método documentado de inicialização reversível e cópia restaurável validada em bancada. O [portal de código aberto da LG](https://opensource.lge.com/inquiry) é a referência para consultar disponibilidade de fontes. Não há indicação de que a imagem de atualização comercial seja um backup da unidade.

## Edição local • teste de persistência

Abra /local/ com a barra final e salve nos favoritos. O servidor só nesse caminho oferece um manifesto Application Cache legado. O menu, o estilo, os desenhos e a lógica estão no HTML. O manifesto inclui também o clipe. Sem suporte a esse recurso, ou se a LG apagar o cache, não será possível reabrir a URL sem o PC. O pacote extraído WebContent dispensa o manifesto e o servidor quando aberto como arquivo num ambiente compatível.

Se o menu indicar cópia em cache, feche o navegador, desconecte somente o cabo de rede do PC e reabra o favorito na TV. Confira se o menu e o clipe funcionam. Repita após fechar e ligar a TV. Reconecte o PC ao terminar. Manter a página aberta não comprova persistência. Não há instalação, alteração do HOME ou mudança no firmware.

Setas ou WASD navegam, Enter ou E seleciona, Q volta e F abre ajustes. V, Y, N e G abrem vídeos, YouTube, navegador e guia quando a página recebe essas teclas. A opção de mapeamento fica em Ajustes → Teclas e controle. Se a tecla não aparecer no diagnóstico, a página não poderá usá-la. Os serviços externos continuam dependendo da internet e da compatibilidade do navegador.

## Painel Televisão • NetCast

Ajustes → Televisão • NetCast consulta seis funções descritas no [manual de APIs da LG, páginas 23–29](https://webostv.developer.lge.com/assets/netcast/NetCast-API.pdf). Detectar a função não garante autorização ou compatibilidade com o elemento de vídeo. Durante um vídeo, se disponíveis, Q.Menu e Proporção tentam entrar em tela cheia e solicitar o menu nativo. Em tela cheia, M e R repetem a solicitação quando o navegador entrega a tecla. NetCastSetDefaultAspectRatio trata o formato do vídeo, não a frequência. NetCastBack e NetCastExit deixam o aplicativo. NetCastGetMouseOnOff consulta o ponteiro.

Perfis, filtros, temporizador de mídia e medição de quadros da página são recursos locais. O guia das funções físicas é informativo. Para verificar o acesso no dispositivo, anote a lista de funções detectadas e o resultado do Q.Menu com o clipe. Nenhuma destas APIs instala aplicativos ou altera o boot. O teste em Firefox usou uma função simulada para Q.Menu e validou o comportamento sem as APIs, o perfil Cinema e a ativação e cancelamento do temporizador.
