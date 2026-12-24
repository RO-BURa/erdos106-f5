# writes F5/Poly30.lean: two-variable polynomial inequalities for N30 (Bernstein coefficients after subdivision)
from fractions import Fraction as Fr
from math import comb
import sympy as sp
v,w=sp.symbols('v w');R=sp.Rational
def q(f):
    f=sp.Rational(f);return f"({f.p}/{f.q})" if f.q!=1 else f"({f.p})"
def lean(e):return str(sp.expand(e)).replace('**','^')
out=[]
def coeffs(p):
    P=sp.Poly(sp.expand(p),v,w);d1,d2=P.degree(v),P.degree(w);A=[[Fr(0)]*(d2+1) for _ in range(d1+1)]
    for (i,j),c in P.terms():A[i][j]=Fr(int(c.p),int(c.q))
    return d1,d2,A
def bern(d1,d2,A,a,b,c,e):
    # substitute v=a+(b-a)s, w=c+(e-c)t
    def sh(col,lo,wd):
        n=len(col);r=[Fr(0)]*n
        for i,x in enumerate(col):
            if x:
                for k in range(i+1):r[k]+=x*comb(i,k)*lo**(i-k)*wd**k
        return r
    B=[sh(row,c,e-c) for row in A];B=[list(z) for z in zip(*[sh(list(col),a,b-a) for col in zip(*B)])]
    def tb(col):
        n=len(col)-1;return [sum(Fr(comb(J,j),comb(n,j))*col[j] for j in range(J+1)) for J in range(n+1)]
    B=[tb(r) for r in B];return [list(z) for z in zip(*[tb(list(col)) for col in zip(*B)])]
def lemma2(name,p,box,doc,maxd=16):
    """0<=p on box=(a,b,c,e)"""
    d1,d2,A=coeffs(p);cnt=[0]
    P=lean(p)
    def rec(a,b,c,e,ind,ha,hb,hc,he,dep):
        B=bern(d1,d2,A,a,b,c,e)
        if all(z>=0 for r in B for z in r):
            cnt[0]+=1;W=(b-a)**d1*(e-c)**d2
            T=' + '.join(f"{q(R(z.numerator,z.denominator))} * ((v - {q(a)})^{i} * ({q(b)} - v)^{d1-i} * ((w - {q(c)})^{j} * ({q(e)} - w)^{d2-j}))" for i in range(d1+1) for j in range(d2+1) if B[i][j]!=0 for z in [B[i][j]*comb(d1,i)*comb(d2,j)/W])
            return f"{ind}have a1 := sub_nonneg.2 {ha}\n{ind}have a2 := sub_nonneg.2 {hb}\n{ind}have a3 := sub_nonneg.2 {hc}\n{ind}have a4 := sub_nonneg.2 {he}\n{ind}have e : {P} = {T} := by ring\n{ind}rw [e]; positivity\n"
        if dep>=maxd:raise Exception((name,float(a),float(b),float(c),float(e),float(min(z for r in B for z in r))))
        n=f"g{dep}"
        if (b-a)>=(e-c):
            z=(a+b)/2;return f"{ind}rcases le_total v {q(z)} with {n} | {n}\n{ind}· "+rec(a,z,c,e,ind+'  ',ha,n,hc,he,dep+1).lstrip()+f"{ind}· "+rec(z,b,c,e,ind+'  ',n,hb,hc,he,dep+1).lstrip()
        z=(c+e)/2;return f"{ind}rcases le_total w {q(z)} with {n} | {n}\n{ind}· "+rec(a,b,c,z,ind+'  ',ha,hb,hc,n,dep+1).lstrip()+f"{ind}· "+rec(a,b,z,e,ind+'  ',ha,hb,n,he,dep+1).lstrip()
    a,b,c,e=map(Fr,box);body=rec(a,b,c,e,'  ','h0','h1','k0','k1',0)
    q0=lambda f:q(R(f.numerator,f.denominator))
    out.append(f"/-- {doc} -/\ntheorem {name} (v w : ℝ) (h0 : {q0(a)} ≤ v) (h1 : v ≤ {q0(b)}) (k0 : {q0(c)} ≤ w) (k1 : w ≤ {q0(e)}) :\n    0 ≤ {P} := by\n"+body);print(name,'degrees',d1,d2,'boxes',cnt[0],flush=True)
_q=q
def q(f):
    return _q(R(f.numerator,f.denominator)) if isinstance(f,Fr) else _q(f)
Dv,Dw=1+v**2,1+w**2
s,c=(1-v**2)/Dv,2*v/Dv;S,C=(1-w**2)/Dw,2*w/Dw
def num(e,i,j,div=1):
    x=sp.cancel(sp.together(e*Dv**i*Dw**j/div));n,d=sp.fraction(x);assert d.is_number,(d);return sp.expand(x)
K=R(3,20);H=C+S-1;k=w*(C+S);g=S*(1-S-K*H)
if __name__=='__main__':
    PI=num((k-g)*v*(C*c+S*s)-g*(k+S-C),1,4,1)
    RR=k*c*S-k*s*H*(1+K)+(s-c)*g
    PE=num((k-g)*v-RR,1,4,1)
    PI=sp.cancel(PI/w);PE=sp.cancel(PE/w);PI=sp.expand(PI);PE=sp.expand(PE)
    PI2=sp.expand(sp.cancel(num(2*C*(k-g)-g*(k+S-C),0,4)/w))
    PH1=num((C+S-S*C)*(S*s*(1+v)/2+C*c*v)-S*C*(w*(C+S)+S-C),1,4)
    PH2=num((C+S-S*C)*(S*s*(1+v)/2+C*c*v+(C-S)*(1-c-s*(1-v)/2))-S*C*w*(C+S),1,4)
    import numpy as np
    for n,p,b in(('PI',PI,(.2,1,0,.28)),('PEa',PE,(0,.2,.1,.28)),('PEb',PE,(0,1,.28,1)),('PI2',PI2+0*v,(0,1,0,.28)),('PH1',PH1,(0,1,0,.4143)),('PH2',PH2,(0,1,.4142,1))):
        f=sp.lambdify((v,w),p,'numpy');a,bb=np.meshgrid(np.linspace(b[0],b[1],300),np.linspace(b[2],b[3],300));z=f(a,bb)*np.ones_like(a);i=np.unravel_index(z.argmin(),z.shape);print(n,z.min(),a[i],bb[i],sp.Poly(p,v,w).degree_list())
    lemma2('p30_I',PI,('1/5',1,0,'7/25'),'case I')
    lemma2('p30_Ea',PE,(0,'1/5','1/10','7/25'),'case E, P nearly upright')
    lemma2('p30_Eb',PE,(0,1,'7/25',1),'case E')
    lemma2('p30_H1',PH1,(0,1,0,'4143/10000'),'half inequality, S ≥ C')
    lemma2('p30_H2',PH2,(0,1,'4142/10000',1),'half inequality, S ≤ C')
    open('../F5/Poly30.lean','w').write("/- Polynomial inequalities for N30. Written by a program: on each box the polynomial is a combination of\nproducts of nonnegative factors with nonnegative coefficients, which `ring` and `positivity` check. -/\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.Positivity\nimport Mathlib.Tactic.NormNum\nimport Mathlib.Analysis.Real.Sqrt\nnamespace F5\nset_option maxHeartbeats 4000000\n"+'\n'.join(out)+"\nend F5\n")
