// For a cell of middle tilts: LP whose matrix holds LOWER bounds of all coefficients (all variables >=0, rhs constant).
// value(LP) <= 2 on the cell  =>  total <= 2 for all layouts of the class/choice with tilts in the cell.
#include <bits/stdc++.h>
using namespace std; typedef double D; const D HP=M_PI/2,PAD=1e-13;
struct I{D l,h;}; static I pad(D l,D h){return {l-PAD,h+PAD};}
static I mul(I a,I b){D p[4]={a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h};return pad(*min_element(p,p+4),*max_element(p,p+4));}
static I add(I a,I b){return pad(a.l+b.l,a.h+b.h);} static I neg(I a){return {-a.h,-a.l};} static I sc(I a,D k){return k>=0?pad(a.l*k,a.h*k):pad(a.h*k,a.l*k);}
static I icos(D l,D h){D a=cos(l),b=cos(h),lo=min(a,b),hi=max(a,b);for(int k=(int)ceil(l/M_PI-1e-9);k*M_PI<=h+1e-9;k++){if(k%2==0)hi=1;else lo=-1;}return pad(lo,hi);}
static I isin(D l,D h){return icos(l-HP,h-HP);} static I iabs(I a){if(a.l>=0)return a;if(a.h<=0)return neg(a);return {0,max(-a.l,a.h)};}
const int NV=34; typedef array<D,NV> Row; const D BIG=1e3;
struct LP{vector<Row>A;vector<D>b;};
static int iZ(int k,int z){return 10+2*k+z;} static int iW(int k){return 5+k;} static int iK[5]; // m*sin -> iW(m), m*cos -> iK[m]
struct Cls{vector<array<int,3>>E;int ax[5];vector<int>mid;vector<array<int,3>>ch;};
struct Tr{I c,s,u,f;};
static Tr tr(D l,D h){Tr r;r.c=icos(l,h);r.s=isin(l,h);r.c.l=max(0.,r.c.l);r.c.h=min(1.,r.c.h);r.s.l=max(0.,r.s.l);r.s.h=min(1.,r.s.h);I w=icos(l-HP/2,h-HP/2);r.u=pad(w.l*M_SQRT2,w.h*M_SQRT2);r.u.l=max(1.,r.u.l);r.u.h=min(r.u.h,1.4142135623731);
  auto g=[](D x){return (x-1)*(x-1)/(2*x);};r.f=pad(g(r.u.l),g(r.u.h));r.f.l=max(0.,r.f.l);return r;}
