/* Adaptação de ddagunts/ncplus, src/tools/evdump.c (MIT, LICENSE-ncplus).
 * Linux ARM EABI 32 bits, little endian. Apenas stdin e stdout. */
struct input_event {
    unsigned sec, usec;
    unsigned short type, code;
    int value;
};
_Static_assert(sizeof(struct input_event)==16, "evdev ARM32");
static int io(int op,int fd,void *buf,unsigned len) {
    register int r0 asm("r0")=fd;
    register void *r1 asm("r1")=buf;
    register unsigned r2 asm("r2")=len;
    register int r7 asm("r7")=op;
    asm volatile("svc 0" : "+r"(r0) : "r"(r1),"r"(r2),"r"(r7) : "memory","cc");
    return r0;
}
static const struct {unsigned short code; char name[16];} keys[]={
    {28,"OK"},{352,"OK"},{103,"Cima"},{108,"Baixo"},{105,"Esquerda"},
    {106,"Direita"},{113,"Mudo"},{114,"Volume -"},{115,"Volume +"},
    {116,"Power"},{158,"Voltar"},{174,"Sair"},{402,"Canal +"},{403,"Canal -"}
};
static int send_text(const char *s){
    unsigned len=0;
    while(s[len])len++;
    while(len){
        int n=io(4,1,(void *)s,len);
        if(n==-4)continue;
        if(n<=0)return 1;
        s+=n;len-=n;
    }
    return 0;
}
static int run(void){
    struct input_event ev;
    for(;;){
        unsigned done=0;
        while(done<sizeof ev){
            int n=io(3,0,(char*)&ev+done,sizeof ev-done);
            if(n==-4)continue;
            if(!n&&!done)return 0;
            if(n<=0)return 2;
            done+=n;
        }
        if(ev.type!=1 || ev.value<0 || ev.value>2)continue;
        for(unsigned i=0;i<sizeof keys/sizeof keys[0];i++){
            if(ev.code!=keys[i].code)continue;
            if(send_text(keys[i].name)||send_text(ev.value==1?" pressionado\n":
               ev.value==2?" repetido\n":" solto\n"))return 3;
            break;
        }
    }
}
void _start(void){
    int result=run();
    io(1,result,(void*)0,0);
    __builtin_unreachable();
}
