# Prepared by AI Assistant.
# Interval certificate for the reduced case-(b) statement (LB '-', LT '+', C of any tilt), units m = 1:
#   min(W, Bmax) < 0  on  phi in [0, pi/2], t in [T0, pi/4], sigma = cot t, kappa = 0.35/0.15
#   (kappa = k/m >= (1/2 - m)/m; kappa enters only through E, and a larger kappa makes the claim easier),
#   E = kappa (1 - cos t)(1 - sin t)/sin t.
# Case A (tan phi < sigma):  Bt = sigma(1-c-s) + (1-c) - E ,  Bm = sigma(1-c-s) + 1 - E
# Case B (tan phi >= sigma): Bt = sigma(1-s) + 1-c-s - E ,   Bm = sigma(1-s) + 1 - s - E
# Wn = c tan(phi/2) + Bt  has the sign of W.  sigma enters monotonically, so each case uses one endpoint of sigma.
import sys
from mpmath import iv
from collections import deque
iv.prec=90
KAP=iv.mpf('0.35')/iv.mpf('0.15')
T0=float(sys.argv[1]) if len(sys.argv)>1 else 1e-3
PI2=float((iv.pi/2).b); PI4=float((iv.pi/4).b)
def ok(pb,tb):
    p=iv.mpf(list(pb)); t=iv.mpf(list(tb))
    s,c=iv.sin(p),iv.cos(p); th=c*iv.tan(p/2)
    E=KAP*(1-iv.cos(t))*(1-iv.sin(t))/iv.sin(t)
    slo=iv.cos(iv.mpf(tb[1]))/iv.sin(iv.mpf(tb[1])); shi=iv.cos(iv.mpf(tb[0]))/iv.sin(iv.mpf(tb[0]))
    sig=iv.mpf([slo.a,shi.b])
    res=True
    # case A possible?
    tpa=iv.tan(iv.mpf(pb[0])) if pb[0]<PI2-1e-12 else None
    tpb=iv.tan(iv.mpf(pb[1])) if pb[1]<PI2-1e-12 else None
    caseA_possible = (tpa is not None) and (tpa.a < sig.b)
    caseB_possible = (tpb is None) or (tpb.b >= sig.a)
    if caseA_possible:
        k=1-c-s   # <= 0 ; worst (largest) value of sigma*k is at the smallest sigma
        sk=slo*k if k.b<=0 else sig*k
        Bt=sk+(1-c)-E; Bm=sk+1-E
        if not((th+Bt).b<0 or Bm.b<0): res=False
    if res and caseB_possible:
        k=1-s     # >= 0 ; worst at largest sigma
        sk=shi*k
        Bt=sk+1-c-s-E; Bm=sk+1-s-E
        if not((th+Bt).b<0 or Bm.b<0): res=False
    return res
q=deque([((0.0,PI2),(T0,PI4))]); n=bad=0
while q:
    pb,tb=q.popleft(); n+=1
    if ok(pb,tb): continue
    if max(pb[1]-pb[0],tb[1]-tb[0])<1e-10:
        bad+=1; print("stuck",pb,tb)
        if bad>10: break
        continue
    if (pb[1]-pb[0])>=(tb[1]-tb[0])*0.5:
        mid=(pb[0]+pb[1])/2; q.append(((pb[0],mid),tb)); q.append(((mid,pb[1]),tb))
    else:
        mid=(tb[0]+tb[1])/2; q.append((pb,(tb[0],mid))); q.append((pb,(mid,tb[1])))
    if n>4_000_000: print("too many"); break
print("T0",T0,"boxes",n,"stuck",bad,"unprocessed",len(q))
