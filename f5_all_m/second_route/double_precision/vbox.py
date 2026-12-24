# V(t,th) > 0 on {T <= tan th, q >= 1-sin th, th in [45,90] deg}: interval subdivision, sin/cos monotone on [0,pi/2], padded
from math import sin,cos,pi
P=1e-12
def V(t0,t1,h0,h1):
    cp=(cos(t1)-P,cos(t0)+P);sp=(sin(t0)-P,sin(t1)+P);c=(cos(h1)-P,cos(h0)+P);s=(sin(h0)-P,sin(h1)+P)
    q1=cp[1]+sp[1]-1;q1=min(q1,2**.5-1+P)
    z1=q1-1+s[1]                       # upper bound for z
    if z1<0:return 9                   # q < 1-s : nothing to prove
    if sp[0]*c[0]>s[1]*cp[1]:return 9  # T > tan th : other case
    k1=max(0,s[1]-c[0]*sp[0]/cp[1])    # upper bound for s-cT
    # V = 2c c_P + 2 - 3c - s - 2(s-cT) z ;  2c c_P-3c = -c(3-2c_P)
    return 2-c[1]*(3-2*cp[0])-s[1]-2*k1*z1
n=0;low=9
st=[(0.,pi/2-1e-9,pi/4,pi/2)]
while st:
    b=st.pop();v=V(*b)
    if v>0:n+=1;low=min(low,v);continue
    t0,t1,h0,h1=b;assert max(t1-t0,h1-h0)>1e-6,b
    if t1-t0>h1-h0:m=(t0+t1)/2;st+=[(t0,m,h0,h1),(m,t1,h0,h1)]
    else:m=(h0+h1)/2;st+=[(t0,t1,h0,m),(t0,t1,m,h1)]
print('V>0: boxes',n,'smallest bound',low)
import numpy as np
h=np.linspace(pi/4,pi/2,100001);print('G=2c^2+2-3c-s min',(2*np.cos(h)**2+2-3*np.cos(h)-np.sin(h)).min())
