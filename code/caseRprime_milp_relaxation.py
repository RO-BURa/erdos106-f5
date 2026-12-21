# Case R' last sub-case as a small MILP relaxation (T replaced by its box plus corner-triangle piece limits).
# Prepared by AI Assistant.
import numpy as np, itertools, sys
from scipy.optimize import milp, LinearConstraint, Bounds
def solve(s,t,Xside,extra=None,tl=60,nochain=False):
    c,si=np.cos(t),np.sin(t); u=c+si; B=s*u; e=s*c*si/u; phi=(1-c)*(1-si)/u
    names=['x0','y0','p1','r1','p2','r2','d1','d2','dX','dY','xX','yX','xY','yY','xs','ys']
    # binaries: X vs Y (4), X vs box(4), Y vs box(4), X vs Q1(4), X vs Q2(4), Y vs Q1(4), Y vs Q2(4), Y off col (2), Y off row (2)
    nb=0; bins={}
    def newb(tag,k):
        nonlocal nb; bins[tag]=list(range(len(names)+nb,len(names)+nb+k)); nb+=k
    for tag in ['XY','Xbox','Ybox','XQ1','XQ2','YQ1','YQ2']: newb(tag,4)
    newb('Ycol',2); newb('Yrow',2)
    N=len(names)+nb; I={v:i for i,v in enumerate(names)}
    A=[];lo=[];hi=[]
    def add(coef,l,h):
        row=np.zeros(N)
        for k,v in coef.items(): row[I[k] if isinstance(k,str) else k]+=v
        A.append(row);lo.append(l);hi.append(h)
    M=3.0
    # rectangles as (left, bottom, side) linear expressions dicts
    def rect(name):
        if name=='Q1': return ({'x0':1,'p1':1,'d1':-1},{'y0':1,'r1':1,'d1':-1},'d1')
        if name=='Q2': return ({'x0':1,'p2':1,'d2':-1},{'y0':1,'r2':-1},'d2')  # bottom y0+B-r2
        if name=='X': return ({'xX':1},{'yX':1},'dX')
        if name=='Y': return ({'xY':1},{'yY':1},'dY')
    const={'Q2':(0,B)}  # constant offsets for bottom
    def lb(name):
        L,Bo,d=rect(name); off=const.get(name,(0,0)); return L,off[0],Bo,off[1],d
    def sep(a,b,tag):
        La,ca,Ba,cba,da=lb(a); Lb,cb,Bb,cbb,db=lb(b); z=bins[tag]
        # a left of b: La+da <= Lb + M(1-z0)
        def comb(*pairs):
            out={}
            for coef,sg in pairs:
                for k,v in coef.items(): out[k]=out.get(k,0)+sg*v
            return out
        e1=comb((La,1),({da:1},1),(Lb,-1)); e1[z[0]]=e1.get(z[0],0)+M; add(e1,-np.inf,M+cb-ca)
        e2=comb((Lb,1),({db:1},1),(La,-1)); e2[z[1]]=M; add(e2,-np.inf,M+ca-cb)
        e3=comb((Ba,1),({da:1},1),(Bb,-1)); e3[z[2]]=M; add(e3,-np.inf,M+cbb-cba)
        e4=comb((Bb,1),({db:1},1),(Ba,-1)); e4[z[3]]=M; add(e4,-np.inf,M+cba-cbb)
        add({z[i]:1 for i in range(4)},1,4)
    def sepbox(a,tag):
        La,ca,Ba,cba,da=lb(a); z=bins[tag]
        e={**La}; e[da]=e.get(da,0)+1; e['x0']=e.get('x0',0)-1; e[z[0]]=M; add(e,-np.inf,M-ca)       # left of box
        e={'x0':1}; [e.__setitem__(k,e.get(k,0)-v) for k,v in La.items()]; e[z[1]]=M; add(e,-np.inf,M+ca-B)  # right of box
        e={**Ba}; e[da]=e.get(da,0)+1; e['y0']=e.get('y0',0)-1; e[z[2]]=M; add(e,-np.inf,M-cba)     # below
        e={'y0':1}; [e.__setitem__(k,e.get(k,0)-v) for k,v in Ba.items()]; e[z[3]]=M; add(e,-np.inf,M+cba-B)
        add({z[i]:1 for i in range(4)},1,4)
    sep('X','Y','XY'); sepbox('X','Xbox'); sepbox('Y','Ybox')
    sep('X','Q1','XQ1'); sep('X','Q2','XQ2'); sep('Y','Q1','YQ1'); sep('Y','Q2','YQ2')
    # inside unit square
    for n in ['X','Y']:
        L,Bo,d=rect(n); add({**L,d:1},0,1); add({**L},0,1); add({**Bo,d:1},0,1); add({**Bo},0,1)
    add({'x0':1,'p1':1,'d1':-1},0,1); add({'y0':1,'r1':1,'d1':-1},0,1)
    add({'x0':1,'p2':1,'d2':-1},0,1); add({'y0':1,'r2':-1,'d2':1},-np.inf,1-B)
    add({'x0':1},0,1-B); add({'y0':1},0,1-B)
    # pieces
    add({'p1':1/(s*si),'r1':1/(s*c)},-np.inf,1); add({'p2':1/(s*c),'r2':1/(s*si)},-np.inf,1)
    add({'r1':1},0,e); add({'r2':1},0,e); add({'p1':1},e,B); add({'p2':1},e,B); add({'r1':1,'r2':1},e,2*e)
    add({'d1':1,'p1':-1},0,np.inf); add({'d1':1,'r1':-1},0,np.inf); add({'d2':1,'p2':-1},0,np.inf); add({'d2':1,'r2':-1},0,np.inf)
    # column x*: in window and both-pieces zone
    add({'xs':1,'x0':-1},e,np.inf); add({'xs':1,'x0':-1,'p1':-1},-np.inf,0); add({'xs':1,'x0':-1,'p2':-1},-np.inf,0)
    add({'d1':1,'d2':1},1-B+e,np.inf)
    # row y*
    add({'ys':1,'y0':-1},0,np.inf); add({'ys':1,'y0':-1,'r1':-1},-np.inf,0)
    add({'d1':1,'dX':1},1-B+e,np.inf)
    # X meets row y*, off column x*, on given side
    add({'yX':1,'ys':-1},-np.inf,0); add({'yX':1,'dX':1,'ys':-1},0,np.inf)
    if Xside=='right': add({'xX':1,'x0':-1},B,np.inf)
    else: add({'xX':1,'dX':1,'x0':-1,'p1':-1,'d1':1},-np.inf,0)
    # Y off column x* and off row y*
    z=bins['Ycol']; add({'xY':1,'dY':1,'xs':-1,z[0]:M},-np.inf,M); add({'xs':1,'xY':-1,z[1]:M},-np.inf,M); add({z[0]:1,z[1]:1},1,2)
    z=bins['Yrow']; add({'yY':1,'dY':1,'ys':-1,z[0]:M},-np.inf,M); add({'ys':1,'yY':-1,z[1]:M},-np.inf,M); add({z[0]:1,z[1]:1},1,2)
    # pair lemma
    for d in ['d1','d2','dX','dY']: add({d:1},0,1-s-s*phi)

    if nochain:
        # relation binaries: rel[(A,B,dir)] = index meaning A before B in direction dir ('x' or 'y')
        rel={}
        for (a,b,tag) in [('X','Y','XY'),('X','Q1','XQ1'),('X','Q2','XQ2'),('Y','Q1','YQ1'),('Y','Q2','YQ2')]:
            z=bins[tag]; rel[(a,b,'x')]=z[0]; rel[(b,a,'x')]=z[1]; rel[(a,b,'y')]=z[2]; rel[(b,a,'y')]=z[3]
        fixed={('Q1','Q2','y')}
        if Xside=='right': fixed|={('Q1','X','x'),('Q2','X','x')}
        else: fixed|={('X','Q1','x')}
        S=['Q1','Q2','X','Y']
        def term(a,b,d):
            if (a,b,d) in fixed: return 'one'
            return rel.get((a,b,d))
        for d in 'xy':
            for a in S:
                for b in S:
                    for cc in S:
                        if len({a,b,cc})<3: continue
                        t1,t2=term(a,b,d),term(b,cc,d)
                        if t1 is None or t2 is None: continue
                        coef={}; rhs=1
                        for tt in (t1,t2):
                            if tt=='one': rhs-=1
                            else: coef[tt]=coef.get(tt,0)+1
                        if not coef:
                            add({'x0':0},1,0)  # infeasible pattern
                        else: add(coef,-np.inf,rhs)
    if extra: extra(add)
    cvec=np.zeros(N)
    for d in ['d1','d2','dX','dY']: cvec[I[d]]=-1
    integ=np.zeros(N); integ[len(names):]=1
    lbv=np.zeros(N); ubv=np.ones(N)
    r=milp(cvec,constraints=LinearConstraint(np.array(A),lo,hi),integrality=integ,bounds=Bounds(lbv,ubv),options={'time_limit':tl})
    if r.x is None: return None,r
    return s-r.fun-(2-s*phi),r
if __name__=='__main__':
    side=sys.argv[1]
    worst=-9
    for s in np.linspace(0.03,0.48,10):
        for t in np.linspace(0.05,np.pi/4,8):
            g,r=solve(s,t,side)
            if g is None: continue
            if g>worst: worst=g; arg=(round(s,3),round(t,3)); bx=r.x[:16]
    print(side,'worst gap',worst,'at',arg); print(np.round(bx,4))
