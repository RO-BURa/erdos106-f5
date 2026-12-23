# Prepared by AI Assistant.
# Wall-pair test: two disjoint squares in [0,1]^2, both with bounding-box left edge within m of x = 0
# (one with bottom within m of y = 0, the other with top within m of y = 1), sides in [1/2-m, 1/2+m].
# Question: do their full vertical-chord ranges [x + k sin t, x + k cos t] always overlap?
import numpy as np
rng=np.random.default_rng(3); N=4_000_000
def verts(x,y,k,t,ty):
    s,c=np.sin(t),np.cos(t)
    # bounding box [x, x+k(s+c)] x [y, y+k(s+c)]
    bx=np.where(ty>0,x+k*s,x+k*c)    # bottom vertex x
    P=[(bx,y),(bx+np.where(ty>0,k*c,-k*s)+0*y,y+np.where(ty>0,k*s,k*c)),
       (np.where(ty>0,x+k*c,x+k*s),y+k*(s+c)),(x+0*y,y+np.where(ty>0,k*c,k*s))]
    # order: bottom, right/left..., fix to proper convex order below
    return P
def square_pts(x,y,k,t,ty):
    s,c=np.sin(t),np.cos(t); u=s+c
    if True:
        bot=(np.where(ty>0,x+k*s,x+k*c),y)
        top=(np.where(ty>0,x+k*c,x+k*s),y+k*u)
        lef=(x,np.where(ty>0,y+k*c,y+k*s))
        rig=(x+k*u,np.where(ty>0,y+k*s,y+k*c))
    return [bot,rig,top,lef]
def sep(A,B):
    # separating axis test for two convex quads given as lists of 4 (x,y) arrays; True if disjoint
    res=np.zeros(N,bool)
    for P in (A,B):
        for i in range(4):
            ex=P[(i+1)%4][0]-P[i][0]; ey=P[(i+1)%4][1]-P[i][1]; nx,ny=-ey,ex
            pa=np.stack([q[0]*nx+q[1]*ny for q in A]); pb=np.stack([q[0]*nx+q[1]*ny for q in B])
            res|=(pa.max(0)<=pb.min(0))|(pb.max(0)<=pa.min(0))
    return res
m=rng.uniform(0.0,0.0858,N)
k,kl=rng.uniform(0.5-m,0.5+m),rng.uniform(0.5-m,0.5+m)
t=rng.uniform(0,np.pi/4,N); tl=np.where(rng.uniform(size=N)<0.3,0,rng.uniform(0,np.pi/4,N))
x0,y0,x2,y2=(rng.uniform(0,1,N)*m for _ in range(4))
ty0,ty2=rng.choice([-1,1],N),rng.choice([-1,1],N)
ul=np.sin(tl)+np.cos(tl); u=np.sin(t)+np.cos(t)
inside=(x0+k*u<=1)&(y0+k*u<=1)&(x2+kl*ul<=1)&(y2+kl*ul<=1)
A=square_pts(x0,y0,k,t,ty0); B=square_pts(x2,1-y2-kl*ul,kl,tl,ty2)
ok=inside&sep(A,B)
over=np.minimum(x0+k*np.cos(t),x2+kl*np.cos(tl))-np.maximum(x0+k*np.sin(t),x2+kl*np.sin(tl))
print("feasible",int(ok.sum()),"band failures",int((ok&(over<0)).sum()))
i=np.argmin(np.where(ok,over,9)); print("min overlap",over[i],"m",m[i],"k,t,x0,y0",k[i],t[i],x0[i],y0[i],"kl,tl,x2,y2",kl[i],tl[i],x2[i],y2[i],ty0[i],ty2[i])
