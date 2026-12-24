// one middle square P, unit side 1. A sideways push along the top wall with a positive pair error is impossible for total>=2.
// rows hold lower bounds of the coefficients on a cell of tilts (P, pusher, partner); all variables >=0.
#include <bits/stdc++.h>
using namespace std;typedef double D;const D HP=M_PI/2,E=1e-13;const int NV=14;typedef array<D,NV> Row;struct LP{vector<Row>A;vector<D>b;};
static D XP[NV];
template<class F> static D solveT(const LP&P,vector<D>&y,F tol){int m=P.A.size(),nv=NV,n=nv+m+1,W=n+1;static thread_local vector<F>TB;TB.assign((m+2)*W,0);auto a=[&](int i,int j)->F&{return TB[i*W+j];};static thread_local vector<int>B;B.assign(m,0);
  vector<F>sc(m);bool neg=false;for(int i=0;i<m;i++){D mx=0;for(int j=0;j<nv;j++)mx=max(mx,fabs(P.A[i][j]));F q=mx>4?1/mx:1;sc[i]=q;for(int j=0;j<nv;j++)a(i,j)=P.A[i][j]*q;a(i,nv+i)=1;a(i,nv+m)=-1;a(i,n)=P.b[i]*q;B[i]=nv+i;if(P.b[i]<0)neg=true;}
  for(int j=0;j<5;j++)a(m,j)=-1; a(m+1,nv+m)=1;
  auto piv=[&](int r,int c){F p=1/a(r,c);F*R=&a(r,0);for(int j=0;j<W;j++)R[j]*=p;R[c]=1;for(int i=0;i<m+2;i++)if(i!=r){F f=a(i,c);if(f==0)continue;F*Q=&a(i,0);for(int j=0;j<W;j++)Q[j]-=f*R[j];Q[c]=0;}B[r]=c;};
  auto run=[&](int o,int lim)->int{int it=0;while(1){int c=-1;F bst=-1e-9;bool bland=it>150;for(int j=0;j<lim;j++){F v=a(o,j);if(v<bst){c=j;if(bland)break;bst=v;}}if(c<0)return 0;
      F br=1e300;for(int i=0;i<m;i++)if(a(i,c)>tol)br=min(br,(max((F)0,a(i,n))+(F)1e-10)/a(i,c));if(br>=1e299)return 2;
      int r=-1;for(int i=0;i<m;i++)if(a(i,c)>tol&&max((F)0,a(i,n))/a(i,c)<=br&&(r<0||(bland?B[i]<B[r]:a(i,c)>a(r,c))))r=i;piv(r,c);if(++it>1200)return 3;}};
  y.assign(m,0);
  if(neg){int r=0;for(int i=1;i<m;i++)if(a(i,n)<a(r,n))r=i;piv(r,nv+m);int s=run(m+1,n);if(s)return 9;
    if(-a(m+1,n)>1e-8){for(int i=0;i<m;i++)y[i]=max((F)0,a(m+1,nv+i))*sc[i];return -1;}
    for(int i=0;i<m;i++)if(B[i]==nv+m){int c=-1;for(int j=0;j<nv+m;j++)if(fabs((D)a(i,j))>1e-7&&(c<0||fabs((D)a(i,j))>fabs((D)a(i,c))))c=j;if(c>=0)piv(i,c);}}
  int s=run(m,nv+m);if(s)return 9;for(int i=0;i<m;i++)y[i]=max((F)0,a(m,nv+i))*sc[i];
  // consistency: primal point feasible, dual vector feasible
  D x[NV]={0};for(int i=0;i<m;i++)if(B[i]<nv)x[B[i]]=a(i,n);copy(x,x+NV,XP);D bad=0;for(int i=0;i<m;i++){D t=-P.b[i];for(int j=0;j<nv;j++)t+=P.A[i][j]*x[j];bad=max(bad,t*(D)sc[i]);}
  for(int j=0;j<nv;j++){D t=j<5?1:0;for(int i=0;i<m;i++)t-=y[i]*P.A[i][j];bad=max(bad,t);}
  return bad>1e-6?9:(D)a(m,n);}
