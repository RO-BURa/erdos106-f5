# LP check of the Corner Lemma over the 81 separation-type patterns (H, V, D per corner) on a tilt grid.
# Corner Lemma (C + four axis squares at the unit-square corners). For each corner the separating normal (from the
# corner into C) is H (horizontal axis), V (vertical axis) or D (normal of C's edge facing that corner). For every
# type pattern and tilt t, maximise d + a + b + c + e by LP. Prepared by AI Assistant.
import numpy as np, itertools
from scipy.optimize import linprog
def uu(a): return abs(np.cos(a))+abs(np.sin(a))
CORN={'A':((0,0),(1,1)),'B':((1,0),(-1,1)),'C':((0,1),(1,-1)),'E':((1,1),(-1,-1))}
def mdir(q,typ,t):
    P,s=CORN[q]
    if typ=='H': return np.array([s[0],0.])
    if typ=='V': return np.array([0.,s[1]])
    return {'A':np.array([np.cos(t),np.sin(t)]),'B':np.array([-np.sin(t),np.cos(t)]),
            'C':np.array([np.sin(t),-np.cos(t)]),'E':-np.array([np.cos(t),np.sin(t)])}[q]
def lp(pattern,t):
    # vars zx zy d a b c e
    A=[];b=[]; u=uu(t)
    for r,h in [([-1,0,u/2],0),([1,0,u/2],1),([0,-1,u/2],0),([0,1,u/2],1)]: A.append(r+[0]*4); b.append(h)
    for i,j in itertools.combinations(range(4),2):
        r=[0]*7; r[3+i]=1; r[3+j]=1; A.append(r); b.append(1)
    for i,(q,typ) in enumerate(zip('ABCE',pattern)):
        m=mdir(q,typ,t); P=np.array(CORN[q][0]); th=np.arctan2(m[1],m[0]); um=uu(th)
        # k*um <= m.z - m.P - (d/2) u(th - t)
        r=[-m[0],-m[1],uu(th-t)/2,0,0,0,0]; r[3+i]=um; A.append(r); b.append(-m@P)
    res=linprog([0,0,-1,-1,-1,-1,-1],A_ub=A,b_ub=b,bounds=[(0,1),(0,1),(0,None)]+[(0,None)]*4,method='highs')
    return -res.fun, res.x
if __name__=="__main__":
  worst={}
  for pat in itertools.product('HVD',repeat=4):
      best=-1
      for t in np.linspace(0,np.pi/2,181)[:-1]:
          v,x=lp(pat,t)
          if v>best: best=v; bx=(t,x)
      worst[''.join(pat)]=(best,bx)
  vals=sorted(worst.items(),key=lambda kv:-kv[1][0])
  for k,(v,(t,x)) in vals[:12]: print(k,round(v,9),'t',round(t,3),'x',np.round(x,3))
  print('max over patterns',vals[0][1][0])
