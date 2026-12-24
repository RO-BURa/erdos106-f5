# Prepared by AI Assistant.
# Channel lemma (F5_PROOF.md §8 (b)), triangle exclusion, for m <= MT with all size facts:
#   (s_L(1 - kL s_L) + m' c_L)/u_L  <  max(1/2 - m, 1 - m - kL, kL - m)  <=  k,  m' = max(0, m - kL(1/c_L - 1)) >= x2,
# for t_L in [0, pi/4], kL in [1/2 - m, (1 + m)/2] with kL(1/c_L - 1) < m (otherwise the bound (I) with the top pair's
# own loss gives total <= 2). Left side increases with m, right side decreases, so MT covers m <= MT.
from mpmath import iv
from collections import deque
import sys
iv.prec=80; MT=sys.argv[1]; m=iv.mpf(MT); PI4=float((iv.pi/4).b)
LO=float((iv.mpf(1)/2-m).a); HI=float(((1+m)/2).b)
q=deque([((0.0,PI4),(LO,HI))]); n=stuck=0; worst=-9
while q:
    b=q.pop(); n+=1
    t=iv.mpf(list(b[0])); kl=iv.mpf(list(b[1])); s,c=iv.sin(t),iv.cos(t)
    if (kl*(1/c-1)).a>=m.b: continue
    own=kl*(1/c-1); mp=m-own                    # x2 < m - kL(1/c_L - 1) (else total <= 2 via the top pair)
    mp=iv.mpf([max(0,mp.a),max(0,mp.b)])
    kmax=(s*(1-kl*s)+mp*c)/(s+c)
    kmin=max((iv.mpf(1)/2-m).a,(1-m-kl).a,(kl-m).a)
    v=kmax.b-kmin
    if v<0: worst=max(worst,v); continue
    if max(b[0][1]-b[0][0],b[1][1]-b[1][0])<1e-9: stuck+=1; continue
    i=0 if b[0][1]-b[0][0]>b[1][1]-b[1][0] else 1; mid=(b[i][0]+b[i][1])/2
    for h in ((b[i][0],mid),(mid,b[i][1])):
        nb=list(b); nb[i]=h; q.append(tuple(nb))
print('m <=',MT,'boxes',n,'largest certified upper bound',worst,'stuck',stuck,'ALL OK' if stuck==0 else 'FAIL')
