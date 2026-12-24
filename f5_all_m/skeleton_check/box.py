# variables: sides s0..4, box widths W0..4, box starts Z[k][axis]; tilts of middle squares fixed, outer tilts free
import json,itertools,sys,time,numpy as np
from scipy.optimize import linprog
R=json.load(open('reps.json'));PR=list(itertools.combinations(range(5),2));TR=list(itertools.combinations(range(5),3))
phi=lambda u:(u-1)**2/(2*u);S=lambda k:k
W=lambda k:5+k
Z=lambda k,z:10+2*k+z
def setup(i):
    E=[tuple(e) for e in R[i]];pre={(p,z):[a for a,b,w in E if b==p and w==z] for p in range(5) for z in(0,1)};suc={(p,z):[b for a,b,w in E if a==p and w==z] for p in range(5) for z in(0,1)}
    ax={p:z for p in range(5) for z in(0,1) if pre[p,z] and suc[p,z]};mid=sorted(ax)
    return E,ax,mid,[(m,q,0) for m in mid for q in pre[m,ax[m]]]+[(m,q,1) for m in mid for q in suc[m,ax[m]]]
H=lambda a:abs(np.cos(a))+abs(np.sin(a))
def rows(E,ax,mid,ch,sel,t,sep=()):
    A=[];B=[];tag=[]
    def add(d,b,g):
        r=np.zeros(20)
        for k,v in d:r[k]+=v
        A.append(r);B.append(b);tag.append(g)
    c={m:np.cos(t[m]) for m in mid};s={m:np.sin(t[m]) for m in mid};u={m:c[m]+s[m] for m in mid}
    for k in range(5):
        for z in(0,1):add([(Z(k,z),1),(W(k),1)],1,'win')
        if k in u:add([(W(k),1),(k,-u[k])],0,'w');add([(W(k),-1),(k,u[k])],0,'w')
        else:add([(k,1),(W(k),-1)],0,'w');add([(W(k),1),(k,-2**.5)],0,'w')
    for i,j in PR:add([(i,1+(phi(u[i]) if i in u else 0)),(j,1+(phi(u[j]) if j in u else 0))],1,'pair')
    for q in TR:add([(k,-1) for k in q],-1,'tri')
    for a,b,z in E:add([(Z(a,z),1),(a,1),(b,1),(Z(b,z),-1),(W(b),-1)],0,'edge')
    for (m,q,side),up in zip(ch,sel):
        z=ax[m];w=1-z;C,Sn=(c[m],s[m]) if z==0 else (s[m],c[m])
        if q in u:cq,sq=(c[q],s[q]) if z==0 else (s[q],c[q])
        if side==0:al=[(Z(q,z),1),(q,1),(Z(m,z),-1)];ac=0;h,g=C,Sn      # overlap of q's shadow with m's box
        else:al=[(q,1),(Z(m,z),1),(W(m),1),(Z(q,z),-1),(W(q),-1)];ac=0;h,g=Sn,C
        # overlap >=0 (N12, strict path neighbours)
        add([(k,-v) for k,v in al],0,'ovl')
        if up:
            add([(Z(m,w),1),(m,h),(Z(q,w),-1),(W(q),-1),(q,1)],0,'V')            # end_q - q >= y(V)
            al0=[(q,1),(Z(m,z),-1)] if side==0 else [(q,1),(Z(m,z),1),(W(m),1)];a0=0 if side==0 else -1
            add([(q,h),(Z(m,w),h),(m,h*h)]+[(k,v*g) for k,v in al0],h-a0*g,'L1')
            if q in u:add([(Z(m,w),1),(m,h),(Z(q,w),-1),(q,-(sq*(1-sq)/cq if side==0 else cq*(1-cq)/sq))],0,'V2')
            else:add([(Z(m,w),1),(m,h),(Z(q,w),-1),(q,-.3003)],0,'V2')
        else:
            add([(Z(q,w),1),(q,1),(Z(m,w),-1),(m,-h)],0,'V')                      # start_q + q <= y(V)
            al0=[(q,1),(Z(m,z),-1)] if side==0 else [(q,1),(Z(m,z),1),(W(m),1)];a0=0 if side==0 else -1
            add([(q,g),(Z(m,w),-g),(m,-h*g)]+[(k,v*h) for k,v in al0],-a0*h,'L1')
            if q in u:add([(Z(q,w),1),(W(q),1),(Z(m,w),-1),(m,-h),(q,-(cq*(1-cq)/sq if side==0 else sq*(1-sq)/cq))],0,'V2')
            else:add([(Z(q,w),1),(W(q),1),(Z(m,w),-1),(m,-h),(q,-.3003)],0,'V2')
    for (a,b),k in sep:   # a,b middle; k=0..7 picks one of the eight edge normals
        an=(t[a] if k<4 else t[b])+(k%4)*np.pi/2;nx=(np.cos(an),np.sin(an))
        add([(a,H(t[a]-an)/2),(b,H(t[b]-an)/2)]+[(Z(a,q),nx[q]) for q in(0,1)]+[(Z(b,q),-nx[q]) for q in(0,1)]+[(W(a),(nx[0]+nx[1])/2),(W(b),-(nx[0]+nx[1])/2)],0,'sep')
    return np.array(A),np.array(B),tag
def best(E,ax,mid,ch,sel,t,thr=2+1e-7):
    # max over the separating normals of all middle pairs, depth first with pruning
    ps=list(itertools.combinations(mid,2));out=[0,None]
    def rec(k,sep):
        v,x=solve(E,ax,mid,ch,sel,t,sep)
        if v is None or v<=max(thr,out[0]):return
        if k==len(ps):out[0]=v;out[1]=x;return
        for j in range(8):rec(k+1,sep+[(ps[k],j)])
    rec(0,[]);return out
def solve(*a):
    A,B,_=rows(*a);o=np.zeros(20);o[:5]=-1
    r=linprog(o,A_ub=A,b_ub=B,bounds=[(0,1)]*5+[(0,1.5)]*5+[(0,1)]*10,method='highs')
    return (-r.fun,r.x) if r.status==0 else (None,None)
if __name__=='__main__':
    part=int(sys.argv[1]);G=int(sys.argv[2]);ids=[int(q) for q in sys.argv[3].split(',')]
    for kk,i in enumerate(ids):
        if kk%2!=part:continue
        E,ax,mid,ch=setup(i);g=np.linspace(.04,np.pi/2-.04,G);bad=[];t0=time.time();tot=0
        for sel in itertools.product((1,0),repeat=len(ch)):
            bv=0;tot+=1
            for tt in itertools.product(g,repeat=len(mid)):
                v,x=best(E,ax,mid,ch,sel,dict(zip(mid,tt)))
                if v>bv:bv=v;arg=(tt,x)
            if bv>2+1e-7:bad.append((''.join('UD'[1-q] for q in sel),round(bv,4),[round(float(z),2) for z in arg[0]],np.round(arg[1][:5],3).tolist()))
        print(i,"choices",tot,"left",len(bad),"max",max([b[1] for b in bad],default=2),"time",round(time.time()-t0),sorted(bad,key=lambda b:-b[1])[:4],flush=True)
