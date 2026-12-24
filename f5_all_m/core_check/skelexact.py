# N29 with exact arithmetic. Squares A,P,Q,R,S ; x: A->P->R, A->Q->S ; y: P->Q, R->S. Cells in x=tan(t_P/2), y=tan(t_Q/2), rational.
# HiGHS (floats) proposes multipliers and the branching; every closed leaf is checked with Python fractions.
import sys,itertools,time,math,numpy as np
from fractions import Fraction as F
from scipy.optimize import linprog
SQ='apqrs';MID='pq';OUT='ars';DEN=10**6
V=list(SQ)+['pc','ps','qc','qs','Wa','Wr','Ws']+[z+k for k in SQ for z in 'XY'];ix={v:i for i,v in enumerate(V)};NV=len(V)
UP2=F(1414214,DEN);assert UP2*UP2>2
fl=lambda x:F(math.floor(x*DEN),DEN);ce=lambda x:F(math.ceil(x*DEN),DEN)
UB=[F(1)]*9+[UP2]*3+[F(1)]*10
TG=[F(1),F(6,5),F(1414,1000)]
def W(k,f=1):return {k+'c':f,k+'s':f} if k in MID else {'W'+k:f}
def L(*t):
    o={}
    for d,f in t:
        for k,v in d.items():o[k]=o.get(k,0)+f*v
    return o
def sincos(x0,x1):  # outward rounded bounds: c in [c1,c0], s in [s0,s1]
    c=lambda x:(1-x*x)/(1+x*x);s=lambda x:2*x/(1+x*x);return fl(c(x1)),min(F(1),ce(c(x0))),fl(s(x0)),min(F(1),ce(s(x1)))
class Cell:
    def __init__(s,sel,box):
        s.sel=sel;s.box=box;s.t={'p':sincos(*box[0]),'q':sincos(*box[1])};s.rows=[];s.build();s.ops=None
    def add(s,k,*t):s.rows.append((L(*t),F(k)))
    def build(s):
        add=s.add
        for k in SQ:
            for z in 'XY':add(1,({z+k:1},1),(W(k),1))
        for k in OUT:add(0,({k:1,'W'+k:-1},1));add(0,({'W'+k:1,k:-UP2},1))
        for m,(x0,x1) in zip(MID,s.box):
            cl,ch,sl,sh=s.t[m];C=lambda x:((1-x*x)/(1+x*x),2*x/(1+x*x));P0,P1=C(x0),C(x1);n=(cl+ch,sl+sh)
            k=fl(min(n[0]*P0[0]+n[1]*P0[1],n[0]*P1[0]+n[1]*P1[1]));add(0,({m:k,m+'c':-n[0],m+'s':-n[1]},1))
            for a,b in(P0,P1):add(0,({m+'c':fl(a),m+'s':fl(b),m:-1},1))
            add(0,({m+'c':1,m:-ch},1));add(0,({m+'s':1,m:-sh},1));add(0,({m:cl,m+'c':-1},1));add(0,({m:sl,m+'s':-1},1))
        for i,j in itertools.combinations(SQ,2):
            for u in s.tg(i):
                for v in s.tg(j):add(1,({i:1/u,j:1/v},1),(W(i),(1-1/u**2)/2),(W(j),(1-1/v**2)/2))
        for T in itertools.combinations(SQ,3):add(-1,({k:-1 for k in T},1))
        for a,b,z in(('a','p','X'),('p','r','X'),('a','q','X'),('q','s','X'),('p','q','Y'),('r','s','Y')):add(0,({z+a:1,a:1,b:1,z+b:-1},1),(W(b),-1))
        for (m,k,left),up in zip((('p','a',1),('q','a',1),('p','r',0),('q','s',0)),s.sel):s.nb(m,k,left,up)
    def tg(s,k):             # tangent points for u; for the middle squares the values of u at the ends and the middle of the cell
        if k not in MID:return TG
        x0,x1=s.box[MID.index(k)];return sorted({max(F(1),fl((1-x*x+2*x)/(1+x*x))) for x in(x0,(x0+x1)/2,x1)})
    def nb(s,m,k,left,up):   # k is a path neighbour of the middle square m
        add=s.add;cl,ch,sl,sh=s.t[m];T,K=fl(sl/ch),fl(cl/sh) if sh else F(0);T=max(T,F(0));f3=F(3003,10000);h=m+('c' if left else 's')
        if left:add(0,({k:-1,'X'+k:-1,'X'+m:1},1));ov=L(({k:1,'X'+m:-1},1));c0=0
        else:add(0,({k:-1,'X'+m:-1,'X'+k:1},1),(W(m),-1),(W(k),1));ov=L(({k:1,'X'+m:1},1),(W(m),1));c0=1
        ov2=ov;r=(T if left else K) if up else (K if left else T)
        if up:
            add(0,({'Y'+m:1,h:1,'Y'+k:-1,k:1},1),(W(k),-1));add(1+c0*r,({k:1,'Y'+m:1,h:1},1),(ov,r));add(0,({'Y'+m:1,h:1,'Y'+k:-1,k:-f3},1))
        else:
            add(0,({'Y'+k:1,k:1,'Y'+m:-1,h:-1},1));add(c0*r,({k:1,'Y'+m:-1,h:-1},1),(ov,r));add(0,({'Y'+k:1,'Y'+m:-1,h:-1,k:-f3},1),(W(k),1))
    # separation: all placements of a disjoint pair i,j are covered by the options
    def center(s,k,z,f):return L(({z+k:1},f),(W(k),f/2))
    def seprow(s,i,j,n,ci,cj): # ci*i+cj*j <= n.(centre_j-centre_i), n=(nx interval, ny interval)
        d={}
        for z,(lo,hi) in zip('XY',n):d=L((d,1),(s.center(i,z,F(1)),lo),(s.center(j,z,F(1)),-hi))
        return (L((d,1),({i:ci},1),({j:cj},1)),F(0))
    def rot(s,m,k):          # k-th edge normal of the middle square m as intervals
        cl,ch,sl,sh=s.t[m];return [((cl,ch),(sl,sh)),((-sh,-sl),(cl,ch)),((-ch,-cl),(-sh,-sl)),((sl,sh),(-ch,-cl))][k]
    def options(s,i,j):
        O=[]
        for w in(0,1):
            m,o=(j,i) if w else (i,j)
            if m in MID:
                for k in range(4):
                    n=s.rot(m,k);h=F(1,2)*hlow(n,s.rot(o,0)) if o in MID else F(1,2);O.append([s.seprow(m,o,n,F(1,2),h)])
            if o in OUT:      # edge of the outer square o, normal from m to o in a sector
                for a in range(NS):
                    n0,n1=DIR[a],DIR[(a+1)%NS];hm=F(1,2)*(hlow(((min(n0[0],n1[0]),max(n0[0],n1[0])),(min(n0[1],n1[1]),max(n0[1],n1[1]))),s.rot(m,0)) if m in MID else 1)
                    for n in(n0,n1):O.append([s.seprow(m,o,((n[0],n[0]),(n[1],n[1])),hm*COSH,F(1,2)*COSH),({o:HS[a][0],'W'+o:-1},F(0)),({'W'+o:1,o:-HS[a][1]},F(0))])
        return O
