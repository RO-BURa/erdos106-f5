# One tilted square T plus four axis squares. Search for layouts where neither the chain lemma
# nor any balanced "four sides" bound proves total <= 2 - s*phi. Prepared by AI Assistant.
import numpy as np, itertools, sys
DELTA=0.0
from scipy.optimize import milp, LinearConstraint, Bounds
TYPES=['L','R','D','U','BL','BR','TR','TL']
def build(s,t,maximize=True,eps=1e-4,stacked=False,case=None,strips=True,noguil=False):
    c,si=np.cos(t),np.sin(t); u=c+si; B=s*u; phi=(1-c)*(1-si)/u
    legs={'BL':(s*si,s*c),'BR':(s*c,s*si),'TR':(s*si,s*c),'TL':(s*c,s*si)}  # (horizontal, vertical)
    var=[];idx={}
    def V(name,lo=0,hi=1,integ=0):
        idx[name]=len(var); var.append((lo,hi,integ)); return name
    V('bx',0,1-B); V('by',0,1-B)
    n=4
    for i in range(n):
        for nm in ['x','y','d','p','r']: V(f'{nm}{i}',0,1)
        for ty in TYPES: V(f'tau{i}{ty}',0,1,1)
        for b in 'LRDU': V(f'U{i}{b}',0,3)
    pairs=list(itertools.combinations(range(n),2))
    for (i,j) in pairs:
        for k in range(4): V(f'z{i}{j}_{k}',0,1,1)
    for cn in ['BL','BR','TR','TL']: V(f'o{cn}',0,1,1); V(f'w{cn}',0,1,1)
    A=[];lo=[];hi=[]
    def add(coef,l,h):
        A.append(dict(coef));lo.append(l);hi.append(h)
    V_late=V
    M=3
    for i in range(n):
        x,y,d,p,r=[f'{nm}{i}' for nm in 'xydpr']
        add({x:1,d:1},-np.inf,1); add({y:1,d:1},-np.inf,1)
        add({f'tau{i}{ty}':1 for ty in TYPES},1,1)
        add({d:1},0,1-s-s*phi)
        corner={f'tau{i}{ty}':-B for ty in ['BL','BR','TR','TL']}
        cornerd={f'tau{i}{ty}':-DELTA for ty in ['BL','BR','TR','TL']}
        add({p:1,**cornerd},0,np.inf); add({r:1,**cornerd},0,np.inf)
        add({p:1,**corner},-np.inf,0); add({r:1,**corner},-np.inf,0)
        T=lambda ty: f'tau{i}{ty}'
        add({x:1,d:1,'bx':-1,T('L'):M},-np.inf,M)
        add({x:-1,'bx':1,T('R'):M},-np.inf,M-B)
        add({y:1,d:1,'by':-1,T('D'):M},-np.inf,M)
        add({y:-1,'by':1,T('U'):M},-np.inf,M-B)
        for cn,(h,v) in legs.items():
            add({p:1/h,r:1/v,T(cn):M},-np.inf,1+M)
        add({x:1,d:1,'bx':-1,p:-1,T('BL'):M},-np.inf,M); add({y:1,d:1,'by':-1,r:-1,T('BL'):M},-np.inf,M)
        add({x:-1,'bx':1,p:-1,T('BR'):M},-np.inf,M-B); add({y:1,d:1,'by':-1,r:-1,T('BR'):M},-np.inf,M)
        add({x:-1,'bx':1,p:-1,T('TR'):M},-np.inf,M-B); add({y:-1,'by':1,r:-1,T('TR'):M},-np.inf,M-B)
        add({x:1,d:1,'bx':-1,p:-1,T('TL'):M},-np.inf,M); add({y:-1,'by':1,r:-1,T('TL'):M},-np.inf,M-B)
        # certificate bounds (upper envelopes): U <= expr when available
        add({f'U{i}L':1,'bx':-1,p:-1,T('L'):M,T('BL'):M,T('TL'):M},-np.inf,M)
        add({f'U{i}R':1,'bx':1,p:-1,T('R'):M,T('BR'):M,T('TR'):M},-np.inf,M+1-B)
        add({f'U{i}D':1,'by':-1,r:-1,T('D'):M,T('BL'):M,T('BR'):M},-np.inf,M)
        add({f'U{i}U':1,'by':1,r:-1,T('U'):M,T('TL'):M,T('TR'):M},-np.inf,M+1-B)
    for (i,j) in pairs:
        z=[f'z{i}{j}_{k}' for k in range(4)]
        add({f'x{i}':1,f'd{i}':1,f'x{j}':-1,z[0]:M},-np.inf,M)
        add({f'x{j}':1,f'd{j}':1,f'x{i}':-1,z[1]:M},-np.inf,M)
        add({f'y{i}':1,f'd{i}':1,f'y{j}':-1,z[2]:M},-np.inf,M)
        add({f'y{j}':1,f'd{j}':1,f'y{i}':-1,z[3]:M},-np.inf,M)
        add({zz:1 for zz in z},1,4)
    # relation literal: (a before b in dir)
    def rel(a,b,dr):
        i,j=min(a,b),max(a,b); k=(0 if a==i else 1) if dr=='x' else (2 if a==i else 3)
        return f'z{i}{j}_{k}'
    for dr in 'xy':
        for a,b,cc in itertools.permutations(range(n),3):
            add({rel(a,b,dr):1,rel(b,cc,dr):1},-np.inf,1)
    target=2-s-s*phi
    CN=['BL','BR','TR','TL']
    if case=='corners3':
        for cn in CN: add({f'o{cn}':1,**{f'tau{i}{cn}':-1 for i in range(n)}},-np.inf,0)
        add({f'o{cn}':1 for cn in CN},3,4)
    if case=='multi':
        for cn in CN: add({f'w{cn}':2,**{f'tau{i}{cn}':-1 for i in range(n)}},-np.inf,0)
        add({f'w{cn}':1 for cn in CN},1,4)
    # balanced certificates
    for ch in itertools.product('LRDU',repeat=n):
        if ch.count('L')==ch.count('R') and ch.count('D')==ch.count('U'):
            add({f'U{i}{ch[i]}':1 for i in range(n)},target+eps,np.inf)
    if noguil:
        tol=1e-4
        for axis,base in [('x','bx'),('y','by')]:
            objs=[({f'{axis}{i}':1},{f'{axis}{i}':1,f'd{i}':1}) for i in range(n)]+[({base:1},{base:1,'_const':B})]
            for a,(La,Ra) in enumerate(objs):
                full=f'ng{axis}{a}'; V_late(full,0,1,1)
                lits=[full]
                # full=1 -> R_a >= 1 - tol
                add({**{k:v for k,v in Ra.items() if k!='_const'},full:-1},-np.inf if False else (1-tol-1)-Ra.get('_const',0),np.inf)
                for b,(Lb,Rb) in enumerate(objs):
                    if a==b: continue
                    z=f'nc{axis}{a}_{b}'; V_late(z,0,1,1); lits.append(z)
                    # z=1 -> L_b <= R_a - tol  and R_b >= R_a + tol
                    co={k:v for k,v in Lb.items()}
                    for k,v in Ra.items():
                        if k!='_const': co[k]=co.get(k,0)-v
                    co[z]=M; add(co,-np.inf,M-tol+Ra.get('_const',0)-Lb.get('_const',0))
                    co={k:v for k,v in Ra.items() if k!='_const'}
                    for k,v in Rb.items():
                        if k!='_const': co[k]=co.get(k,0)-v
                    co[z]=M; add(co,-np.inf,M-tol+Rb.get('_const',0)-Ra.get('_const',0))
                add({l:1 for l in lits},1,np.inf)
            # some object starts at 0
            st=[]
            for a,(La,Ra) in enumerate(objs):
                z=f'ns{axis}{a}'; V_late(z,0,1,1); st.append(z)
                co={k:v for k,v in La.items()}; co[z]=M; add(co,-np.inf,M+tol)
            add({l:1 for l in st},1,np.inf)
    if strips:
        sp=s*(1+phi); e=B-sp
        # four Theorem 1* strips: vertical [x0+e,x0+B], [x0,x0+sp]; horizontal same. Each must contain a blocked line.
        posl=[]
        for axis in 'xy':
            for j in range(5): posl.append((axis,'rel',j*e/4))
            posl += [(axis,'abs',0.0),(axis,'abs',1-sp),(axis,'rel',-sp),(axis,'rel',B)]
        for k,(axis,kind,off) in enumerate(posl):
            w=f'w{k}'; V_late(w,0,1)
            base='bx' if axis=='x' else 'by'
            if kind=='rel':
                add({w:1,base:-1},off,np.inf); add({w:1,base:-1},-np.inf,off+sp)
            else:
                add({w:1},off,off+sp)
            cov={}
            for i in range(n):
                q=f'{axis}{i}'; cb=f'cb{k}_{i}'; a1=f'ca{k}_{i}'; a2=f'cc{k}_{i}'; g=f'g{k}_{i}'
                V_late(cb,0,1,1); V_late(a1,0,1,1); V_late(a2,0,1,1); V_late(g,0,1)
                # cb=1 -> q <= w <= q+d
                add({q:1,w:-1,cb:M},-np.inf,M); add({w:1,q:-1,f'd{i}':-1,cb:M},-np.inf,M)
                # cb=0 -> w <= q (a1) or w >= q+d (a2)
                add({a1:1,a2:1,cb:1},1,3)
                add({w:1,q:-1,a1:M},-np.inf,M); add({q:1,f'd{i}':1,w:-1,a2:M},-np.inf,M)
                add({g:1,f'd{i}':-1},-np.inf,0); add({g:1,cb:-1},-np.inf,0)
                cov[g]=1
            add(cov,1-sp+eps,np.inf)
    if stacked:
        # stacked pair (a,b) in y (b above a): d_a+d_b<=1 ; replaces an (L,R) or (D,U) pair: other two need one balanced pair
        for (i,j) in pairs:
            rest=[k for k in range(n) if k not in (i,j)]
            for b1,b2 in [('L','R'),('R','L'),('D','U'),('U','D')]:
                # if i,j y-separated or x-separated, d_i+d_j<=1; cert: 1 + U_k b1 + U_l b2 <= target fails
                # encode: if z (any separation) then sum >= target  -> always true separation exists, so require
                add({f'U{rest[0]}{b1}':1,f'U{rest[1]}{b2}':1},target-1+eps,np.inf)
    Am=np.zeros((len(A),len(var)))
    for r_,coef in enumerate(A):
        for k,v in coef.items(): Am[r_,idx[k]]+=v
    A=Am
    cvec=np.zeros(len(var))
    for i in range(n): cvec[idx[f'd{i}']]=-1
    lb=np.array([v[0] for v in var]); ub=np.array([v[1] for v in var]); integ=np.array([v[2] for v in var])
    return cvec,LinearConstraint(np.array(A),lo,hi),integ,Bounds(lb,ub),idx,s,phi