static long fb=0,tr9=0;
static D solve(const LP&P,vector<D>&y){D v=solveT<double>(P,y,1e-8);if(v==9){fb++;v=solveT<long double>(P,y,1e-11L);if(v==9)tr9++;}return v;}


enum{A_,B_,D_,E_,M_,X0,X1,Y0,Y1,XA,XB,TD,TE,HH};
struct I{D l,h;};static I cs(D l,D h){return {max(0.,cos(h)-E),min(1.,cos(l)+E)};}static I sn(D l,D h){return {max(0.,sin(l)-E),min(1.,sin(h)+E)};}
static I uu(D l,D h){auto f=[](D x){return cos(x)+sin(x);};D a=f(l),b=f(h);return {max(1.,min(a,b)-E),(l<=M_PI/4&&M_PI/4<=h)?1.4142135623731:max(a,b)+E};}
static D phl(I u){return max(0.,(u.l-1)*(u.l-1)/(2*u.l)-E);}
static D fh(D l,D h){auto f=[](D t){D s=sin(t),c=cos(t);return s*c/(1+s);};const D m=0.66623943249252;/* argmax of s(1-s)/c */return min(.3002831061,((l<=m&&m<=h)?.3002831061:max(f(l),f(h))+E));}
// max of u+c and u+s need lower bounds: concave-ish sums, take endpoints and interval ends
static D lowsum(D a,D b,D l,D h){ // a cos + b sin on [l,h] in [0,pi/2], a,b>=0 : concave => min at the ends
  return min(a*cos(l)+b*sin(l),a*cos(h)+b*sin(h))-E;}

static D xof(D th){return tan((HP-th)/2);} static D omg(D x){return (1+2*x-x*x)/2;}
struct Case{int posA,posB,kind,who,type;}; // here who 0,1: push of D,E ; 2: column of A (partner D)
static int BR=0,DO=0,EO=0;
 // who 0: D pushed right, 1: E pushed left. type 0 '+', 1 '-'(slope<=1)
