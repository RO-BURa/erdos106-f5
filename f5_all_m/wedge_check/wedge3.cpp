#include <bits/stdc++.h>
using namespace std;typedef double D;const D HP=M_PI/2;const int NV=12;typedef array<D,NV> Row;struct LP{vector<Row>A;vector<D>b;};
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

enum{A_,B_,D_,E_,M_,X0,X1,Y0,XA,XB,XD,XE};
static D phi(D t){D u=cos(t)+sin(t);return (u-1)*(u-1)/(2*u);}
static D Om(D th,D tau){D c=cos(th),s=sin(th);if(c<1e-9)return tau;return max(tau*c+(1-c)*(1-s)/c,tau*(c+s)-(1-s)*(c+s)/c);}
static int OPT=0;
// one side: square a next to the wall, its partner d, P's vertex height m*h on this side, slope T of P's upper edge seen from the wall
static int MASK=~0; // bits: 0 edge A->P, 1 alpha>=0, 2 L1, 3 column, 4 pairs with phi, 5 triples, 6 D->E, 7 gaps of P, 8 plain N18 column
static void side(LP&P,int a,int d,int xg,int xa,int xd,D h,D T,D u,D th,D td,int ch){Row r;auto Z=[&]{r.fill(0);};auto put=[&](D b){P.A.push_back(r);P.b.push_back(b);};
  if(MASK&1){Z();r[xa]=1;r[a]=1;r[xg]=-1;r[M_]=-(u-1);put(0);}
  if(MASK&2){Z();r[a]=-1;r[xg]=1;put(0);}
  D w=1/(1+T);if(MASK&4){Z();r[a]=1;r[Y0]=w;r[M_]=h*w;r[xg]=-T*w;put(w);}
  D c=cos(th),s=sin(th),ud=cos(td)+sin(td),fd=phi(td),kd=sin(td)*cos(td)/ud;
  if(MASK&256){Z();r[a]=1;r[d]=1;r[Y0]=1;r[M_]=h;r[a]-=(c>1e-9?s*(1-s)/c:0);put(1);}
  if(!(MASK&8))return;Z();
  // everything multiplied by W=co/(1+T): column with slope si/co
  if(ch<2){D x=ch==0?th:td;D nx=cos(x),ny=sin(x);if(ch==0&&th<1e-12){nx=0;ny=1;} // normal (nx,ny), tau=nx/ny
    D om=c<1e-9?nx:max(nx*c+ny*(1-c)*(1-s)/c,nx*(c+s)-ny*(1-s)*(c+s)/c);
    D k=1/((1+T)*(nx+ny));r[a]=(ny*(1+T)+om)*k;r[d]=(ny*(1+fd)-nx*kd)*k;r[Y0]=ny*k;r[M_]=h*ny*k;r[xg]=-T*ny*k;r[xd]=-nx*k;put(ny*k);}
  else{D x=ch==2?th:td;D nx=sin(x),ny=cos(x);if(nx>ny)nx=ny=M_SQRT1_2;/* slope <=1 */ D k=1/((1+T)*(nx+ny));r[a]=(ny*(1+T)-nx*c)*k;r[d]=(ny+nx)*(1+fd)*k;r[Y0]=ny*k;r[M_]=h*ny*k;r[xg]=-T*ny*k;r[xa]=-nx*k;put(ny*k);}}
static void build(const D*t,int cA,int cB,LP&P){P.A.clear();P.b.clear();Row r;auto Z=[&]{r.fill(0);};auto put=[&](D b){P.A.push_back(r);P.b.push_back(b);};
  D c=cos(t[4]),s=sin(t[4]),u=c+s;if(MASK&128){Z();r[X0]=r[X1]=1;r[M_]=u;put(1);Z();r[X0]=r[X1]=-1;r[M_]=-u;put(-1);Z();r[Y0]=1;r[M_]=u;put(1);}
  side(P,A_,D_,X0,XA,XD,c,min(1e7,s/max(c,1e-9)),u,t[0],t[2],cA);side(P,B_,E_,X1,XB,XE,s,min(1e7,c/max(s,1e-9)),u,t[1],t[3],cB);
  if(MASK&64){Z();r[XD]=r[D_]=r[E_]=r[XE]=1;put(1);}
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){if(MASK&16){Z();r[i]=1+((MASK&512)?phi(t[i]):0);r[j]=1+((MASK&512)?phi(t[j]):0);put(1);}for(int k=j+1;k<5;k++){if(MASK&32){Z();r[i]=r[j]=r[k]=-1;put(-1);}}}
  if(OPT&1){Z();r[Y0]=r[M_]=r[D_]=1;put(1);} if(OPT&2){Z();r[Y0]=r[M_]=r[E_]=1;put(1);}}
static D val(const D*t,int cA,int cB,D*x=0){LP P;build(t,cA,cB,P);vector<D>y;D v=solve(P,y);if(v==9)return -2;if(x)copy(XP,XP+NV,x);return v;}

int main(int c,char**v){MASK=atoi(v[1]);D TL=atof(v[2]);mt19937_64 g(atoi(v[3]));uniform_real_distribution<D>U(0,1);normal_distribution<D>N;const char*nm[]={"+A","+D","-A","-D"};printf("mask %d:",MASK);
 D wb=-3;for(int cA=0;cA<4;cA++)for(int cB=0;cB<=cA;cB++){auto t0=chrono::steady_clock::now();D best=-3;D bt[5]={0};
  while(chrono::duration<D>(chrono::steady_clock::now()-t0).count()<TL){D t[5];for(D&q:t)q=U(g)*HP;D b=val(t,cA,cB);D e=.3;if(b<0)continue;
   while(e>1e-4){D z[5];for(int i=0;i<5;i++)z[i]=min(HP,max(0.,t[i]+(U(g)<.5?e*N(g):0)));D w=val(z,cA,cB);if(w>b){b=w;copy(z,z+5,t);}else e*=.96;}
   if(b>best){best=b;copy(t,t+5,bt);}}
  printf(" %s%s %.4f",nm[cA],nm[cB],best);if(best>2.0001)printf("(%.2f %.2f %.2f %.2f %.2f)",bt[0],bt[1],bt[2],bt[3],bt[4]);fflush(stdout);}puts("");}