def run(s,t,tl=120,stacked=False,case=None,noguil=False):
    cvec,cons,integ,bnd,idx,s,phi=build(s,t,stacked=stacked,case=case,noguil=noguil)
    r=milp(cvec,constraints=cons,integrality=integ,bounds=bnd,options={'time_limit':tl})
    if r.x is None: return None,r,idx
    return s-r.fun-(2-s*phi),r,idx
if __name__=='__main__':
    stacked=False; case=sys.argv[1]
    DELTA=float(sys.argv[2]) if len(sys.argv)>2 else 0.0
    globals()['DELTA']=DELTA
    NOG=len(sys.argv)>3 and sys.argv[3]=='noguil'
    for s in [0.05,0.15,0.3,0.45]:
        for t in [0.1,0.4,0.785,1.2]:
            g,r,idx=run(s,t,case=case if case!='all' else None,noguil=NOG)
            if g is None: print(s,t,'no layout escapes',r.status,r.message[:50],flush=True); continue
            ty=[ [k for k in TYPES if r.x[idx[f'tau{i}{k}']]>0.5][0] for i in range(4)]
            print(s,t,'escape: total-(2-s phi)=',round(g,5),'types',ty,'d',[round(r.x[idx[f'd{i}']],4) for i in range(4)],'status',r.status,flush=True)
