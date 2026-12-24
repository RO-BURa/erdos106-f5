// N25, T>=1 (m=1). Rigorous box check of
//  (S) a*uA > L+kap      (M) a*w + is*R0 > L+kap
// t in [pi/4,pi/2], x in [0,1], L,del>=0, L+del<=q, 0<=p<=L.  a>=max(1-c+(L+del)/T+del+2p, ((L+del)/T+del+p)/f, q-del)
// kap<=min(K1 (a+1), sqrt(K2 p (a+1))), K1=1/(2 sqrt2), K2=(3+2sqrt2)/(2 sqrt2).   Both sides increase in a with factor > K1 or handled by evaluating kap at the same lower a:
//  a*W-kap(a) is increasing in a when W>=1/2 (kap'<=K1 on the linear part, and min of two increasing functions is bounded by the linear part's slope only where it is active) -> we use  kap<=K1(a+1) and, separately, kap<=lam*p+K2(a+1)/(4 lam) (AM-GM) with slope K2/(4 lam)<=1/2.
#include <bits/stdc++.h>
using namespace std;typedef double D;const D E=1e-12,K1=0.3535533905933,K2=2.0606601717799;
struct Bx{D l[5],h[5];int d;}; // t,x,L,del,p
static D uA(D x){return (1+2*x-x*x)/(1+x*x);} static D om(D x){return (1+2*x-x*x)/2;} static D fA(D x){return x*(1-x*x)/(1+x*x);}
int main(){const D XM=0.48586827175664565;/* argmax f */ const D XU=M_SQRT2-1;/* argmax uA */long n=0;int dm=0;vector<Bx>st;Bx b0={{M_PI/4,0,0,0,0},{M_PI/2,1,.4142135623731,.4142135623731,.4142135623731},0};st.push_back(b0);
 while(!st.empty()){Bx b=st.back();st.pop_back();n++;dm=max(dm,b.d);if(n>400000000){puts("limit");return 1;}
  D tl=b.l[0],th=b.h[0];D cl=max(0.,cos(th)-E),ch=cos(tl)+E,sl=sin(tl)-E,sh=min(1.,sin(th)+E);D qh=sin(tl)+cos(tl)-1+E;/* q decreasing on [pi/4,pi/2] */D ql=max(0.,sin(th)+cos(th)-1-E);D iTl=cl/sh,iTh=ch/sl; // 1/T
  D Ll=b.l[2],Lh=min(b.h[2],qh),dl=b.l[3],pl=b.l[4],ph=min(b.h[4],Lh);
  if(Ll+dl>qh||pl>Lh+E||b.l[4]>b.h[2])continue;
  D xl=b.l[1],xh=b.h[1];D fh=(xl<=XM&&XM<=xh)?fA(XM):max(fA(xl),fA(xh));fh+=E;D ul=min(uA(xl),uA(xh))-E,wl=om(xl)-E;D isl=xh<=0?1e9:max(0.,(1-xh*xh)/(2*xh)-E);
  D base=(Ll+dl)*iTl+dl;D a=max({1-ch+base+2*pl,(base+pl)/fh,ql-b.h[3]})-E;a=max(a,0.);
  // R0 = T(q-L-del)+(L+del)/T+del+2p+T L  = T(q-del) + ... ; q-del>=L ; T>=1/iTh>=1
  D Tl=1/iTh;D R0=Tl*max(ql-b.h[3],Ll)+base+2*pl-E;R0=max(R0,0.);
  auto good=[&](D W,D add)->bool{ // a*W+add > Lh + kap for every a' >= a
    if(W-K1>0&&a*W+add-Lh-K1*(a+1)>1e-9)return true;
    // AM-GM with lam: slope K2/(4lam)<=W ; best lam=sqrt(K2(a+1)/(4 ph))
    if(ph<=0)return a*W+add-Lh>1e-9; D lam=max(sqrt(K2*(a+1)/(4*ph)),K2/(4*W));return a*W+add-Lh-lam*ph-K2*(a+1)/(4*lam)>1e-9;};
  if(good(ul,0)&&good(wl,isl*R0))continue;
  if(b.d>70){printf("open t[%.5f %.5f] x[%.5f %.5f] L[%.5f %.5f] del[%.5f %.5f] p[%.5f %.5f] a %.4f\n",tl,th,xl,xh,Ll,b.h[2],dl,b.h[3],pl,b.h[4],a);return 1;}
  D sc[5]={1,1,2,2,3};int k=0;for(int i=1;i<5;i++)if((b.h[i]-b.l[i])*sc[i]>(b.h[k]-b.l[k])*sc[k])k=i;D mi=(b.l[k]+b.h[k])/2;Bx c=b;c.h[k]=mi;c.d++;st.push_back(c);c=b;c.l[k]=mi;c.d++;st.push_back(c);}
 printf("all boxes closed: %ld boxes, depth %d\n",n,dm);}
