;(function(){
 var row=document.createElement('div'),previous=document.onkeydown;
 row.id='quick';document.body.appendChild(row);
 function quick(icon,title,fn){
   var b=add(row,title,fn);b.innerHTML=symbol(icon)+title;
 }
 quick(0,'Vídeos',library);
 quick(3,'Ajustes',settings);
 quick(2,'Sair',exitLG);
 function focusCard(i){
   i=(i+order.length)%order.length;
   choose(order[i]);nav.children[i].focus()
 }
 focusCard(0);
 document.onkeydown=function(e){
   var k=e.keyCode,a=document.activeElement,q=row.children,i;
   if(panel.style.display!=='none'||learn!==''||k<37||k>40||(prefs.keys||{})[e.code||String(k)]!=null)return previous(e);
   e.preventDefault();
   if(a.parentNode===row){
     if(k===40){document.querySelector('article button').focus();return}
     for(i=0;i<q.length;i++)if(q[i]===a)break;
     if(k===37||k===39)q[(i+(k===37?2:1))%3].focus();
   }else if(a.parentNode===nav){
     if(k===38)document.querySelector('article button').focus();
     else if(k!==40)focusCard(activeTile+(k===37?-1:1));
   }else if(k===38)q[0].focus();
   else focusCard(activeTile+(k===37?-1:k===39?1:0));
 };
})();
