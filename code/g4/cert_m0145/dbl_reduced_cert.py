# Prepared by AI Assistant. Interval certificate for the reduced adjacent-double-failure inequality (see dbl_reduced.py):
#   max(L_left + tau_Z, L_bottom + tau_Y) >= m  whenever the left pair (X, Y) and the bottom pair (X, Z) both fail,
# with L_pair = min over the orientations that are not excluded of LA (orientation A: X's band beyond P's; B: swapped).
# Variables t, tl, tr in [0, pi/4], k, kl, kr in [1/2-m, (1+m)/2] with |differences| < m and pair sums in [1-m, 1].
# The bottom pair is read after the diagonal reflection x <-> y, which flips X's orientation type.
# All terms are monotone in m in the favourable direction, so m = MT covers every m <= MT.
# Since version 3.8 a failing pair's loss is replaced by max(LA, 1 - (sum of its two sides)).
from mpmath import iv
from collections import deque
import sys, itertools
iv.prec=60; MT=sys.argv[1]; M=iv.mpf(MT); PI4=float((iv.pi/4).b)
LO=float((iv.mpf(1)/2-M).a); HI=float(((1+M)/2).b)
def I(x): return iv.mpf(list(x))
def LA(k,t,ty,p,tp):
    s,c=iv.sin(t),iv.cos(t); cp=iv.cos(tp); A=p*cp-M
    if A.a>=(k*s).b: return None                      # excluded: needs A < k s
    if ty>0:
        if s.a<=0: return 'split'
        dmax=(1-k*c-p/cp)*c/s; val=k*c-k+A*s/c
    else:
        if s.a<=0: return 'split'
        dmax=(1-k*s-p/cp)*s/c; val=k*s-k+A*c/s
    if A.a>dmax.b: return None                        # excluded: column inequality
    return (val+p*(1/cp-1)).a
def status(b,tys):
    t,tl,tr,k,kl,kr=(I(x) for x in b)
    for p,q in ((k,kl),(k,kr),(kl,kr)):
        if (p-q).a>=M.b or (q-p).a>=M.b or (p+q).b<(1-M).a or (p+q).a>1: return 'infeasible'
    ty,tyl,tyr=tys
    left=[LA(k,t,ty,kl,tl),LA(kl,tl,tyl,k,t)]; bot=[LA(k,t,-ty,kr,tr),LA(kr,tr,tyr,k,t)]   # diagonal reflection flips X's type
    if 'split' in left+bot: return 'split'
    left=[v for v in left if v is not None]; bot=[v for v in bot if v is not None]
    if not left or not bot: return 'infeasible'      # one of the pairs cannot fail
    tauY=(kl*(1/iv.cos(tl)-1)).a; tauZ=(kr*(1/iv.cos(tr)-1)).a
    # total <= m + (k + kl) + (kr + q) <= m + (k + kl) + 1 - L_r, so the left pair may use max(L'_left, 1 - k - kl);
    # likewise the bottom pair may use max(L'_bottom, 1 - k - kr)  (version 3.8; sizes are variables here)
    gl=max(min(left),(1-k-kl).a); gb=max(min(bot),(1-k-kr).a)
    g=max(gl+tauZ,gb+tauY)-M.b
    return 'ok' if g>=0 else 'split'
total_stuck=0
for tys in itertools.product((1,-1),repeat=3):
    q=deque([((0.0,PI4),(0.0,PI4),(0.0,PI4),(LO,HI),(LO,HI),(LO,HI))]); n=ok=inf=stuck=0
    while q:
        b=q.pop(); n+=1; st=status(b,tys)
        if st=='ok': ok+=1; continue
        if st=='infeasible': inf+=1; continue
        w=[(b[i][1]-b[i][0])/(1 if i<3 else 0.25) for i in range(6)]; i=w.index(max(w))
        if max(w)<1e-5: stuck+=1; print('stuck',tys,b,flush=True); continue
        mid=(b[i][0]+b[i][1])/2
        for h in ((b[i][0],mid),(mid,b[i][1])):
            nb=list(b); nb[i]=h; q.append(tuple(nb))
    print('types',tys,'boxes',n,'ok',ok,'infeasible',inf,'stuck',stuck,flush=True); total_stuck+=stuck
print('m <=',MT,'ALL OK' if total_stuck==0 else 'FAIL')