static D dn(D a,D b){return b<=0?BIG:min(BIG,a/b*(1-1e-13));} // lower bound of a/b
static void build(const Cls&C,int sel,const D*lo,const D*hi,const vector<array<int,3>>&sep,LP&P){
  P.A.clear();P.b.clear();Row r;auto Z0=[&]{r.fill(0);};auto put=[&](D b){P.A.push_back(r);P.b.push_back(b);};
  bool M[5]={0};Tr T[5];for(int m:C.mid){M[m]=1;T[m]=tr(lo[m],hi[m]);}
  auto aw=[&](int k,D g){ r[iW(k)]+=g;if(M[k])r[iK[k]]+=g;};   // g*W_k
  for(int m:C.mid){D l=lo[m],h=hi[m],mu=(l+h)/2,d=(h-l)/2;const D e=1e-14;
    Z0();r[iK[m]]=-cos(mu)-e;r[iW(m)]=-sin(mu)-e;r[m]=cos(d)-e;put(0);                                   // chord
    Z0();r[iK[m]]=l==0?1:cos(l)-e;r[iW(m)]=l==0?0:max(0.,sin(l)-e);r[m]=-1;put(0);                      // tangents
    Z0();r[iK[m]]=h>=HP?0:max(0.,cos(h)-e);r[iW(m)]=h>=HP?1:sin(h)-e;r[m]=-1;put(0);}
  for(int k=0;k<5;k++){for(int z=0;z<2;z++){Z0();r[iZ(k,z)]=1;aw(k,1);put(1);} if(!M[k]){Z0();r[k]=1;r[iW(k)]=-1;put(0);Z0();r[iW(k)]=1;r[k]=-1.4142135623731;put(0);}}
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){{auto tan_=[&](int k,int w){if(!M[k]){r[k]+=1;return;}D u0=w==0?T[k].u.l:w==1?T[k].u.h:(T[k].u.l+T[k].u.h)/2,b1=(1-1/(u0*u0))/2,b0=1/u0;/* (u+1/u)/2 >= b0+b1 u */ r[k]+=b0-1e-14;r[iW(k)]+=b1-1e-14;r[iK[k]]+=b1-1e-14;};
      if(M[i]||M[j])for(int w=0;w<3;w++){Z0();tan_(i,w);tan_(j,w);put(1);}else{Z0();r[i]=r[j]=1;put(1);}}for(int k=j+1;k<5;k++){Z0();r[i]=r[j]=r[k]=-1;put(-1);}}
  for(auto&e:C.E){int a=e[0],b=e[1],z=e[2];Z0();r[iZ(a,z)]=1;r[a]=1;r[iZ(b,z)]=-1; r[b]=1;aw(b,-1);put(0);}
  for(size_t k=0;k<C.ch.size();k++){int m=C.ch[k][0],q=C.ch[k][1],side=C.ch[k][2],up=sel>>k&1,z=C.ax[m],w=1-z,L=20+k;
    I h=T[m].c,g=T[m].s;if(z)swap(h,g);if(side)swap(h,g);int ih=(z^side)?iW(m):iK[m];I cq{0,0},sq{0,0};if(M[q]){cq=T[q].c;sq=T[q].s;if(z)swap(cq,sq);}
    // al = q - Z_m (side 0)  or  q - (1 - Z_m - W_m) (side 1)
    if(!side){Z0();r[q]=1;r[iZ(m,z)]=-1;r[L]=-1;put(0);Z0();r[q]=-1;r[iZ(m,z)]=1;r[L]=1;put(0);}
    else{Z0();r[q]=1;r[iZ(m,z)]=1;aw(m,1);r[L]=-1;put(1);Z0();r[q]=-1;r[iZ(m,z)]=-1;aw(m,-1);r[L]=1;put(-1);}
    // box error of q: outer q: <= .3003 q ; middle q (tilt known): q*cs/(1+s) or q*cs/(1+c), written with the products
    bool es=(side==0)==(bool)up;int iq=-1;D ec=.3003;                 // es: q*sq*cq/(1+sq), else q*sq*cq/(1+cq)
    if(M[q]){if(es){iq=z?iK[q]:iW(q);ec=cq.h/(1+sq.l)*(1+1e-13);}else{iq=z?iW(q):iK[q];ec=sq.h/(1+cq.l)*(1+1e-13);}}
    auto er=[&](){if(iq>=0)r[iq]-=ec;else r[q]-=ec;};
    if(up){Z0();r[iZ(m,w)]=1;r[ih]+=1;r[iZ(q,w)]=-1;r[q]+=1;aw(q,-1);put(0);
      Z0();r[q]=1;r[iZ(m,w)]=1;r[ih]+=1;r[L]=dn(g.l,h.h);put(1);
      Z0();r[iZ(m,w)]=1;r[ih]+=1;r[iZ(q,w)]=-1;er();put(0);}
    else{Z0();r[iZ(q,w)]=1;r[q]=1;r[iZ(m,w)]=-1;r[ih]-=1;put(0);
      Z0();r[q]=1;r[iZ(m,w)]=-1;r[ih]-=1;r[L]=dn(h.l,g.h);put(0);
      Z0();r[iZ(q,w)]=1;aw(q,1);r[iZ(m,w)]=-1;r[ih]-=1;er();put(0);}}
  for(auto&s:sep){int a=s[0],b=s[1],k=s[2],ba=k<4?a:b,ot=k<4?b:a;D rr=(k%4)*HP;I nx[2]={icos(lo[ba]+rr,hi[ba]+rr),isin(lo[ba]+rr,hi[ba]+rr)};
    D dl=lo[ot]-hi[ba]-rr,dh=hi[ot]-lo[ba]-rr;I hh=add(iabs(icos(dl,dh)),iabs(isin(dl,dh)));D ho=max(1.,hh.l);I ns=sc(add(nx[0],nx[1]),.5);
    Z0();r[ba]+=.5;r[ot]+=.5*ho;for(int q=0;q<2;q++){r[iZ(a,q)]=nx[q].l;r[iZ(b,q)]=-nx[q].h;}
    r[iW(a)]+=ns.l;r[iK[a]]+=ns.l;r[iW(b)]-=ns.h;r[iK[b]]-=ns.h;put(0);}
}
// dense simplex (templated precision), max sum s, Ax<=b, x>=0; value, -1 infeasible, 9 trouble; y = dual vector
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
static D UBv(int j){return j<5?1.:j<10?1.41422:1.;}
// independent check of the dual vector: 0 = nothing, 1 = strictly below 2, 2 = equal to 2 up to 1e-9 (needs the exact repair)
static int check(const LP&P,const vector<D>&y,D v){int m=P.A.size();D yb=0;for(int i=0;i<m;i++)yb+=y[i]*P.b[i];
  if(v==-1){D g=0;for(int j=0;j<NV;j++){D t=0;for(int i=0;i<m;i++)t+=y[i]*P.A[i][j];g+=min(0.,t-1e-10)*UBv(j);}return g-yb>1e-7?1:0;}
  D e=0;for(int j=0;j<NV;j++){D t=j<5?1:0;for(int i=0;i<m;i++)t-=y[i]*P.A[i][j];e+=max(0.,t+1e-10)*UBv(j);}D ub=yb+e;return ub<2-1e-7?1:ub<2+2e-8?2:0;}
