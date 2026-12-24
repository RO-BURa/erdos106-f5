# Prepared by AI Assistant.
# Section 9.6, case (b) with sigma = tan(phi) < cot t, for m <= MT (argument), without the claim X >= G.
# Variables: k in [1/2 - m, (1 + m)/2], t in [0, pi/4], phi in [0, pi/2 - t] with sin(phi) > X/a (a = m).
# Notation as in F5_PROOF.md 9.6: X = k(u-1), K = k[(u-1) - tau(1-c_t)], beta = max(0, k - 1/2 + 2m),
# e_max = ((1+m)/2)(1 - 1/sqrt2), G = (beta + e_max) T, Z = X - G, U = c + s (of phi), tau = tan(phi).
# Claims on every point of the domain:
#   (F) aU/(1+s) + tau K - G > 0 and aU - G > 0         (sigma' in [0, tau])
#   (S) if Z < 0: a(U - 1) + Z > 0 and Z c^2 + K s c + s^2 (a - X) - a(1-c)(1-s) > 0   (sigma' >= tau)
#   (if Z >= 0 the hand argument of 9.6 applies).
# m is a fourth box variable in [MLO, MT] (arguments; default MLO = 1/9). For m <= 1/9 the hand argument of 9.6
# (with G <= 0.9197X) applies. Every expression is evaluated in iv arithmetic.
from mpmath import iv
from collections import deque
import sys, math
iv.prec=80; MT=sys.argv[1]; MLO=sys.argv[2] if len(sys.argv)>2 else '1/9'; NMAX=6_000_000
PI2=float((iv.pi/2).b)
def status(b):
    k=iv.mpf(list(b[0])); t=iv.mpf(list(b[1])); ph=iv.mpf(list(b[2])); m=iv.mpf(list(b[3])); a=m
    if k.b<(iv.mpf(1)/2-m).a or k.a>((1+m)/2).b: return 'out'
    EM=((1+m)/2)*(1-1/iv.sqrt(2))
    ct,st=iv.cos(t),iv.sin(t); T=iv.tan(t); X=k*(ct+st-1)
    if ph.a>=(iv.pi/2-t).b: return 'out'
    c,s=iv.cos(ph),iv.sin(ph)
    if s.b<=(X/a).a: return 'out'
    beta=k-iv.mpf(1)/2+2*m
    beta=iv.mpf([max(0,beta.a),max(0,beta.b)])
    G=(beta+EM)*T; Z=X-G; U=c+s
    # K >= 0 on the domain (sigma(1 - c_t) <= u - 1 for sigma <= cot t), so only a lower bound KL >= 0 is used;
    # tau*K >= tau.a*KL and K s c >= KL*(s c).a.
    if c.a>0:
        tau=s/c; K=k*((ct+st-1)-tau*(1-ct)); KL=max(0,K.a); taua=max(0,tau.a)
    else:
        KL=0; taua=0
    KL=iv.mpf(KL)
    if (a*U/(1+s)-G).a+taua*KL.a<=0 or (a*U-G).a<=0: return 'split'
    # Z >= 0 also follows from (u - 1)/T = c_t(1 - tan(t/2)) >= (beta + e_max)/k (better enclosure near t = 0)
    if Z.a>=0 or (ct*(1-iv.tan(t/2))-(beta+EM)/k).a>=0: return 'ok'
    if (a*(U-1)+Z).a<=0: return 'split'
    if (Z*c*c+s*s*(a-X)-a*(1-c)*(1-s)).a+KL.a*max(0,(s*c).a)<=0: return 'split'
    return 'ok'
mt=iv.mpf(MT); ml=iv.mpf(eval(MLO)) if '/' in MLO else iv.mpf(MLO)
lo=float((iv.mpf(1)/2-mt).a); hi=float(((1+mt)/2).b)
q=deque([((lo,hi),(0.0,math.nextafter(float((iv.pi/4).b),1.0)),(0.0,PI2),(float(ml.a),float(mt.b)))]); n=ok=out=stuck=0
while q:
    b=q.pop(); n+=1; st=status(b)
    if st=='ok': ok+=1; continue
    if st=='out': out+=1; continue
    w=[(b[0][1]-b[0][0])*4,b[1][1]-b[1][0],b[2][1]-b[2][0],(b[3][1]-b[3][0])*8]
    if max(w)<1e-7: stuck+=1; print('stuck',b); continue
    i=w.index(max(w)); mid=(b[i][0]+b[i][1])/2
    for h in ((b[i][0],mid),(mid,b[i][1])):
        nb=list(b); nb[i]=h; q.append(tuple(nb))
    if n>NMAX: print('too many'); break
print('m in [',MLO,',',MT,']','boxes',n,'ok',ok,'outside',out,'stuck',stuck,'unprocessed',len(q),'ALL OK' if stuck==0 and not q else 'FAIL')
