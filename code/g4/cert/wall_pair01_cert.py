# Prepared by AI Assistant.
# Wall-pair lemma for m <= 0.1 with the pair-sum condition k + kl >= 1 - m (any two big squares, total > 2).
# Step 3 of the proof needs  1 >= X_top(xi) + kl/cl  to be impossible, where, with A = kl*cl - m and A < d < k s:
#   type '+': X_top >= k c + A tan t ;   type '-': X_top >= k s + A cot t.
# Certify  LHS = (that bound) + kl/cl > 1  for t, tl in [0, pi/4], kl in [1/2-m, 1/2+m], k in [max(1/2-m, 1-m-kl, A/s), 1/2+m].
# Both LHS are increasing in k, decreasing in m (A decreases, ranges widen), so m = 0.1 covers every m <= 0.1.
from mpmath import iv
from collections import deque
iv.prec=80; M=iv.mpf('0.1'); KLO=iv.mpf('0.4'); KHI=iv.mpf('0.6'); PI4=float((iv.pi/4).b)
def lower(box,typ):
    t=iv.mpf(list(box[0])); tl=iv.mpf(list(box[1])); kl=iv.mpf(list(box[2]))
    s,c=iv.sin(t),iv.cos(t); cl=iv.cos(tl)
    A=kl*cl-M
    if (KHI*s).b<=A.a: return 9          # k s > A impossible on the box
    if s.a<=0: return -9                 # split until t > 0
    k=max(KLO.a,(1-M-kl).a,(A/s).a)
    k=iv.mpf(k)
    if typ>0: L=k*c+A*iv.tan(t)+kl/cl
    else:     L=k*s+A*c/s+kl/cl
    return L.a
res={}
for typ in (1,-1):
    q=deque([((0.0,PI4),(0.0,PI4),(0.4,0.6))]); n=0; worst=9
    while q:
        b=q.popleft(); n+=1
        v=lower(b,typ)
        if v>1: worst=min(worst,v); continue
        if n>400000: print('too many boxes'); break
        w=[x[1]-x[0] for x in b]; i=w.index(max(w)); mid=(b[i][0]+b[i][1])/2
        for half in ((b[i][0],mid),(mid,b[i][1])):
            nb=list(b); nb[i]=half; q.append(tuple(nb))
    res[typ]=(n,worst,len(q))
    print('type',typ,'boxes',n,'smallest certified lower bound',worst,'open',len(q),flush=True)
print('ALL OK' if all(r[2]==0 for r in res.values()) else 'FAIL')