struct St{long lp=0,c1=0,c2=0,open=0;D top=0,bot=9;vector<array<D,12>>ex;};
static Cls C;static vector<array<int,2>>ps;static int MAXD,NLIM=3000;static D TL;static chrono::steady_clock::time_point T0;
struct Op{vector<Row>A;vector<D>b;};
// all ways to separate a and b for tilts in the cell. Union of the options contains every placement (all rows hold lower bounds of the coefficients).
static const int NS=24;
static void sepRow(Row&r,int a,int b,I nx,I ny,D ca,D cb,const bool*M){ // ca*a+cb*b <= n.(centre_b-centre_a)
  r.fill(0);r[a]+=ca;r[b]+=cb;I n[2]={nx,ny};for(int q=0;q<2;q++){r[iZ(a,q)]+=n[q].l;r[iZ(b,q)]-=n[q].h;}I ns=sc(add(nx,ny),.5);r[iW(a)]+=ns.l;r[iW(b)]-=ns.h;if(M[a])r[iK[a]]+=ns.l;if(M[b])r[iK[b]]-=ns.h;}
static I HH(D l,D h){I x=add(iabs(icos(l,h)),iabs(isin(l,h)));return {max(1.,x.l),min(1.4142135623731,x.h)};}
static void options(int a,int b,const D*lo,const D*hi,const bool*M,vector<Op>&O){O.clear();
  for(int w=0;w<2;w++){int m=w?b:a,q=w?a:b;if(!M[m])continue;for(int k=0;k<4;k++){D rr=k*HP;D ho=M[q]?HH(lo[q]-hi[m]-rr,hi[q]-lo[m]-rr).l:1.;Op o;Row r;sepRow(r,m,q,icos(lo[m]+rr,hi[m]+rr),isin(lo[m]+rr,hi[m]+rr),.5,.5*ho,M);o.A.push_back(r);o.b.push_back(0);O.push_back(o);}}
  const D del=4*HP/NS,ch=cos(del/2)*(1-1e-13);
  for(int w=0;w<2;w++){int m=w?b:a,q=w?a:b;if(M[q])continue; // an edge of the outer square q, normal m->q in the sector
    for(int j=0;j<NS;j++){D a0=j*del,a1=a0+del;D hm=M[m]?HH(lo[m]-a1,hi[m]-a0).l:1.;I wq=HH(a0,a1);
      for(int e=0;e<2;e++){D x=e?a1:a0;Op o;Row r;sepRow(r,m,q,icos(x,x),isin(x,x),.5*hm*ch,.5*ch,M);o.A.push_back(r);o.b.push_back(0);r.fill(0);r[q]=wq.l;r[iW(q)]=-1;o.A.push_back(r);o.b.push_back(0);r.fill(0);r[q]=-wq.h;r[iW(q)]=1;o.A.push_back(r);o.b.push_back(0);O.push_back(o);}}}}
