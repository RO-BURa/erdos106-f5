# All box checks of N25, N31 and section 4 of the one-middle theorem, with exact fractions and outward rounding.
# Tilts are given by y = tan(t/2), so cos and sin are rational. Every accepted box is a proof; floats only choose the parameter lam.
import math,sys
from fractions import Fraction as F
N=10**7
def dn(v):return F(math.floor(v*N),N)
def up(v):return F(math.ceil(v*N),N)
def rup(v):return F(math.isqrt(int(up(v)*N*N))+1,N)          # upper bound of a square root
R2=F(14142136,N);assert R2**2>2
K1=F(3535534,N);assert K1**2*8>1                              # 1/(2 sqrt 2)
K=F(20606605,N);assert K>(3+2*F(14142135,N))/(2*F(14142135,N))   # (3+2 sqrt 2)/(2 sqrt 2) decreases in sqrt 2
FM=F(30029,10**5);assert (2*FM**2+11)**2>125                  # max of f is sqrt((5 sqrt5-11)/2), at x^2=sqrt5-2
Y0,Y1=F(41421,10**5),F(41422,10**5);assert Y0**2+2*Y0<1<Y1**2+2*Y1     # tan(pi/8) lies in (Y0,Y1)
cos=lambda y:(1-y*y)/(1+y*y);sin=lambda y:2*y/(1+y*y);u_=lambda y:(1+2*y-y*y)/(1+y*y)
om=lambda x:(1+2*x-x*x)/2;fA=lambda x:x*(1-x*x)/(1+x*x)
def trig(a,b):return dn(cos(b)),up(cos(a)),dn(sin(a)),up(sin(b))
def umin(a,b):return dn(min(u_(a),u_(b)))                     # u increases up to tan(pi/8), then decreases
def umax(a,b):return up(max(u_(a),u_(b))) if b<=Y0 or a>=Y1 else R2
def fmax(a,b):return up(max(fA(a),fA(b))) if b<F(48,100) or a>F(49,100) else FM
assert F(48,100)**4+4*F(48,100)**2<1<F(49,100)**4+4*F(49,100)**2       # sign of f'
def isl(xh):return dn((1-xh*xh)/(2*xh))
def run(name,box,test,wt=None,limit=10**6):
    st=[tuple(map(F,box))];n=0;d=len(box)//2;wt=wt or [1]*d
    while st:
        b=st.pop();n+=1;assert n<limit,(name,[float(z) for z in b])
        if test(b):continue
        k=max(range(d),key=lambda i:(b[2*i+1]-b[2*i])*wt[i]);m=(b[2*k]+b[2*k+1])/2;assert b[2*k+1]-b[2*k]>F(1,10**7),(name,[float(z) for z in b])
        l=list(b);l[2*k+1]=m;st.append(tuple(l));l=list(b);l[2*k]=m;st.append(tuple(l))
    print(f'{name}: closed, {n} boxes',flush=True);return n
# ---- N25, T<=1 : three inequalities in (t,x)
def small(b):
    a,e,c,d=b;cl,ch,sl,sh=trig(a,e);Th=sh/cl;Tl=sl/ch;yh=Th/(1+Th);U=umin(a,e);yb=1/(U*(1-e));f=fmax(c,d);w=om(c);i=isl(d);u=umin(c,d);z=u-yh*f
    return w/2-yh*f-K/2*f*yh/w>0 and w/2+Tl*i-yh*f-K/2*f*(yh+yb)/w>0 and z>0 and z*z>K*f*(yh+yb)
# a*W+add > L + kap(a) for all larger a, kap <= K1(co a+1..) and kap <= lam p + K d/(4 lam)
def amgm(aW,add,Lh,d,ph,lmin):
    if ph<=0:return aW+add>Lh
    lam=max(F(math.sqrt(float(K*d/(4*ph)))).limit_denominator(1000),lmin)
    return lam>0 and aW+add-Lh-lam*ph-K*d/(4*lam)>0
