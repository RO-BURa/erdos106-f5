import itertools,numpy as np
from collections import Counter
from box import *
MID2=[2,5,19,21,22,23,25,27,37,38,39,40,41,42,43,47,55,58,66];MID3=[34,36,45,46,51,52,53,54,62,64,65]
def tokens(E,ax,ch,sel):return [('E',)+e for e in E]+[('N',m,q,ax[m],1 if sd else -1,1 if up else -1) for (m,q,sd),up in zip(ch,sel)]
def graph(tok,w):
    "nodes (x,'H'),(x,'L'),(m,d): values increase along arrows (N19)"
    G={};add=lambda a,b:G.setdefault(a,set()).add(b)
    for x in range(5):add((x,'H'),(x,'L'))
    for k in tok:
        if k[0]=='E' and k[3]==w:add((k[1],'L'),(k[2],'H'))
        if k[0]=='N' and k[3]!=w:
            _,m,q,z,d,e=k;add((m,'H'),(m,d));add((m,d),(m,'L'))
            if e>0:add((m,d),(q,'H'))
            else:add((q,'L'),(m,d))
    return G
def reach(G):
    R={}
    for a in {(x,t) for x in range(5) for t in('H','L',-1,1)}:
        s=set();st=[a]
        while st:
            for b in G.get(st.pop(),()):
                if b not in s:s.add(b);st.append(b)
        R[a]=s
    return R
T=np.linspace(0,np.pi/2,2001);cT,sT=np.cos(T),np.sin(T);uT=cT+sT
def info(tok):
    R=[reach(graph(tok,0)),reach(graph(tok,1))]
    return R
def cyc(R):return any(a in r[a] for r in R for a in r)
def lowhigh(R,m,w,z):
    "al[x]=smallest known f with x <= Y+m f ; de[x]= largest known g with x <= 1-Y-m g (arrays over tilt)"
    C,S=(cT,sT) if z==0 else (sT,cT);val={(m,'H'):uT-1,(m,-1):C,(m,1):S,(m,'L'):np.ones_like(T)}
    al={};de={}
    for x in range(5):
        if x==m:continue
        a=[v for n,v in val.items() if n in R[w][(x,'L')]];b=[v for n,v in val.items() if (x,'H') in R[w][n]]
        if a:al[x]=np.minimum.reduce(a)
        if b:de[x]=np.maximum.reduce(b)
    return al,de
def side(tok,m):
    z=[k[3] for k in tok if k[0]=='N' and k[1]==m][0];return z,{(k[2],k[4]):k[5] for k in tok if k[0]=='N' and k[1]==m}
def N20(tok,R,m):
    z,n=side(tok,m);w=1-z
    for d0 in(1,-1):
        for e in(1,-1):
            q=[x for (x,d),v in n.items() if d==d0 and v==e];p=[x for (x,d) in n if d==-d0]
            if len(q)<2:continue
            for q2,q3 in itertools.combinations(q,2):
                rest=[x for x in range(5) if x not in(m,q2,q3)]
                for a,d in(rest,rest[::-1]):
                    if a in p:
                        if e<0 and (d,'H') in R[w][(m,'L')]:return True
                        if e>0 and (m,'H') in R[w][(d,'L')]:return True
    return False
def N21(tok,R,m):
    z,n=side(tok,m);w=1-z;al,de=lowhigh(R,m,w,z)
    L=[(x,v) for (x,d),v in n.items() if d<0];Q=[(x,v) for (x,d),v in n.items() if d>0]
    for b,v in L:
        for r,v2 in Q:
            if v*v2<0 and b!=r:
                rest=[x for x in range(5) if x not in(m,b,r)]
                for a,d in(rest,rest[::-1]):
                    if a in al and d in de and (al[a]-de[d]+1<=1/uT+1e-12).all():return True
    return False
def alljobs():
    J=[]
    for i in MID2+MID3:
        E,ax,mid,ch=setup(i)
        for sel in itertools.product((1,0),repeat=len(ch)):J.append((i,mid,''.join('DU'[q] for q in sel),tokens(E,ax,ch,sel)))
    return J
def classify(tok,mid):
    R=info(tok)
    if cyc(R):return 'N19'
    if any(N20(tok,R,m) for m in mid):return 'N20'
    if any(N21(tok,R,m) for m in mid):return 'N21'
    return None
if __name__=='__main__':
    c=Counter();o=Counter()
    for i,mid,s,t in alljobs():
        k=classify(t,mid);c[k]+=1
        if k is None:o[i]+=1
    print(c);print(dict(o))