static int SKIP=0;
static void build(const Case&C,const D*lo,const D*hi,LP&P){P.A.clear();P.b.clear();Row r;auto Z=[&]{r.fill(0);};auto put=[&](D b){P.A.push_back(r);P.b.push_back(b);};
  I c=cs(lo[0],hi[0]),s=sn(lo[0],hi[0]),u=uu(lo[0],hi[0]);
  Z();r[X0]=r[X1]=1;r[M_]=u.l;put(1);Z();r[X0]=r[X1]=-1;r[M_]=-u.h;put(-1);Z();r[Y0]=r[Y1]=1;r[M_]=u.l;put(1);Z();r[Y0]=r[Y1]=-1;r[M_]=-u.h;put(-1);
  Z();r[XA]=1;r[A_]=1;r[X0]=-1;r[M_]=-(u.h-1);put(0);Z();r[XB]=1;r[B_]=1;r[X1]=-1;r[M_]=-(u.h-1);put(0);
  Z();r[A_]=-1;r[X0]=1;put(0);Z();r[B_]=-1;r[X1]=1;put(0);
  // neighbour rows multiplied so that only cos,sin of P occur.  above, vertex height m h, slope g/h : a h + (a-xg) g <= h(1-y0) - m h^2
  auto above=[&](int a,int xg,I h,I g){Z();r[a]=h.l;r[a]+=g.l;r[xg]=-g.h;r[Y0]=h.l;r[M_]=h.l*h.l;put(h.h);};
  auto below=[&](int a,int xg,I h,I g){Z();r[a]=g.l+h.l;r[xg]=-h.h;r[Y0]=-g.h;r[M_]=-h.h*g.h;put(0);};
  if(C.posA>0)above(A_,X0,c,s);else below(A_,X0,c,s); if(C.posB>0)above(B_,X1,s,c);else below(B_,X1,s,c);
  Z();r[A_]=r[D_]=r[TD]=1;if(C.posA>0){r[Y0]=1;r[M_]=c.l;r[A_]-=.3002831062;}put(1);
  Z();r[B_]=r[E_]=r[TE]=1;if(C.posB>0){r[Y0]=1;r[M_]=s.l;r[B_]-=.3002831062;}put(1);
  above(D_,X0,c,s);Z();r[D_]=1;r[X0]=-1;r[M_]=-(u.h-1);put(0);Z();r[D_]=-1;r[X0]=1;put(0);Z();r[D_]=r[TD]=r[Y0]=1;r[M_]=c.l;put(1);
  if(C.kind==1){Z();r[Y0]=r[M_]=r[E_]=r[TE]=1;put(1);}else{above(E_,X1,s,c);Z();r[E_]=1;r[X1]=-1;r[M_]=-(u.h-1);put(0);Z();r[E_]=-1;r[X1]=1;put(0);Z();r[E_]=r[TE]=r[Y0]=1;r[M_]=s.l;put(1);}
  Z();r[D_]=r[E_]=1;put(1);
  int d=C.who==1?E_:C.who==0?D_:A_,e=C.who==1?D_:C.who==0?E_:D_,xg=C.who==1?X1:C.who==0?X0:Y0,td=C.who==1?TE:C.who==0?TD:XA;I h=C.who==1?s:c,g=C.who==1?c:s;
  // d is the pusher (gap td to its wall, height HH), e its partner; slope>=1 towards the wall
  if(C.who<2){Z();r[d]=-1;r[Y1]=1;put(0);Z();r[d]=h.l+g.l;r[xg]=h.l;r[M_]=h.l*h.l;r[Y1]=-g.h;put(h.h);Z();r[td]=1;r[d]=1;r[Y1]=-1;r[M_]=-(u.h-1);put(0);}
  Z();r[xg]=1;r[M_]=h.l;r[d]=-fh(lo[1],hi[1]);r[HH]=-1;put(0);Z();r[HH]=1;r[d]=1;r[e]=1;put(1);
  I cd=cs(lo[1],hi[1]),sd=sn(lo[1],hi[1]),se=sn(lo[2],hi[2]),ue=uu(lo[2],hi[2]),ud=uu(lo[1],hi[1]);D L21=lowsum(2,1,lo[2],hi[2]),L12=lowsum(1,2,lo[2],hi[2]);
  Z();r[e]=L21;r[HH]=1;r[d]=cd.l;r[td]=-1;put(1);
  if(BR&1){Z();r[e]=L12;r[HH]=1;r[d]=cd.l;r[td]=-1;put(1);}else{Z();r[e]=se.l;r[td]=-1;put(0);}
  if(BR&2){Z();r[e]=L21;r[HH]=1;r[d]=sd.l;r[td]=-1;put(1);}else{Z();r[e]=ue.l;r[td]=-1;r[d]=-cd.h;put(0);}
  if(BR&4){Z();r[e]=L12;r[HH]=1;r[d]=sd.l;r[td]=-1;put(1);}else{Z();r[e]=se.l;r[td]=-1;r[d]=-cd.h;put(0);}
  if(C.who==2){Z();r[e]=1+phl(ue);r[d]=-cd.h;r[td]=-1;put(0);}
  if(C.who==2&&EO==4){I ce=cs(lo[2],hi[2]);Z();r[e]=se.l*se.l+ce.l*ue.l;r[td]=-se.h;r[HH]=ce.l;r[d]=ce.l*cd.l;put(ce.h);} // line along D's edge: exact slope tan(tilt of D)
  if(C.who==2&&DO<3){auto fr=[&](int q,int o,int xs,I hh,I gg){Z();if(o==0){r[q]=1;r[Y1]=-1;put(0);}else if(o==1){r[q]=1;r[xs]=-1;put(0);}else{above(q,xs,hh,gg);Z();r[q]=-1;r[xs]=1;put(0);}};fr(D_,DO,X0,c,s);fr(E_,EO,X1,s,c);}
  D f[5]={0,0,0,0,phl(u)};f[e]=phl(ue);f[d]=phl(ud);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){Z();r[i]=1+f[i];r[j]=1+f[j];put(1);}}
