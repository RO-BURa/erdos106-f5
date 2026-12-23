# Prepared by AI Assistant.
# Smallest side m >= m* = 3/2 - sqrt2 (open range): hill-climb the total over layouts of five squares with
# NO triple schedulable on the x- or y-axis and every side >= m*. Random grown starts. Self-contained.
# Usage: python3 nt_bigm.py SEED SECONDS      (numerical evidence only, not part of the proof)
import sys,time,itertools,numpy as np
MS=1.5-2**.5
def poly(a,b,d,th):
    # square with bounding-box corner (a, b), side d, angle th in [0, pi/2)
    c,s=np.cos(th),np.sin(th)
    return np.array([(a+d*s,b),(a+d*s+d*c,b+d*s),(a+d*c,b+d*s+d*c),(a,b+d*c)])
def sep(A,B):
    for P in (A,B):
        for i in range(4):
            e=P[(i+1)%4]-P[i]; n=np.array([-e[1],e[0]]); pa=A@n; pb=B@n
            if pa.max()<=pb.min()+1e-12 or pb.max()<=pa.min()+1e-12: return True
    return False
def valid(q,others):
    V=poly(*q)
    if V.min()<-1e-12 or V.max()>1+1e-12: return False
    return all(sep(V,poly(*o)) for o in others)
def grow(rng,k=5,tmax=0.3):
    lay=[]
    for _ in range(2000):
        if len(lay)==k: break
        th=float(rng.choice([1,-1])*rng.uniform(0,tmax))%(np.pi/2)
        q=(rng.uniform(0,1),rng.uniform(0,1),0.01,th)
        if not valid(q,lay): continue
        for it in range(3):
            lo,hi=q[2],1.5
            for _ in range(30):
                mid=(lo+hi)/2
                if valid((q[0],q[1],mid,q[3]),lay): lo=mid
                else: hi=mid
            q=(q[0],q[1],lo,q[3])
            for _ in range(20):
                dq=(q[0]+rng.normal(0,0.02),q[1]+rng.normal(0,0.02),q[2],q[3])
                if valid(dq,lay): q=dq
        lay.append(q)
    return lay if len(lay)==k else None
def sched(items):
    # items (lo, hi, need): can disjoint sub-intervals of the given lengths be placed inside the windows?
    for order in itertools.permutations(items):
        cur=0.0; ok=True
        for lo,hi,need in order:
            st=max(cur,lo)
            if st+need>hi+1e-12: ok=False; break
            cur=st+need
        if ok: return True
    return False
def no_triple(lay):
    V=[poly(*q) for q in lay]
    P={ax:[(V[k][:,ax].min(),V[k][:,ax].max(),lay[k][2]) for k in range(5)] for ax in (0,1)}
    for tr in itertools.combinations(range(5),3):
        for ax in (0,1):
            if sched([P[ax][k] for k in tr]): return False
    return True
if __name__=='__main__':
    rng=np.random.default_rng(int(sys.argv[1])); budget=float(sys.argv[2])
    t0=time.time(); best=0; nst=0; bestlay=None
    while time.time()-t0<budget:
        lay=grow(rng,5,tmax=float(rng.choice([0.05,0.3,0.8])))
        if lay is None or min(q[2] for q in lay)<MS or not no_triple(lay): continue
        nst+=1; tot=sum(q[2] for q in lay)
        for it in range(1500):
            k=rng.integers(5); q=list(lay[k]); mv=rng.integers(4)
            if mv==0: q[0]+=rng.normal(0,0.02); q[1]+=rng.normal(0,0.02)
            elif mv==1: q[3]=(q[3]+rng.normal(0,0.05))%(np.pi/2)
            elif mv==2: q[2]*=1+rng.normal(0,0.03)
            else: q[2]*=1.01
            q=tuple(q)
            if q[2]<MS or not valid(q,lay[:k]+lay[k+1:]): continue
            new=lay[:k]+[q]+lay[k+1:]; nt=sum(x[2] for x in new)
            if nt>=tot-2e-3 and no_triple(new): lay,tot=new,nt
        if tot>best: best,bestlay=tot,lay
    print('starts',nst,'best total with no schedulable triple and all sides >= m*:',best)
    print('layout (x, y, side, angle):',bestlay)
