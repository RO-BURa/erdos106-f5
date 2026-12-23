# Prepared by AI Assistant.
# Rigorous (outward-rounded, mpmath.iv) version of G_cert.py.
# Statement: G(t,tau) = (min(k c, A) - k s) T + (k(1/c-1) + b(1/c'-1))(1 + 1/T) - b s' > 0
# for t in [T0, pi/4], tau in [0, pi/4], A = 1/2 - 2m, m = 0.15, (k,b) at the corners of [0.35, 0.6]^2
# (G is concave in k and linear in b, so the corners suffice; this range contains the big-side range for every m <= 0.15,
# and G decreases as m grows through A).
# Branch-and-bound in floating point picks boxes; every accepted box is re-checked in iv arithmetic.
from mpmath import iv, mpf
import numpy as np
from collections import deque
iv.prec=80
M=iv.mpf('0.15'); A=iv.mpf('0.5')-2*M
PI4=iv.pi/4
def G_iv(t,u,k,b):
    s=iv.sin(t); c=iv.cos(t); T=iv.tan(t); s2=iv.sin(u); c2=iv.cos(u)
    kc=k*c
    mn=iv.mpf([min(kc.a,A.a),min(kc.b,A.b)])      # min(kc,A) as an interval
    return (mn-k*s)*T+(k*(1/c-1)+b*(1/c2-1))*(1+1/T)-b*s2
T0=mpf('0.01'); pi4=float(PI4.b)
ok_all=True; total=0
for kk in ('0.35','0.6'):
  for bb in ('0.35','0.6'):
    k=iv.mpf(kk); b=iv.mpf(bb)
    q=deque([((0.01,pi4),(0.0,pi4))]); n=0
    while q:
        t,u=q.popleft(); n+=1
        val=G_iv(iv.mpf([t[0],t[1]]),iv.mpf([u[0],u[1]]),k,b)
        if val.a>0: continue
        if n>3_000_000: ok_all=False; print("FAIL",kk,bb,t,u); break
        if t[1]-t[0]>=u[1]-u[0]:
            mid=(t[0]+t[1])/2; q.append(((t[0],mid),u)); q.append(((mid,t[1]),u))
        else:
            mid=(u[0]+u[1])/2; q.append((t,(u[0],mid))); q.append((t,(mid,u[1])))
    total+=n; print("k",kk,"b",bb,"boxes",n,flush=True)
# the top edge pi/4: float pi4 may be slightly below pi/4; check the sliver [pi4, pi/4] too
sl=iv.mpf([pi4,PI4.b]); print("float pi/4 below true pi/4:", pi4<=PI4.a)
for kk in ('0.35','0.6'):
  for bb in ('0.35','0.6'):
    v=G_iv(sl,iv.mpf([0,PI4.b]),iv.mpf(kk),iv.mpf(bb)); 
    # coarse: split tau
    import numpy as np
    okk=True
    for j in range(64):
        u=iv.mpf([float(PI4.b)*j/64,float(PI4.b)*(j+1)/64])
        if G_iv(sl,u,iv.mpf(kk),iv.mpf(bb)).a<=0: okk=False
    print("sliver ok",kk,bb,okk)
print("ALL OK" if ok_all else "NOT OK","total boxes",total)
