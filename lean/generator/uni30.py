# one-variable polynomial inequalities for N30, writes F5/Uni30.lean
import sympy as sp
exec(open('bern.py').read().split("F=R(3003,10000)")[0])
v=x
Dv=1+x**2;s,c=(1-x**2)/Dv,2*x/Dv;F=R(3003,10000);j=(1-x**2)/2
def num(e,i,div=1):
    y=sp.cancel(sp.together(e*Dv**i/div));n,d=sp.fraction(y);assert d.is_number,d;return sp.expand(y)
B=j*(1-c);A=1-x-F*(c+s-s*j)
G=[('u_B1',B-R(37,100),2,1,0,'3/25','B ≥ 0.37'),('u_A1',R(85,100)-A,1,1,0,'3/25','A ≤ 0.85'),
('u_B2',B-R(12,100),2,1,'3/25','2072/5000','B ≥ 0.12'),('u_A2',R(662,1000)-A,1,1,'3/25','2072/5000','A ≤ 0.662'),
('u_T',c+s-s*j-2*(c-c*x)+s*(1-x)*j/x-R(58,100),2,1/x,'2071/5000',1,'the case T ≤ 1'),
('u_far',F*0+(1-F)+2*x*(1+x**2)-2*x/((1-F)*(1+x))-(1-s)-2*x*(1-x)/((1+x)*Dv),1,1/(1+x),0,1,'E pushed across')]
import numpy as np
for n,e,i,dv,a,b,doc in G:
    p=num(e,i,dv);f=sp.lambdify(x,p,'numpy');X=np.linspace(float(R(a)),float(R(b)),2000);print(n,(f(X)*np.ones(2000)).min(),sp.degree(p,x));lemma1(n,p,a,b,doc)
p='../F5/Uni30.lean'
open(p,'w').write("/- One-variable polynomial inequalities for N30. Written by a program, see `Poly`. -/\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.Positivity\nimport Mathlib.Tactic.NormNum\nimport Mathlib.Analysis.Real.Sqrt\nnamespace F5\n"+'\n'.join(out)+"\nend F5\n")
