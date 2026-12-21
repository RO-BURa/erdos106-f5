# Interval version 2 (first-order coupling).  Prepared by AI Assistant.
# Products s*f(t) are bounded by s*f(t1) + w*[min f', max f'] with w = s*(t - t1) (McCormick on s, t).
# For a box s in [s1,s2], t in [t1,t2] (0 < t1 < t2 <= pi/4; the case t > pi/4 is the mirror image),
# we build a MILP RELAXATION of: "a layout of T (side s, angle t) and four axis squares in which
#   (a) every one of 18 Theorem-1* strips (width a = s' - eta) contains a line with free length < a,
#   (b) every balanced four-sides bound exceeds 2 - s - s*phi + eta,
#   (c) no three axis squares have pairwise disjoint x- or y-projections."
# If the relaxation is infeasible, every layout in the box has total <= 2 - s*phi(t) + eta.
# Every coefficient that depends on (s,t) is replaced by a bound valid on the whole box, always in
# the direction that ENLARGES the feasible set; s is a variable, and products s*f(t) are bounded by
# s*min f and s*max f.
import numpy as np, itertools, sys, time
KAP=0.95   # certificates are required to fail by more than KAP*s*phi(t); a closed box gives total <= 2 - (1-KAP)*s*phi < 2
from scipy.optimize import milp, LinearConstraint, Bounds
TYPES=['L','R','D','U','BL','BR','TR','TL']
def ranges(t1,t2):
    ts=np.linspace(t1,t2,2001)   # functions below are monotone on [0,pi/4]; endpoints suffice, grid is a check
    c=np.cos(ts); si=np.sin(ts); u=c+si; phi=(1-c)*(1-si)/u
    R=lambda a:(float(a.min()),float(a.max()))
    return dict(c=R(c),si=R(si),u=R(u),phi=R(phi),csi=R(c*si))