static int branch2(LP&P,vector<Op>*ops,unsigned left,int&cnt,St&S,bool&point){vector<D>y;D v=solve(P,y);S.lp++;if(++cnt>NLIM)return 0;int c=v==9?0:check(P,y,v);if(c)return c;if(v==9)return 0;D x[NV];copy(XP,XP+NV,x);
  D w=1e-7;int pk=-1;vector<pair<D,int>>ord;for(int p=0;p<10;p++)if(left>>p&1){D g=1e9;vector<pair<D,int>>o2;for(size_t o=0;o<ops[p].size();o++){D q=-1e9;for(size_t i=0;i<ops[p][o].A.size();i++){D t=-ops[p][o].b[i];for(int j=0;j<NV;j++)t+=ops[p][o].A[i][j]*x[j];q=max(q,t);}o2.push_back({q,(int)o});g=min(g,q);}if(g>w){w=g;pk=p;ord=o2;}}
  if(pk<0){point=true;return 0;}
  sort(ord.begin(),ord.end());size_t n0=P.A.size();int g=1;for(auto&o:ord){for(size_t i=0;i<ops[pk][o.second].A.size();i++){P.A.push_back(ops[pk][o.second].A[i]);P.b.push_back(ops[pk][o.second].b[i]);}
    int r=branch2(P,ops,left&~(1u<<pk),cnt,S,point);P.A.resize(n0);P.b.resize(n0);if(!r)return 0;g=max(g,r);}
  return g;}
static int branch(int sel,const D*lo,const D*hi,size_t k,vector<array<int,3>>&sep,St&S){LP P;build(C,sel,lo,hi,sep,P);vector<D>y;D v=solve(P,y);S.lp++;int c=v==9?0:check(P,y,v);if(c)return c;D wd=0;for(int m:C.mid)wd=max(wd,hi[m]-lo[m]);if(wd>.2)return 0;
  bool M[5]={0};for(int m:C.mid)M[m]=1;static vector<Op>ops[10];int p=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)options(i,j,lo,hi,M,ops[p++]);int cnt=0;bool pt=false;return branch2(P,ops,1023,cnt,S,pt);}
static vector<array<int,4>>ZN;static long zcount=0;static const D TH0=M_PI/128+1e-12;
static bool nearax(int m,int ax,const array<D,5>&lo,const array<D,5>&hi){return ax==0?hi[m]<=TH0:lo[m]>=HP-TH0;}
static void rec(int sel,array<D,5>lo,array<D,5>hi,int d,St&S){for(auto&q:ZN)if(nearax(q[0],q[1],lo,hi)&&nearax(q[2],q[3],lo,hi)){zcount++;return;}vector<array<int,3>>sep;int g=branch(sel,lo.data(),hi.data(),0,sep,S);if(g==1){S.c1++;return;}if(g==2)g=0;
  if(d>=MAXD||chrono::duration<D>(chrono::steady_clock::now()-T0).count()>TL){S.open++;if(S.ex.size()<400){array<D,12>q;for(int i=0;i<5;i++)q[i]=lo[i],q[5+i]=hi[i];q[10]=d;S.ex.push_back(q);} {LP P;vector<D>y;build(C,sel,lo.data(),hi.data(),{},P);D v=solve(P,y);S.top=max(S.top,v);S.bot=min(S.bot,v);if(getenv("SHOW")&&d>=MAXD&&S.open<3){printf("  sel %d v0-2=%.2e  ",sel,v-2);for(int m:C.mid)printf("[%.5f %.5f]",lo[m],hi[m]);puts("");}}return;}
  int m=C.mid[0];for(int q:C.mid)if(hi[q]-lo[q]>hi[m]-lo[m]+1e-15)m=q;D x=(lo[m]+hi[m])/2;auto h2=hi;h2[m]=x;rec(sel,lo,h2,d+1,S);lo[m]=x;rec(sel,lo,hi,d+1,S);}
