# decision tree for the covering lemma: ask pairs one by one; a leaf names a shape instance (or a 3-cycle) inside the known edges
import itertools,sys
from functools import lru_cache
P=list(itertools.combinations(range(5),2));bit={}
for a in range(5):
    for b in range(5):
        for z in(0,1):
            if a!=b:bit[z,a,b]=1<<len(bit)
SH=[[(0,0,1),(0,1,2),(0,2,0)],[(0,0,1),(0,1,2),(0,2,3)],[(0,1,0),(0,0,2),(0,3,0),(0,0,4)],[(0,1,0),(0,0,2),(1,3,0),(1,0,4)],
 [(0,0,1),(0,1,2),(0,1,3),(1,2,3),(1,3,4)],[(0,0,1),(0,1,3),(0,0,2),(0,2,4),(1,1,2),(1,3,4)],[(0,0,1),(0,1,2),(0,3,4),(1,0,3),(1,2,4),(1,1,3)]]
inst={}
for k,E in enumerate(SH):
    for sw,fx,fy in itertools.product((0,1),repeat=3):
        for p in itertools.permutations(range(5)):
            m=0
            for z,a,b in E:
                a,b=p[a],p[b]
                if (fy if z else fx):a,b=b,a
                m|=bit[z^sw,a,b]
            inst.setdefault(m,(k,sw,fx,fy,p))
M=sorted(inst,key=lambda m:(bin(m).count('1'),inst[m][0]))
opt=[[bit[0,a,b],bit[0,b,a],bit[1,a,b],bit[1,b,a]] for a,b in P]
by={}
for m in M:
    for i in range(40):
        if m>>i&1:by.setdefault(1<<i,[]).append(m)
def closed(g,new):
    for m in by.get(new,()):
        if g&m==m:return m
    return 0
@lru_cache(None)
def score(g,used):      # number of open children, summed two levels for tie-breaking
    best=None
    for i in range(10):
        if used>>i&1:continue
        o=[g|e for e in opt[i] if not closed(g|e,e)]
        if best is None or len(o)<best[0]:best=(len(o),i)
    return best
def pick(g,used):
    c=[]
    for i in range(10):
        if used>>i&1:continue
        o=[g|e for e in opt[i] if not closed(g|e,e)];u=used|1<<i
        if not o:return i
        c.append((sum(4+4*(score(h,u)[0] if score(h,u) else 0)**2 for h in o),i))
    return min(c)[1]
sys.setrecursionlimit(10**5);nl=0;nn=0
out=[]
def build(g,used):
    global nl,nn
    i=pick(g,used);nn+=1;out.append(i)
    for e in opt[i]:
        m=closed(g|e,e)
        if m:
            k,sw,fx,fy,p=inst[m];nl+=1;q=0
            for d in reversed(p):q=q*5+d
            out.append(10+k*8+sw*4+fx*2+fy+56*q)
        else:build(g|e,used|1<<i)
build(0,0);print('nodes',nn,'leaves',nl);open('tree.txt','w').write(' '.join(map(str,out)))
