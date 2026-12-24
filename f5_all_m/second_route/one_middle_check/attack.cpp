// attack on the steep lemma with real squares, exact penalty climbs. >0 would be a counterexample
#include <bits/stdc++.h>
using namespace std;typedef double D;const D H=M_PI/2;typedef array<D,12> V;
D sup(D X,D Y,D s,D t,D nx,D ny){D c=s*cos(t),q=s*sin(t);D v[4][2]={{X+q,Y},{X+q+c,Y+q},{X+c,Y+q+c},{X,Y+c}};D m=-9;for(auto&w:v)m=max(m,w[0]*nx+w[1]*ny);return m;}
D viol,obj;
void ev(const V&v){D a=v[0],p=v[1],d=v[2],XA=v[3],YA=v[4],x0=v[5],y0=v[6],XD=v[7],YD=v[8],tA=v[9],t=v[10],tD=v[11];D s=0;auto le=[&](D x){if(x>0)s+=x;};auto h=[](D z){return cos(z)+sin(z);};
 for(int i=0;i<9;i++)le(-v[i]);for(int i=9;i<12;i++){le(-v[i]);le(v[i]-H);}
 le(XA+a*h(tA)-1);le(YA+a*h(tA)-1);le(x0+p*h(t)-1);le(y0+p*h(t)-1);le(XD+d*h(tD)-1);le(YD+d*h(tD)-1);le(XA+a+p-x0-p*h(t));le(YA+a+d-YD-d*h(tD));
 D b=1-x0-p;D e=min({1-a,1-p,1-b,1-d});le(-b);
 D g=9;for(int k=0;k<8;k++){D an=(k<4?tA:t)+(k%4)*H,nx=cos(an),ny=sin(an);if(ny<=1e-9)continue;g=min(g,sup(x0,y0,p,t,nx,ny)+sup(XA,YA,a,tA,-nx,-ny));}le(g);
 g=9;for(int k=0;k<8;k++){D an=(k<4?tA:tD)+(k%4)*H,nx=cos(an),ny=sin(an);if(nx>1e-9||ny<-1e-9)continue;D ang=max(0.,ny+nx);g=min(g,max(0.,sup(XA,YA,a,tA,nx,ny)+sup(XD,YD,d,tD,-nx,-ny))+ang);}le(g);
 D S[5]={a,p,b,d,e};sort(S,S+5);obj=min(S[0]+S[1]+S[2]+S[3]+S[4]-2,S[0]+S[1]+S[2]-1);viol=s;}
int main(){mt19937_64 r(3);uniform_real_distribution<D>U(0,1);normal_distribution<D>N;D best=-9;auto T0=chrono::steady_clock::now();long k=0;int near=0;V bv;
 while(chrono::duration<D>(chrono::steady_clock::now()-T0).count()<200){V v;for(int i=0;i<3;i++)v[i]=.1+.4*U(r);for(int i=3;i<9;i++)v[i]=.6*U(r);for(int i=9;i<12;i++)v[i]=H*U(r);D w=3;auto f=[&](const V&q){ev(q);return obj-w*viol;};D c=f(v),sg=.15;
  for(int i=0;i<60000;i++){if(i==20000){w=30;c=f(v);sg=.02;}if(i==40000){w=1000;c=f(v);sg=.002;}V q=v;for(int j=0;j<12;j++)if(U(r)<.35)q[j]+=sg*N(r);D g=f(q);if(g>=c){c=g;v=q;sg=min(.2,sg*1.02);}else sg=max(1e-8,sg*.9985);}
  ev(v);k++;if(viol<1e-7){if(obj>-1e-3)near++;if(obj>best){best=obj;bv=v;printf("%.3e viol %.1e |",obj,viol);for(D x:v)printf(" %.3f",x);puts("");fflush(stdout);}}}
 printf("climbs %ld, within 1e-3 of the bound %d, best %.3e\n",k,near,best);}
