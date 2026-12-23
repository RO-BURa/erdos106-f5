# Prepared by AI Assistant.
# S3' axis-partner case "beta < k(1-c)c/s" for m <= 0.0858.  Combining L_b - m >= k(u-1) - a with
# L_l - m >= Q + aT (weights T and 1) removes a, so it suffices that
#   Q2(t) = (1/2 - 2m - k s)T - k(1-c)(c^2-s)/(sc) + T k (s+c-1) > 0 .
# Q2 is linear in k and decreasing in m: check m = 0.0858 at k = 0.4142 and k = 0.5858 on [0.001, pi/4].
# t <= 0.001: Q2/t >= (1/2 - 2m - k t) - k/((1+c)c)  (the extra term T k (u-1) is >= 0).
from mpmath import iv
from collections import deque
iv.prec=80
m=iv.mpf('0.0858')
hi=float((iv.pi/4).b)
for kk in ('0.4142','0.5858'):
    k=iv.mpf(kk)
    def Q2(t):
        s=iv.sin(t); c=iv.cos(t); T=iv.tan(t)
        return (iv.mpf('0.5')-2*m-k*s)*T-k*(1-c)*(c*c-s)/(s*c)+T*k*(s+c-1)
    q=deque([(0.001,hi)]); n=0; bad=0
    while q:
        a,b=q.popleft(); n+=1
        if Q2(iv.mpf([a,b])).a>0: continue
        if b-a<1e-9: bad+=1; print("cannot certify",a,b); continue
        mid=(a+b)/2; q.append((a,mid)); q.append((mid,b))
    c=iv.cos(iv.mpf('0.001'))
    print("k",kk,"boxes",n,"failures",bad,"small-t bound",(iv.mpf('0.5')-2*m-k*iv.mpf('0.001'))-k/((1+c)*c))
