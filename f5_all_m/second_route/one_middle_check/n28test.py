import numpy as np
r=np.random.default_rng(2);K1=1/(2*2**.5);g=2**.5-1;worst=9;N=3000000;cnt=0
for it in range(12):
    t=r.uniform(0,np.pi/2,N) if it%2 else np.arctan(np.exp(r.uniform(-5,5,N)));c,s=np.cos(t),np.sin(t);T=s/c;u=c+s;q=u-1;j=(1-s)/c
    be=q*r.random(N);L=be*r.random(N);al=np.minimum(q,q-be+L+ (be-L)*r.random(N));X=L*r.random(N)**.3;ok=(al+be>=q+L)&(al+be<=2*c*s/u)
    W=1-s+be*T;case=r.integers(0,3,N);x=r.random(N);f=x*(1-x*x)/(1+x*x)
    w=g*r.random(N);ph=w*w/(2*(1+w));k=w*(w+2)/(2*(1+w))
    a=np.maximum(al,np.exp(r.uniform(-4,1.5,N)));dmax=np.where(case==0,a+1,np.where(case==1,a*(1+1/T)-j/T-L,a-al));d=dmax*r.random(N)**.2;p=d*ph
    ok&=(d>=1-L)&(d<=a+1)&(p<=L)&(a>=W+p)&(a*f>=c-1+W)
    W0=np.minimum(be*T+c,be*T+be+c*c/s);ok&=np.where(case==0,(a>=q+np.maximum(W,W0))&(a*f>=c-1+W0),True)
    R=al*T+np.where(case==0,np.maximum(W,W0),W)-(1-c)+p
    i=np.exp(r.uniform(-6,4,N));uA=(1+2*x-x*x)/(1+x*x);f2=uA*(1-x*i);f1=x*i+2*x/(1+x*x)*(1-x*i);H=a*np.maximum(f1,f2)+R*i-X-k*d
    if ok.any():cnt+=ok.sum();worst=min(worst,(H/a)[ok].min())
print("samples",cnt,"smallest (aOmega+R-tau(X+kappa))/(a tau):",worst)
