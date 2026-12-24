# Prepared by AI Assistant.
# Double notch (-,-): t + tL >= 1 is impossible.  Channel lemma cases (y0, y2 >= 0 dropped, k + kL + m > 1):
#  (i)   B_y <= B'_y:          need k(u-1) + kL(uL-1) < m
#  (ii)  B_x <= B'_x:          need k(u-1) + kL(uL-1) - m < (m + kL sL - k s) T
#  (iii) B'_x < B_x:           need k(u-1) + kL(uL-1) - m < (m + k s - kL sL) TL
# Show all three fail on {t, tL in [0, pi/4], t + tL >= 1, k, kL in the boxes below, k + kL >= 0.855, |k - kL| < m}, m = 0.145 worst
# (every inequality is weakest at the largest m).
from mpmath import iv
from collections import deque
iv.prec=80; M=iv.mpf('0.145'); PI4=float((iv.pi/4).b)
def ok(tb,lb,kb,qb):
    if tb[1]+lb[1]<1 or kb[1]+qb[1]<0.855: return True          # outside the domain
    if kb[0]-qb[1]>=0.145 or qb[0]-kb[1]>=0.145: return True    # |k - kL| < m (two big sides differ by less than m)
    t,tl,k,q=(iv.mpf(list(x)) for x in (tb,lb,kb,qb))
    s,c,T=iv.sin(t),iv.cos(t),iv.tan(t); sl,cl,TL=iv.sin(tl),iv.cos(tl),iv.tan(tl)
    if (k*(1/c-1)+q*(1/cl-1)).a>=M.b: return True   # then L_b + L_t >= m and total <= 2 (version 3.8)
    L=k*(s+c-1)+q*(sl+cl-1)
    return (L-M).a>=0 and (L-M-(M+q*sl-k*s)*T).a>0 and (L-M-(M+k*s-q*sl)*TL).a>0
q=deque([((1-PI4,PI4),(1-PI4,PI4),(0.3549,0.5726),(0.3549,0.5726))]); n=bad=0
while q:
    bx=q.popleft(); n+=1
    if ok(*bx): continue
    w=[bx[0][1]-bx[0][0],bx[1][1]-bx[1][0],(bx[2][1]-bx[2][0])*2,(bx[3][1]-bx[3][0])*2]
    i=w.index(max(w))
    if max(w)<1e-6: bad+=1; print("stuck",bx); continue
    lo,hi=bx[i]; mid=(lo+hi)/2
    for p in ((lo,mid),(mid,hi)): nb=list(bx); nb[i]=p; q.append(tuple(nb))
print("boxes",n,"stuck",bad)
