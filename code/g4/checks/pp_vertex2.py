# Prepared by AI Assistant.
# Same as pp_vertex.py but with line slopes sigma (below C) and sigma' (above C) in [0, inf),
# parametrised by angles in [0, pi/2).
import numpy as np
def verts(phi):
    c,s=np.cos(phi),np.sin(phi)
    V=np.array([[0,0],[c,s],[c-s,s+c],[-s,c]]); V[:,0]-=V[:,0].min(); return V
A=np.tan(np.linspace(0,np.pi/2,201)[:-1])
worst=9
for phi in np.linspace(0,np.pi/2,361)[:-1]:
    V=verts(phi)
    top=(V[:,1][None,:]+A[:,None]*V[:,0][None,:]).max(1)   # for each sigma'
    bot=(V[:,1][None,:]-A[:,None]*V[:,0][None,:]).min(1)   # for each sigma
    val=top[None,:]-bot[:,None]-(1+np.maximum(A[:,None],A[None,:]))
    i=np.unravel_index(val.argmin(),val.shape)
    if val[i]<worst: worst=val[i]; arg=(phi,A[i[0]],A[i[1]])
print("min margin",worst,"at phi, sigma, sigma'",arg)
