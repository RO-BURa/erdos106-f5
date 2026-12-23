# Prepared by AI Assistant.
# Range t in [0.025, 0.04] (the main run covers [0.04, pi/4]; t < 0.025 by the small-t bound in the notes).
# Certificate for (P+):  L_b - x0 >= k(1-c)/T  for LB of type '+', partner RB of either type, m <= 0.1.
# Delayed band start (otherwise Case A identity). With e_min = max(0, kc - m - b s'):
#   RB '-':  L_b - x0 >= k(1/c-1) + b(1/c'-1) + B,  B = e_min*tan(tau) if e_min <= b(c'-s'), else e_min*T + b(c'-s')(tan tau - T),
#            and for tau <= t simply B = e_min*T  (the max over the two band endpoints is at least the value at lo).
#   RB '+':  L_b - x0 >= k(1/c-1) + b(u'-1) + e_min*T.
# m = 0.1 is the worst case (m enters only through e_min). Boxes in (t, tau, k, b), t >= 0.04; t < 0.04 by hand (notes, sharper small-t bound).
from mpmath import iv, mpf
from collections import deque
iv.prec=80
M=iv.mpf('0.1')
def lower(tb,ub,kb,bb,typ):
    t=iv.mpf(list(tb)); tau=iv.mpf(list(ub)); k=iv.mpf(list(kb)); b=iv.mpf(list(bb))
    s,c,T=iv.sin(t),iv.cos(t),iv.tan(t); sp,cp,Tp=iv.sin(tau),iv.cos(tau),iv.tan(tau)
    R=k*(1-c)/T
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
for typ in ('-','+'):
    q=deque([((0.025,0.0400001),(0.0,PI4),(0.4,0.6),(0.4,0.6))]); n=0; bad=0; ok=0
    while q:
        bx=q.pop(); n+=1
        if lower(*bx,typ)>=0: ok+=1; continue
        widths=[(bx[i][1]-bx[i][0])/(1 if i<2 else 0.4) for i in range(4)]
        i=max(range(4),key=lambda j:widths[j])
        if bx[0][1]-bx[0][0]<1e-5: bad+=1; print("stuck",typ,bx); continue
        lo,hi=bx[i]; mid=(lo+hi)/2
        for part in ((lo,mid),(mid,hi)):
            nb=list(bx); nb[i]=part; q.append(tuple(nb))
        if n>8000000: print("too many boxes"); break
    print("RB type",typ,"boxes",n,"certified leaves",ok,"stuck",bad,flush=True)
