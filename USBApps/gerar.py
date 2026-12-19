from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
from subprocess import run
d=Path(__file__).resolve().parent
src=d.parent/'WebContent'
s=(src/'index.html').read_text()
def cut(a,b,new=''):
    global s
    i=s.index(a)
    s=s[:i]+new+s[s.index(b,i):]
def rep(a,b):
    global s
    assert a in s,a
    s=s.replace(a,b)
cut('function exitLG()', 'function deviceField', '''
var ram={getItem:function(k){return this[k]||null},setItem:function(k,v){this[k]=v}};
function leaveTV(toAV){
 back();
 if(lgCall(toAV?'NetCastExit':'NetCastBack'))return;
 openBox('Controle LG',toAV?'Use EXIT e depois INPUT para selecionar o HDMI.':'Use HOME ou EXIT para voltar ao menu da LG.');
 item('Continuar no Serra',back).focus()
}
function exitLG(){
 openBox('Encerrar Serra','Os ajustes temporários serão descartados ao fechar o aplicativo.');
 item('Continuar no Serra',goParent).focus();
 item('Voltar ao NetCast',function(){leaveTV(false)});
 item('Sair para TV ou AV',function(){leaveTV(true)})
}
function fontes(){
 openBox('TV e entradas','Para escolher HDMI, saia para a TV e pressione INPUT no controle LG. O volume continua no controle da TV.');
 item('Sair para TV ou AV',function(){leaveTV(true)}).focus();
 item('Voltar ao NetCast',function(){leaveTV(false)});
 item('Funções da TV',lgHub);
 item('Diagnóstico e teclas',diagnose);
 item('Reproduzir clipe local',function(){play('Teste.mp4')})
}
''')
cut('function devices()', 'function firmwarePanel()')
cut('function report(m)', 'function syncMeter()')
cut(" if(location.protocol==='http:'", '\n')
rep('if(prev.section==="DISPOSITIVOS"){devices();return}','')
rep('localStorage','ram')
rep('setInterval(refresh,60000);cacheInfo()', "el('count').textContent='Voltar no início para sair'")
rep('if(remote)report(lastMetrics)','')
rep('EDIÇÃO LOCAL','NETCAST USB')
rep("choice(2,'Dispositivos','Conectar celular ou PC e trocar arquivos',devices)", "choice(2,'Encerrar Serra','Voltar à TV ou ao menu da LG',exitLG)")
rep('FPS, memória e transmissão','FPS e memória da página')
rep('FPS, memória do aplicativo e envio ao PC','FPS e memória do aplicativo')
rep("launch=function(n){if(n===1)", "launch=function(n){if(n===2)return fontes();if(n===1)")
rep("'Navegador'", "'TV e entradas'")
rep('N navegador','N TV e entradas')
rep('Acesse uma página HTTPS','Volte à TV para selecionar HDMI')
rep('Navegar　→','Ver entradas　→')
rep('Para sair do navegador','Para sair do aplicativo')
rep("order=prefs.order||[0,1,2,3]", "order=prefs.order||[2,0,1,3]")
rep('function symbol(n)',"paths[2]='M2 4H22V18H2Z M8 21H16 M12 18V21 M7 11H17 M14 8L17 11L14 14';function symbol(n)")
rep('Diagnóstico do navegador','Diagnóstico do aplicativo')
rep('A busca abre o YouTube em outra aba.','Requer internet e compatibilidade com o YouTube. A busca pode abrir outra janela.')
rep('</style><style id="colors">',(d/'inicio.css').read_text()+'</style><style id="colors">')
rep('</script>',(d/'inicio.js').read_text()+'</script>')
rep("a.innerHTML=symbol(n)+names[n]", "a.innerHTML='<span>'+symbol(n)+names[n]+'</span>'")
rep('SERRA　 /　 NETCAST USB','MINHA TV')
rep('function choose(n){activeTile=order.indexOf(n);', '''function choose(n){activeTile=order.indexOf(n);
 for(var j=0;j<nav.children.length;j++)nav.children[j].className='app'+order[j]+(activeTile===j?' current':'');''')
rep('Meus aplicativos','Acesso rápido')
rep('Volte à TV para selecionar HDMI','Retorne à TV e use INPUT para escolher o HDMI.')
rep('Ver entradas　→','Opções de TV　→')
rep('FPS e memória do aplicativo','Quadros por segundo e memória do aplicativo')
rep("if(!m&&k>=49&&k<=53)return launch(order[k-49]);","if(!m&&k>=49&&k<=53){nav.children[k-49].focus();return launch(order[k-49])}")
assert all(x not in s for x in ['XMLHttpRequest','localStorage','cacheInfo()', 'devices()', 'applicationCache'])
with ZipFile(d/'Serra.zip','w',ZIP_DEFLATED) as z:
    z.writestr('index.html',s)
    z.write(src/'media/Teste.mp4','media/Teste.mp4')
icon=d/'Serra.png'
run(['magick','-size','320x320','gradient:#163554-#071021','-fill','#4ee1bf','-draw','polygon 35,223 136,68 183,139 159,175 136,141 82,223','-fill','white','-draw','polygon 122,223 209,95 290,223 242,223 208,168 170,223','-depth','8',str(icon)],check=True)
assert icon.stat().st_size<100000
