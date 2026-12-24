import sys,os,json,itertools,re;# run inside this folder
import numpy as np
# (1) independent recount of the scheduling classes, written from scratch
P=list(itertools.combinations(range(5),2))
def ok(E):
    M=[set(),set()]
    for z in(0,1):
        S=[(a,b) for a,b,w in E if w==z];adj={v:[b for a,b in S if a==v] for v in range(5)}
        # longest path / cycles by dfs
        def depth(v,seen):
            m=0
            for w in adj[v]:
                if w in seen:return 99
                d=depth(w,seen|{w});m=max(m,1+d)
            return m
        for v in range(5):
            if depth(v,{v})>=3:return False           # directed path with four squares (S4) or a cycle
        M[z]={v for v in range(5) if adj[v] and any(b==v for a,b in S)}
    return not(M[0]&M[1])                              # middle on both axes: S3
n=0;keys={}
def canon(E):
    best=None
    for sw in(0,1):
        for fx in(0,1):
            for fy in(0,1):
                T=[(b,a,z^sw) if (fy if z else fx) else (a,b,z^sw) for a,b,z in E]
                # canonical relabelling by brute force
                for p in itertools.permutations(range(5)):
                    k=tuple(sorted((p[a],p[b],z) for a,b,z in T))
                    if best is None or k<best:best=k
    return best
allE=[]
for code in range(4**10):
    E=[];c=code
    for i,j in P:
        q=c&3;c>>=2;E.append((i,j,q>>1) if q&1 else (j,i,q>>1))
    allE.append(None) if False else None
    # cheap filter first
    if ok(E):n+=1;keys.setdefault(frozenset(E),0)
print("labelled patterns",n)
R=json.load(open('reps.json'));orb={}
for i,r in enumerate(R):
    for sw in(0,1):
        for fx in(0,1):
            for fy in(0,1):
                for p in itertools.permutations(range(5)):
                    s=frozenset(((p[b],p[a]) if (fy if z else fx) else (p[a],p[b]))+(z^sw,) for a,b,z in r);orb[s]=i
miss=[k for k in keys if k not in orb];print("patterns not in the orbit of the 67 representatives:",len(miss),"| representatives hit",len({orb[k] for k in keys if k in orb}))
# (2) coverage table
import subprocess
one=[9,12,28,30,32,56,63];s3=[15,18,57];cert=[int(l.split()[0]) for l in open('../size_certificates/results.txt') if ' OK ' in l]
from lem2 import *
left={}
tot=Counter()
for i,mid,s,t in alljobs():
    k=classify2(t,mid);tot[k]+=1
    if k is None:left[i]=left.get(i,0)+1
multi=sorted(set(MID2+MID3));print("certified",len(cert),"S3",len(s3),"one middle",len(one),"several",len(multi),"| union",len(set(cert)|set(s3)|set(one)|set(multi)),"overlap",len(cert)+len(s3)+len(one)+len(multi)-67)
closed=set()
for f in('results.txt',):
    for l in open(f):
        m=re.match(r'zones \d+ (\d+) mids .*cells=2 0 open cells 0 in 0',l)
        if m:closed.add(int(m.group(1)))
print("classes with choices left for cells",sorted(left),"| all certified:",set(left)<=closed)
