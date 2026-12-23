# Prepared by AI Assistant. Numerical scan of the sufficient conditions for the V3 families (open piece of 9.6).
import numpy as np
rng=np.random.default_rng(0); N=4_000_000
m=rng.uniform(1e-4,0.1,N); k=0.5-m+rng.uniform(0,1,N)*(1.5*m)
t=rng.uniform(0,1,N)**2*np.pi/4; phi=rng.uniform(0,1,N)*(np.pi/2-t)
st,ct=np.sin(t),np.cos(t); u=st+ct; T=st/ct
s,c=np.sin(phi),np.cos(phi); U=s+c; tp=s/c
sel=(k*(u-1)<m*s)&(phi>1e-6)&(t>1e-7)
m,k,t,phi,st,ct,u,T,s,c,U,tp=[x[sel] for x in (m,k,t,phi,st,ct,u,T,s,c,U,tp)]
beta=np.maximum(0,k-0.5+2*m); gam=beta+(1+m)/2*(1-2**-.5); G=gam*T
K=k*((u-1)-tp*(1-ct)); P=(1-s)*U/c; Q=(1-c)*(1-s)/c
print("samples",len(m))
print("(1) min (aU - G)/m:",((m*U-G)/m).min())
print("(2) min (aP + Ks - Gc)/m:",((m*P+K*s-G*c)/m).min())
print("(3) min (k(u-1) - G)/m:",((k*(u-1)-G)/m).min())
A1=-m*Q-K; B1=G-m*c; A2=m*P-K; B2=-(m*U-G)
A4=A2+B2*tp
print("(4) max Nr(tan phi)/m:",(A4/m).max(), " frac >0:",(A4>0).mean())
print("    B1<=0 frac:",(B1<=0).mean())
v=(m*P+K*s-G*c)/m; i=np.argsort(v)[:5]
for j in i: print("  (2) tight:",v[j],"m",m[j],"k",k[j],"t",t[j],"phi",phi[j],"pi/2-t",np.pi/2-t[j])
A3=A1+B1*tp; B3=m*(1-c)-k*(u-1)+G; B4=-m*(U-1)-(k*(u-1)-G)
seg2=(A4<=0)|((A3<=0)&((B3<=0)|(A4*B3<=A3*B4)))
print("seg2 covered fraction:",seg2.mean(), " uncovered:",(~seg2).sum())
print("  A3<=0 fraction among A4>0:",(A3[A4>0]<=0).mean())
w=np.where(A4>0, (A3*B4-A4*B3)/m**2, np.inf); print("  min crossing margin (A3B4-A4B3)/m^2 where A4>0 & B3>0:",w[(A4>0)&(B3>0)].min() if ((A4>0)&(B3>0)).any() else None)
print("  max A3/m where A4>0:",(A3/m)[A4>0].max())
sel2=(A4>0)&(B3>0); idx=np.where(sel2)[0]; ww=((A3*B4-A4*B3)/m**2)[idx]; o=idx[np.argsort(ww)[:4]]
for j in o: print("  crossing tight:",(A3[j]*B4[j]-A4[j]*B3[j])/m[j]**2,"m",m[j],"k",k[j],"t",t[j],"phi",phi[j],"pi/2-t",np.pi/2-t[j])
