# Prepared by AI Assistant.
# Check of the support-function formula: the largest square of orientation phi in a triangle has side
#   a_max(phi) = 2*Area / F(phi),  F(phi) = sum_i l_i * (|cos(al_i - phi)| + |sin(al_i - phi)|)/2,
# (l_i side lengths, al_i outward normal angles), compared with an LP; and of the wall-triangle lemma:
# for wall angles with th_b + th_t <= arctan 2 the minimum of F over the three kinks is at the wall orientation.
import numpy as np
from scipy.optimize import linprog
def cr(a,b): return a[0]*b[1]-a[1]*b[0]
def amax_lp(P,phi):
    U=np.array([[-.5,-.5],[.5,-.5],[.5,.5],[-.5,.5]]); R=np.array([[np.cos(phi),-np.sin(phi)],[np.sin(phi),np.cos(phi)]]); U=U@R.T
    A=[];b=[]
    for i in range(3):
        e=P[(i+1)%3]-P[i]; n=np.array([e[1],-e[0]]); n/=np.linalg.norm(n); h=n@P[i]
        for v in U: A.append([n@v,n[0],n[1]]); b.append(h)
    r=linprog([-1,0,0],A_ub=A,b_ub=b,bounds=[(0,None),(None,None),(None,None)]); return r.x[0]
def Fphi(P,phi):
    F=0
    for i in range(3):
        e=P[(i+1)%3]-P[i]; l=np.linalg.norm(e); n=np.array([e[1],-e[0]])/l; al=np.arctan2(n[1],n[0])-phi
        F+=l*(abs(np.cos(al))+abs(np.sin(al)))/2
    return F
def amax_F(P,phi): return abs(cr(P[1]-P[0],P[2]-P[0]))/Fphi(P,phi)
rng=np.random.default_rng(0); err=0
for _ in range(300):
    P=rng.uniform(0,1,(3,2))
    if cr(P[1]-P[0],P[2]-P[0])<0: P=P[[0,2,1]]
    phi=rng.uniform(0,np.pi/2); err=max(err,abs(amax_lp(P,phi)-amax_F(P,phi)))
print("max |LP - 2A/F| over 300 random triangles:",err)
# wall triangle: wall side on x=0 from (0,0) to (0,1); apex angles th_b at (0,0), th_t at (0,1)
worst=9
for tb in np.linspace(0.01,np.arctan(2)-0.01,120):
    for tt in np.linspace(0.01,np.arctan(2)-tb,120):
        cb,ct=1/np.tan(tb),1/np.tan(tt); xa=1/(cb+ct); P=np.array([[0,0],[xa,xa*cb],[0,1]])
        if cr(P[1]-P[0],P[2]-P[0])<0: P=P[[0,2,1]]
        kinks=[]
        for i in range(3):
            e=P[(i+1)%3]-P[i]; kinks.append(np.arctan2(e[1],e[0])%(np.pi/2))
        F0=Fphi(P,0.0); worst=min(worst,min(Fphi(P,k) for k in kinks)-F0+0)  # >= 0 means wall orientation is best
        grid=min(Fphi(P,p) for p in np.linspace(0,np.pi/2,721))
        worst=min(worst,grid-F0)
print("min over th_b+th_t<=arctan2 of (min F - F(0)):",worst,"(>= -1e-12 means the axis square is largest)")
