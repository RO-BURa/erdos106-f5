# layouts -> skeleton coordinates, found from the coordinates only (no class numbers); also tests S7 directly
import numpy as np,itertools
L=[]
for f in('../second_route/order_check/lay0.txt','../second_route/order_check/lay1.txt'):
    for l in open(f):
        q=l.split()
        if len(q)>=27:L.append(np.array(q[2:27],float))
base=[(0,1,0),(1,3,0),(0,2,0),(2,4,0),(1,2,1),(3,4,1)];n=0;out=open('skellay.txt','w');s7=-9;cnt=0
phi=lambda u:(u-1)**2/(2*u)
for z in L:
    c0=z[:10].reshape(5,2);s=z[10:15];t0=z[15:20]%(np.pi/2);H=np.cos(t0)+np.sin(t0);hit=False
    for sw in(0,1):
        for fx in(0,1):
            for fy in(0,1):
                c=c0.copy();t=t0.copy()
                if sw:c=c[:,::-1].copy();t=np.pi/2-t
                if fx:c[:,0]=1-c[:,0];t=np.pi/2-t
                if fy:c[:,1]=1-c[:,1];t=np.pi/2-t
                W=s*H;e=lambda a,b,k:c[b,k]+W[b]/2-(c[a,k]-W[a]/2)>=s[a]+s[b]-1e-9
                Ed=np.array([[[a!=b and e(a,b,k) for k in(0,1)] for b in range(5)] for a in range(5)])
                if not(sw or fx or fy):   # S7 on every path of the layout, both axes
                    for k in(0,1):
                        for a,p,r in itertools.permutations(range(5),3):
                            if Ed[a,p,k] and Ed[p,r,k]:
                                u=H[p];g=min(s[a],s[r])-s[p]*(u-1);sg=min(np.sin(t[p]),np.cos(t[p]))
                                if g>=0:
                                    for q in range(5):
                                        if q!=p:cnt+=1;s7=max(s7,s[p]*(1+phi(u))+s[q]*(1+phi(H[q]))+sg/u*min(s[p]*sg,g)-1)
                for o in itertools.permutations(range(5)):
                    if all(Ed[o[a],o[b],k] for a,b,k in base):
                        i=list(o);hit=True;out.write('0 0 '+' '.join(repr(float(v)) for v in np.concatenate([c[i].ravel(),s[i],t[i],H[i]]))+'\n')
    n+=hit
print('layouts',len(L),'with the skeleton',n,'| S7 cases',cnt,'max of lhs-1: %.3e'%s7,'| max total',max(z[10:15].sum() for z in L))