static bool closed(const LP&P,D v,const vector<D>&y){int m=P.A.size();D yb=0;for(int i=0;i<m;i++)yb+=y[i]*P.b[i];if(v==-1){D q=0;for(int j=0;j<NV;j++){D t=0;for(int i=0;i<m;i++)t+=y[i]*P.A[i][j];q+=min(0.,t-1e-10);}return q-yb>1e-7;}
  D e=0;for(int j=0;j<NV;j++){D t=j<5?1:0;for(int i=0;i<m;i++)t-=y[i]*P.A[i][j];e+=max(0.,t+1e-10);}return yb+e<2-1e-7;}
int main(int c,char**v){D TL=atof(v[1]);LP P;vector<D>y;mt19937_64 g(1);uniform_real_distribution<D>U(0,1);normal_distribution<D>N;
 vector<Case>Cs;for(int kind=1;kind<3;kind++)for(int pA=0;pA<2;pA++)for(int pB=0;pB<2;pB++)for(int who=0;who<3;who++){if(pA&&pB)continue;if(kind==2&&who==1)continue;if(who!=2)continue;if(who==2&&!(pA&&!pB&&kind==1))continue;Cs.push_back({pA,pB,kind,who,1});}
 for(auto&C:Cs)for(DO=3;DO<4;DO++)for(EO=3;EO<5;EO++)for(BR=0;BR<8;BR++){D best=-3,bt[3]={0};auto t0=chrono::steady_clock::now();while(chrono::duration<D>(chrono::steady_clock::now()-t0).count()<1){D t[3];for(D&q:t)q=U(g)*HP;D l1=EO==3?HP/2:0,l2=EO==4?HP/2:0;t[1]=l1+(HP-l1)*U(g);t[2]=l2+(HP-l2)*U(g);build(C,t,t,P);D b=solve(P,y);if(b==9)b=-2;D e=.3;while(e>1e-3){D z[3];for(int i=0;i<3;i++)z[i]=min(HP,max(i==1?l1:i==2?l2:0.,t[i]+e*N(g)));build(C,z,z,P);D w=solve(P,y);if(w!=9&&w>b){b=w;copy(z,z+3,t);}else e*=.95;}if(b>best){best=b;copy(t,t+3,bt);}}
  printf("mirrored II, %c kind %d A%c B%c pusher %c D%d E%d case %d: max %.4f (%.2f %.2f %.2f)",C.type?'-':'+',C.kind,C.posA?'+':'-',C.posB?'+':'-', "DEA"[C.who],DO,EO,BR,best,bt[0],bt[1],bt[2]);
  if(best<1.9999&&TL>0){struct Q{D l[3],h[3];int d;};vector<Q>st;st.push_back({{0,EO==3?HP/2-1e-9:0,EO==4?HP/2-1e-9:0},{HP,HP,HP},0});long n=0;bool op=false;while(!st.empty()){Q b=st.back();st.pop_back();n++;build(C,b.l,b.h,P);D w=solve(P,y);if(w!=9&&closed(P,w,y))continue;if(b.d>45||n>3000000){op=true;printf(" OPEN [%.3f %.3f][%.3f %.3f][%.3f %.3f] %.4f",b.l[0],b.h[0],b.l[1],b.h[1],b.l[2],b.h[2],w);break;}int k=0;for(int i=1;i<3;i++)if(b.h[i]-b.l[i]>b.h[k]-b.l[k]+1e-12)k=i;D m=(b.l[k]+b.h[k])/2;Q q=b;q.d++;q.h[k]=m;st.push_back(q);q=b;q.d++;q.l[k]=m;st.push_back(q);}if(!op)printf(" CLOSED %ld cells",n);}
  puts("");fflush(stdout);}
}
