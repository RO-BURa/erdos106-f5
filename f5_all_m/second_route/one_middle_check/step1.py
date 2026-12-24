# step 1 of N31 on random real pairs A, D with a steep separating line (D on the wall side, above): (M) or (E) or d <= sqrt2 X
import numpy as np
r=np.random.default_rng(4);N=4000000;h=np.pi/2
a,d=r.uniform(.05,1,(2,N));A,G=r.uniform(0,h,(2,N));H=lambda z:np.cos(z)+np.sin(z)
def cor(X,s,z):
    c,q=s*np.cos(z),s*np.sin(z);return np.array([X+q,X+q+c,X+c,X+0*c]),np.array([0*c,q,q+c,c])
X=r.uniform(0,1,N)**2*.6*(r.random(N)<.8);xa,ya=cor(X,a,A)
w=r.random(N)<.5;z=np.where(w,A,G);ok=(np.tan(z)>=1);nx,ny=-np.sin(z),np.cos(z)   # normal of the upper left / lower right edge
x0,y0=cor(0*X,d,G);XD=r.uniform(0,1,N)*.3*(r.random(N)<.7);sA=(xa*nx+ya*ny).max(0);mD=(x0*nx+y0*ny).min(0)
YD=(sA-mD-XD*nx)/np.maximum(ny,1e-9);ok&=ny>1e-3;top=YD+d*H(G)      # measured from the bottom of A's box; 1-Y >= top
m=np.maximum(np.cos(A),np.sin(A));t=np.tan(A)
M=2*d+m*a-X-top;E=np.where(t>=1,(1+t)*d+a*np.cos(A)-t*X-top,9);v=np.minimum(np.minimum(M,E),d-2**.5*X)
print('pairs',ok.sum(),'largest min(M,E,d-sqrt2 X), must be <= 0: %.2e'%v[ok].max())
