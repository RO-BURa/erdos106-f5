# Prepared by AI Assistant. Certificates: total <= 2 for scheduling classes, from S1, L3 and S7 only (any tilts of all five squares).
# For a box of values u_m of the middle squares every coefficient is replaced by a rational lower bound (sides >= 0, rows "coeff . s <= 1"), a dual vector is found in
# floating point, rounded to rationals and checked exactly: y >= 0, A^T y >= 1 componentwise, sum(y) <= 2.
import json,itertools,sys
from fractions import Fraction as F
from math import isqrt
import numpy as np
from scipy.optimize import linprog
R=json.load(open('reps.json'));P=list(itertools.combinations(range(5),2));K=10**12
def sq(x,up):                     # rational bound of sqrt(x), x a Fraction >= 0
    if x<=0:return F(0)
    n=isqrt((x.numerator*K*K)//x.denominator);return F(n+1 if up else n,K)
SQ2U=sq(F(2),True)
def phi(u):return (u-1)**2/(2*u)                         # exact, increasing for u >= 1
def sig(u,up):return max(F(0),(u-sq(2-u*u,not up))/2)     # sigma = min(sin,cos) = (u - sqrt(2-u^2))/2, increasing
def rows(E,mid,box,br,pre,suc,paths):
    A=[]
    lo={m:b[0] for m,b in box.items()};hi={m:b[1] for m,b in box.items()}
    for a,p,q in paths:
        r=[F(0)]*5;r[a]=r[q]=F(1);r[p]=2-hi[p];A.append(r)
    ext={}
    for m,k in zip(mid,br):
        wl=sig(lo[m],False)/lo[m];wh=min(F(1,2),sig(min(hi[m],SQ2U),True)/lo[m]) if hi[m]*hi[m]<2 else F(1,2)
        # sigma/u is increasing in u; upper bound: value at hi, bounded by 1/2
        if hi[m]*hi[m]<2:wh=min(F(1,2),sig(hi[m],True)/hi[m])
        L=[]
        if k==2:r=[F(0)]*5;r[m]=wl*sig(lo[m],False);L=[r]
        else:
            z=0 if pre[m,0] and suc[m,0] else 1
            for a in (pre if k==0 else suc)[m,z]:r=[F(0)]*5;r[a]=wl;r[m]=-wh*(hi[m]-1);L.append(r)
        ext[m]=L
    for i,j in P:
        r=[F(0)]*5
        for v in(i,j):r[v]=1+(phi(lo[v]) if v in lo else 0)
        A.append(r)
        for v in(i,j):
            for l in ext.get(v,[]):A.append([x+y for x,y in zip(r,l)])
    return A
def certify(A):
    M=np.array([[float(x) for x in r] for r in A])
    S=linprog(np.ones(len(A)),A_ub=-M.T,b_ub=-np.ones(5),bounds=[(0,None)]*len(A),method='highs')
    if S.status!=0 or S.fun>2-1e-7:return False
    y=[F(max(0.0,v)).limit_denominator(10**9) for v in S.x]
    c=[sum(y[j]*A[j][i] for j in range(len(A)) if y[j]) for i in range(5)];m=min(c)
    return m>0 and sum(y)/m<=2
def run(i,limit=60000):
    E=[tuple(e) for e in R[i]];pre={(p,z):[a for a,b,w in E if b==p and w==z] for p in range(5) for z in(0,1)};suc={(p,z):[b for a,b,w in E if a==p and w==z] for p in range(5) for z in(0,1)}
    mid=[p for p in range(5) if any(pre[p,z] and suc[p,z] for z in(0,1))]
    if any(all(pre[p,z] and suc[p,z] for z in(0,1)) for p in mid):return 'S3',0
    paths=[(a,p,q) for p in mid for z in(0,1) for a in pre[p,z] for q in suc[p,z]]
    st=[{m:(F(1),SQ2U) for m in mid}];n=0
    while st:
        b=st.pop();n+=1
        if n>limit:return 'limit',n
        if all(certify(rows(E,mid,b,br,pre,suc,paths)) for br in itertools.product(range(3),repeat=len(mid))):continue
        m=max(mid,key=lambda m:b[m][1]-b[m][0])
        if b[m][1]-b[m][0]<F(1,4000):return 'stuck '+str({k:(float(v[0]),float(v[1])) for k,v in b.items()}),n
        c=(b[m][0]+b[m][1])/2
        for h in((b[m][0],c),(c,b[m][1])):d=dict(b);d[m]=h;st.append(d)
    return 'OK',n
if __name__=='__main__':
    part=int(sys.argv[1]);open_=[int(q) for q in sys.argv[2].split(',')] if len(sys.argv)>2 else list(range(67))
    for k,i in enumerate(open_):
        if k%2==part:r=run(i,int(sys.argv[3]) if len(sys.argv)>3 else 60000);print(i,r[0],r[1],flush=True)
