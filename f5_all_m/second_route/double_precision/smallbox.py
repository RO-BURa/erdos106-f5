# interval check of the three two-variable inequalities of N25 for T<=1, boxes in (t,x)
import numpy as np
K=2.0606602;st=[(0.,np.pi/4,0.,1.)];n=0;E=1e-12;XM=.48586827;fA=lambda x:x*(1-x*x)/(1+x*x);om=lambda x:(1+2*x-x*x)/2;uA=lambda x:(1+2*x-x*x)/(1+x*x)
while st:
    a,b,c,d=st.pop();n+=1;Tl,Th=np.tan(a),np.tan(b);yh=Th/(1+Th)+E;U=min(np.cos(q)+np.sin(q) for q in(a,b))-E;yb=1/(U*(1-np.tan(b/2)))+E
    f=(fA(XM) if c<=XM<=d else max(fA(c),fA(d)))+E;w=om(c)-E;i=max(0,(1-d*d)/(2*d));u=min(uA(c),uA(d))-E
    if min(w/2-yh*f-K/2*f*yh/w,w/2+Tl*i-yh*f-K/2*f*(yh+yb)/w,u-yh*f-np.sqrt(K*f*(yh+yb)))>1e-9:continue
    if b-a>d-c:m=(a+b)/2;st+=[(a,m,c,d),(m,b,c,d)]
    else:m=(c+d)/2;st+=[(a,b,c,m),(a,b,m,d)]
    assert n<10**6
print("all closed, boxes",n)
