#define main main0
#include "skeleton.cpp"
#undef main
static long skip=0;static map<int,int>hist;int main(int c,char**v){ifstream f("reps.txt");int n;f>>n;vector<vector<array<int,3>>>R(n);for(auto&E:R){int k;f>>k;E.resize(k);for(auto&e:E)f>>e[0]>>e[1]>>e[2];}
 mt19937_64 g(3);uniform_real_distribution<D>U(0,1);long N=0,bad=0,badopt=0,cells=0;D w1=-9,w2=-9;map<int,int>cl;
 for(int a=1;a<c;a++){ifstream h(v[a]);string line;while(getline(h,line)){istringstream q(line);int id,sel;q>>id>>sel;D z[25];bool ok=true;for(D&x:z)if(!(q>>x))ok=false;if(!ok)continue;
  C=Cls();C.E=R[id];for(int k=0;k<5;k++)iK[k]=-1;for(int p=0;p<5;p++){C.ax[p]=-1;for(int zz=0;zz<2;zz++){bool A=0,B=0;for(auto&e:C.E)if(e[2]==zz){if(e[1]==p)A=1;if(e[0]==p)B=1;}if(A&&B)C.ax[p]=zz;}if(C.ax[p]>=0){iK[p]=30+C.mid.size();C.mid.push_back(p);}}
  for(int side=0;side<2;side++)for(int m:C.mid)for(auto&e:C.E)if(e[2]==C.ax[m]){if(!side&&e[1]==m)C.ch.push_back({m,e[0],0});if(side&&e[0]==m)C.ch.push_back({m,e[1],1});}
  bool M[5]={0};for(int m:C.mid)M[m]=1;N++;cl[id]++;
  for(int rep=0;rep<6;rep++){D lo[5]={0},hi[5]={0};for(int m:C.mid){D w=pow(10,-4*U(g))*.3,t=z[15+m];lo[m]=max(0.,t-w*U(g));hi[m]=min(HP,t+w*U(g));}
   D x[NV]={0};for(int k=0;k<5;k++){D s=z[10+k],th=z[15+k],W=s*z[20+k];x[k]=s;if(M[k]){x[iW(k)]=s*sin(th);x[iK[k]]=s*cos(th);}else x[iW(k)]=W;for(int zz=0;zz<2;zz++)x[iZ(k,zz)]=z[2*k+zz]-W/2;}
   for(size_t k=0;k<C.ch.size();k++){int m=C.ch[k][0],q=C.ch[k][1];x[20+k]=C.ch[k][2]?x[q]-(1-x[iZ(m,C.ax[m])]-z[10+m]*z[20+m]):x[q]-x[iZ(m,C.ax[m])];}
   D e=9;int bs=-1;for(int S2=0;S2<16;S2++){LP P;build(C,S2,lo,hi,{},P);D e2=-9;for(size_t i=0;i<P.A.size();i++){D t=-P.b[i];for(int j=0;j<NV;j++)t+=P.A[i][j]*x[j];e2=max(e2,t);}for(int j=20;j<20+4;j++)e2=max(e2,-x[j]);if(e2<e){e=e2;bs=S2;}}cells++;D tp=9;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++)tp=min(tp,x[i]+x[j]+x[k]);if(tp<=1+1e-9){skip++;continue;}hist[bs]++;w1=max(w1,e);if(e>1e-7)bad++;
   for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){vector<Op>O;options(i,j,lo,hi,M,O);D b=9;for(auto&o:O){D r=-9;for(size_t a2=0;a2<o.A.size();a2++){D t=-o.b[a2];for(int jj=0;jj<NV;jj++)t+=o.A[a2][jj]*x[jj];r=max(r,t);}b=min(b,r);}w2=max(w2,b);if(b>1e-7)badopt++;}}}}
 for(auto&q:hist)printf("sel %d: %d  ",q.first,q.second);printf("skipped (a triple <= 1) %ld\n",skip);printf("layouts %ld classes %zu cells %ld | rows: worst %.2e violations %ld | separation options: worst %.2e violations %ld\n",N,cl.size(),cells,w1,bad,w2,badopt);}
