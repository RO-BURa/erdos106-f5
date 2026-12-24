# real layouts: the boundary estimate behind the skeleton lemma.  neighbour R above P on the side where P's vertex is low:
#   (Y_R - v) + dip >= beta*cot(tau) ,  dip = r f(theta);  R below where the vertex is high: v-(Y_R+W_R)+dip >= beta*cot
import numpy as np,json,itertools,sys
R=json.load(open('reps.json'));n=0;w=9;dipmax=0
fphi=lambda x:min(np.sin(x)*(1-np.sin(x))/max(1e-12,np.cos(x)),1)
for f in('lay0.txt','lay1.txt'):
    for l in open(f):
        q=l.split()
        if len(q)<27:continue
        z=np.array(q[2:],float);E=[tuple(e) for e in R[int(q[0])]];C=z[:10].reshape(5,2);s=z[10:15];th=z[15:20];W=s*(np.abs(np.cos(th))+np.abs(np.sin(th)));lo=C-W[:,None]/2;sel=int(q[1]);
        pre=lambda m,a:any(b==m and x==a for _,b,x in E);suc=lambda m,a:any(b==m and x==a for b,_,x in E)
        ax={m:a for m in range(5) for a in(0,1) if pre(m,a) and suc(m,a)};mid=sorted(ax)
        ch=[(m,a,0) for m in mid for a,b,x in E if b==m and x==ax[m]]+[(m,b,1) for m in mid for a,b,x in E if a==m and x==ax[m]]
        for k,(m,r,sd) in enumerate(ch):
            zz=ax[m];ww=1-zz;c,sn=np.cos(th[m]),np.sin(th[m])
            if zz:c,sn=sn,c
            h,g=(c,sn) if sd==0 else (sn,c)      # height of the side vertex, slope of the edge above it = g/h , below h/g
            up=sel>>k&1;beta=s[r]-(lo[m,zz] if sd==0 else 1-lo[m,zz]-W[m]);v=lo[m,ww]+s[m]*h
            t=th[r];a,b=np.sin(t),np.cos(t);f=max(a*(1-a)/max(b,1e-12),b*(1-b)/max(a,1e-12))
            if up and h<=g:n+=1;w=min(w,(lo[r,ww]-v)+s[r]*f-beta*g/max(h,1e-12) if beta<=s[m]*h else 9)
            if not up and g<=h:n+=1;w=min(w,v-(lo[r,ww]+W[r])+s[r]*f-beta*h/max(g,1e-12) if beta<=s[m]*g else 9)
print("cases",n,"smallest slack of the estimate",w)
x=np.linspace(1e-6,np.pi/2-1e-6,100001);u=np.sin(x)+np.cos(x);phi=(u-1)**2/(2*u);f=np.sin(x)*(1-np.sin(x))/np.cos(x);print("max f^2/(2 phi)",(f*f/(2*phi)).max())
# (3) arithmetic of the four position pairs
T0=np.pi/128;a=T0;dip=np.sqrt(2*a*(.5+a/2));qm=(.5-1.5*a)*np.min((np.cos(np.linspace(1e-6,T0,1000))+np.sin(np.linspace(1e-6,T0,1000))-1)/np.linspace(1e-6,T0,1000));tn=np.tan(T0)/T0
X=np.linspace(-2*a,2*a,2001);N=tn*(a+dip);print("a",a,"dip",dip,"q/tau >=",qm,"near bound",N)
for nm,bR,bS in(('U,D',N+0*X,N+0*X),('D,D',N+tn*X,N+0*X),('U,U',N+0*X,N+tn*(a-X)),('D,U',N+tn*X,N+tn*(a-X))):
    r1=bS/(qm-bR);r2=(qm-bS)/bR   # failure needs tauP/tauQ < r1 and > r2
    print(nm,"largest r1/r2 (must be <1):",(r1/r2).max(),"min qm-bR",(qm-bR).min(),"min qm-bS",(qm-bS).min())
