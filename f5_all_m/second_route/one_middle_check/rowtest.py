# rows of pushexact.py against real layouts with the edges of N30 (shape.cpp)
import sys,glob
from pushexact import *
import numpy as np
n=0;worst=-9;wp=-9;push=0;cnt={};tri=0;wt=-9;skip=0
def sup(X,Y,s,t,nx,ny):
    c,q=s*np.cos(t),s*np.sin(t);return max(a*nx+b*ny for a,b in((X+q,Y),(X+q+c,Y+q),(X+c,Y+q+c),(X,Y+c)))
for f in sys.argv[1:]:
    for l in open(f):
        z=l.split();kind=int(z[0]);v=np.array(z[1:],float).reshape(5,4);S=dict(zip([A,B,D,E,'p'],v));g=lambda q:S[q]
        t=S['p'][3];x=np.tan(t/2)
        def cellrows(ab,kd):
            r=F(np.random.uniform(0,.05)).limit_denominator(1000);xx=F(x);return base(kd,ab[0],ab[1],max(F(0),xx-r),min(F(1),xx+r))
        H=lambda q:np.cos(S[q][3])+np.sin(S[q][3])
        val={**{q:S[q][0] for q in S},'pc':S['p'][0]*np.cos(t),'ps':S['p'][0]*np.sin(t),**{'W'+q:S[q][0]*H(q) for q in OUT},**{'X'+q:S[q][1] for q in S},**{'Y'+q:S[q][2] for q in S}}
        ev=lambda R:max(sum(float(c)*val[k] for k,c in d.items())-float(b) for d,b in R)
        best=min((ev(cellrows(ab,kind)[:-4]),ab) for ab in itertools.product((0,1),repeat=2));n+=1;worst=max(worst,best[0]);cnt[kind,best[1]]=cnt.get((kind,best[1]),0)+1
        # pushed: d > Y1 and some line has D to the right of P (normal with nx>0, ny>=0)
        Y1=1-S['p'][2]-S['p'][0]*H('p')
        if S[D][0]>Y1+1e-7:
            ok=False
            for q in('p',D):
                for k in range(4):
                    an=S[q][3]+k*np.pi/2;nx,ny=np.cos(an),np.sin(an)
                    P_=S['p'];D_=S[D]
                    if nx>1e-6 and ny>-1e-9 and sup(P_[1],P_[2],P_[0],P_[3],nx,ny)+sup(D_[1],D_[2],D_[0],D_[3],-nx,-ny)<1e-8:ok=True
            if ok:push+=1;wp=max(wp,ev(cellrows(best[1],kind)[-4:]))
print('layouts',n,'worst violation of the base rows %.2e'%worst,'positions',cnt,'| pushed',push,'worst %.2e'%wp)
