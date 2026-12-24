// m=1. G = Om*a + (1+T)*al + be/T + d*phi - tau*(XD+kappa), all divided by (1+tau). a>=max(s+be/T+d phi, d-1), al>=max(q-be+L,0), al<=q, L=max(XD,d phi), L<=be<=q
#include <bits/stdc++.h>
using namespace std;typedef double D;
int main(int c,char**v){mt19937_64 g(1);uniform_real_distribution<D>U(0,1);normal_distribution<D>N;
 auto F=[&](const D*z,D TL,D TH)->D{D t=z[0],th=z[1],x=z[2],w=z[3],d=z[4],be=z[5],XD=z[6];D C=cos(t),S=sin(t),T=S/C,q=C+S-1;if(t<atan(TL)||t>atan(TH)||th<0||th>M_PI/2||x<0||x>1||w<0||w>M_SQRT2-1||d<0||be<0||be>q||XD<0||XD>be)return 1e9;
  D ny=sin(th),nx=cos(th);/*tau=nx/ny*/D f1=ny*x+2*x*(nx-x*ny)/(1+x*x),f2=(nx-x*ny)*(1+2*x-x*x)/(1+x*x),Om=max(f1,f2);D ph=w*w/(2*(1+w)),k=d*w*(w+2)/(2*(1+w)),L=max(XD,d*ph);if(L>be)return 1e9;
  D a=max(S+be/T+d*ph,d-1),al=max(0.,q-be+L);D G=Om*a+ny*((1+T)*al+be/T+d*ph)-nx*(XD+k);return G/(1+d)/q;};
 D R[][2]={{1e-6,.25},{.25,.5},{.5,1},{1,2},{2,5},{5,1e6}};for(auto&r:R){D wb=1e9,W[7];for(int it=0;it<20000;it++){D z[7];D b=1e9;int k=0;while(b>1e8&&k++<200){D t=atan(r[0])+U(g)*(atan(r[1])-atan(r[0]));D q=cos(t)+sin(t)-1;D y[7]={t,U(g)*1.5708,U(g),U(g)*.4142,U(g)*4,U(g)*q,U(g)*q*U(g)};copy(y,y+7,z);b=F(z,r[0],r[1]);}if(b>1e8)continue;D e=.3;while(e>1e-6){D y[7];for(int i=0;i<7;i++)y[i]=z[i]+(U(g)<.4?e*N(g)*(i>=5?.2:1):0);for(int i=5;i<7;i++)y[i]=max(0.,y[i]);y[3]=min(max(y[3],0.),M_SQRT2-1);y[2]=min(1.,max(0.,y[2]));y[1]=min(M_PI/2,max(0.,y[1]));D h=F(y,r[0],r[1]);if(h<b){b=h;copy(y,y+7,z);}else e*=.98;}if(b<wb){wb=b;copy(z,z+7,W);}}
  printf("T in [%g,%g] min G/(1+d)/q = %.5f at T %.4f tau %.3f x %.3f w %.3f d %.3f be %.4f XD %.4f q %.4f\n",r[0],r[1],wb,tan(W[0]),1/tan(W[1]),W[2],W[3],W[4],W[5],W[6],cos(W[0])+sin(W[0])-1);fflush(stdout);}}