int main(int c,char**v){int part=atoi(v[1]);MAXD=atoi(v[2]),NLIM=1500;TL=atof(v[3]);D eps=atof(v[4]);ifstream f("reps.txt");int n;f>>n;vector<vector<array<int,3>>>R(n);for(auto&E:R){int k;f>>k;E.resize(k);for(auto&e:E)f>>e[0]>>e[1]>>e[2];}
  for(int q=5;q<c;q++){if((q-5)%2!=part)continue;int id=atoi(v[q]);C=Cls();C.E=R[id];ps.clear();for(int k=0;k<5;k++)iK[k]=-1;set<array<int,3>>S0(C.E.begin(),C.E.end());
    for(int p=0;p<5;p++){C.ax[p]=-1;for(int z=0;z<2;z++){bool a=0,b=0;for(auto&e:C.E)if(e[2]==z){if(e[1]==p)a=1;if(e[0]==p)b=1;}if(a&&b)C.ax[p]=z;}if(C.ax[p]>=0){iK[p]=30+C.mid.size();C.mid.push_back(p);}}
    for(int side=0;side<2;side++)for(int m:C.mid)for(auto&e:C.E)if(e[2]==C.ax[m]){if(!side&&e[1]==m)C.ch.push_back({m,e[0],0});if(side&&e[0]==m)C.ch.push_back({m,e[1],1});}
    for(size_t i=0;i<C.mid.size();i++)for(size_t j=i+1;j<C.mid.size();j++)ps.push_back({C.mid[i],C.mid[j]});
    T0=chrono::steady_clock::now();D TLs=TL;long lp=0,c1=0,c2=0,op=0;int bad=0;string bs;int K=C.ch.size();
    set<int>UN;{ifstream g("uncovered.txt");int a,k,x;while(g>>a>>k){while(k--){g>>x;if(a==id)UN.insert(x);}}}for(int sel=0;sel<1<<K;sel++)if(UN.count(sel)){ZN.clear();{ifstream g("zones.txt");int a,b,n;while(g>>a>>b>>n){for(int q=0;q<n;q++){array<int,4>r;g>>r[0]>>r[1]>>r[2]>>r[3];if(a==id&&b==sel)ZN.push_back(r);}}}TL=chrono::duration<D>(chrono::steady_clock::now()-T0).count()+TLs;array<D,5>lo,hi;lo.fill(eps);hi.fill(HP-eps);St S;rec(sel,lo,hi,0,S);lp+=S.lp;c1+=S.c1;c2+=S.c2;op+=S.open;if(S.open){bad++;if(bad<=40){string t;for(int k=0;k<K;k++)t+=(sel>>k&1)?'U':'D';char z[300];auto&e=S.ex[S.ex.size()/2];string w;for(int m:C.mid){sprintf(z,"[%.4f,%.4f]",e[m],e[5+m]);w+=z;}sprintf(z," %s:%ld%s{%.1e,%.1e}",t.c_str(),S.open,w.c_str(),S.bot-2,S.top-2);bs+=z;}}}
    printf("zones %ld ",zcount);zcount=0;printf("%d mids %zu choices %d LPs %ld cells<2 %ld cells=2 %ld open cells %ld in %d choices;%s fallbacks %ld failures %ld time %.0f\n",id,C.mid.size(),1<<K,lp,c1,c2,op,bad,bs.c_str(),fb,tr9,chrono::duration<D>(chrono::steady_clock::now()-T0).count());fflush(stdout);}}
