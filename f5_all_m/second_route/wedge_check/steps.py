# every numbered numerical claim of LEMMAS_wedge.md, on dense grids
import numpy as np
g=2**.5-1;ok=lambda n,v,b,ge=True:print(f"{'ok ' if (v>=b if ge else v<=b) else 'BAD'} {n}: {v:.4f} {'>=' if ge else '<='} {b}")
w=np.linspace(0,g,1001);k=w*(w+2)/(2*(1+w));ph=w*w/(2*(1+w));om=lambda x:(1+2*x-x*x)/2;it=lambda x:(1-x*x)/(2*x)
t=np.linspace(1e-6,np.pi/2-1e-6,400001);c,s=np.cos(t),np.sin(t);T=s/c;q=c+s-1;x=np.linspace(1e-4,1,20001)
ok("k",k.max(),.35356,False);ok("2w/(2-w^2)",(2*w/(2-w*w)).max(),.4531,False);ok("s at T=.52",.52/np.hypot(1,.52),.4613)
ok("1-c tan(t/2)",(1-c*np.tan(t/2)).min(),.6997);ok("identity s+q/T-q",-np.abs(s+q/T-q-1+c*np.tan(t/2)).max(),-1e-9)
ok("2x^2(1-x)/(1+x^2)",(2*x*x*(1-x)/(1+x*x)).max(),.2118,False);ok("omega+1/tau",(om(x)+it(x)).min(),1-1e-12)
m=T<=.52;ok("K-(1/T+1)",((1+s)*(1/T+2+T)-1/T-1)[m].min(),2-1e-5);B=1/T-1-2*s;ok("B",B[m].min(),0);ok("T(1+s)",(T*(1+s))[m].max(),1,False)
sg=np.linspace(1e-4,.4613,700);cg=np.sqrt(1-sg**2);Bg=cg/sg-1-2*sg
def d8(S,X):
    i=(sg>=S[0])&(sg<=S[1]);X=np.linspace(*X,2000)[None];a=sg[i][:,None];b=Bg[i][:,None];de=(1-X)**2/2;return (2*om(X)*a*(b+2*it(X))-(1+a*de)**2).min()
ok("(8) s<=.15 x>=.3",d8((0,.15),(.3,1)),1e-9);ok("(8) s<=.15 x<.3",d8((0,.15),(1e-4,.3)),1e-9);ok("(8) .15..285",d8((.15,.285),(1e-4,1)),1e-9);ok("(8) s>=.285 x<.33",d8((.285,.4613),(1e-4,.33)),1e-9)
X=np.linspace(1e-3,1-1e-6,3000);ok("omega/(tau delta)",(om(X)*it(X)/((1-X)**2/2)).min(),3);ok("omega/tau x<.33",(om(X)*it(X))[X<.33].min(),1.04);ok("omega(.33)",om(.33),.775)
a=sg[(sg>=.285)][:,None];X2=np.linspace(.33,1,2000)[None];ok("vertex case",(2*om(X2)*a/g-1-a*(1-X2)**2/2).min(),1e-9)
f=g*g/(sg/cg)+1.65685*sg-1;ok("f",f[sg>=.285].min(),.037);ok("f formula",-np.abs(g*g*Bg-2*g+2*sg-(g*g*cg/sg+(2-2*g*g)*sg-g*g-2*g)).max(),-1e-9);ok("2-2g^2",2-2*g*g,1.6568)
y=np.linspace(1e-4,.999,5000);ok("rest",(2*g*g*y*(2-y)/(2*(1-y))-.6525*y*y).min(),0)
Tg=np.linspace(1e-3,.52,300)[:,None,None];sG=Tg/np.sqrt(1+Tg**2);xg=np.linspace(1e-3,1,300)[None,:,None];wg=np.linspace(0,g,200)[None,None]
Q=wg**2*(om(xg)*(1/Tg+1)-2-2*sG+(1+sG)*(1/Tg+2+Tg)*it(xg))-2*wg*(1+sG-om(xg)*sG)+2*om(xg)*sG;lo=wg**2*(1/Tg-1-2*sG+2*it(xg))-2*wg*(1+sG*(1-xg)**2/2)+2*om(xg)*sG
ok("Q>0",Q.min(),1e-9);ok("Q>=(7)",(Q-lo).min(),-1e-9);ok("(7)>0",(lo/sG).min(),1e-3)
m=(T>=.52)&(T<=1);ok("q",q[m].min(),.348);ok("q/s",(q/s)[m].min(),.5857);ok("omega(.3)",om(.3),.755-1e-9);ok("1/tau(.3)",it(.3),1.51)
m=T>=1;ok("s+q/T",(s+q/T)[m].min(),1-1e-9);ok("(1+T)q",((1+T)*q)[m].min(),.5857);ok("omega(.235)",om(.235),.7071);ok("1/tau(.235)",it(.235),2.01);ok("2k-4.02phi",(2*k-4.02*ph).max(),.47,False)
xx=lambda tau:(-1+np.sqrt(1+tau*tau))/tau;ok("omega tau=5.65",om(xx(5.65)),.98);ok("omega tau=2",om(xx(2)),.9269)
# whole of (G) by random search incl. all constraints, m=1
r=np.random.default_rng(0);N=20000000;mn=9
for _ in range(6):
    t=np.arctan(np.exp(r.uniform(-7,7,N//6)));n=len(t);c,s=np.cos(t),np.sin(t);T=s/c;q=c+s-1;w=r.uniform(0,g,n)*r.uniform(0,1,n)**.3;p=w*w/(2*(1+w));kk=w*(w+2)/(2*(1+w));d=np.exp(r.uniform(-4,2.5,n));be=q*r.uniform(0,1,n);X=be*r.uniform(0,1,n)*(r.random(n)<.7);L=np.maximum(X,d*p);v=L<=be
    a=np.maximum(s+be/T+d*p,d-1);R=(1+T)*(q-be+L)+be/T+d*p;xr=r.uniform(0,1,n)**.5;G=om(xr)*a+R*it(xr)-X-d*kk;mn=min(mn,(G/a)[v].min())
print("random (G)/a minimum",mn)
