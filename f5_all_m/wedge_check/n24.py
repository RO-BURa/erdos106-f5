import numpy as np
g=2**.5-1;x=np.linspace(1e-5,1-1e-9,4001);w=np.linspace(0,g,1501);om=(1+2*x-x*x)/2;it=(1-x*x)/(2*x);v=1+w;p=2*v/(v*v+1);k=(v*v-1)/(2*v);ph=(v-1)**2/(2*v)
V=np.maximum(0,(k-ph*it[:,None])*p/om[:,None]);e=1/om-1
r2=2**.5
A=(r2*2/3-r2*V-2*r2/3*e[:,None]+e[:,None]*(1-p)).min(1)      # claim for side 1
B=(1-p/r2-V).min(1)                                            # claim for side 2
print("side 1 min",A.min(),"side 2 min",B.min(),"1-V1-V2 min",1-2*V.max())
# combined inequality by random
r=np.random.default_rng(0);n=4000000;i=r.integers(0,len(x),n);j=r.integers(0,len(x),n);i,j=np.minimum(i,j),np.maximum(i,j);a=r.integers(0,len(w),n);b=r.integers(0,len(w),n)
print("combined min",(r2*(1-V[i,a]-V[j,b])-e[i]*(p[a]+p[b]-1)).min())
