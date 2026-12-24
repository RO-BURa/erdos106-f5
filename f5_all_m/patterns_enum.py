# Prepared by AI Assistant. Patterns left by S3 (different axes) and S4 of LEMMAS_schedule.md, up to symmetry, and the largest total
# allowed by S1, L3 and S7 (tilts of the middle squares: grid plus random refinement). Floating point search; not a proof.
import itertools,numpy as np
from scipy.optimize import linprog
P=[(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4)]
perms=list(itertools.permutations(range(5)))
def bad(e):  # e: dict (a,b)->z meaning a->b on axis z
    for z in (0,1):
        S={k for k,v in e.items() if v==z}
        inn={b for a,b in S};out={a for a,b in S};mid=inn&out
        if z==0:mx=mid
        else:
            if mx&mid:return True
        for a,b in S:
            for c,d in S:
                if b==c:
                    if a==d or (d,a) in S:return True
                    for f,g in S:
                        if f==d and g!=a:return True
    return False
sol=[{}]
for (i,j) in P:
    new=[]
    for e in sol:
        for a,b in((i,j),(j,i)):
            for z in(0,1):
                f=dict(e);f[a,b]=z
                if not bad(f):new.append(f)
    sol=new
print("patterns",len(sol))
def canon(e):
    best=None
    for p in perms:
        for fx in(0,1):
            for fy in(0,1):
                for sw in(0,1):
                    t=[]
                    for (a,b),z in e.items():
                        r=fx if z==0 else fy
                        x,y=(b,a) if r else (a,b);t.append((p[x],p[y],z^sw))
                    t=tuple(sorted(t))
                    if best is None or t<best:best=t
    return best
seen=set();reps=[]
for e in sol:
    k=frozenset((a,b,z) for (a,b),z in e.items())
    if k in seen:continue
    reps.append(e)
    for p in perms:
        for fx in(0,1):
            for fy in(0,1):
                for sw in(0,1):
                    seen.add(frozenset(((p[b],p[a]) if (fx if z==0 else fy) else (p[a],p[b]))+(z^sw,) for (a,b),z in e.items()))
print("classes",len(reps))
reps=[[(a,b,z) for (a,b),z in e.items()] for e in reps]
phi=lambda u:(u-1)**2/(2*u)
P=list(itertools.combinations(range(5),2))
def info(e):
    M=[];lab=[]
    for v in range(5):
        l=''
        for z,n in((0,'LRM'),(1,'BTM')):
            i=any(b==v and w==z for a,b,w in e);o=any(a==v and w==z for a,b,w in e);l+=n[2] if i and o else n[0] if o else n[1] if i else '-'
        lab.append(l)
        if 'M' in l:M.append(v)
    tr=[(a,p,q) for a,p,z in e for p2,q,w in e if p==p2 and z==w]
    return lab,M,tr
def val(tr,u,full=False):
    A=[];B=[]
    for i,j in P:
        r=np.zeros(5);r[i]=1+phi(u[i]);r[j]=1+phi(u[j]);A.append(r)
    for a,p,q in tr:
        r=np.zeros(5);r[a]=r[q]=1;r[p]=2-u[p];A.append(r)
    R=linprog(-np.ones(5),A_ub=A,b_ub=np.ones(len(A)),bounds=[(0,1)]*5,method='highs');return (-R.fun,R,A) if full else -R.fun
S=2**.5
def solve(M,e,u):
    base=[]
    ph=[phi(x) for x in u]
    pre={(p,z):[a for a,b,w in e if b==p and w==z] for p in M for z in(0,1)}
    suc={(p,z):[b for a,b,w in e if a==p and w==z] for p in M for z in(0,1)}
    for p in M:
        for z in(0,1):
            for a in pre[p,z]:
                for q in suc[p,z]:
                    r=np.zeros(5);r[a]=r[q]=1;r[p]=2-u[p];base.append(r)
    best=0;bx=None
    for br in itertools.product(range(3),repeat=len(M)):
        A=list(base);ext={}
        for p,k in zip(M,br):
            z=0 if pre[p,0] and suc[p,0] else 1
            sg=(u[p]-max(0,2-u[p]**2)**.5)/2; w=sg/u[p]
            L=[]
            if k==2:r=np.zeros(5);r[p]=w*sg;L=[r]
            else:
                for a in (pre if k==0 else suc)[p,z]:
                    r=np.zeros(5);r[a]=w;r[p]-=w*(u[p]-1);L.append(r)
            ext[p]=L
        for i,j in P:
            r=np.zeros(5);r[i]=1+ph[i];r[j]=1+ph[j];A.append(r)
            for m in(i,j):
                if m in ext:
                    for l in ext[m]:A.append(r+l)
        R=linprog(-np.ones(5),A_ub=A,b_ub=np.ones(len(A)),bounds=[(0,1)]*5,method='highs')
        if -R.fun>best:best=-R.fun;bx=R.x
    return best,bx
out=[]
for n,e in enumerate(reps):
    lab,M,tr=info(e);best=(0,)
    N={1:41,2:9,3:4}.get(len(M),3)
    for us in itertools.product(np.linspace(1,S,N),repeat=len(M)):
        u=np.ones(5)
        for m,x in zip(M,us):u[m]=x
        v,x=solve(M,e,u)
        if v>best[0]:best=(v,u.copy(),x)
    st=(S-1)/(N-1)
    r=np.random.default_rng(0)
    for k in range(60 if len(M)<3 else 25):
        u=best[1].copy()
        for m in M:u[m]=np.clip(u[m]+st*r.normal()*.6*.95**k,1,S)
        v,x=solve(M,e,u)
        if v>best[0]:best=(v,u.copy(),x)
    out.append((round(best[0],4),n,len(M),[f"{l}{'' if 'M' not in l else round(x,3)}" for l,x in zip(lab,best[1])],np.round(best[2],3).tolist()))
out.sort(key=lambda t:t[0])
print("closed",sum(o[0]<=2.0001 for o in out),"of",len(out))
for o in out:print(*o)
