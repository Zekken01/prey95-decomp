/* slotsearch INPUT SECONDS SEED : find the declaration order whose simulated stack-slot order is the wanted one.
   Input format: see README.md. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#define M 400
typedef struct { int id,f1,key,size,off,fd,var,key2,gone; } T;      /* var: target class, -1 = not allocated */
static int n0,npre2,nnew,ntar,nu; static T L0[M],P2[M],NW[M]; static int tar[M]; static int upos[M];
static T uv[M];
static int bef(T*a,T*b,int second){ int ka,kb;
  if(a->f1&&!b->f1) return 0; if(b->f1&&!a->f1) return 1;
  ka=second?a->key2:a->key; kb=second?b->key2:b->key;
  if(ka==-1&&kb!=-1) return 0; if(ka!=-1&&kb==-1) return 1;
  if(ka!=-1) return (unsigned)ka>(unsigned)kb; return a->id>b->id; }
static int bef2(T*a,T*b){ if(a->fd&&!b->fd) return 1; if(b->fd&&!a->fd) return 0; if(a->size<b->size) return 1; if(a->size!=b->size) return 0; return a->id==b->id&&a->off>b->off; }
static void sh(T**a,int n,int mode){ int g=n,adj=1,i,sw; T*t; if(n<2) return;
  do{ adj=1-adj; g=g/2+adj; do{ sw=0; for(i=0;i<n-g;i++) if(mode==2?bef2(a[i+g],a[i]):bef(a[i+g],a[i],mode)){ t=a[i];a[i]=a[i+g];a[i+g]=t; sw=1; } }while(sw); }while(g!=1); }
static int run(int*out){ T*a[M],*b[M]; int i,n=0,m=0,o=0; char seen[1024];
  for(i=0;i<n0;i++) a[i]=&L0[i]; sh(a,n0,0);
  for(i=0;i<npre2;i++) b[n++]=&P2[i]; for(i=0;i<n0;i++) if(!a[i]->gone) b[n++]=a[i]; sh(b,n,1);
  for(i=0;i<nnew;i++) a[m++]=&NW[i]; for(i=0;i<n;i++) a[m++]=b[i]; sh(a,m,2);
  memset(seen,0,sizeof seen); for(i=0;i<m;i++) if(a[i]->var>=0&&!seen[a[i]->id&1023]){ seen[a[i]->id&1023]=1; out[o++]=a[i]->var; } return o; }
static int score(void){ int o[M],n=run(o),i,s=0; if(n!=ntar) return 999; for(i=0;i<n;i++) s+=tar[i]==-6?(o[i]!=600&&o[i]!=500):tar[i]==-7?(o[i]!=701&&o[i]!=500):(tar[i]!=-5&&o[i]!=tar[i]); return s; }
static unsigned rs; static unsigned rn(unsigned n){ rs=rs*1664525u+1013904223u; return (rs>>8)%n; }
static void place(int*p){ int i; for(i=0;i<nu;i++){ T*d=&L0[upos[i]]; T*s=&uv[p[i]]; d->key=s->key; d->key2=s->key2; d->gone=s->gone; d->fd=s->fd; d->var=s->var; d->f1=s->f1; d->size=s->size; } }
static T rd(FILE*f){ T t; if(fscanf(f,"%d%d%d%d%d%d%d%d%d",&t.id,&t.f1,&t.key,&t.size,&t.off,&t.fd,&t.var,&t.key2,&t.gone)!=9) exit(3); return t; }
int main(int c,char**v){ FILE*f=fopen(v[1],"r"); int i,j,b,cur,best=999,p[M],q[M],bp[M]; double T0; long it=0; time_t t0=time(0); int secs=atoi(v[2]); rs=atoi(v[3])*7919u+13;
  if(fscanf(f,"%d%d%d%d%d",&n0,&npre2,&nnew,&ntar,&nu)!=5) return 2;
  for(i=0;i<n0;i++) L0[i]=rd(f); for(i=0;i<npre2;i++) P2[i]=rd(f); for(i=0;i<nnew;i++) NW[i]=rd(f); for(i=0;i<ntar;i++) fscanf(f,"%d",&tar[i]); for(i=0;i<nu;i++) fscanf(f,"%d",&upos[i]);
  for(i=0;i<nu;i++){ uv[i]=L0[upos[i]]; p[i]=i; }
  if(secs==0){ int o[M],n=run(o); for(i=0;i<n;i++) printf("%d ",o[i]); printf("\nscore %d\n",score()); return 0; }
  while(time(0)-t0<secs&&best&&(!getenv("MAXITS")||it<atol(getenv("MAXITS")))){ if(c>4){ for(i=0;i<nu;i++) p[i]=i; for(b=rn(1+atoi(v[4]));b>0;b--){ i=rn(nu); j=rn(nu); { int q1=p[i];p[i]=p[j];p[j]=q1; } } }
    else for(i=nu-1;i>0;i--){ j=rn(i+1); b=p[i];p[i]=p[j];p[j]=b; } place(p); cur=score();
    for(j=0;j<(c>4?1500:6000)&&best;j++){ memcpy(q,p,sizeof p); for(b=1+rn(3);b>0;b--){ int x=rn(nu),y=rn(nu),k,t; if(rn(2)){ t=q[x];q[x]=q[y];q[y]=t; } else { t=q[x]; if(x<y) for(k=x;k<y;k++) q[k]=q[k+1]; else for(k=x;k>y;k--) q[k]=q[k-1]; q[y]=t; } }
      place(q); i=score(); it++; if(i<=cur||rn(400)==0){ cur=i; memcpy(p,q,sizeof p); if(i<best){ best=i; memcpy(bp,p,sizeof p); } } } }
  printf("best %d its %ld order",best,it); for(i=0;i<nu;i++) printf(" %d",uv[bp[i]].var>=0?uv[bp[i]].var:-100-uv[bp[i]].key); printf(" |"); for(i=0;i<nu;i++) printf(" %d",bp[i]); printf("\n"); if(getenv("SHOW")){ int o[M],n; place(bp); n=run(o); for(i=0;i<n;i++) printf("%d%s ",o[i],o[i]!=tar[i]?"*":""); printf("(%d of %d)\n",n,ntar); } return best!=0; }
