# Prepared by AI Assistant.
# Band-failure branch, single failure. X (side k, tilt t) at bottom-left, Y (side kl, tilt tl) at top-left, offsets <= m,
# no common vertical full-chord band, orientation "X's band right of Y's" (the other orientation is the mirror y -> 1 - y).
# Wall-pair proof, steps 1-2 (valid while 1 - 2m > 1.2258 (1+m)/2): with xi = x2 + kl cl and d = xi - x0 in [A, k s),
# A = kl cl - m, the column xi gives 1 >= X_top(xi) + kl/cl, X_top >= k c + d T (type '+') or k s + d cot t (type '-').
# Then x0 >= kl cl - d, and the claim is
#   F = kl cl - d + k(1/c - 1) + kl(1/cl - 1) - m >= 0   for every admissible d,
# which closes the layout through (I) when the bottom and top bands exist (L_b >= x0 + k(1/c-1), L_t >= x2 + kl(1/cl-1)).
# Sizes (total > 2): k, kl in [1/2-m, (1+m)/2], |k - kl| < m, 1 - m <= k + kl <= 1. Everything is monotone in m, so the
# run at m = MT covers all m <= MT.
from mpmath import iv
from collections import deque
import sys
iv.prec=80; MT=sys.argv[1] if len(sys.argv)>1 else '0.14'; M=iv.mpf(MT); PI4=float((iv.pi/4).b)
LO=float((iv.mpf(1)/2-M).a); HI=float(((1+M)/2).b)
assert (1-2*M).a > (iv.mpf('1.2258')*(1+M)/2).b, 'step 2 of the wall-pair proof needs a smaller m'
def status(b,typ):
    t=iv.mpf(list(b[0])); tl=iv.mpf(list(b[1])); k=iv.mpf(list(b[2])); kl=iv.mpf(list(b[3]))
    if (k-kl).a>=M.b or (kl-k).a>=M.b or (k+kl).b<(1-M).a or (k+kl).a>1: return 'infeasible'
    s,c=iv.sin(t),iv.cos(t); cl=iv.cos(tl)
    A=kl*cl-M
    if (k*s).b<A.a: return 'infeasible'       # d < k s and d >= A impossible
    if typ=='+':
        if s.a<=0: return 'split'
        slack=1-k*c-kl/cl; dmax=slack*c/s
    else:
        if s.a<=0: return 'split'
        slack=1-k*s-kl/cl; dmax=slack*s/c
    dhi=min((k*s).b,dmax.b)
    if dhi<A.a: return 'infeasible'           # no admissible d
    F=kl*cl-dhi+k*(1/c-1)+kl*(1/cl-1)-M
    return 'ok' if F.a>=0 else 'split'
tot=0
for typ in ('+','-'):
    q=deque([((0.0,PI4),(0.0,PI4),(LO,HI),(LO,HI))]); n=ok=inf=stuck=0
    while q:
        b=q.pop(); n+=1; st=status(b,typ)
        if st=='ok': ok+=1; continue
        if st=='infeasible': inf+=1; continue
        w=[(b[i][1]-b[i][0])/(1 if i<2 else 0.2) for i in range(4)]; i=w.index(max(w))
        if max(w)<1e-6: stuck+=1; print('stuck',typ,b); continue
        mid=(b[i][0]+b[i][1])/2
        for h in ((b[i][0],mid),(mid,b[i][1])):
            nb=list(b); nb[i]=h; q.append(tuple(nb))
    print('type',typ,'boxes',n,'ok',ok,'infeasible',inf,'stuck',stuck,flush=True); tot+=stuck
print('m <=',MT,'ALL OK' if tot==0 else 'FAIL')
