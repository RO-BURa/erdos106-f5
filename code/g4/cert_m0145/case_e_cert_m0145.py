# Prepared by AI Assistant.
# Case (e) of the type '-' scheme (F5_PROOF.md 9.3) for m <= 0.145, with LB's left gap at the top of RT's band added to A.
# Region (total > 2): k, q in [1/2 - m, (1 + m)/2], k + q <= 1, |k - q| < m, k c + q s_q > 1 - 2m.
# Claim: max(g1, g2) > 0 with  A = q(1/c_q - 1),
#   g1 = A - k s (c - s)/c          (then L_{LB,RT} - x0 >= k(u - 1) and case (b)'s argument applies),
#   g2 = k(1/c - 1) + A - m         (then the diagonal bound (I_RT) closes it directly).
# Both g's decrease with m and the region grows with m, so m = 0.145 covers every m <= 0.145.
from mpmath import iv
from collections import deque
iv.prec=80; M=iv.mpf('0.145'); PI4=float((iv.pi/4).b)
LO,HI=0.3549,0.5726
def status(b):
    t,tq,k,q=(iv.mpf(list(x)) for x in b)
    s,c=iv.sin(t),iv.cos(t); sq,cq=iv.sin(tq),iv.cos(tq)
    if (k*c+q*sq).b<=1-2*M.a: return 'infeasible'
    if (k+q).a>1: return 'infeasible'
    if (k-q).a>=M.b or (q-k).a>=M.b: return 'infeasible'
    T=s/c; gap=1-2*M-q*sq-k*s
    A=q*(1/cq-1)+T*iv.mpf([max(0,gap.a),max(0,gap.b)])
    g1=A-k*s*(c-s)/c; g2=k*(1/c-1)+A-M
    if g1.a>0 or g2.a>0: return 'ok'
    return 'split'
q=deque([((0.0,PI4),(0.0,PI4),(LO,HI),(LO,HI))]); n=ok=inf=0; stuck=0
while q:
    b=q.pop(); n+=1; st=status(b)
    if st=='ok': ok+=1; continue
    if st=='infeasible': inf+=1; continue
    w=[(b[i][1]-b[i][0])/(1 if i<2 else 0.15) for i in range(4)]; i=w.index(max(w))
    if max(w)<1e-7: stuck+=1; print('stuck',b); continue
    mid=(b[i][0]+b[i][1])/2
    for h in ((b[i][0],mid),(mid,b[i][1])):
        nb=list(b); nb[i]=h; q.append(tuple(nb))
print('boxes',n,'ok',ok,'infeasible',inf,'stuck',stuck)
print('ALL OK' if stuck==0 else 'FAIL')
