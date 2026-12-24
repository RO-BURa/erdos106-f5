# Exact check (Python fractions) of the constants in the hand proof of N28.
from fractions import Fraction as F
from math import isqrt
def lo(x,k=10**15):return F(isqrt(int(x*k*k)),k)          # sqrt from below
def up(x,k=10**15):return F(isqrt(int(x*k*k))+1,k)
r=(lo(F(2)),up(F(2)));phi=lambda u:(u-1)**2/(2*u);k=lambda u:2-u+phi(u)
sig=lambda u:(u-up(2-u*u))/2;su=lambda u:(1-up(2/u**2-1))/2  # lower bounds of min(sin,cos) and of it over u
C=[]
def ck(n,b):C.append(b);print('ok ' if b else 'BAD',n)
u0,v0=F(13895,10000),F(135919,100000)
ck('k(sqrt2) >= 0.6464',2-r[1]+phi(r[0])>=F(6464,10000))
ck('u > 1.3895',(u0-1)/(2-r[1])<=k(u0))
ck('v > 1.35919',2-(r[1]-1)/F(6464,10000)>=v0)
ck('sigma_P/u >= 0.405, sigma_P >= 0.563',su(u0)>=F(405,1000) and sig(u0)>=F(563,1000))
ck('sigma_Q >= 0.484, sigma_Q/v >= 0.356',sig(v0)>=F(484,1000) and su(v0)>=F(356,1000))
ck('phi_P >= 0.0545, phi_Q >= 0.0474',phi(u0)>=F(545,10000) and phi(v0)>=F(474,10000))
rho=F(6464,10000);l1=F(3128,10000)
ck('q sigma_Q >= 0.3128 p',rho*F(484,1000)>=l1)
ck('r - q(v-1) >= 0.3128 p',rho-F(2930,10000)>=l1)
p1=1/(F(10545,10000)+rho*F(10474,10000));ck('p <= 0.578 from L3',p1<=F(578,1000))
ck('e - q(v-1) >= 0.3128 p',1-F(14144,10000)*F(578,1000)>=l1*F(578,1000))
p2=1/(F(10545,10000)+rho*F(10474,10000)+F(356,1000)*l1);ck('p <= 0.5427',p2<=F(5427,10000))
gP=1-F(17073,10000)*F(5427,10000);ck('g_P >= 0.0734 in the case a',gP>=F(734,10000))
w=lambda u:(u-1)/(2-r[1])-k(u);m=F(141,100)
ck('u <= 1.41: gain < loss',w(m)*F(5427,10000)<F(405,1000)*F(734,10000))
ck('u >= 1.41: gain < loss',((r[1]-1)/(2-r[1])-F(6464,10000))*F(5427,10000)<su(m)*F(734,10000))
ck('other cases: loss >= 0.0937 p > gain',F(405,1000)*min(F(563,1000),rho-(r[1]-1))>F(9,100) and (r[1]-1)/(2-r[1])-F(6464,10000)<F(9,100))
print('all',all(C))