def build(s1,s2,t1,t2,eta,M=3.0):
    g=ranges(t1,t2)
    cl,ch=g['c']; sl,sh=g['si']; ul,uh=g['u']; pl,ph=g['phi']; ql,qh=g['csi']
    var=[];idx={}
    def V(name,lo=0.0,hi=1.0,integ=0):
        idx[name]=len(var); var.append((lo,hi,integ)); return name
    rows=[];lo=[];hi=[]
    def add(coef,l,h): rows.append(dict(coef)); lo.append(l); hi.append(h)
    V('s',s1,s2); V('tau',0,t2-t1); V('wst',0,s2*(t2-t1)); V('bx',0,1); V('by',0,1)
    D=t2-t1
    add({'wst':1,'tau':-s1},0,np.inf); add({'wst':1,'tau':-s2,'s':-D},-s2*D,np.inf)
    add({'wst':1,'tau':-s2},-np.inf,0); add({'wst':1,'tau':-s1,'s':-D},-np.inf,-s1*D)
    ts=np.linspace(t1,t2,4001)
    def band(name,f,fp,lo=-1.0,hi=2.0):
        V(name,lo,hi)
        a=f(t1); b=f(t2); d=fp(ts); m1,m2=float(d.min()),float(d.max())
        add({name:1,'s':-a,'wst':-m1},0,np.inf); add({name:1,'s':-a,'wst':-m2},-np.inf,0)
        f2=np.gradient(d,ts)
        if D>0 and (f2.max()<=0 or f2.min()>=0):
            conc=f2.max()<=0
            slope=(b-a)/D
            # chord: s*f(t) vs s*a + slope*wst   (>= for concave, <= for convex)
            chord={name:1,'s':-a,'wst':-slope}
            add(chord,0,np.inf) if conc else add(chord,-np.inf,0)
            for tk in (t1,(t1+t2)/2,t2):
                fk=f(tk); gk=float(fp(np.array([tk]))[0]) if np.ndim(fp(np.array([tk])))>0 else float(fp(tk))
                # tangent at tk: f(t) vs fk + gk*(t - tk); times s: s*fk + gk*(wst - s*(tk-t1))
                tan={name:1,'s':-(fk-gk*(tk-t1)),'wst':-gk}
                add(tan,-np.inf,0) if conc else add(tan,0,np.inf)
    band('Bv',lambda t:np.cos(t)+np.sin(t),lambda t:np.cos(t)-np.sin(t),0,1.5)
    band('hs',np.sin,np.cos,0,1); band('hc',np.cos,lambda t:-np.sin(t),0,1)
    phif=lambda t:(1-np.cos(t))*(1-np.sin(t))/(np.cos(t)+np.sin(t))
    dphi=lambda t:(phif(t+1e-7)-phif(t-1e-7))/2e-7
    band('Sp',phif,dphi,0,1)
    band('Sq',lambda t:np.cos(t)*np.sin(t),lambda t:np.cos(2*t),0,1)
    add({'bx':1,'Bv':1},-np.inf,1); add({'by':1,'Bv':1},-np.inf,1)
    n=4
    # leg variables: hs = s*sin, hc = s*cos (horizontal leg of BL/TR is s*sin, of BR/TL is s*cos)
    V('hs',0,1); V('hc',0,1)
    add({'hs':1,'s':-sl},0,np.inf); add({'hs':1,'s':-sh},-np.inf,0)
    add({'hc':1,'s':-cl},0,np.inf); add({'hc':1,'s':-ch},-np.inf,0)
    for i in range(n):
        for nm in 'xydpr': V(f'{nm}{i}',0,1)
        for ty in TYPES: V(f'tau{i}{ty}',0,1,1)
        for b in 'LRDU': V(f'U{i}{b}',0,3)
    pairs=list(itertools.combinations(range(n),2))
    for (i,j) in pairs:
        for k in range(4): V(f'z{i}{j}_{k}',0,1,1)
    for i in range(n):
        x,y,d,p,r=[f'{nm}{i}' for nm in 'xydpr']; T=lambda ty: f'tau{i}{ty}'
        add({x:1,d:1},-np.inf,1); add({y:1,d:1},-np.inf,1)
        add({T(ty):1 for ty in TYPES},1,1)
        add({d:1,'s':1,'Sp':1},-np.inf,1)                       # tilted pair lemma
        add({p:1,**{T(ty):-1.5 for ty in ['BL','BR','TR','TL']}},-np.inf,0)
        add({r:1,**{T(ty):-1.5 for ty in ['BL','BR','TR','TL']}},-np.inf,0)
        add({p:1,'Bv':-1},-np.inf,0); add({r:1,'Bv':-1},-np.inf,0)
        add({x:1,d:1,'bx':-1,T('L'):M},-np.inf,M)
        add({x:-1,'bx':1,'Bv':1,T('R'):M},-np.inf,M)
        add({y:1,d:1,'by':-1,T('D'):M},-np.inf,M)
        add({y:-1,'by':1,'Bv':1,T('U'):M},-np.inf,M)
        # piece in corner triangle. BL/TR: horizontal leg s*si, vertical s*c:  p*c + r*si <= s*c*si
        # BR/TL: horizontal leg s*c, vertical s*si:  p*si + r*c <= s*c*si.  Relaxed with min coefficients.
        for cn in ['BL','TR']: add({p:cl,r:sl,'Sq':-1,T(cn):M},-np.inf,M)
        for cn in ['BR','TL']: add({p:sl,r:cl,'Sq':-1,T(cn):M},-np.inf,M)
        for cn in ['BL','TR']: add({p:1,'hs':-1,T(cn):M},-np.inf,M); add({r:1,'hc':-1,T(cn):M},-np.inf,M)
        for cn in ['BR','TL']: add({p:1,'hc':-1,T(cn):M},-np.inf,M); add({r:1,'hs':-1,T(cn):M},-np.inf,M)
        add({x:1,d:1,'bx':-1,p:-1,T('BL'):M},-np.inf,M); add({y:1,d:1,'by':-1,r:-1,T('BL'):M},-np.inf,M)
        add({x:-1,'bx':1,'Bv':1,p:-1,T('BR'):M},-np.inf,M); add({y:1,d:1,'by':-1,r:-1,T('BR'):M},-np.inf,M)
        add({x:-1,'bx':1,'Bv':1,p:-1,T('TR'):M},-np.inf,M); add({y:-1,'by':1,'Bv':1,r:-1,T('TR'):M},-np.inf,M)
        add({x:1,d:1,'bx':-1,p:-1,T('TL'):M},-np.inf,M); add({y:-1,'by':1,'Bv':1,r:-1,T('TL'):M},-np.inf,M)
        add({f'U{i}L':1,'bx':-1,p:-1,T('L'):M,T('BL'):M,T('TL'):M},-np.inf,M)
        add({f'U{i}R':1,'bx':1,'Bv':1,p:-1,T('R'):M,T('BR'):M,T('TR'):M},-np.inf,M+1)
        add({f'U{i}D':1,'by':-1,r:-1,T('D'):M,T('BL'):M,T('BR'):M},-np.inf,M)
        add({f'U{i}U':1,'by':1,'Bv':1,r:-1,T('U'):M,T('TL'):M,T('TR'):M},-np.inf,M+1)
    for (i,j) in pairs:
        z=[f'z{i}{j}_{k}' for k in range(4)]
        add({f'x{i}':1,f'd{i}':1,f'x{j}':-1,z[0]:M},-np.inf,M)
        add({f'x{j}':1,f'd{j}':1,f'x{i}':-1,z[1]:M},-np.inf,M)
        add({f'y{i}':1,f'd{i}':1,f'y{j}':-1,z[2]:M},-np.inf,M)
        add({f'y{j}':1,f'd{j}':1,f'y{i}':-1,z[3]:M},-np.inf,M)
        add({zz:1 for zz in z},1,4)
    def rel(a,b,dr):
        i,j=min(a,b),max(a,b); k=(0 if a==i else 1) if dr=='x' else (2 if a==i else 3)
        return f'z{i}{j}_{k}'
    for dr in 'xy':
        for a,b,cc in itertools.permutations(range(n),3):
            add({rel(a,b,dr):1,rel(b,cc,dr):1},-np.inf,1)
    # (b) balanced bounds all fail: sum U > 2 - s(1+phi) + eta  (relaxed: phi -> phi_max)
    for ch_ in itertools.product('LRDU',repeat=n):
        if ch_.count('L')==ch_.count('R') and ch_.count('D')==ch_.count('U'):
            add({**{f'U{i}{ch_[i]}':1 for i in range(n)},'s':1,'Sp':1-KAP},2,np.inf)
    # (a) strips of width a = s(1+phi) - eta; each contains a line with covered length > 1 - a.
    # Position k: box-relative start = x0 + j*e/4 (j=0..4), e = B - s(1+phi); or x0 - a; or x0 + B; or absolute 0, 1 - a.
    k=0
    for axis,base in [('x','bx'),('y','by')]:
        specs=[('rel',j) for j in range(5)]+[('relm',None),('relB',None),('abs0',None),('abs1',None)]
        for kind,j in specs:
            w=f'w{k}'; V(w,0,1)
            # window [lo_w, hi_w] enlarged over the box. a in [s(1+pl)-eta, s(1+ph)-eta]; e in [B - s(1+ph), B - s(1+pl)]
            if kind=='rel':   # start = base + j/4*(B - s - Sp), width s + Sp - eta
                add({w:1,base:-1,'Bv':-j/4,'s':j/4,'Sp':j/4},0,np.inf)
                add({w:1,base:-1,'Bv':-j/4,'s':j/4-1,'Sp':j/4-1+KAP},-np.inf,0)
            elif kind=='relm':
                add({w:1,base:-1,'s':1,'Sp':1-KAP},0,np.inf); add({w:1,base:-1},-np.inf,0)
            elif kind=='relB':
                add({w:1,base:-1,'Bv':-1},0,np.inf); add({w:1,base:-1,'Bv':-1,'s':-1,'Sp':-(1-KAP)},-np.inf,0)
            elif kind=='abs0':
                add({w:1,'s':-1,'Sp':-(1-KAP)},-np.inf,0)
            else:
                add({w:1,'s':1,'Sp':1-KAP},1,np.inf)
            cov={}
            for i in range(n):
                q=f'{axis}{i}'; cb=f'cb{k}_{i}'; a1=f'ca{k}_{i}'; a2=f'cc{k}_{i}'; gg=f'g{k}_{i}'
                V(cb,0,1,1); V(a1,0,1,1); V(a2,0,1,1); V(gg,0,1)
                add({q:1,w:-1,cb:M},-np.inf,M); add({w:1,q:-1,f'd{i}':-1,cb:M},-np.inf,M)
                add({a1:1,a2:1,cb:1},1,3)
                add({w:1,q:-1,a1:M},-np.inf,M); add({q:1,f'd{i}':1,w:-1,a2:M},-np.inf,M)
                add({gg:1,f'd{i}':-1},-np.inf,0); add({gg:1,cb:-1},-np.inf,0)
                cov[gg]=1
            # covered > 1 - a  ->  covered >= 1 - s(1+ph) + eta  (relaxed)
            add({**cov,'s':1,'Sp':1-KAP},1,np.inf)
            k+=1
    Am=np.zeros((len(rows),len(var)))
    for r_,coef in enumerate(rows):
        for kk,v in coef.items(): Am[r_,idx[kk]]+=v
    lb=np.array([v[0] for v in var]); ub=np.array([v[1] for v in var]); integ=np.array([v[2] for v in var])
    return Am,np.array(lo),np.array(hi),lb,ub,integ,idx
def check(s1,s2,t1,t2,eta,tl=300):
    A,lo,hi,lb,ub,integ,idx=build(s1,s2,t1,t2,eta)
    r=milp(np.zeros(len(lb)),constraints=LinearConstraint(A,lo,hi),integrality=integ,bounds=Bounds(lb,ub),options={'time_limit':tl})
    return r.status,r
if __name__=='__main__':
    s1,s2,t1,t2=map(float,sys.argv[1:5])
    c=np.cos(t1);si=np.sin(t1);phi=(1-c)*(1-si)/(c+si); eta=float(sys.argv[5])*s1*phi if len(sys.argv)>5 else 0.5*s1*phi
    t0=time.time(); st,r=check(s1,s2,t1,t2,eta)
    print(s1,s2,t1,t2,'eta',eta,'status',st,{2:'CLOSED (no escape)',0:'escape found',1:'time limit'}.get(st,st),round(time.time()-t0,1),flush=True)
