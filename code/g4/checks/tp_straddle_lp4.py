# Prepared by AI Assistant.
# Open sub-case of F5_PROOF.md 9.6 with every LT type (numerical LP scan).
# LB type '-', C straddles Tp, D'_LB(v) > 0, C's right edge angle phi < pi/2 - t; RB of side b and tilt tau.
#  V3 (LT '+', or LT '-' in its cases (a)/(c)): D'_LT(xi) - L_r <= (L_t - xi) sigma' + b(1 - cos tau)
#  V2 (LT '-' in its case (b), paired with RB): D'_LT(xi) <= (Ld2 - xi) sigma', and (I_d) uses both diagonal losses.
import numpy as np, sys
TRIPLE=True
from scipy.optimize import linprog
def maxD(m,k,t,phi,sg,b,tau,variant):
    s,c=np.sin(t),np.cos(t); u=s+c; T=s/c; sp,cp=np.sin(phi),np.cos(phi); tp=sp/cp
    cb=np.cos(tau)
    Lb_off=k*(u-1)-max(0.0,m+k*c-b*cb)*T+b*(1/cb-1)       # L_b - x0 >= this  ((P-') with Delta_b <= m + kc - b c')
    A=[];B=[]
    def le(coef,rhs): A.append(coef); B.append(rhs)
    # variables: D, x0, vx, g, L (L_t in V3, Ld2 in V2)
    le([0,0,-1,0,0],-m*sp); le([0,-1,1,0,0],k*s); le([0,1,-1,0,0],m*cp-k*s)
    le([0,-tp,tp,1,0],-k*(u-1)+tp*k*s); le([0,0,0,-1,0],0)
    if TRIPLE: le([0,0,0,1,0],m*min(cp,sp)+k*(1-c))   # otherwise the row y = Y through C, LB, RT closes it (triple)
    if variant==3:
        le([1,1,0,0,0],m-k*(u-1))                    # (I_RT)
        le([1,1,0,0,1],m-Lb_off)                     # (I): D <= m - L_b - L_t
        extra=b*(1-cb) if sg>=1 else 0.0   # an LT of type - has line slope >= cot t_L >= 1
    else:
        le([1,1,0,0,1],m-k*(u-1))                    # (I_d): D <= m - L_{LB,RT} - L_{LT,RB}
        le([1,1,0,0,0],m-Lb_off)                     # (I): D <= m - L_b   (L_t >= 0)
        extra=0.0
    for dx,dy in ((0,0),(m*cp,m*sp),(m*(cp-sp),m*(sp+cp)),(-m*sp,m*cp)):
        le([1,0,sg,-1,-sg],m-dy-dx*sg+extra)
    r=linprog([-1,0,0,0,0],A_ub=A,b_ub=B,bounds=[(None,None),(0,m),(0,None),(None,None),(0,None)],method='highs')
    if r.status==2: return None
    return -r.fun
if __name__=='__main__':
    m=0.0858
    for variant in (3,2):
        worst=-9; n=0
        for k in (0.4142,0.5858):
          for b in (0.4142,0.5858):
            for tau in (0.0,0.3,0.6,np.pi/4):
              for t in np.linspace(1e-3,0.25,25):
                for phi in np.linspace(1e-3,np.pi/2-t-1e-3,30):
                  for sg in (0,0.2,0.5,1,1.5,2,3,5,10,100):
                    v=maxD(m,k,t,phi,sg,b,tau,variant)
                    if v is None: continue
                    n+=1
                    if v>worst: worst=v; arg=(k,b,tau,t,phi,sg)
        print("variant",variant,"points",n,"max D (need <= 0):",worst,arg,flush=True)
