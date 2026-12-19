# Serra para NetCast • 47LM6200-SA

O Serra é um aplicativo web local empacotável do NetCast. O menu e o clipe não usam servidor. O motor web da TV executa a interface dentro do ambiente de aplicativos. A busca e os vídeos do YouTube dependem de internet e de compatibilidade com o serviço. As preferências ficam em variáveis durante a sessão. O aplicativo não substitui o HOME, o Linux ou o firmware.

## Cadastro de teste

No [USB App Test](https://developer.lge.com/apptest/retrieveApptestOSList.dev), se disponível, selecione New App Test. Use Serra como título, Web Application e Downloadable/Packaged, 1280 × 720 e index.html como página inicial. Selecione Serra.zip e, no campo de ícone separado, Serra.png. O arquivo de envio não é instalável. Não coloque em LG_DTV nem formate o pendrive.

Somente se o portal gerar o pacote DRM, siga a estrutura fornecida pela LG para o USB. O [FAQ](https://webostv.developer.lge.com/more/netcast/netcast-faq) indica lgapps/installed e requer contato com o serviço de chaves. No aparelho de 2012 procure o ícone USB em Meus Aplicativos. O [manual da série](https://gscs-b2c.lge.com/open/downloadFile?fileId=KROWM000578237.pdf) indica USB 3 para armazenamento de apps. A disponibilidade do serviço e a aceitação nesta variante permanecem sem confirmação.

## Uso

Setas e OK navegam. Voltar no início pede confirmação. TV e entradas oferece saída para TV/AV ou retorno ao NetCast. Use INPUT no controle LG para selecionar a entrada. O aplicativo mantém a seleção de fonte, volume e imagem sob controle do sistema original. Se a TV não expuser as funções de saída use EXIT. Os ajustes de vídeo do Serra só afetam o vídeo do aplicativo.

## Desenvolvimento

A partir deste diretório execute python3 gerar.py com ImageMagick 7 instalado e a pasta irmã WebContent disponível. Para testar o conteúdo extraído em memória e gerar um teste local das chamadas simuladas, execute python3 testar.py teste.html. O teste não compõe o pacote enviado.

## Navegação da barra inicial

Use esquerda e direita para percorrer os cinco cartões. A barra volta ao primeiro cartão depois do último. Suba uma vez para a ação principal do cartão e mais uma vez para Vídeos, Ajustes e Sair. Desça para retornar. Use OK para abrir e Voltar para fechar. As teclas 1 a 5 seguem a ordem dos cartões. Em Ajustes, Personalização permite mudar a aparência da barra e desativar o movimento. Os arquivos inicio.css e inicio.js devem ficar ao lado de gerar.py para gerar o ZIP.
