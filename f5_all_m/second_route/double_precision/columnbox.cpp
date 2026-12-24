// kind I, A above P, B below P, line A-D of type + with positive error. m=1.  Contradiction if
//  (S) a uA >= L+kap   and  (M) a w + is R >= L+kap,  is=(1-x^2)/(2x),  R >= j+L T+p,  j=(1-s)/c ,  kap<=K1(a+1), kap^2<=K p(a+1)
// mode 0: D top.  a>=c+L T, everything divided by a: r=c/a, L/a=c l, p/a=c pi.   N18: f>=r(1-T)+l s
// mode 1: D edge. a>=(T+j)/(1+T), a>=1-s+L T+p, a>=q, N18 a f>=c-s+L T
// mode 2: D side. a>=1-L, rest as mode 1.          L<=q/u, p<=L
#include <bits/stdc++.h>
using namespace std;typedef double D;const D E=1e-12,K1=0.3535533905933,K=2.0606601717799,XM=0.48586827175664565;
static D uA(D x){return (1+2*x-x*x)/(1+x*x);} static D om(D x){return (1+2*x-x*x)/2;} static D fA(D x){return x*(1-x*x)/(1+x*x);}
struct B{D l[5],h[5];int d;};
int main(){for(int mm=0;mm<4;mm++){int mode=mm<2?0:mm-1,sub=mm;int nv=mode?4:5;vector<B>st;B b0=mode?B{{0,0,0,0,0},{M_PI/2,1,.2929,.2929,0},0}:B{{0,0,0,0,0},{M_PI/2,1,1,1.4143,1.4143},0};st.push_back(b0);long n=0;int dm=0;bool op=false;
 while(!st.empty()){B b=st.back();st.pop_back();n++;dm=max(dm,b.d);D tl=b.l[0],th=b.h[0],cl=max(0.,cos(th)-E),ch=min(1.,cos(tl)+E),sl=max(0.,sin(tl)-E),sh=min(1.,sin(th)+E),xl=b.l[1],xh=b.h[1];
  D fh=((xl<=XM&&XM<=xh)?fA(XM):max(fA(xl),fA(xh)))+E,ul=min(uA(xl),uA(xh))-E,wl=om(xl)-E,isl=max(0.,(1-xh*xh)/(2*xh)-E);bool ok=false;
  if(mode==0){D r=b.l[2],rh=b.h[2],l=b.l[3],lh=b.h[3],p=b.l[4],ph=min(b.h[4],lh);D ex=sub==0?0:1-ch/(1+sl)-E;ex=max(0.,ex);D sc=sub==0?min(sin(tl)+cos(tl),sin(th)+cos(th))-E:sl;if(p>lh||r*(1+ex)+l*sc>1+E||cl*l>1+E)continue;lh=min(lh,min(cl>0?1/cl:9.,sc>0?(1-r*(1+ex))/sc:9.)+E);if(cl>0){D qh=((tl<=M_PI/4&&M_PI/4<=th)?M_SQRT2-1:max(sin(tl)+cos(tl),sin(th)+cos(th))-1)+E;D lm=rh*(qh/(1+qh)+E)/(cl*cl);if(l>lm)continue;lh=min(lh,lm);}ph=min(ph,lh);
   if(cl>0){D Th=sh/cl;D lo=min(r*(1-Th),rh*(1-Th))+l*sc;if(lo>fh+E)continue;}
   D kap=sqrt(K*ph*(ch+rh))+E;if(cl>0)kap=min(kap,K1*(1+rh/cl)+E);D rhs=ch*lh+kap;D R=r/(1+sh)+r*ex+l*sc+cl*p-E;ok=ul-rhs>1e-9&&wl+isl*max(0.,R)-rhs>1e-9;}
  else{D L=b.l[2],Lh=b.h[2],p=b.l[3],ph=min(b.h[3],Lh);if(p>Lh)continue;D qh=((tl<=M_PI/4&&M_PI/4<=th)?M_SQRT2-1:max(sin(tl)+cos(tl),sin(th)+cos(th))-1)+E,ql=min(sin(tl)+cos(tl),sin(th)+cos(th))-1-E;if(L>qh/(1+qh)+E)continue;Lh=min(Lh,qh/(1+qh)+E);
   D Tl=sl/ch;D jl=tan((M_PI/2-th)/2)-E,jh=tan((M_PI/2-tl)/2);D a=max({1-sh+L*Tl+p,(cl-sh+L*Tl)/fh});
   // (T+j)/(1+T)=(s+c j)/(c+s)=1/u
   if(mode==1)a=max(a,1/(1+qh)-E);else a=max(a,1-Lh-E);
   // d<=co*a-off : edge co=1+1/T, off=j/T+L ; side co=1 ; always d<=a+1
   D R=max(0.,jl)+L*Tl+p;auto good=[&](D W,D add){for(int o=0;o<2;o++){D co=1,off=-1;if(o==0){if(mode==1){if(sl<=0)continue;co=1+ch/sl;off=max(0.,jl)*cl/sh+L;}else off=0;}
      D d=max(0.,co*a-off);if(W>K1*co&&a*W+add-Lh-K1*d>1e-9)return true;if(ph<=0){if(a*W+add-Lh>1e-9)return true;continue;}D lam=max(sqrt(K*d/(4*ph)),K*co/(4*W));if(lam>0&&a*W+add-Lh-lam*ph-K*d/(4*lam)>1e-9)return true;}return false;};
   ok=good(ul,0)&&good(wl,isl*R);}
  if(ok)continue;if(b.d>75||n>60000000){printf("case %d OPEN",mm);for(int i=0;i<nv;i++)printf(" [%.4f %.4f]",b.l[i],b.h[i]);puts("");op=true;break;}
  int k=0;for(int i=1;i<nv;i++)if(b.h[i]-b.l[i]>b.h[k]-b.l[k]+1e-15)k=i;D m=(b.l[k]+b.h[k])/2;B q=b;q.d++;q.h[k]=m;st.push_back(q);q=b;q.d++;q.l[k]=m;st.push_back(q);}
 if(!op)printf("case %d closed: %ld boxes, depth %d\n",mm,n,dm);fflush(stdout);}}
