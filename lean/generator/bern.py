# writes F5/Poly.lean: polynomial inequalities on intervals/boxes, proved by nonnegative Bernstein coefficients after subdivision
from fractions import Fraction as Fr
from math import comb
import sympy as sp
x,v,m=sp.symbols('x v m');R=sp.Rational
def q(f):
    f=sp.Rational(f);return f"({f.p}/{f.q})" if f.q!=1 else f"({f.p})"
def lean(e):return str(sp.expand(e)).replace('**','^')
out=[]
def bern1(p,a,b):
    P=sp.Poly(p,x);d=P.degree();t=sp.symbols('t');Q=sp.Poly(sp.expand(p.subs(x,a+(b-a)*t)),t);c=[Q.coeff_monomial(t**i) for i in range(d+1)]
    return d,[sum(R(comb(j,i),comb(d,i))*c[i] for i in range(j+1)) for j in range(d+1)]
def lemma1(name,p,a,b,doc):
    a,b=R(a),R(b);segs=[];st=[(a,b)]
    while st:
        lo,hi=st.pop();d,B=bern1(p,lo,hi)
        if all(z>=0 for z in B):segs.append((lo,hi,d,B));continue
        assert hi-lo>R(1,2000),(name,float(lo),float(hi),[float(z) for z in B]);mid=(lo+hi)/2;st+=[(mid,hi),(lo,mid)]
    segs.sort();s=f"/-- {doc} -/\ntheorem {name} (x : ℝ) (h0 : {q(a)} ≤ x) (h1 : x ≤ {q(b)}) : 0 ≤ {lean(p)} := by\n"
    def seg(lo,hi,d,B,ind,H0,H1):
        w=hi-lo;terms=' + '.join(f"{q(B[j]*comb(d,j)/w**d)} * ((x - {q(lo)})^{j} * ({q(hi)} - x)^{d-j})" for j in range(d+1) if B[j]!=0)
        return f"{ind}have a1 := sub_nonneg.2 {H0}\n{ind}have a2 := sub_nonneg.2 {H1}\n{ind}have e : {lean(p)} = {terms} := by ring\n{ind}rw [e]; positivity\n"
    ind='  ';H0='h0'
    for i,(lo,hi,d,B) in enumerate(segs):
        if i<len(segs)-1:
            s+=f"{ind}rcases le_total x {q(hi)} with g{i} | g{i}\n{ind}· "+seg(lo,hi,d,B,ind+'  ',H0,f"g{i}").lstrip();H0=f"g{i}"
        else:s+=seg(lo,hi,d,B,ind,H0,'h1')
    out.append(s);print(name,len(segs))
F=R(3003,10000);C,S,d=1-x**2,2*x,1+x**2;hh=2*x*(1-x)      # c=C/d, n=S/d, h=hh/d
cu=lambda e:sp.factor(sp.expand(e))
def div2x(e):return sp.expand(sp.cancel(sp.expand(e)/(2*x)))
lemma1('p_La',div2x(hh*C+S*(S-F*d)-S*(R(693,1000)*d+R(11,100)*hh)),0,1,'h c + n (n - F) ≥ n (0.693 + 0.11 h), divided by 2x')
H0=R(41422,100000)
lemma1('p_cubic',sp.expand(S**3+(R(693,1000)+R(11,100)*H0)*C**3-H0*(S+C)*d**2),0,1,'n³ + (0.693 + 0.11 h₀) c³ ≥ h₀ (n + c)')
lemma1('p_psi',div2x(R(58,100)*(hh*C+S*(S-F*d))-hh*S),R(15,100),1,'h n ≤ 0.58 (h c + n (n - F)) for n ≥ F')
lemma1('p_small',div2x(R(2,5)*hh*C-S*hh-S*(F*d-S)),0,R(16,100),'n h + n (F - n) ≤ 0.4 h c for n ≤ F')
lemma1('p_Lb',div2x(hh*C+S*(S-F*d)-S*(R(6965,10000)*d+R(35,100)*S)),0,R(16,100),'h c + n (n - F) ≥ n (0.6965 + 0.35 n) for n ≤ F')
lemma1('p_err',sp.expand(F**2*(1+x)-x**2+x**3),0,1,'c² (1 - c) ≤ F² (1 + c)')
# two variables: v in [0,0.67], m in [0,F], region v^3<=F-m handled by adding a nonnegative multiple of (v^3+m-F)... boxes entirely outside are skipped by contradiction
p2=sp.expand((R(6965,10000)+R(35,100)*m)*m-((1+v)*(1+v**2)*(m-m**2/2)-v**3)*(v+m))
def bern2(p,a,b,c,e):
    s,t=sp.symbols('s t');Q=sp.Poly(sp.expand(p.subs({v:a+(b-a)*s,m:c+(e-c)*t},simultaneous=True)),s,t);d1,d2=Q.degree(s),Q.degree(t);co=[[Q.coeff_monomial(s**i*t**j) for j in range(d2+1)] for i in range(d1+1)]
    return d1,d2,[[sum(R(comb(I,i),comb(d1,i))*R(comb(J,j),comb(d2,j))*co[i][j] for i in range(I+1) for j in range(J+1)) for J in range(d2+1)] for I in range(d1+1)]
