from lem import *
import lem
def nodes(R,m,w,x):
    a=[n for n in((m,'H'),(m,-1),(m,1),(m,'L')) if n in R[w][(x,'L')]];b=[n for n in((m,'H'),(m,-1),(m,1),(m,'L')) if (x,'H') in R[w][n]]
    return tuple(str(n[1]) for n in a),tuple(str(n[1]) for n in b)
use=Counter()
for i,mid,s,t in alljobs():
    if classify(t,mid)!='N21':continue
    R=info(t);got=[]
    for m in mid:
        z,n=side(t,m);w=1-z;al,de=lowhigh(R,m,w,z)
        for (b,d),v in n.items():
            for (r,d2),v2 in n.items():
                if d<0<d2 and v*v2<0 and b!=r:
                    rest=[x for x in range(5) if x not in(m,b,r)]
                    for a,q in(rest,rest[::-1]):
                        if a in al and q in de and (al[a]-de[q]+1<=1/uT+1e-12).all():got.append((nodes(R,m,w,a)[0],nodes(R,m,w,q)[1]))
    use[got[0]]+=1
print("N21 cases (nodes above a, nodes below d):");[print("  ",k,v) for k,v in use.items()]
print("one middle square:")
for i in(9,12,28,30,32,56,63):
    E,ax,mid,ch=setup(i);c=Counter();left=[]
    for sel in itertools.product((1,0),repeat=len(ch)):
        t=tokens(E,ax,ch,sel);k=classify(t,mid);c[k]+=1
        if k is None:left.append(' '.join(f"{q}{'LR'[sd]}{m}{'-+'[u]}" for (m,q,sd),u in zip(ch,sel)))
    print(i,dict(c),"left:",left,"| x:",[e[:2] for e in E if e[2]==0],"y:",[e[:2] for e in E if e[2]==1])
