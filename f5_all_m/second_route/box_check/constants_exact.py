# numerical claims in the hand proofs of N31, N23, N24 and N27, exact fractions. First N31. A's tilt: y=tan(h/2)<=tan 22.5 for S<=C, v=tan((90-h)/2) for S>=C.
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

# ---- N23. s=sin t, c=cos t, T=s/c with y=tan(t/2); tau=2x/(1-x^2), omega=(1+2x-x^2)/2, delta=1-omega
def ck(name,*b):assert all(b),name;print(name+': ok')
R1=F(14142135,N);g0,g1=R1-1,R2-1;q0,q1=g0**2,g1**2                         # sqrt2 in [R1,R2], g=sqrt2-1, g^2
itau=lambda x:(1-x*x)/(2*x)                                               # 1/tau, decreasing
S=lambda y:2*y/(1+y*y)
ck('N23 constants',F(52,100)**2>=F(4613,10**4)**2*(1+F(52,100)**2),F(52,100)*(1+F(4614,10**4))<1,2*g1/(2-q1)<=F(4531,10**4),F(4531,10**4)*R2<F(641,1000)<1-FM,
 om(F(3,10))>=F(755,1000),itau(F(3,10))>F(1516,1000),(1+F(15,100)*F(245,1000))**2<F(108,100)<F(755,1000)*F(1587,1000),om(F(33,100))>=F(775,1000),F(4613,10**4)*R2<=F(6525,10**4),
 1/F(472,100)>=F(2118,10**4),F(472,100)*F(348,1000)>F(164,100),F(472,100)*F(152,100)>=1/F(14,100),(F(755,1000)-F(14,100)-F(3536,10**4))*F(164,100)>F(3536,10**4),F(151,100)*F(348,1000)>=F(525,1000)>F(3536,10**4),F(151,100)*F(152,100)>1,
 om(F(235,1000))>=R2/2,itau(F(235,1000))>F(201,100),F(293,1000)>=1-R1/2,F(3536,10**4)>=K1,F(293,1000)*K1<=F(1036,10**4)<=F(5857,10**4)/F(565,100),F(5857,10**4)<=2-R2,
 itau(F(838,1000))>=1/F(565,100),om(F(838,1000))>=F(98,100)>F(7072,10**4)+F(1465,10**4),itau(F(618,1000))>=F(1,2),om(F(618,1000))>=F(927,1000),(F(927,1000)-F(106,1000)-K1)*F(758,1000)>K1,(1-F(758,1000))/F(293,1000)>=F(82,100),F(5857,10**4)*F(82,100)>F(2118,10**4)*F(758,1000))
line('N23 (B)',lambda a,b:2*b*b*(1-a)/(1+a*a)<=F(2118,10**4),0,1)
yT=F(2456,10**4);ck('T=0.52 inside',2*yT/(1-yT**2)>F(52,100))              # y up to yT covers T<=0.52
sB=lambda a,b:(dn(2*cos(b))-2*up(S(b))-4*up(S(b))**2)                      # lower bound of 2sB=2c-2s-4s^2
def s_in(lo,hi,f):return lambda a,b:S(b)<lo or S(a)>hi or f(a,b,max(lo,dn(S(a))),min(hi,up(S(b))))
line('N23 step 3, s<=0.15',s_in(F(0),F(15,100),lambda a,b,s,t:2*cos(b)-2*t-4*t*t>=F(1587,1000)),0,F(8,100))
line('N23 step 3, 2sB>1',s_in(F(15,100),F(285,1000),lambda a,b,s,t:2*cos(b)-2*t-4*t*t>1),0,F(3,10))
line('N23 step 3, 2sB>=0',s_in(F(285,1000),F(4613,10**4),lambda a,b,s,t:2*cos(b)-2*t-4*t*t>=0),0,F(3,10))
line('N23 step 3, omega/(tau delta)>=3',lambda a,b:(1+2*a-b*b)*(1+a)>=6*b*(1-a),0,1)
ck('N23 step 3, s<=0.15, x<0.3',F(103,100)-F(275,100)*F(15,100)>0,F(285,1000)**2*F(1,2)+F(57,100)<=F(62,100))
line('N23 step 3, omega/tau>=1.04 for x<=0.33',lambda a,b:(1+2*a-b*b)*(1-b*b)>=F(416,100)*b,0,F(33,100))
line('N23 step 3, x<0.33',s_in(F(285,1000),F(4613,10**4),lambda a,b,s,t:F(416,100)*s+cos(b)-t-2*t*t>(1+t/2)**2),F(1,10),F(3,10))
ck('N23 step 3, vertex',2*om(F(33,100))*F(285,1000)/g1>1+F(285,1000)*(1-om(F(33,100))),2*om(F(33,100))/g1>1-om(F(33,100)))   # linear in s
line('N23 step 3, f>=0.037',s_in(F(285,1000),F(4613,10**4),lambda a,b,s,t:q0*(1-b*b)/(2*b)+(2-2*q1)*s-1>=F(37,1000)),F(1,10),F(3,10))
line('N23 step 3, y',lambda a,b:q0*(2-b)>=F(6525,10**4)*b*(1-a),0,F(67,100))
line('N23 step 5, 2k-4.02 phi',lambda a,b:b*(2-F(101,100)*a)<=F(47,100)*(1+a),0,g1)
ck('N23 step 4',F(1348,1000)**2*(1+F(52,100)**2)<=F(152,100)**2,1-Y1>=F(5857,10**4),F(788,1000)*F(5857,10**4)>F(2118,10**4))
# ---- N24
ck('N24',F(2,3)*F(17,10)*F(91,100)>=F(103,100),F(2,3)*F(3,10)*F(17,10)>=F(1,3),(R1+1-R2/2)*F(586,1000)>1,om(F(91,1000))>F(586,1000),itau(F(91,1000))>5)
# ---- N27, pi<3.1415927. T0=pi/128 ; sin x>=x-x^3/6, cos x<=1-x^2/2+x^4/24, tan x<=x+0.35x^3 for x<=0.1
T0=F(31415927,N)/128;a=T0;b0=F(1832,10**4);kq=F(4574,10**4);tt=1+F(35,100)*T0**2
ck('N27',(F(1,2)-F(3,2)*a)*(1-T0**2/6-T0/2)>=kq,2*(1+a)/2*a<=F(1586,10**4)**2,tt*(a+F(1586,10**4))<=b0,tt<=F(10003,10**4))
def ratio(bR,bS):return bS*bR/((kq-bR)*(kq-bS))
z=F(10003,10**4)*a
ck('N27, the four quotients are below 1',ratio(b0,b0)<F(45,100),ratio(b0+2*z,b0)<F(70,100),ratio(b0,b0+3*z)<F(87,100))
n=400;ck('N27, R below and S above',all(ratio(b0+z*F(i+1,n)*4-2*z,b0+z-(z*F(i,n)*4-2*z))<F(60,100) for i in range(n)))
