# section 4, wall-leaning line of slope<=1, T>1: random search for a point that satisfies every relation used (m=1)
import numpy as np
r=np.random.default_rng(0);N=4000000;old=new=0;mx=-9
for _ in range(10):
    T=np.exp(r.uniform(0,5,N));c=1/np.sqrt(1+T*T);s=T*c;q=c+s-1;j=(1-s)/c
    al=q*r.random(N);be=q*r.random(N);L=(al+be-q)*r.random(N);ok=(al+be>q);XA=(q-al)*r.random(N);amd=L*(2*r.random(N)-1);eta=np.maximum(0,amd+XA)
    lo=(c-s)+(al+be)*T;old+=(ok&(eta>lo)).sum()                       # W>=1-s+beta T only
    gam=amd+1-(al+be-q)-L+be;W1=be*T+gam/T;W2=c+be*T                   # E free: edge / top
    need=al*T+np.maximum(np.minimum(W1,W2),1-s+be*T)-(1-c);new+=(ok&(eta>need)&(eta>lo)).sum();mx=max(mx,(eta-need)[ok&(eta>lo)].max(initial=-9))
print("points passing the weak bound",old,"| passing with E free",new,"| largest eta-need",mx)
