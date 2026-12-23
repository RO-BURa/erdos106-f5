# Prepared by AI Assistant.
# Closed-form weight families for the open piece (F5_PROOF.md 9.6), evaluated on a grid.
# Region: k(u-1) < m sin(phi) (needed for D'(v) > 0), phi < pi/2 - t.
import numpy as np
def fams(m,k,t,phi,sg):
    s,c=np.sin(t),np.cos(t); u=s+c; T=s/c; sp,cp=np.sin(phi),np.cos(phi); tp=sp/cp; up=sp+cp
    beta=max(0.0,k-0.5+2*m); emax=(0.5+m)*(1-np.cos(np.pi/4))
    E1=max(sg*emax*T if sg>=1 else 0.0, 0.0)      # e(1[sg>=1] - sg(1-T)) <= this
    K=k*((u-1)-tp*(1-c))                           # >= 0
    out=[]
    if sg<=tp:
        top=-m*(1-cp)*(1-sp)/cp - sg*m*cp - K + sg*beta*T + E1
        r=m*(1-sp)*(1+tp) - sg*m*up - K + sg*beta*T + E1
        out=[top/(1+tp), r/(1+tp)]
    else:
        Kp=k*((u-1)*(1+sg)-s*tp)
        top=m*(sg*(1-cp)-(1-cp+sp*cp)/cp) - Kp + sg*beta*T + E1
        r=m*(1-sp-sp*tp-sg*(up-1)) - Kp + sg*beta*T + E1
        out=[top/(1+sg), r/(1+sg)]
    return min(out)
m_list=np.linspace(0.0,0.0858,8)[1:]
worst=-9; nbad=0; n=0
for m in m_list:
  for k in np.linspace(0.5-m,0.5+m,7):
    for t in np.linspace(1e-4,0.3,80):
      s,c=np.sin(t),np.cos(t); u=s+c
      for phi in np.linspace(1e-3,np.pi/2-t-1e-6,120):
        if k*(u-1)>=m*np.sin(phi): continue
        for sg in np.concatenate([np.linspace(0,3,61),[4,6,10,30,100,1e3]]):
          v=fams(m,k,t,phi,sg); n+=1
          if v>0: nbad+=1
          if v>worst: worst=v; arg=(m,k,t,phi,sg)
print("points",n,"bad",nbad,"max family bound",worst,arg)
