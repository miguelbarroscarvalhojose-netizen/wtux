#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/utsname.h>
#include <sys/sysinfo.h>
#include <unistd.h>

static void read_file(const char *p, char *out, size_t n){ out[0]=0; FILE*f=fopen(p,"r"); if(!f) return; if(!fgets(out,(int)n,f)) { fclose(f); return; } fclose(f); size_t l=strlen(out); while(l && (out[l-1]=='\n'||out[l-1]=='\r')) out[--l]=0; }
static void get_os(char *out,size_t n){ char line[256]; FILE*f=fopen("/etc/os-release","r"); if(!f){strncpy(out,"WTUX Linux",n-1); out[n-1]=0; return;} while(fgets(line,sizeof(line),f)){ if(!strncmp(line,"PRETTY_NAME=",12)){ char*v=line+12; while(*v=='"'||*v==' ')v++; char*e=v+strlen(v); while(e>v && (e[-1]=='\n'||e[-1]=='\r'||e[-1]=='"')) e--; *e=0; strncpy(out,v,n-1); out[n-1]=0; fclose(f); return; } } fclose(f); strncpy(out,"WTUX Linux",n-1); out[n-1]=0; }
static void get_mem(char*out,size_t n){ struct sysinfo si; if(sysinfo(&si)==0){ unsigned long total=(unsigned long)(si.totalram/1024/1024); unsigned long freer=(unsigned long)((si.freeram+si.bufferram)/1024/1024); unsigned long used= total>freer? total-freer:0; snprintf(out,n,"%luM / %luM",used,total);} else snprintf(out,n,"?"); }
static void get_uptime(char*out,size_t n){ struct sysinfo si; if(sysinfo(&si)==0){ long s=si.uptime; int d=(int)(s/86400),h=(int)((s%86400)/3600),m=(int)((s%3600)/60); if(d) snprintf(out,n,"%dd %dh %dm",d,h,m); else if(h) snprintf(out,n,"%dh %dm",h,m); else snprintf(out,n,"%dm",m);} else snprintf(out,n,"?"); }
static void get_pkg(char*out,size_t n){ unsigned c=0; FILE*p=popen("ls -1 /var/db/kiss/installed 2>/dev/null | wc -l","r"); if(p){ if(fscanf(p,"%u",&c)!=1) c=0; pclose(p); } if(c>0) snprintf(out,n,"%u (kiss)",c); else snprintf(out,n,"n/a"); }

static int load_logo(char logo[][32], int maxl){
    const char *def[]={"      /\\","     /  \\","    /    \\","   / WTUX \\","  /________\\","  \\        /","   \\      /","    \\    /","     \\  /","      \\/",NULL};
    int n=0;
    FILE*f=fopen("/etc/wtux-logo.txt","r");
    if(f){ char buf[128]; while(n<maxl && fgets(buf,sizeof(buf),f)){ size_t l=strlen(buf); while(l && (buf[l-1]=='\n'||buf[l-1]=='\r')) buf[--l]=0; strncpy(logo[n],buf,31); logo[n][31]=0; n++; } fclose(f); }
    if(n==0){ for(int i=0; def[i] && n<maxl; i++){ strncpy(logo[n],def[i],31); logo[n][31]=0; n++; } }
    return n;
}

int main(void){
    struct utsname u; uname(&u);
    char os[128], mem[64], up[64], host[128], pkg[64], shell[128];
    get_os(os,sizeof(os)); get_mem(mem,sizeof(mem)); get_uptime(up,sizeof(up));
    read_file("/etc/hostname",host,sizeof(host)); if(!host[0]) strncpy(host,u.nodename,sizeof(host)-1);
    get_pkg(pkg,sizeof(pkg));
    const char* sh=getenv("SHELL"); if(!sh||!*sh) sh="/bin/sh"; strncpy(shell,sh,sizeof(shell)-1); shell[sizeof(shell)-1]=0;
    const char *keys[] = {"os","host","kernel","uptime","memory","shell","pkgs","arch"};
    char vals[8][128];
    snprintf(vals[0],128,"%s",os);
    snprintf(vals[1],128,"%s",host);
    snprintf(vals[2],128,"%s %s",u.sysname,u.release);
    snprintf(vals[3],128,"%s",up);
    snprintf(vals[4],128,"%s",mem);
    snprintf(vals[5],128,"%s",shell);
    snprintf(vals[6],128,"%s",pkg);
    snprintf(vals[7],128,"%s",u.machine);
    char logo[16][32]; int nlogo=load_logo(logo,16); int nkeys=8; int rows=nkeys>nlogo?nkeys:nlogo;
    for(int i=0;i<rows;i++){
        const char *l = (i<nlogo)?logo[i]:"                ";
        if(i<nkeys) printf("\x1b[35m%-16s\x1b[0m  \x1b[1;35m%s\x1b[0m: %s\n", l, keys[i], vals[i]);
        else printf("\x1b[35m%s\x1b[0m\n", l);
    }
    return 0;
}
