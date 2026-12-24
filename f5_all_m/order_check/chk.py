# 1) N19-N21 against real layouts: no layout may lie in a choice closed by N19; layouts closed by N20/N21 must have total<=2; b+r<=1-m/u is tested directly
from lem import *
import collections
J={}
for i,mid,s,t in alljobs():J[i,sum((q=='U')<<k for k,q in enumerate(s))]=(classify(t,mid),t,mid)
c=collections.Counter();mx=collections.defaultdict(float);n21=-9;cnt=0;n18=-9
for f in('lay0.txt','lay1.txt'):
    for l in open(''+f):
        q=l.split()
        if len(q)<27 or (int(q[0]),int(q[1])) not in J:continue
        k,t,mid=J[int(q[0]),int(q[1])];z=np.array(q[2:],float);s=z[10:15];th=z[15:20];H=z[20:25];c[k]+=1;mx[k]=max(mx[k],s.sum())
        for m in mid:
            _,n=side(t,m)
            for (b,d),v in n.items():
                for (r,d2),v2 in n.items():
                    if d<0<d2 and v*v2<0:cnt+=1;n21=max(n21,s[b]+s[r]-1+s[m]/H[m])
print("layouts by lemma",dict(c),"max total",{k:round(v,4) for k,v in mx.items()});print("b+r-(1-m/u): cases",cnt,"max",n21)
# 2) N21 inequality and N20 on random local configurations
r=np.random.default_rng(1);N=4000000;t=r.uniform(0,np.pi/2,N);C,S=np.cos(t),np.sin(t);u=C+S;m=r.uniform(0,1/u);X=r.uniform(0,1,N)*(1-m*u);Y=r.uniform(0,1,N)*(1-m*u);T=S/C
# N20 with every quantity at its largest allowed value
rr=1-X-m*u;q3=np.minimum(rr+m*(u-1),(Y+m*S+T*rr)/(1+T));q3=np.maximum(q3,rr);tot=np.minimum(1,X+m*(u-1))+m+(1-Y-m)+2*q3;ok=(Y+m*S>=rr)
print("N20 max total",tot[ok].max(),"samples",ok.sum())
