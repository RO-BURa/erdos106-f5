// one middle square P, A left, B right neighbour; D partner of A (LT), E partner of B (RT). fixed tilts.
#include <bits/stdc++.h>
using namespace std;typedef double D;const D HP=M_PI/2;const int NV=16;typedef array<D,NV> Row;struct LP{vector<Row>A;vector<D>b;};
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


enum{A_,B_,D_,E_,M_,X0,X1,Y0,XA,XB,XD,XE,Y1,TD,TE};
static D phi(D t){D u=cos(t)+sin(t);return (u-1)*(u-1)/(2*u);}
static D Omn(D c,D s,D nx,D ny){return c<1e-9?nx:max(nx*c+ny*(1-c)*(1-s)/c,nx*(c+s)-ny*(1-s)*(c+s)/c);}
static int POS,KIND;static unsigned DROP=0;static bool TR=true;
static LP*P_;static Row r;static void Z(){r.fill(0);}static void put(D b){P_->A.push_back(r);P_->b.push_back(b);}
// square a above P with partner d: column by separator type ch, N18
static void up(int a,int d,int xg,int xa,int xd,D h,D T,D th,D td,int ch){D w=1/(1+T),c=cos(th),s=sin(th),ud=cos(td)+sin(td),fd=phi(td),kd=sin(td)*cos(td)/ud;
  Z();r[a]=1;r[Y0]=w;r[M_]=h*w;r[xg]=-T*w;put(w);
  if(!(DROP&1)){Z();r[a]=1;r[d]=1;r[Y0]=1;r[M_]=h;r[a]-=(c>1e-9?s*(1-s)/c:0);put(1);}
  if(DROP&2)return;Z();
  if(ch<2){D x=ch==0?th:td;D nx=cos(x),ny=sin(x);if(ch==0&&th<1e-12){nx=0;ny=1;}D om=Omn(c,s,nx,ny),k=1/((1+T)*(nx+ny));r[a]=(ny*(1+T)+om)*k;r[d]=(ny*(1+fd)-nx*kd)*k;r[Y0]=ny*k;r[M_]=h*ny*k;r[xg]=-T*ny*k;r[xd]=-nx*k;put(ny*k);}
  else{D x=ch==2?th:td;D nx=sin(x),ny=cos(x);if(nx>ny)nx=ny=M_SQRT1_2;D k=1/((1+T)*(nx+ny));r[a]=(ny*(1+T)-nx*c)*k;r[d]=(ny+nx*(1+fd))*k;r[Y0]=ny*k;r[M_]=h*ny*k;r[xg]=-T*ny*k;r[xa]=-nx*k;put(ny*k);}}
// square a below P: a <= y0 + m h - overlap/T'   (T' slope of the lower edge seen as overlap/height)
static void down(int a,int xg,D h,D g){Z();D k=1/(g+h);/* a + (a-xg) h/g <= y0+m h */r[a]=(g+h)*k;r[xg]=-h*k;r[Y0]=-g*k;r[M_]=-h*g*k;put(0);}
static int DO,EO;
// d pushed sideways along the top wall by P: overlap d-Y1, vertex of P at distance g0+m*h from d's side wall, partner e (tilts seen from d's frame)
static void push(int d,int e,int xg,int td_,int te_,D h,D T,D th,D te,int ch){D w=1/(1+T),c=cos(th),s=sin(th),ud=cos(te)+sin(te),fd=phi(te),kd=sin(te)*cos(te)/ud;
  Z();r[d]=-1;r[Y1]=1;put(0);
  if(!(DROP&1)){Z();r[d]=1;r[e]=1;r[xg]=1;r[M_]=h;r[d]-=(c>1e-9?s*(1-s)/c:0);put(1);}
  Z();r[d]=1;r[xg]=w;r[M_]=h*w;r[Y1]=-T*w;put(w);
  Z();
  if(ch<2){D x=ch==0?th:te;D nx=cos(x),ny=sin(x);if(ch==0&&th<1e-12){nx=0;ny=1;}D om=Omn(c,s,nx,ny),k=1/((1+T)*(nx+ny));r[d]=(ny*(1+T)+om)*k;r[e]=(ny*(1+fd)-nx*kd)*k;r[xg]=ny*k;r[M_]=h*ny*k;r[Y1]=-T*ny*k;r[te_]=-nx*k;put(ny*k);}
  else{D x=ch==2?th:te;D nx=sin(x),ny=cos(x);if(nx>ny)nx=ny=M_SQRT1_2;D k=1/((1+T)*(nx+ny));r[d]=(ny*(1+T)-nx*c)*k;r[e]=(ny+nx*(1+fd))*k;r[xg]=ny*k;r[M_]=h*ny*k;r[Y1]=-T*ny*k;r[td_]=-nx*k;put(ny*k);}}
