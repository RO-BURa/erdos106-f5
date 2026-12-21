# Adaptive interval cover driver (resumable). Prepared by AI Assistant.
import json, os, sys, time, numpy as np
from multiprocessing import Pool
import cert_interval2
from cert_interval2 import check
STATE=sys.argv[3] if len(sys.argv)>3 else 'cover_state.json'; ETAF=0.95
def phi(t): c,si=np.cos(t),np.sin(t); return (1-c)*(1-si)/(c+si)
def work(box):
    s1,s2,t1,t2=box; eta=ETAF*s1*phi(t1)
    t0=time.time(); st,_=check(s1,s2,t1,t2,eta,tl=150)
    return box,st,0.0,time.time()-t0
def split(box):
    s1,s2,t1,t2=box
    # split the relatively wider side (t counts 5x)
    if (t2-t1)*5 >= (s2-s1):
        m=(t1+t2)/2; return [[s1,s2,t1,m],[s1,s2,m,t2]]
    m=(s1+s2)/2; return [[s1,m,t1,t2],[m,s2,t1,t2]]
def init(s_edges,t_edges):
    todo=[[s_edges[i],s_edges[i+1],t_edges[j],t_edges[j+1]] for i in range(len(s_edges)-1) for j in range(len(t_edges)-1)]
    json.dump({'todo':todo,'closed':[],'unresolved':[]},open(STATE,'w'))
def run(budget):
    S=json.load(open(STATE)); start=time.time()
    with Pool(4) as pool:
        while S['todo'] and time.time()-start<budget:
            batch=[S['todo'].pop() for _ in range(min(4,len(S['todo'])))]
            for box,st,eta,dt in pool.map(work,batch):
                if st==2: S['closed'].append(box+[eta,'v2'])
                else:
                    s1,s2,t1,t2=box
                    if (t2-t1)<0.0024 and (s2-s1)<0.006: S['unresolved'].append(box+[st])
                    else: S['todo'].extend(split(box))
            json.dump(S,open(STATE,'w'))
    print('todo',len(S['todo']),'closed',len(S['closed']),'unresolved',len(S['unresolved']),flush=True)
if __name__=='__main__':
    if sys.argv[1]=='init':
        s_edges=[0.05,0.1,0.2,0.3,0.4,0.45]; t_edges=list(np.round(np.arange(0.05,np.pi/4,0.02),6))+[float(np.pi/4)]
        init(s_edges,t_edges)
    else: run(float(sys.argv[2]))
