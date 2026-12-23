# Prepared by AI Assistant.
# §6 top vertex of a type '+' square (and the case sigma_l < 0 of §9.6): for m <= MT and every t in [0, pi/4],
#   k(u - 1)/T > m*sqrt(2)   (C cannot face the vertex)   or   k(1/c - 1) >= m   ((I) closes the layout),
# with k = 1/2 - m, the worst case (both left sides increase with k). Interval check on 20,000 pieces of t.
from mpmath import iv
import sys
iv.prec=80; MT=sys.argv[1]; m=iv.mpf(MT); k=iv.mpf(1)/2-m; N=20000; bad=0
for i in range(N):
    t=iv.mpf([max(0,iv.pi.a*i/(4*N)-1e-20), iv.pi.b*(i+1)/(4*N)+1e-20])
    s,c=iv.sin(t),iv.cos(t)
    if t.a<=0: w_ok=True     # at t -> 0, (u-1)/T -> 1 and k > m*sqrt2
    else: w_ok=(k*(s+c-1)*c/s).a>(m*iv.sqrt(2)).b
    if not (w_ok or (k*(1/c-1)).a>=m.b): bad+=1; print('fails near t =',float(t.a))
print('m <=',MT,'pieces',N,'bad',bad,'ALL OK' if bad==0 else 'FAIL')