def imul(a,b):p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return min(p),max(p)
def iabs(a):return a if a[0]>=0 else ((-a[1],-a[0]) if a[1]<=0 else (F(0),max(-a[0],a[1])))
def hlow(n,e):  # lower bound of |cos|+|sin| of the angle between n and e (>=1 always)
    a,b=imul(n[0],e[0]),imul(n[1],e[1]);c,d=imul(n[0],e[1]),imul(n[1],e[0]);co=iabs((a[0]+b[0],a[1]+b[1]));si=iabs((c[0]-d[1],c[1]-d[0]));return max(F(1),fl(co[0]+si[0]))
# 24 rational directions, symmetric under quarter turns and reflections; HS bounds |cos|+|sin| in each sector
qr=[(F(1),F(0))]+[((1-x*x)/(1+x*x),2*x/(1+x*x)) for x in(F(13165,100000),F(26795,100000))]
q3=(F(21,29),F(20,29));qq=qr+[(F(119,169),F(120,169))]+[(b,a) for a,b in reversed(qr[1:])]
DIR=[]
for k in range(4):
    for a,b in qq:DIR.append([(a,b),(-b,a),(-a,-b),(b,-a)][k])
NS=len(DIR);HS=[];mn=F(1)
for a in range(NS):
    n0,n1=DIR[a],DIR[(a+1)%NS];c=n0[0]*n1[0]+n0[1]*n1[1];mn=min(mn,c);h=sorted(abs(n[0])+abs(n[1]) for n in(n0,n1));diag=min(n0[0]**2,n1[0]**2)<=F(1,2)<=max(n0[0]**2,n1[0]**2);HS.append((fl(h[0]),UP2 if diag else ce(h[1])))
COSH=F(math.floor(math.sqrt(float((1+mn)/2))*DEN)-1,DEN);assert COSH**2<=(1+mn)/2      # cos(half a sector)
def dense(R):
    M=np.zeros((len(R),NV+1));b=np.empty(len(R));M[:,-1]=-1
    for i,(d,k) in enumerate(R):
        b[i]=k
        for v,f in d.items():M[i,ix[v]]=f
    return M,b
