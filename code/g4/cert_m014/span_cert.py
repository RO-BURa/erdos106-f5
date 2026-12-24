# Prepared by AI Assistant.
# Certificate for "no big square spans an axis" when 0.13288 <= m <= MT (below 0.13288 the hand argument of
# F5_PROOF.md section 4 applies). Assume total > 2 and a big square P (side p in (1/2 - m, (1+m)/2), type '+', tilt t)
# has x-window [x_lo, x_lo + w], w = p(s + c), with x_lo < m and x_lo + w > 1 - m; y-window [y_lo, y_lo + w].
# The other three big squares lie above or below P; with up/dn the areas available above/below (including wall strips
# down to depth dip = m^2/sqrt((1/2-m)^2 - m^2)) and cap_up/cap_dn the Lemma-T capacities over upward/downward
# directions (closed forms), the certificate checks for each side S with area A and the other side's capacity co:
#     A < max(1 - 2m, 2 - m - p - min((1+m)/2, co))^2 / 2     (two big squares on side S, one on the other side)
#     A < max(3(1/2 - m), 2 - m - p)^2 / 3                    (three big squares on side S)
# Variables (p, t, x_lo, y_lo, m), all as boxes; mpmath iv with outward rounding. Usage: MT part nparts
from mpmath import iv
from collections import deque
import sys
iv.prec=64
MT=sys.argv[1]; PART=int(sys.argv[2]); NP=int(sys.argv[3])
import math
ML=iv.mpf('0.13288'); MH=iv.mpf(MT); PI4=math.nextafter(float((iv.pi/4).b),1.0)   # just above pi/4
def I(x): return iv.mpf(list(x))
def imax(a,b): return iv.mpf([max(a.a,b.a),max(a.b,b.b)])
def imin(a,b): return iv.mpf([min(a.a,b.a),min(a.b,b.b)])
ZERO=iv.mpf(0); ONE=iv.mpf(1)
def status(b):
    p,t,xlo,ylo,m=(I(x) for x in b)
    s,c=iv.sin(t),iv.cos(t); u=s+c; w=p*u
    if p.b<=(ONE/2-m).a or p.a>=((1+m)/2).b: return 'out'
    if w.b<=(1-2*m).a or w.a>1: return 'out'
    if xlo.a>=m.b or (xlo+w).b<=(1-m).a or (xlo+w).a>1 or (ylo+w).a>1: return 'out'
    dip=m*m/iv.sqrt((ONE/2-m)**2-m*m)
    Ly=ylo+p*c; Ry=ylo+p*s; Ty=ylo+w; By=ylo; xhi=xlo+w; Tx=xlo+p*c; Bx=xlo+p*s
    intTop=(p*c)*(Ly+Ty)/2+(p*s)*(Ty+Ry)/2          # Tx - xlo = pc, xhi - Tx = ps
    intBot=(p*s)*(Ly+By)/2+(p*c)*(By+Ry)/2          # Bx - xlo = ps, xhi - Bx = pc
    up=xlo*(1-imax(ZERO,Ly-dip))+(1-xhi)*(1-imax(ZERO,Ry-dip))+(w-intTop)
    dn=xlo*imin(ONE,Ly+dip)+(1-xhi)*imin(ONE,Ry+dip)+intBot
    capDL=(c*xlo+s*ylo+p*c*s)/u; capDR=(s*(1-xlo-p*s)+c*ylo)/u
    capUL=(s*xlo+c*(1-ylo-p*c))/u; capUR=(c*(1-xlo-p*c)+s*(1-ylo-w))/u
    half=(1+m)/2
    cdn=imin(half,imax(capDL,capDR)); cup=imin(half,imax(capUL,capUR))
    n3=imax(3*(ONE/2-m),2-m-p)
    for A,co in ((up,cdn),(dn,cup)):
        n2=imax(1-2*m,2-m-p-co)
        if (A-n2**2/2).b>=0 or (A-n3**2/3).b>=0: return 'split'
    return 'ok'
# initial boxes: t split into NP parts
t0=PART*PI4/NP; t1=(PART+1)*PI4/NP
q=deque([((float((ONE/2-MH).a)-1e-9,float(((1+MH)/2).b)+1e-9),(t0,t1),(0.0,float(MH.b)),(0.0,2*float(MH.b)),(float(ML.a),float(MH.b)))])
W=[4,1,4,4,20]; n=ok=out=stuck=0
while q:
    b=q.pop(); n+=1; st=status(b)
    if st=='ok': ok+=1; continue
    if st=='out': out+=1; continue
    ws=[(b[i][1]-b[i][0])*W[i] for i in range(5)]
    i=ws.index(max(ws))
    if max(ws)<1e-7: stuck+=1; print('stuck',b,flush=True); continue
    mid=(b[i][0]+b[i][1])/2
    for h in ((b[i][0],mid),(mid,b[i][1])):
        nb=list(b); nb[i]=h; q.append(tuple(nb))
    if n%200000==0: print('progress',n,len(q),flush=True)
    if n>30_000_000: print('too many'); break
print('part',PART,'of',NP,'m in [0.13288,',MT,'] boxes',n,'ok',ok,'out',out,'stuck',stuck,'unprocessed',len(q),'ALL OK' if stuck==0 and not q else 'FAIL',flush=True)
