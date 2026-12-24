# Prepared by AI Assistant. Certificate: at most two of the four wall pairs can lack a common full-chord band, for m <= MT.
# A pair (P, Q) can fail only if, for some orientation and some orientation type of the square whose band lies beyond,
# the necessary conditions A = q c_q - m < p s_p and A <= dmax hold (see dbl_reduced.py). Types are treated as free in
# every pair (conservative). Variables: four sides in [1/2-m, (1+m)/2] (pairwise differences < m, sums in [1-m, 1])
# and four tilts in [0, pi/4]. Pairs: LB-LT, LB-RB, RB-RT, LT-RT. Boxes with k1 + k2 + k3 + k4 <= 2 - m are closed
# because then total <= 2 (version 3.8).
from mpmath import iv
from collections import deque
import sys
iv.prec=60; MT=sys.argv[1]; M=iv.mpf(MT); PI4=float((iv.pi/4).b)
LO=float((iv.mpf(1)/2-M).a); HI=float(((1+M)/2).b)
def I(x): return iv.mpf(list(x))
def can(k,t,p,tp):
    # can square (k,t) have its band beyond the end of (p,tp)'s band? returns False if excluded for both types, None if unknown
    s,c=iv.sin(t),iv.cos(t); cp=iv.cos(tp); A=p*cp-M
    if A.a>=(k*s).b: return False
    res=False
    for ty in (1,-1):
        if s.a<=0: return None
        dmax=(1-k*c-p/cp)*c/s if ty>0 else (1-k*s-p/cp)*s/c
        if A.a<=dmax.b: res=None
    return res
def status(b):
    ks=[I(b[i]) for i in range(4)]; ts=[I(b[4+i]) for i in range(4)]
    for i in range(4):
        for j in range(i+1,4):
            p,q=ks[i],ks[j]
            if (p-q).a>=M.b or (q-p).a>=M.b or (p+q).b<(1-M).a or (p+q).a>1: return 'ok'
    if (ks[0]+ks[1]+ks[2]+ks[3]).b<=(2-M).a: return 'ok'   # then total <= 2 already (version 3.8)
    pairs=[(0,2),(0,1),(1,3),(2,3)]    # indices: 0 LB, 1 RB, 2 LT, 3 RT
    excluded=0
    for i,j in pairs:
        a=can(ks[i],ts[i],ks[j],ts[j]); b2=can(ks[j],ts[j],ks[i],ts[i])
        if a is False and b2 is False: excluded+=1
    return 'ok' if excluded>=2 else 'split'
PART=int(sys.argv[2]) if len(sys.argv)>2 else -1
r0=(0.0,PI4) if PART<0 else (PI4*PART/4,PI4*(PART+1)/4)
q=deque([tuple([(LO,HI)]*4+[r0]+[(0.0,PI4)]*3)]); n=ok=stuck=0
while q:
    b=q.pop(); n+=1; st=status(b)
    if st=='ok': ok+=1; continue
    w=[(b[i][1]-b[i][0])/(0.25 if i<4 else 1) for i in range(8)]; i=w.index(max(w))
    if max(w)<2e-4: stuck+=1; print('stuck',b,flush=True); continue
    if n%200000==0: print('boxes',n,'queue',len(q),flush=True)
    mid=(b[i][0]+b[i][1])/2
    for h in ((b[i][0],mid),(mid,b[i][1])):
        nb=list(b); nb[i]=h; q.append(tuple(nb))
print('part',PART,'boxes',n,'ok',ok,'stuck',stuck,'m <=',MT,'ALL OK' if stuck==0 else 'FAIL')
