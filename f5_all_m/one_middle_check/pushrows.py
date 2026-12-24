# the four rows "D is pushed to the right by P" on random real pairs P, D: P->D on y, d>Y1, disjoint, D to the right (normal nx>0, ny>=0)
import numpy as np
r=np.random.default_rng(2);N=6000000;h=np.pi/2
p,d=r.uniform(.05,.6,(2,N));t,g=r.uniform(0,h,(2,N));H=lambda z:np.cos(z)+np.sin(z)
near=r.random(N)<.3;t=np.where(near,r.choice([0,h],N)+r.normal(size=N)*.05,t).clip(0,h)
WP,WD=p*H(t),d*H(g);x0,y0=r.uniform(0,1,N)*(1-WP),r.uniform(0,1,N)*(1-WP);YD=(1-WD)*(1-r.uniform(0,1,N)**3*.6);Y1=1-y0-WP
def sup(X,Y,s,a,nx,ny):
    c,q=s*np.cos(a),s*np.sin(a);return np.maximum.reduce([(X+q)*nx+Y*ny,(X+q+c)*nx+(Y+q)*ny,(X+c)*nx+(Y+q+c)*ny,X*nx+(Y+c)*ny])
# put D in contact with P from the right: smallest XD such that an admissible normal separates
best=np.full(N,9.)
for w in(0,1):
    for k in range(4):
        an=(g if w else t)+k*h;nx,ny=np.cos(an),np.sin(an);ok=(nx>1e-6)&(ny>=-1e-12);x=(sup(x0,y0,p,t,nx,ny)+sup(0,YD,d,g,-nx,-ny))/np.where(ok,nx,1);best=np.where(ok,np.minimum(best,x),best)
XD=np.maximum(best,0)
ok=(XD+WD<=1)&(YD>=0)&(YD+WD-y0>=p+d)&(d>Y1)
c,s=np.cos(t),np.sin(t);T=np.tan(t);ov=d-Y1
a=(x0+p*c-(XD+WD-d))[ok].max();b=((d+x0+p*c+ov*T-1)[ok&(T<1e6)]).max();e=(x0+p*c-XD-.3003*d)[ok].max()
print('pairs',ok.sum(),'largest violation: V %.2e  L1 %.2e  V2 %.2e'%(a,b,e))