cnt=[0,0]
def rec(a,b,c,e,ind,ha,hb,hc,he,dep):
    if a**3+c>F:      # outside the region
        cnt[1]+=1;return f"{ind}exfalso; have := pow_le_pow_left₀ (by norm_num) {ha} 3; norm_num at this; linarith\n" if a>0 else f"{ind}exfalso; linarith\n"
    d1,d2,B=bern2(p2,a,b,c,e)
    if all(z>=0 for r in B for z in r):
        cnt[0]+=1;w=(b-a)**d1*(e-c)**d2;T=' + '.join(f"{q(B[i][j]*comb(d1,i)*comb(d2,j)/w)} * ((v - {q(a)})^{i} * ({q(b)} - v)^{d1-i} * ((m - {q(c)})^{j} * ({q(e)} - m)^{d2-j}))" for i in range(d1+1) for j in range(d2+1) if B[i][j]!=0)
        return f"{ind}have a1 := sub_nonneg.2 {ha}\n{ind}have a2 := sub_nonneg.2 {hb}\n{ind}have a3 := sub_nonneg.2 {hc}\n{ind}have a4 := sub_nonneg.2 {he}\n{ind}have e : {lean(p2)} = {T} := by ring\n{ind}rw [e]; positivity\n"
    assert dep<14,(float(a),float(b),float(c),float(e));n=f"g{dep}"
    if (b-a)>=(e-c):
        z=(a+b)/2;return f"{ind}rcases le_total v {q(z)} with {n} | {n}\n{ind}· "+rec(a,z,c,e,ind+'  ',ha,n,hc,he,dep+1).lstrip()+f"{ind}· "+rec(z,b,c,e,ind+'  ',n,hb,hc,he,dep+1).lstrip()
    z=(c+e)/2;return f"{ind}rcases le_total m {q(z)} with {n} | {n}\n{ind}· "+rec(a,b,c,z,ind+'  ',ha,hb,hc,n,dep+1).lstrip()+f"{ind}· "+rec(a,b,z,e,ind+'  ',ha,hb,n,he,dep+1).lstrip()
body=rec(R(0),R(7,10),R(0),F,'  ','h0','h1','k0','k1',0)
out.append(f"/-- the two-variable inequality of case 3 -/\ntheorem p_two (v m : ℝ) (h0 : (0) ≤ v) (h1 : v ≤ (7/10)) (k0 : (0) ≤ m) (k1 : m ≤ {q(F)}) (hr : v ^ 3 + m ≤ {q(F)}) :\n    0 ≤ {lean(p2)} := by\n"+body);print('p_two boxes',cnt)
open('../F5/Poly.lean','w').write("/- Polynomial inequalities for N29. Written by a program: on each piece the polynomial is a combination of\nproducts of nonnegative factors with nonnegative coefficients, which `ring` and `positivity` check. -/\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.Positivity\nimport Mathlib.Tactic.NormNum\nimport Mathlib.Analysis.Real.Sqrt\nnamespace F5\nset_option maxHeartbeats 2000000\n"+'\n'.join(out)+"\nend F5\n")
