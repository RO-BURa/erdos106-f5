# No class list. All 4^10 ways to give each pair of five squares an axis and a direction; keep the acyclic ones.
# Claim: each contains S4 (path of four), S3 (P middle of two disjoint pairs), N28, N29 or N30.
import itertools
from collections import Counter
P5=list(itertools.combinations(range(5),2));bit={}
for a in range(5):
    for b in range(5):
        for z in(0,1):
            if a!=b:bit[a,b,z]=1<<len(bit)
def images(E):
    s=set()
    for sw,fx,fy in itertools.product((0,1),repeat=3):
        for p in itertools.permutations(range(5)):
            m=0
            for a,b,z in E:
                a,b=p[a],p[b]
                if (fy if z else fx):a,b=b,a
                m|=bit[a,b,z^sw]
            s.add(m)
    return sorted(s)
S4=images([(0,1,0),(1,2,0),(2,3,0)])
S3=sorted(set(images([(1,0,0),(0,2,0),(3,0,0),(0,4,0)])+images([(1,0,0),(0,2,0),(3,0,1),(0,4,1)])))
N28=images([(0,1,0),(1,2,0),(1,3,0),(2,3,1),(3,4,1)])                 # a P r Q e
N29=images([(0,1,0),(1,3,0),(0,2,0),(2,4,0),(1,2,1),(3,4,1)])         # A P Q R S
N30=images([(0,1,0),(1,2,0),(3,4,0),(0,3,1),(2,4,1),(1,3,1)])         # A P B D E
cyc=sorted(set(images([(0,1,0),(1,2,0),(2,0,0)])))
c=Counter();opt=[[bit[a,b,0],bit[b,a,0],bit[a,b,1],bit[b,a,1]] for a,b in P5]
multi=Counter()
ED=[(bit[a,b,z],a,b,z) for a,b,z in bit]
def acyclic(m):      # no directed cycle of any length on either axis
    for z in(0,1):
        E=[(a,b) for v,a,b,w in ED if w==z and m&v];left=set(range(5))
        while left:
            f={v for v in left if not any(a in left and b==v for a,b in E)}
            if not f:return False
            left-=f
    return True
def rec(k,m):
    if any(m&q==q for q in cyc) :return
    if k==10:
        if not acyclic(m):return
        for n,L in(('S4',S4),('S3',S3)):
            if any(m&q==q for q in L):c[n]+=1;return
        h=[n for n,L in(('N28',N28),('N29',N29),('N30',N30)) if any(m&q==q for q in L)]
        c['/'.join(h) or 'NOTHING']+=1;return
    for o in opt[k]:rec(k+1,m|o)
rec(0,0);print(dict(c),'total',sum(c.values()),'without S3,S4:',sum(v for k,v in c.items() if k not in('S3','S4')))
