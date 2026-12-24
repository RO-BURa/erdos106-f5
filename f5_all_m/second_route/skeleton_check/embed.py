# run inside this folder
from lem2 import *
out=[];stat=Counter()
for i,mid,s,t in alljobs():
    if classify2(t,mid) is not None:continue
    zones=set()
    for S in [set(t)]:
        E={k[1:] for k in S if k[0]=='E'};N={(k[1],k[2],k[3],k[4]):k[5] for k in S if k[0]=='N'}
        for z in(0,1):
            w=1-z
            for d in(1,-1):      # d=+1: A is the predecessor of P,Q on axis z
                e=lambda a,b,ax,dd:((a,b,ax) in E) if dd>0 else ((b,a,ax) in E)
                for A,Pp,Q,Rr,Ss in itertools.permutations(range(5)):
                    if not(e(A,Pp,z,d) and e(Pp,Rr,z,d) and e(A,Q,z,d) and e(Q,Ss,z,d)):continue
                    if not((Pp,Q,w) in E and (Rr,Ss,w) in E):continue
                    a=N[(Pp,Rr,z,d)];b=N[(Q,Ss,z,d)]
                    pass
                    # height (in units of the side) of the vertex on side d: side -1: cos, +1: sin for z=0; exchanged for z=1. above needs height~0
                    def axis(e_): # returns 0 if tilt near 0 , 1 if tilt near 90deg
                        sin=(d==1)==(z==0) # vertex height = sin t ?
                        low=e_>0
                        return (0 if low else 1) if sin else (1 if low else 0)
                    zones.add((Pp,axis(a),Q,axis(b)))
    stat[(len(zones)>0)]+=1
    out.append((i,sum((q=='U')<<k for k,q in enumerate(s)),sorted(zones)))
print(stat, Counter(len(z) for _,_,z in out))
with open('zones.txt','w') as f:
    for i,s,z in out:f.write(f"{i} {s} {len(z)} "+" ".join(f"{a} {b} {c} {d}" for a,b,c,d in z)+"\n")
