# one-variable claims in the hand proof of N31, exact fractions. A's tilt: y=tan(h/2)<=tan 22.5 for S<=C, v=tan((90-h)/2) for S>=C.
from boxes_exact import *
def sl(v):r=dn(max(F(0),v));return F(math.isqrt(int(r*N*N)),N)          # lower bound of a square root
def lowSC(a,b):   # S<=C : kappa=2Cy, (C+S-1)/kappa=1/(1+y)
    cl,ch,s0,s1=trig(a,b);kl,kh=dn(2*cl*a),up(2*ch*b)
    return sl(1-kh*kh)/(1+b)+kl-(1+s1-cl)-F(15,100)>0 and 1/(1+b)>kh
def highSC(a,b):  # S>=C, v
    f=lambda v:v*(1+2*v-v*v)/(1+v*v);kl,kh=dn(f(a)),up(f(b));r=lambda v:2*(1-v)/(1+2*v-v*v)
    return sl(1-kh*kh)*r(b)+kl-1-F(15,100)>0 and r(b)>kh                 # f increases, r decreases
def Eii(a,b):     # bracket >= 0.606(S-C) ; p > 0.4107 ; g > 0.1
    Sl,Sh,Cl,Ch=dn(cos(b)),up(cos(a)),dn(sin(a)),up(sin(b))
    U=umin(a,b);ph=(U-1)**2/(2*U)
    ok1=(Ch<F(394,1000) and Sl>Ch) or Sl*ph-max(F(0),Ch-F(394,1000))*max(F(0),Sh-Cl)>0
    k=F(4107,10**4);ok2=Sl*(1-k*(F(7,10)+R2))-k*(Ch*(F(17,10)-F(14142135,N))+F(7,10)*Ch*max(F(0),Sh-Cl))>0
    ok3=2*Cl*Cl+2-3*Ch-Sh>F(1,10)
    return ok1 and ok2 and ok3
def Ei(a,b):      # kappa' = 3/2-(2-S)/(2C)
    Sl,Sh,Cl,Ch=dn(cos(b)),up(cos(a)),dn(sin(a)),up(sin(b))
    if Cl<=0:return 3*Ch+Sh<2
    kl,kh=dn(F(3,2)-(2-Sl)/(2*Cl)),up(F(3,2)-(2-Sh)/(2*Ch))
    if kh<=0:return True
    A=umin(a,b)-1;q=sl(1-kh*kh);kl=max(kl,F(0))
    return kh<Cl and kh*kh<A and A*q+kl*kl>kh*max(F(0),F(3,2)+Sh-Cl-Sl/Ch/2) and A*q>kh*max(F(0),Sh-Cl+F(1,2)-Sl/Ch/2)
def line(name,f,lo,hi):
    st=[(F(lo),F(hi))];n=0
    while st:
        a,b=st.pop();n+=1
        if f(a,b):continue
        assert b-a>F(1,10**5),(name,float(a),float(b));m=(a+b)/2;st+=[(a,m),(m,b)]
    print(name+': closed,',n,'intervals')
line('step 3, S<=C',lowSC,0,Y1);line('step 3, S>=C',highSC,0,Y1);line('step 4 (ii) and g>0.1',Eii,0,Y1);line('step 4 (i)',Ei,0,Y1)
