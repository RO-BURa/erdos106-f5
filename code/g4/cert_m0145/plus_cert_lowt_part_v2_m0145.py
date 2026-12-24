# Prepared by AI Assistant.
# Certificate for (P+):  L_b - x0 >= k(1-c)/T  for LB of type '+', partner RB of either type, m <= 0.145, big sides in [1/2-m, (1+m)/2] with |k - b| < m.
# Delayed band start (otherwise Case A identity). With e_min = max(0, kc - m - b s'):
#   RB '-':  L_b - x0 >= k(1/c-1) + b(1/c'-1) + B,  B = e_min*tan(tau) if e_min <= b(c'-s'), else e_min*T + b(c'-s')(tan tau - T),
#            and for tau <= t simply B = e_min*T  (the max over the two band endpoints is at least the value at lo).
#   RB '+':  L_b - x0 >= k(1/c-1) + b(u'-1) + e_min*T.
# Since 3.9 also the rows k + b > 1 - m and b - k < m - b(1/c'-1) (right pair's own loss), so it proves "(P+) or total <= 2".
# m = 0.145 is the worst case for every smaller m (m enters only through e_min). Boxes in (t, tau, k, b), t in [TA, TB] (arguments); t < 0.0055 by small_t_hand.py (F5_PROOF.md section 8).
from mpmath import iv, mpf
from collections import deque
iv.prec=80
M=iv.mpf('0.145')
import math
MB=math.nextafter(float(M.b),1.0)
ONEM=float((1-M).a)
def lower(tb,ub,kb,bb,typ):
    if kb[0]-bb[1]>=MB or bb[0]-kb[1]>=MB: return 1.0   # |k - b| < m violated (size facts, total > 2)
    if kb[1]+bb[1]<=ONEM: return 1.0                  # k + b > 1 - m violated (size facts, total > 2)
    t=iv.mpf(list(tb)); tau=iv.mpf(list(ub)); k=iv.mpf(list(kb)); b=iv.mpf(list(bb))
    s,c,T=iv.sin(t),iv.cos(t),iv.tan(t); sp,cp,Tp=iv.sin(tau),iv.cos(tau),iv.tan(tau)
    R=k*(1-c)/T
    if ((b-k)-M+b*(1/cp-1)).a>=0: return 1.0       # right pair's own loss: b - k < m - b(1/c'-1), else total <= 2
    e=k*c-M-b*sp
    elo=max(mpf(0),e.a); ehi=max(mpf(0),e.b); emin=iv.mpf([elo,ehi])
    if typ=='+':
        L=k*(1/c-1)+b*(cp+sp-1)+emin*T
        return (L-R).a
    base=k*(1/c-1)+b*(1/cp-1)
    w=b*(cp-sp)
    # B >= emin*T always (value at lo); for tau > t also the hi-endpoint forms. Take max of valid lower bounds.
    cand=[(base+emin*T-R).a]
    if tau.a>t.b:
        if emin.b<=w.a: cand.append((base+emin*Tp-R).a)
        elif emin.a>=w.b: cand.append((base+emin*T+w*(Tp-T)-R).a)
    return max(cand)
PI4=float((iv.pi/4).b)
import sys
TA=float(sys.argv[1]) if len(sys.argv)>1 else 0.0055; TB=float(sys.argv[2]) if len(sys.argv)>2 else 0.0400001
TYPES=tuple(sys.argv[3]) if len(sys.argv)>3 else ('-','+')
for typ in TYPES:
    q=deque([((TA,TB),(0.0,PI4),(0.3549,0.5726),(0.3549,0.5726))]); n=0; bad=0; ok=0
    while q:
        bx=q.pop(); n+=1
        if lower(*bx,typ)>=0: ok+=1; continue
        widths=[(bx[i][1]-bx[i][0])/(1 if i<2 else 0.4) for i in range(4)]
        i=max(range(4),key=lambda j:widths[j])
        if bx[0][1]-bx[0][0]<1e-5: bad+=1; print("stuck",typ,bx); continue
        lo,hi=bx[i]; mid=(lo+hi)/2
        for part in ((lo,mid),(mid,hi)):
            nb=list(bx); nb[i]=part; q.append(tuple(nb))
        if n>60000000: print("too many boxes"); break
    print("t in",TA,TB,"RB type",typ,"boxes",n,"certified leaves",ok,"stuck",bad,"unprocessed",len(q),"ALL OK" if bad==0 and not q else "FAIL",flush=True)