OBJ=np.zeros(NV+1);OBJ[:5]=-1;OBJ[-1]=60
stat=dict(lp=0,leaf=0,worst=F(0))
def lp(M,b):
    stat['lp']+=1;r=linprog(OBJ,A_ub=M,b_ub=b,bounds=(0,None),method='highs')
    if r.status!=0:return 99.,None,None
    return -r.fun,r.x,-r.ineqlin.marginals
def exact(R,y):
    col=[F(0)]*NV;tot=F(0)
    for i in np.nonzero(y>1e-9)[0]:
        a=F(int(round(y[i]*10**8)),10**8);d,k=R[i];tot+=a*k
        for v,f in d.items():col[ix[v]]+=a*f
    return tot+sum(max(F(0),(1 if i<5 else 0)-col[i])*UB[i] for i in range(NV))
def close(cell,cap):
    """True if every placement in the cell has total<2, proved by exact leaves"""
    M0,b0=dense(cell.rows);cnt=[0];good=2-1e-5
    def rec(R,M,b,left):
        cnt[0]+=1
        if cnt[0]>cap:return False
        v,x,y=lp(M,b)
        if v<good:
            e=exact(R,y);assert e<2,(float(e),v);stat['leaf']+=1;stat['worst']=max(stat['worst'],e);return True
        if x is None or max(b1[1]-b1[0] for b1 in cell.box)>F(1,8):return False
        if cell.ops is None:cell.ops={pr:[(o,)+dense(o) for o in cell.options(*pr)] for pr in itertools.combinations(SQ,2)}
        best=(1e-6,None)
        for pr in left:
            q=[max(Mo[:,:-1]@x[:-1]-bo) for _,Mo,bo in cell.ops[pr]];m=min(q)
            if m>best[0]:best=(m,pr,q)
        if best[1] is None:return False
        pr,q=best[1],best[2]
        for k in np.argsort(q):
            o,Mo,bo=cell.ops[pr][k]
            if not rec(R+o,np.vstack([M,Mo]),np.r_[b,bo],[z for z in left if z!=pr]):return False
        return True
    return rec(cell.rows,M0,b0,list(itertools.combinations(SQ,2)))
TH=F(1,82)          # 2 atan(1/82) < pi/128
assert 2*math.atan(1/82)<math.pi/128-1e-5
EDG=[F(0),TH,F(1,4),F(1,2),F(3,4),(1-TH)/(1+TH),F(1)]
def solve(sel,cap=700,depth=14,tl=1e9):
    # corner of N27: P near 0 if R above else near 90 degrees ; Q near 0 if S above else near 90
    zp,zq=(0 if sel[2] else 5),(0 if sel[3] else 5);st=[((EDG[i],EDG[i+1]),(EDG[j],EDG[j+1]),0) for i in range(6) for j in range(6) if not(i==zp and j==zq)];n=0;op=[];t0=time.time()
    while st:
        bp,bq,d=st.pop()
        if close(Cell(sel,(bp,bq)),cap):n+=1;continue
        if d>=depth or time.time()-t0>tl:op.append((tuple(map(float,bp)),tuple(map(float,bq))));continue
        if bp[1]-bp[0]>=bq[1]-bq[0]:m=(bp[0]+bp[1])/2;st+=[((bp[0],m),bq,d+1),((m,bp[1]),bq,d+1)]
        else:m=(bq[0]+bq[1])/2;st+=[(bp,(bq[0],m),d+1),(bp,(m,bq[1]),d+1)]
    return n,op,dict(stat),time.time()-t0
def job(k):
    stat.update(lp=0,leaf=0,worst=F(0));sel=tuple(k>>i&1 for i in range(4));n,op,s,t=solve(sel)
    f=lambda z:'above' if z else 'below'
    return n,len(op),s['leaf'],f'A {f(sel[0])} P, A {f(sel[1])} Q, R {f(sel[2])} P, S {f(sel[3])} Q | cells {n} open {len(op)} exact leaves {s["leaf"]} largest bound {float(s["worst"]):.6f} seconds {t:.0f}'
if __name__=='__main__':
    import concurrent.futures as cf
    tot=[0,0,0]
    with cf.ProcessPoolExecutor() as ex:
        for r in ex.map(job,[3,1,7,4,12,13,0,15,5,2,6,8,9,10,11,14]):
            print(r[3],flush=True)
            for i in range(3):tot[i]+=r[i]
    print('cells',tot[0],'open',tot[1],'exact leaves',tot[2],'| all closed:',tot[1]==0)
