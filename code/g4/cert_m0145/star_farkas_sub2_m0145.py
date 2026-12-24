# Prepared by AI Assistant. Sub-case 2 (B′_x < B_x) of (★): analytic region T_L ≤ 1 − 2 tan(t/2) plus Farkas boxes.
# Prepared by AI Assistant.
# Rigorous proof of (★) in sub-cases 1 and 2 of the double-notch case (e).
# Near the origin an explicit bound is used (regions R_A, R_B, checked in interval arithmetic);
# elsewhere a Farkas certificate is computed per (t, tL) box and verified with mpmath.iv.
import numpy as np
from scipy.optimize import linprog
from mpmath import iv
from collections import deque
iv.prec=80
ZB=[(0.3549,0.5726),(0.3549,0.5726),(0.0,0.145),(-0.145,0.145)]   # k, kl, m, d boxes (superset of the true ranges)
def rows(t,tl,sub,lib):
    sin,cos,tan=(np.sin,np.cos,np.tan) if lib=='np' else (iv.sin,iv.cos,iv.tan)
    s,c,T=sin(t),cos(t),tan(t); sl,cl,TL=sin(tl),cos(tl),tan(tl)
    one=1
    A=[];b=[]
    if sub==1:
        A.append([c+s-1+s*T, cl+sl-1-sl*T, -one, -T]); b.append(0)
        A.append([s, -sl, 0*s, -one]); b.append(0)
    else:
        A.append([c+s-1-s*TL, cl+sl-1+sl*TL, -one, TL]); b.append(0)
        A.append([-s, sl, 0*s, one]); b.append(0)
    A+=[[0*s,0*s,-one,one],[0*s,0*s,-one,-one],[-s,0*s,0*s,one],[0*s,-sl,0*s,-one]]; b+=[0,0,0,0]
    A.append([-one,-one,-one,0*s]); b.append(-1)
    A+=[[-one,0*s,-one,0*s],[one,0*s,-one,0*s],[0*s,-one,-one,0*s],[0*s,one,-one,0*s]]; b+=[-0.5,0.5,-0.5,0.5]
    A.append([-(1-c), -(sl-1/cl+1), one, 0*s]); b.append(0)          # violation: V >= 0
    # size facts under total > 2 (F5_PROOF.md section 4): |k - kL| <= m, k, kL <= (1 + m)/2, k + kL <= 1 (Lemma P)
    A+=[[one,-one,-one,0*s],[-one,one,-one,0*s],[one,0*s,-0.5*one,0*s],[0*s,one,-0.5*one,0*s],[one,one,0*s,0*s]]; b+=[0,0,0.5,0.5,1]
    # bottom and top pairs have common bands (section 5), so total <= 2 + m - L_b - L_t <= 2 + m - k(1/c - 1) - kL(1/cL - 1):
    # under total > 2, k(1/c - 1) + kL(1/cL - 1) < m   (version 3.8)
    A.append([1/c-1, 1/cl-1, -one, 0*s]); b.append(0)
    return A,b
def farkas(t,tl,sub):
    A,b=rows(t,tl,sub,'np'); A=np.array(A,float); b=np.array(b,float); n=len(b)
    # also include the z-box as rows so that the certificate may use them
    Zr=[];Zb=[]
    for j,(lo,hi) in enumerate(ZB):
        e=np.zeros(4); e[j]=1; Zr.append(e); Zb.append(hi); Zr.append(-e); Zb.append(-lo)
    A2=np.vstack([A,np.array(Zr)]); b2=np.concatenate([b,Zb])
    Aeq=np.vstack([A2.T,np.ones((1,len(b2)))]); beq=np.concatenate([np.zeros(4),[1.0]])
    r=linprog(b2,A_eq=Aeq,b_eq=beq,bounds=[(0,None)]*len(b2),method='highs')
    if r.status!=0 or r.fun>=0: return None
    return r.x
def verify(lam,tbox,lbox,sub):
    t=iv.mpf(list(tbox)); tl=iv.mpf(list(lbox))
    A,b=rows(t,tl,sub,'iv')
    Zr=[];Zb=[]
    for j,(lo,hi) in enumerate(ZB):
        e=[0,0,0,0]; e[j]=1; Zr.append(e); Zb.append(hi); e=[0,0,0,0]; e[j]=-1; Zr.append(e); Zb.append(-lo)
    A=A+Zr; b=b+Zb
    g=[iv.mpf(0)]*4; rhs=iv.mpf(0)
    for i,l in enumerate(lam):
        if l<=0: continue
        L=iv.mpf(float(l))
        for j in range(4): g[j]=g[j]+L*A[i][j]
        rhs=rhs+L*b[i]
    # feasible z gives  g.z <= rhs ; show  min_z g.z > rhs  over the z-box
    mn=iv.mpf(0)
    for j,(lo,hi) in enumerate(ZB):
        z=iv.mpf([lo,hi]); mn=mn+g[j]*z
    return mn.a>rhs.b
def near_origin_ok(tbox,lbox,sub):
    t=iv.mpf(list(tbox)); tl=iv.mpf(list(lbox))
    s,c,T=iv.sin(t),iv.cos(t),iv.tan(t); sl,TL=iv.sin(tl),iv.tan(tl)
    if sub==1:   # R_A: m + kl sL <= k c (1-T) with worst constants
        return (iv.mpf('0.145')+iv.mpf('0.5726')*sl-iv.mpf('0.3549')*c*(1-T)).b<=0
    else:        # R_B: s(1 - TL) - 2(1-c) >= 0
        # R_B in monotone form, s(1-TL)-2(1-c) = s[(1-TL)-2 tan(t/2)] >= 0
        return (1-iv.tan(iv.mpf(lbox[1]))-2*iv.tan(iv.mpf(tbox[1])/2)).a>=0
PI4=float((iv.pi/4).b)
for sub in (2,):   # sub-case 2 (B′_x < B_x); version 3.0 had a hand argument with an algebra slip here
    q=deque([((0.0,PI4),(0.0,PI4))]); n=0; bad=0; far=0; near=0
    while q:
        tb,lb=q.popleft(); n+=1
        if near_origin_ok(tb,lb,sub): near+=1; continue
        tc=(tb[0]+tb[1])/2; lc=(lb[0]+lb[1])/2
        lam=farkas(tc,lc,sub)
        if lam is not None and verify(lam,tb,lb,sub): far+=1; continue
        if max(tb[1]-tb[0],lb[1]-lb[0])<1e-4: bad+=1; print("stuck",sub,tb,lb); continue
        if tb[1]-tb[0]>=lb[1]-lb[0]:
            m_=(tb[0]+tb[1])/2; q.append(((tb[0],m_),lb)); q.append(((m_,tb[1]),lb))
        else:
            m_=(lb[0]+lb[1])/2; q.append((tb,(lb[0],m_))); q.append((tb,(m_,lb[1])))
    print("sub",sub,"boxes",n,"near-origin",near,"farkas",far,"stuck",bad,flush=True)
