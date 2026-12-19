from pathlib import Path
from zipfile import ZipFile
import sys
d=Path(__file__).resolve().parent
with ZipFile(d/'Serra.zip') as z:
    assert z.testzip() is None and z.namelist()==['index.html','media/Teste.mp4']
    s=z.read('index.html').decode()
    assert z.read('media/Teste.mp4')[4:8]==b'ftyp'
    assert 'XMLHttpRequest' not in s and 'localStorage' not in s
test="""try{
function check(b){if(!b)throw Error('erro '+steps);steps++}
var steps=0,calls='';
check(order[0]===2);
function key(k){document.onkeydown({keyCode:k,preventDefault:function(){}})}
key(37);check(activeTile===4);key(39);check(activeTile===0);key(38);key(38);check(document.activeElement.parentNode.id==="quick");key(39);key(13);check(panel.firstChild.textContent==="Configurações");key(461);key(40);key(40);check(document.activeElement===nav.children[0]);
nav.children[0].click();check(panel.firstChild.textContent==='TV e entradas');
panel.querySelectorAll('button')[1].click();check(panel.firstChild.textContent==='Controle LG');back();
window.NetCastExit=function(){calls+='E'};window.NetCastBack=function(){calls+='B'};
fontes();panel.querySelectorAll('button')[1].click();check(calls==='E');
document.onkeydown({keyCode:461,preventDefault:function(){}});check(panel.firstChild.textContent==='Encerrar Serra');
panel.querySelectorAll('button')[2].click();check(calls==='EB');
settings();back();check(files[0]==='Teste.mp4');
document.title='OK';document.body.innerHTML='<h1 style="position:fixed;left:10%;top:30%">SERRA USB OK '+steps+'</h1>';
}catch(err){document.body.innerHTML='<h1>'+String(err)+'</h1>'}"""
Path(sys.argv[1]).write_text(s.replace('</script>',test+'</script>'))
