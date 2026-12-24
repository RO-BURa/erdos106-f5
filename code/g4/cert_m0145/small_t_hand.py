# Prepared by AI Assistant. (P+) for t < T1 at m = 0.145 by hand: with g = kc/(1+c) - m and b <= min((1+m)/2, k+m),
# g^2/(2b) > k(1-c)/T for k in [1/2-m, (1+m)/2], t in (0, T1]. Interval check on 400 x 400 interval boxes in (k, t), t from 0.
from mpmath import iv
iv.prec=80; m=iv.mpf('0.145'); T1=0.0055; NK=400; NT=400; bad=0
for i in range(NK):
    k=iv.mpf([0.3549+(0.5726-0.3549)*i/NK,0.3549+(0.5726-0.3549)*(i+1)/NK])
    for j in range(NT):
        t=iv.mpf([T1*j/NT,T1*(j+1)/NT]); c=iv.cos(t); s=iv.sin(t)
        g=k*c/(1+c)-m
        b=iv.mpf([min(((1+m)/2).a,(k+m).a),min(((1+m)/2).b,(k+m).b)])
        lhs=g*g/(2*b); rhs=k*c*iv.tan(t/2)   # (1-c)/s = tan(t/2)
        if not (g.a>0 and lhs.a>rhs.b):
            bad+=1
            if bad<4: print(i,j,k,t,g,lhs,rhs)
print('t in (0,',T1,'] bad boxes',bad,'ALL OK' if bad==0 else 'FAIL')
