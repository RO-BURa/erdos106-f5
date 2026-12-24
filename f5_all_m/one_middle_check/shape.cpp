// real layouts with the edges of N30 (kind I or II) and every triple above 1: penalty climbs, for testing the rows
#include <bits/stdc++.h>
using namespace std;typedef double D;const D H=M_PI/2;typedef array<D,20> V; // s,X,Y,t of a,b,d,e,p
D sup(D X,D Y,D s,D t,D nx,D ny){D c=s*cos(t),q=s*sin(t);D v[4][2]={{X+q,Y},{X+q+c,Y+q},{X+c,Y+q+c},{X,Y+c}};D m=-9;for(auto&w:v)m=max(m,w[0]*nx+w[1]*ny);return m;}
int main(int c,char**a){mt19937_64 r(atoi(a[1]));uniform_real_distribution<D>U(0,1);normal_distribution<D>N;auto T0=chrono::steady_clock::now();D TL=atof(a[2]);
 int Ex[][3]={{0,4,0},{4,1,0},{2,3,0},{0,2,1},{1,3,1},{4,2,1},{4,3,1}};
 while(chrono::duration<D>(chrono::steady_clock::now()-T0).count()<TL){int kind=1+(U(r)<.5);array<D,5>g;for(D&x:g)x=N(r)*.3;array<D,5> gt;for(D&x:gt)x=N(r)*.15;V v;for(int i=0;i<5;i++){v[4*i]=.2+.25*U(r);v[4*i+1]=.6*U(r);v[4*i+2]=.6*U(r);v[4*i+3]=H*U(r);}
  D viol,tr;auto f=[&](const V&q,D w){viol=0;auto le=[&](D x){if(x>0)viol+=x;};auto S=[&](int i){return q[4*i];};auto W=[&](int i){return q[4*i]*(cos(q[4*i+3])+sin(q[4*i+3]));};
    for(int i=0;i<5;i++){le(.01-S(i));le(-q[4*i+1]);le(-q[4*i+2]);le(-q[4*i+3]);le(q[4*i+3]-H);le(q[4*i+1]+W(i)-1);le(q[4*i+2]+W(i)-1);}
    for(int e=0;e<7;e++){int A=Ex[e][0],B=Ex[e][1],z=Ex[e][2];if(e==6&&kind==2)z=0;le(q[4*A+1+z]+S(A)+S(B)-q[4*B+1+z]-W(B));}
    for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){D m=9;for(int k=0;k<8;k++){D an=q[4*(k<4?i:j)+3]+(k%4)*H,x=cos(an),y=sin(an);m=min(m,sup(q[4*i+1],q[4*i+2],S(i),q[4*i+3],x,y)+sup(q[4*j+1],q[4*j+2],S(j),q[4*j+3],-x,-y));}le(m);}
    tr=9;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++)tr=min(tr,S(i)+S(j)+S(k));D o=min(tr,1.002);for(int i=0;i<5;i++)o+=.05*(g[i]*S(i)+gt[i]*q[4*i+3]);return o-w*viol;};
  D w=3,b=f(v,w),sg=.15;for(int i=0;i<60000;i++){if(i==20000){w=30;b=f(v,w);sg=.03;}if(i==40000){w=3000;b=f(v,w);sg=.003;}V q=v;for(int j=0;j<20;j++)if(U(r)<.25)q[j]+=sg*N(r);D h=f(q,w);if(h>=b){b=h;v=q;sg=min(.2,sg*1.02);}else sg=max(1e-9,sg*.9985);}
  f(v,1);if(viol<1e-8&&tr>1+1e-6){printf("%d",kind);for(D x:v)printf(" %.15g",x);puts("");}}}
