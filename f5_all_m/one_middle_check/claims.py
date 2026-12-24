import numpy as np
x=np.linspace(np.pi/4,np.pi/2-1e-6,200001);c,s=np.cos(x),np.sin(x);t=s/c;r2=2**.5
phi=lambda u:(u-1)**2/(2*u);uA=c+s
# (E)+(ii)
v=(1-c)+s*phi(uA)/np.maximum(s-c,1e-12);print('E-ii: min 1-c+s phi/(s-c) =',v[1:].min(),'need >= .4142/.7 =',.41422/.7)
print('E-ii: lower bound for p if a<.7p:',(s/(s*(.7+r2)+c*(1.7-r2)+.7*c*(s-c))).min(),' upper bound for p:',1/(2*(2-r2+phi(r2))+r2))
print('   k(1+rho)-.7(s-c) >= 2k :',(.6464*(t-1)-.7*(s-c)).min())
th=np.linspace(1e-6,np.pi/2-1e-6,400001);C,S=np.cos(th),np.sin(th);m=np.maximum(C,S)
print('u+m-2 min',(C+S+m-2).min(),' D-edge 2s+c (s>=c) min',(2*s+c).min())
# (M)+(i), bottom vertex left of P: kap and the final inequality
A=C+S-1;kap=np.where(S<=C,2*C*np.tan(th/2),(1-S)*(1+S/C));rhs=np.where(S<=C,1+S-C,1.)
T=np.sqrt(1/kap**2-1);print('M-i: kappa max',kap.max(),'min of A*T+kappa-rhs',(A*T+kap-rhs).min(),' kappa^2<=A*(...) monotone check',end=' ')
mn=9
for f in np.linspace(.01,1,100):
    y=f*kap;mn=min(mn,(A*np.sqrt(1/y**2-1)+y-rhs).min())
print(mn)
# (E)+(i), bottom vertex left of P
kE=(3*c+s-2)/(2*c);ok=kE>0;g=1.5+s-c-t/2;mn=9;mt=9
for f in np.linspace(.01,1,200):
    y=f*kE[ok];TT=np.sqrt(1/y**2-1);mn=min(mn,((uA-1)[ok]*TT+y-g[ok]).min());mt=min(mt,(TT-t[ok]).min())
print('E-i left: min',mn,'min T-t',mt,'slope in a >0:',((uA-1)[ok]*np.sqrt(1/kE[ok]**2-1)+(c-s-.5+t/2)[ok]).min())
# (E)+(i), bottom vertex over P: F>0 on the whole region (p=1)
best=(9,)
for tt in np.linspace(.0005,np.pi/2-.0005,400):
    cp,sp=np.cos(tt),np.sin(tt);TP=sp/cp;q=cp+sp-1
    cc,ss=c[::1000],s[::1000]
    for a in np.r_[np.linspace(0,1,41),np.linspace(1,6,41)]:
        zm=np.minimum(cp-cc*a,q-a*(1-ss));good=zm>=0
        if not good.any():continue
        for z in (0*zm,zm):
            F=2*cc*(cp+TP*z)-(cc+ss)*min(a,1)-a*(cc+ss-2)-2*ss*z+(ss-cc);F=np.where(good,F,9);i=F.argmin()
            if F[i]<best[0]:best=(F[i],tt,a,z[i],np.arctan2(ss[i],cc[i]))
print('E-i over P: min F',best)
