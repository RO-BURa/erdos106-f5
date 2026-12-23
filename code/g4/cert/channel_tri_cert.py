# Prepared by AI Assistant.
# Channel lemma (F5_PROOF.md §8 (b)): exclusion of the two "far" separating lines by the largest square in a
# right triangle. Certifies, with outward rounding, for m = 0.1 (covers every m <= 0.1: the left sides increase
# with m and the right sides decrease with m) and all t in [0, pi/4]:
#   (a) (s(1 - s/2) + m c)/u < 1/2 - m                (used when the partner side kL >= 1/2)
#   (b) (c + s - s^2)/2 < c(1 - 2m) - m s              (used when kL <= 1/2)
# Each left side minus right side is evaluated on 20,000 subintervals of t in interval arithmetic.
from mpmath import iv
iv.prec=80
m=iv.mpf('0.1'); N=20000; worst_a=-9; worst_b=-9
for i in range(N):
    t=iv.mpf([max(0,iv.pi.a*i/(4*N)-1e-20), iv.pi.b*(i+1)/(4*N)+1e-20])  # padded cover of [0, pi/4]
    s,c=iv.sin(t),iv.cos(t); u=s+c
    a=(s*(1-s/2)+m*c)/u-(iv.mpf(1)/2-m)
    b=(c+s-s*s)/2-(c*(1-2*m)-m*s)
    worst_a=max(worst_a,float(a.b)); worst_b=max(worst_b,float(b.b))
print('upper bound of (a):',worst_a,' upper bound of (b):',worst_b)
print('ALL OK' if worst_a<0 and worst_b<0 else 'FAIL')
