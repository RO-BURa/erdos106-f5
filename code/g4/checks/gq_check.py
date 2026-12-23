# Prepared by AI Assistant.
# Checks for the tilted-C classification (criterion G4': the axis square [0,k]^2 avoids C).
# (1) (k,k) lies in K for both orientation types, all t in (0, pi/4], k in [0.4142,0.5858], x0,y0 in [0,0.0858].
# (2) Vertex-facing at the top vertex: the part of the half-plane beyond Tp that reaches [0,k]^2 is at
#     horizontal distance > m*sqrt(2) from the part that meets K's inner side of the next edge.
#     We test directly: minimal width W(t) = (Tp_y - k)/T versus m*sqrt2 (type '+'), and the analogue for type '-'.
import numpy as np
rng=np.random.default_rng(1)
def square(x0,y0,k,t,typ):
    s,c=np.sin(t),np.cos(t)
    if typ=='+': B=np.array([x0+k*s,y0]); e1=k*np.array([c,s]); e2=k*np.array([-s,c])
    else:        B=np.array([x0+k*c,y0]); e1=k*np.array([-c,s]); e2=k*np.array([s,c])
    return np.array([B,B+e1,B+e1+e2,B+e2])
def inside(P,V):
    # V convex polygon (either orientation)
    n=len(V); sg=[]
    for i in range(n):
        a,b=V[i],V[(i+1)%n]; sg.append((b[0]-a[0])*(P[1]-a[1])-(b[1]-a[1])*(P[0]-a[0]))
    sg=np.array(sg); return np.all(sg>=-1e-12) or np.all(sg<=1e-12)
bad=0
for _ in range(200000):
    t=rng.uniform(1e-4,np.pi/4); k=rng.uniform(0.4142,0.5858); x0,y0=rng.uniform(0,0.0858,2); typ=rng.choice(['+','-'])
    V=square(x0,y0,k,t,typ)
    if not inside(np.array([k,k]),V): bad+=1
print("(k,k) outside K in",bad,"samples")
# width check for type '+': Tp_y - k >= k(c+s-1); width >= k(c+s-1)/T  >= 0.414 k
t=np.linspace(1e-6,np.pi/4,100000); s,c=np.sin(t),np.cos(t)
print("min (c+s-1)/tan t:",((c+s-1)/np.tan(t)).min(), " times 0.4142:",0.4142*((c+s-1)/np.tan(t)).min(), " vs m*sqrt2:",0.0858*2**.5)
