from lem import *
import lem
def sym_tokens(tok):
    out=[]
    for sw in(0,1):
        for fx in(1,-1):
            for fy in(1,-1):
                f=(fx,fy);r=set()
                for k in tok:
                    if k[0]=='E':
                        _,a,b,z=k;z2=z^sw
                        if f[z2]<0:a,b=b,a
                        r.add(('E',a,b,z2))
                    else:
                        _,m,q,z,d,e=k;z2=z^sw;r.add(('N',m,q,z2,d*f[z2],e*f[1-z2]))
                out.append(r)
    return out
def one_mid(tok):
    "P,A,B,D,E with A->P->B (x), A->D, B->E (y), D->E (x); returns the kind of proof"
    res=set()
    for S in sym_tokens(tok):
        nb={}
        for k in S:
            if k[0]=='N' and k[3]==0:nb.setdefault(k[1],{})[k[2]]=(k[4],k[5])
        for P,n in nb.items():
            for A,(da,ea) in n.items():
                if da!=-1:continue
                for B,(db,eb) in n.items():
                    if db!=1:continue
                    rest=[x for x in range(5) if x not in(P,A,B)]
                    for D,Eq in(rest,rest[::-1]):
                        if not({('E',A,D,1),('E',B,Eq,1),('E',D,Eq,0)}<=S):continue
                        if ea>0 and eb>0:res.add('wedge');continue
                        dD=('E',P,D,1) in S;dE=('E',P,Eq,1) in S;lD=n.get(D)==(-1,1);rE=n.get(Eq)==(1,1)
                        if dD and dE:res.add('I')
                        elif dD and rE:res.add('II')
                        elif dE and lD:res.add('II')
                        elif rE and lD:res.add('III')
                        elif (dD or lD) and not(dE or rE) or (dE or rE) and not(dD or lD):res.add('half')
                        else:res.add('pos only')
    return res
def classify2(t,mid):
    k=classify(t,mid)
    if k:return k
    r=one_mid(t)
    for q in('wedge','I','II'):
        if q in r:return 'one-'+q
    return None
if __name__=='__main__':
    c=Counter();o=Counter();why=Counter();L=[]
    for i,mid,s,t in alljobs():
        k=classify2(t,mid);c[k]+=1
        if k is None:o[i]+=1;why[tuple(sorted(one_mid(t)))]+=1;L.append((i,s))
    print(c);print("left per class",dict(o));print("partial matches among the rest",why)
    print(L)
