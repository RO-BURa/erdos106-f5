// N26: no wedge with total>=2 has a type - separator of slope >= 1 between A and D.
// cells of tilts (P, A, B, D); all coefficients are replaced by lower bounds on the cell; every variable is >=0; dual vector re-checked.
#include <bits/stdc++.h>
using namespace std;typedef double D;const D HP=M_PI/2,E=1e-13;const int NV=10;typedef array<D,NV> Row;struct LP{vector<Row>A;vector<D>b;};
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

enum{A_,B_,D_,E_,M_,X0,X1,Y0,XA,YA};
struct I{D l,h;};static I cs(D l,D h){return {max(0.,cos(h)-E),min(1.,cos(l)+E)};}static I sn(D l,D h){return {max(0.,sin(l)-E),min(1.,sin(h)+E)};}
static I uu(D l,D h){auto f=[](D x){return cos(x)+sin(x);};D a=f(l),b=f(h);return {max(1.,min(a,b)-E),(l<=M_PI/4&&M_PI/4<=h)?1.4142135623731:max(a,b)+E};}
static D phl(I u){return max(0.,(u.l-1)*(u.l-1)/(2*u.l)-E);}
static D fh(D l,D h){auto f=[](D t){D s=sin(t),c=cos(t);return s*c/(1+s);};const D m=0.66623943249252;/* argmax of s(1-s)/c */return min(.3002831061,((l<=m&&m<=h)?.3002831061:max(f(l),f(h))+E));}
// max of u+c and u+s need lower bounds: concave-ish sums, take endpoints and interval ends
static D lowsum(D a,D b,D l,D h){ // a cos + b sin on [l,h] in [0,pi/2], a,b>=0 : concave => min at the ends
  return min(a*cos(l)+b*sin(l),a*cos(h)+b*sin(h))-E;}
static int BR=0;
static void build(const D*lo,const D*hi,int br,LP&P){P.A.clear();P.b.clear();Row r;auto Z=[&]{r.fill(0);};auto put=[&](D b){P.A.push_back(r);P.b.push_back(b);};
  I c=cs(lo[0],hi[0]),s=sn(lo[0],hi[0]),u=uu(lo[0],hi[0]),uA=uu(lo[1],hi[1]),uB=uu(lo[2],hi[2]),uD=uu(lo[3],hi[3]),cA=cs(lo[1],hi[1]),sD=sn(lo[3],hi[3]);
  Z();r[X0]=r[X1]=1;r[M_]=u.l;put(1);Z();r[X0]=r[X1]=-1;r[M_]=-u.h;put(-1);
  Z();r[Y0]=1;r[M_]=u.l;put(1);
  Z();r[XA]=1;r[A_]=1;r[X0]=-1;r[M_]=-(u.h-1);put(0);
  Z();r[B_]=1;r[X1]=-1;r[M_]=-(u.h-1);put(0);
  D fA=fh(lo[1],hi[1]),fB=fh(lo[2],hi[2]);
  Z();r[Y0]=1;r[M_]=c.l;r[A_]=-fA;r[YA]=-1;put(0);                 // N18 for A
  Z();r[YA]=1;r[A_]=1;r[D_]=1;put(1);                              // y-edge A->D
  Z();r[B_]=1-fB;r[E_]=1;r[Y0]=1;r[M_]=s.l;put(1);                 // N18 for B with y-edge B->E
  D f[5]={phl(uA),phl(uB),phl(uD),0,phl(u)};
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){Z();r[i]=1+f[i];r[j]=1+f[j];put(1);}
  Z();r[D_]=lowsum(2,1,lo[3],hi[3]);r[YA]=1;r[A_]=cA.l;r[XA]=-1;put(1);      // right vertex of D against left vertex of A
  I sA=sn(lo[1],hi[1]);
  if(br&2){Z();r[D_]=lowsum(2,1,lo[3],hi[3]);r[YA]=1;r[A_]=sA.l;r[XA]=-1;put(1);}   // right vertex of D is not left of A's top vertex
  else{Z();r[D_]=uD.l;r[XA]=-1;r[A_]=-cA.h;put(0);}                                  // it is left of it
  if(br&4){Z();r[D_]=lowsum(1,2,lo[3],hi[3]);r[YA]=1;r[A_]=sA.l;r[XA]=-1;put(1);}   // bottom vertex of D is not left of A's top vertex
  else{Z();r[D_]=sD.l;r[XA]=-1;r[A_]=-cA.h;put(0);}
  if(br&1){Z();r[D_]=lowsum(1,2,lo[3],hi[3]);r[YA]=1;r[A_]=cA.l;r[XA]=-1;put(1);} // bottom vertex of D, if d sin >= XA
  else{Z();r[D_]=sD.l;r[XA]=-1;put(0);}}
static bool closed(const LP&P,D v,const vector<D>&y){int m=P.A.size();D yb=0;for(int i=0;i<m;i++)yb+=y[i]*P.b[i];if(v==-1){D g=0;for(int j=0;j<NV;j++){D t=0;for(int i=0;i<m;i++)t+=y[i]*P.A[i][j];g+=min(0.,t-1e-10);}return g-yb>1e-7;}
  D e=0;for(int j=0;j<NV;j++){D t=j<5?1:0;for(int i=0;i<m;i++)t-=y[i]*P.A[i][j];e+=max(0.,t+1e-10);}return yb+e<2-1e-7;}
int main(int c,char**v){LP P;vector<D>y;mt19937_64 g(1);uniform_real_distribution<D>U(0,1);normal_distribution<D>N;
 for(int br=0;br<8;br++){D best=-3,bt[4];auto t0=chrono::steady_clock::now();while(chrono::duration<D>(chrono::steady_clock::now()-t0).count()<15){D t[4];for(D&q:t)q=U(g)*HP;build(t,t,br,P);D b=solve(P,y);if(b==9)b=-2;D e=.3;while(e>1e-3){D z[4];for(int i=0;i<4;i++)z[i]=min(HP,max(0.,t[i]+e*N(g)));build(z,z,br,P);D w=solve(P,y);if(w!=9&&w>b){b=w;copy(z,z+4,t);}else e*=.95;}if(b>best){best=b;copy(t,t+4,bt);}}
  printf("branch %d: max at points %.4f at tilts P %.3f A %.3f B %.3f D %.3f\n",br,best,bt[0],bt[1],bt[2],bt[3]);fflush(stdout);}
 for(int br=0;br<8;br++){struct C{D l[4],h[4];int d;};vector<C>st;C b0={{0,0,0,0},{HP,HP,HP,HP},0};st.push_back(b0);long n=0;int dm=0;while(!st.empty()){C b=st.back();st.pop_back();n++;dm=max(dm,b.d);build(b.l,b.h,br,P);D w=solve(P,y);if(w!=9&&closed(P,w,y))continue;if(b.d>44||n>30000000){printf("branch %d OPEN at depth %d value %.4f: ",br,b.d,w);for(int i=0;i<4;i++)printf("[%.4f %.4f]",b.l[i],b.h[i]);puts("");return 1;}int k=0;for(int i=1;i<4;i++)if(b.h[i]-b.l[i]>b.h[k]-b.l[k]+1e-12)k=i;D m=(b.l[k]+b.h[k])/2;C q=b;q.d++;q.h[k]=m;st.push_back(q);q=b;q.d++;q.l[k]=m;st.push_back(q);}
  printf("branch %d closed: %ld cells, depth %d\n",br,n,dm);fflush(stdout);}
}