static void freeq(int d,int opt,int xg,D h,D T){Z();if(opt==0){r[d]=1;r[Y1]=-1;put(0);}else if(opt==1){r[d]=1;r[xg]=-1;put(0);}else{D w=1/(1+T);r[d]=1;r[Y0]=w;r[M_]=h*w;r[xg]=-T*w;put(w);Z();r[d]=-1;r[xg]=1;put(0);}}
static void build(const D*t,int ca,int cb,LP&P){P.A.clear();P.b.clear();P_=&P;D c=cos(t[4]),s=sin(t[4]),u=c+s;
  Z();r[X0]=r[X1]=1;r[M_]=u;put(1);Z();r[X0]=r[X1]=-1;r[M_]=-u;put(-1);Z();r[Y0]=r[Y1]=1;r[M_]=u;put(1);Z();r[Y0]=r[Y1]=-1;r[M_]=-u;put(-1);D Tp=min(1e7,s/max(c,1e-9)),Ti=min(1e7,c/max(s,1e-9));
  if(DO<3)freeq(D_,DO,X0,c,Tp);else push(D_,E_,X0,TD,TE,c,Tp,t[2],HP-t[3],DO-3);
  if(KIND==1){if(EO<3)freeq(E_,EO,X1,s,Ti);else push(E_,D_,X1,TE,TD,s,Ti,t[3],HP-t[2],EO-3);}
  Z();r[TD]=r[D_]=r[A_]=1;put(1);Z();r[TE]=r[E_]=r[B_]=1;put(1);
  Z();r[XA]=1;r[A_]=1;r[X0]=-1;r[M_]=-(u-1);put(0);Z();r[XB]=1;r[B_]=1;r[X1]=-1;r[M_]=-(u-1);put(0);
  Z();r[A_]=-1;r[X0]=1;put(0);Z();r[B_]=-1;r[X1]=1;put(0);
  if(POS&1)up(A_,D_,X0,XA,XD,c,min(1e7,s/max(c,1e-9)),t[0],t[2],ca);else down(A_,X0,c,s);
  if(POS&2)up(B_,E_,X1,XB,XE,s,min(1e7,c/max(s,1e-9)),t[1],t[3],cb);else down(B_,X1,s,c);
  if(!(DROP&4)){Z();r[Y0]=r[M_]=r[D_]=r[TD]=1;put(1);}
  if(KIND==1&&!(DROP&8)){Z();r[Y0]=r[M_]=r[E_]=r[TE]=1;put(1);}
  if(KIND==2&&!(DROP&8)){Z();r[XE]=1;r[E_]=1;r[X1]=-1;r[M_]=-(u-1);put(0);Z();r[E_]=-1;r[X1]=1;put(0);D T=c/max(s,1e-9);T=min(T,1e7);D w=1/(1+T);Z();r[E_]=1;r[Y0]=w;r[M_]=s*w;r[X1]=-T*w;put(w);}
  if(!(DROP&16)){Z();r[XD]=r[D_]=r[E_]=r[XE]=1;put(1);}
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){Z();r[i]=1+((DROP&32)?0:phi(t[i]));r[j]=1+((DROP&32)?0:phi(t[j]));put(1);if(TR)for(int k=j+1;k<5;k++){Z();r[i]=r[j]=r[k]=-1;put(-1);}}}
static D val(const D*t,int ca,int cb,D*x=0){LP P;build(t,ca,cb,P);vector<D>y;D v=solve(P,y);if(v==9)return -2;if(x)copy(XP,XP+NV,x);return v;}

int main(int c,char**v){D TL=atof(v[1]);DROP=atoi(v[2]);mt19937_64 g(atoi(v[3]));int part=atoi(v[4]);uniform_real_distribution<D>U(0,1);normal_distribution<D>N;const char*nm[]={"+A","+D","-A","-D"};const char*on[]={"top","side","edge","push+D","push+E","push-D","push-E"};int cnt=0;
 for(KIND=1;KIND<=2;KIND++)for(POS=0;POS<3;POS++){if(POS==2&&KIND==1)continue;int na=(POS&1)?4:1,nb=(POS&2)?4:1;D top=-3;for(DO=0;DO<7;DO++)for(EO=0;EO<(KIND==1?7:1);EO++){if(cnt++%2!=part)continue;D best=-3,bt[5],bx[NV]={0};int bc=0;for(int ca=0;ca<na;ca++)for(int cb=0;cb<nb;cb++){auto t0=chrono::steady_clock::now();while(chrono::duration<D>(chrono::steady_clock::now()-t0).count()<TL/(na*nb)){D t[5];for(D&q:t)q=U(g)*HP;D b=val(t,ca,cb),e=.3;if(b<0)continue;while(e>1e-3){D z[5];for(int i=0;i<5;i++)z[i]=min(HP,max(0.,t[i]+(U(g)<.5?e*N(g):0)));D w=val(z,ca,cb);if(w>b){b=w;copy(z,z+5,t);}else e*=.95;}if(b>best){best=b;bc=ca+cb;copy(t,t+5,bt);val(t,ca,cb,bx);}}}
  top=max(top,best);if(best>2.0001){printf("kind %d A%c B%c line %s D:%s E:%s max %.4f",KIND,(POS&1)?'+':'-',(POS&2)?'+':'-',POS?nm[bc]:"",on[DO],KIND==1?on[EO]:"nbr",best);printf(" (%.2f %.2f %.2f %.2f %.2f |",bt[0],bt[1],bt[2],bt[3],bt[4]);for(int i=0;i<NV;i++)printf(" %.3f",bx[i]);puts(")");fflush(stdout);}}
  printf("== kind %d A%c B%c overall max %.5f\n",KIND,(POS&1)?'+':'-',(POS&2)?'+':'-',top);fflush(stdout);}}