# ---- N25, T>=1 : variables y,x,L,del,p
def mixT1(b):
    ya,ye,xl,xh,Ll,Lh,dl,dh,pl,ph=b;cl,ch,sl,sh=trig(ya,ye);qh=umax(ya,ye)-1;ql=max(F(0),umin(ya,ye)-1)
    Lh=min(Lh,qh)
    if Ll+dl>qh or pl>b[5]:return True
    ph=min(ph,Lh);f=fmax(xl,xh);ul=umin(xl,xh);wl=om(xl);base=(Ll+dl)*cl/sh+dl
    a=max(1-ch+base+2*pl,(base+pl)/f,ql-dh,F(0));R=max(F(0),sl/ch*max(ql-dh,Ll)+base+2*pl)
    def good(W,add):return (W>K1 and a*W+add-Lh-K1*(a+1)>0) or amgm(a*W,add,Lh,a+1,ph,K/(4*W))
    return good(ul,0) and good(wl,isl(xh)*R)
# ---- one middle square, section 4
def column0(sub):
    def t(b):
        ya,ye,xl,xh,r,rh,l,lh,p,ph=b;cl,ch,sl,sh=trig(ya,ye);ph=min(ph,lh);f=fmax(xl,xh);ul=umin(xl,xh);wl=om(xl)
        ex=max(F(0),1-ch/(1+sl)) if sub else F(0);sc=sl if sub else umin(ya,ye)
        if p>lh or r*(1+ex)+l*sc>1 or cl*l>1:return True
        if cl>0:lh=min(lh,1/cl)
        if sc>0:lh=min(lh,(1-r*(1+ex))/sc)
        if cl>0:
            lm=rh*(1-1/umax(ya,ye))/(cl*cl)
            if l>lm:return True
            lh=min(lh,lm)
        ph=min(ph,lh)
        if cl>0:
            Th=sh/cl
            if min(r*(1-Th),rh*(1-Th))+l*sc>f:return True
        kap=rup(K*ph*(ch+rh))
        if cl>0:kap=min(kap,K1*(1+rh/cl))
        rhs=ch*lh+kap;R=r/(1+sh)+r*ex+l*sc+cl*p
        return ul>rhs and wl+isl(xh)*max(F(0),R)>rhs
    return t
def column(mode):
    def t(b):
        ya,ye,xl,xh,L,Lh,p,ph=b;ph=min(ph,Lh)
        if p>Lh:return True
        cl,ch,sl,sh=trig(ya,ye);U=umax(ya,ye);LM=1-1/U
        if L>LM:return True
        Lh=min(Lh,LM);f=fmax(xl,xh);ul=umin(xl,xh);wl=om(xl);T=sl/ch;j=dn((1-ye)/(1+ye))
        a=max(1-sh+L*T+p,(cl-sh+L*T)/f);a=max(a,1/U if mode==1 else 1-Lh);R=j+L*T+p
        def good(W,add):
            for o in(0,1):
                co,off=F(1),F(-1)
                if o==0:
                    if mode==1:
                        if sl<=0:continue
                        co=1+ch/sl;off=j*cl/sh+L
                    else:off=F(0)
                d=max(F(0),co*a-off)
                if W>K1*co and a*W+add-Lh-K1*d>0:return True
                if amgm(a*W,add,Lh,d,ph,K*co/(4*W)):return True
            return False
        return good(ul,0) and good(wl,isl(xh)*R)
    return t
# ---- N31, last inequality (tilt y of P, tilt h of A)
def V(b):
    t0,t1,h0,h1=b;cl,ch,sl,sh=trig(t0,t1);Cl,Ch,Sl,Sh=trig(h0,h1);z=umax(t0,t1)-1-1+Sh
    if z<0 or sl*Cl>Sh*ch:return True
    return 2-Ch*(3-2*cl)-Sh-2*(max(F(0),Sh-Cl*sl/ch) if ch>0 else Sh)*z>0
if __name__=='__main__':
    q=R2-1;tot=0
    tot+=run('N25, T<=1',(0,Y1,0,1),small)
    tot+=run('N25, T>=1',(Y0,1,0,1,0,q,0,q,0,q),mixT1,[2,1,2,2,3])
    B0=(0,1,0,1,0,1,0,F(14143,10**4),0,F(14143,10**4));B1=(0,1,0,1,0,F(2929,10**4),0,F(2929,10**4))
    tot+=run('one middle, D at the top, E 1',B0,column0(0),[2,1,1,1,1]);tot+=run('one middle, D at the top, E 2',B0,column0(1),[2,1,1,1,1])
    tot+=run('one middle, D at the edge',B1,column(1),[2,1,1,1]);tot+=run('one middle, D at the side',B1,column(2),[2,1,1,1])
    tot+=run('N31, last inequality',(0,1,Y0,1),V)
    print('all closed,',tot,'boxes, exact fractions')
