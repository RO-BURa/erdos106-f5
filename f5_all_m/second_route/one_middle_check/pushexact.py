# D (label LT) is pushed to the right by P. Cells in P's tilt only, x=tan(t/2) rational. LP by HiGHS (floats) only proposes multipliers;
# every bound is then checked with Python fractions. Variables are all >= 0, rows are "sum coef*var <= rhs".
import sys,itertools,time,numpy as np
from fractions import Fraction as F
from scipy.optimize import linprog
A,B,D,E='a','b','d','e';OUT=[A,B,D,E];UP2=F(141421357,10**8)   # > sqrt 2
V=['a','b','d','e','p','pc','ps']+['W'+q for q in OUT]+[z+q for q in OUT+['p'] for z in 'XY'];ix={v:i for i,v in enumerate(V)}
def lin(*t):
    o={}
    for d,f in t:
        for k,v in d.items():o[k]=o.get(k,0)+F(f)*F(v)
    return o
PT=[(F(1),F(0)),(F(12,13),F(5,13)),(F(4,5),F(3,5)),(F(21,29),F(20,29))]       # rational points (max,min) on the circle
TG=[F(1),F(107,100),F(115,100),F(125,100),F(1414,1000)]
def W(q):return {'W'+q:1} if q!='p' else {'pc':1,'ps':1}
def base(kind,Aup,Bup,x0,x1):
    c0,c1=(1-x0**2)/(1+x0**2),(1-x1**2)/(1+x1**2);s0,s1=2*x0/(1+x0**2),2*x1/(1+x1**2)   # c1<=c<=c0, s0<=s<=s1
    R=[];add=lambda k,*t:R.append((lin(*t),F(k)))
    for q in OUT+['p']:
        for z in 'XY':add(1,({z+q:1},1),(W(q),1))
    for q in OUT:add(0,({q:1},1),(W(q),-1));add(0,(W(q),1),({q:1},-UP2))
    n=(c0+c1,s0+s1);k=n[0]*c0+n[1]*s0;add(0,({'p':k,'pc':-n[0],'ps':-n[1]},1))         # chord of the arc
    for C,S in((c0,s0),(c1,s1)):add(0,({'pc':C,'ps':S,'p':-1},1))                       # tangents
    add(0,({'pc':1,'p':-c0},1));add(0,({'ps':1,'p':-s1},1));add(0,({'p':c1,'pc':-1},1));add(0,({'p':s0,'ps':-1},1))
    for i,j in itertools.combinations(OUT+['p'],2):                                      # L3: s(u+1/u)/2 by tangents
        for u in TG:
            for v in TG:add(1,({i:1/u,j:1/v},1),(W(i),(1-1/u**2)/2),(W(j),(1-1/v**2)/2))
    for T in itertools.combinations(OUT+['p'],3):add(-1,({q:-1 for q in T},1))
    ed=lambda a,b,z:add(0,({z+a:1,a:1,b:1,z+b:-1},1),(W(b),-1))
    ed(A,'p','X');ed('p',B,'X');ed(D,E,'X');ed(A,D,'Y');ed(B,E,'Y');ed('p',D,'Y')
    if kind==1:ed('p',E,'Y')
    ts,tc=s0/c0,c1/s1                                                  # lower bounds of T and 1/T
    f3=F(3003,10000)
    def nb(q,left,up):
        h='pc' if left else 'ps';al=({q:1,'X'+q:1,'Xp':-1},0) if left else (lin(({q:1,'Xp':1},1),(W('p'),1),({'X'+q:-1},1),(W(q),-1)),0)
        add(0,(al[0],-1))                                                                # overlap >= 0
        ov={q:1,'Xp':-1} if left else lin(({q:1,'Xp':1},1),(W('p'),1));k=0 if left else 1  # overlap measured from the wall = ov-k
        if up:
            r=ts if left else tc
            add(0,({'Yp':1,h:1,'Y'+q:-1,q:1},1),(W(q),-1));add(1+k*r,({q:1,'Yp':1,h:1},1),(ov,r));add(0,({'Yp':1,h:1,'Y'+q:-1,q:-f3},1))
        else:
            r=tc if left else ts
            add(0,({'Y'+q:1,q:1,'Yp':-1,h:-1},1));add(k*r,({q:1,'Yp':-1,h:-1},1),(ov,r));add(0,({'Y'+q:1,'Yp':-1,h:-1,q:-f3},1),(W(q),1))
    nb(A,True,Aup);nb(B,False,Bup)
    if kind==2:nb(E,False,True)
    # D is blocked and to the right of P: the same rows on the y-axis. overlap d-(1-Yp-Wp)>0, top vertex at Xp+pc, D's side Xd+...
    add(-1,({D:-1,'Yp':-1},1),(W('p'),-1))
    ov=lin(({D:1,'Yp':1},1),(W('p'),1));add(0,({'Xp':1,'pc':1,'Xd':-1,D:1},1),(W(D),-1));add(1+ts,({D:1,'Xp':1,'pc':1},1),(ov,ts));add(0,({'Xp':1,'pc':1,'Xd':-1,D:-f3},1))
    return R
UB={**{q:F(1) for q in OUT+['p','pc','ps']},**{'W'+q:UP2 for q in OUT},**{z+q:F(1) for q in OUT+['p'] for z in 'XY'}}
def certify(R):
    """upper bound for the total, proved with fractions. The LP is made always feasible by a common slack that costs 60."""
    n=len(R);M=np.zeros((n,len(V)+1));M[:,-1]=-1
    for i,(d,_) in enumerate(R):
        for k,v in d.items():M[i,ix[k]]=float(v)
    c=np.zeros(len(V)+1);c[:5]=-1;c[-1]=60
    r=linprog(c,A_ub=M,b_ub=[float(k) for _,k in R],bounds=[(0,None)]*(len(V)+1),method='highs')
    if r.status!=0:return F(99)
    y=[F(max(0.,-v)).limit_denominator(10**7) for v in r.ineqlin.marginals]
    tot=sum(a*k for a,(_,k) in zip(y,R) if a);col=dict.fromkeys(V,F(0))
    for a,(d,_) in zip(y,R):
        if a:
            for k,v in d.items():col[k]+=a*v
    return tot+sum(max(F(0),(1 if k in 'abdep' else 0)-col[k])*UB[k] for k in V)
# pieces of W/side for the first square, with a rational lower bound for max/min on the piece
PC=[(F(1),F(115,100),F(6)),(F(115,100),F(130,100),F(249,100)),(F(130,100),UP2,F(1))]
def lomax(u):   # rational lower value of (u+sqrt(2-u^2))/2
    if u==1:return F(1)
    if u==UP2:return F(7071,10000)
    v={F(115,100):F(98655,100000),F(130,100):F(92838,100000)}[u];assert 2*v>u and (2*v-u)**2<=2-u*u;return v
for u0,u1,rho in PC:   # max/min decreases in u: at u1 it is at least rho, i.e. rho*u/(1+rho) <= max
    if u1!=UP2:assert rho*u1/(1+rho)<=lomax(u1)
def cases():
    """extra rows for the line between D and E (E beyond D in x). wall = top, g_D = top gap of D = 1-Yd-Wd."""
    O={}
    # step 1 of N31 for the pair D, E: (N) e <= sqrt2 g_D, or (M) 2e + max*d + Xd <= 1+g_D, or (E) (1+t)e + min*d + Xd <= 1+t g_D with t>=rho, where e>g_D
    st=[[(lin(({E:1},1),({'Y'+D:1},UP2),(W(D),UP2)),UP2)]]
    for u0,u1,rho in PC:
        rg=[(lin((W(D),-1),({D:u0},1)),F(0)),(lin((W(D),1),({D:-u1},1)),F(0))]
        sl=(lomax(u1)-lomax(u0))/(u1-u0);mx={D:lomax(u0)-sl*u0,'W'+D:sl}
        st.append([(lin(({E:2,'X'+D:1,'Y'+D:1},1),(mx,1),(W(D),1)),F(2))]+rg)
        st.append([(lin(({E:1+rho,'X'+D:1,'Y'+D:rho},1),({D:-1/(C-S),'W'+D:C/(C-S)},1),(W(D),rho)),1+rho) for C,S in PT]+rg)
    O['to the wall, slope>=1']=st
    # slope<=1 and positive error: d+e <= 1-l+(d-e+g_D), l = Xp+pc+(d-Y1)T ; completed in prove()
    O['to the wall, slope<=1']=[[('SL',)]]
    # positive error: d/2 <= g_E + kappa_E ; kappa is concave in the width, so tangents are upper bounds
    ka=[lin(({E:(u-1/u)/2-(1+1/u**2)/2*u},1),(W(E),(1+1/u**2)/2)) for u in TG]
    O['away from the wall']=[[(lin(({D:F(1,2)},1),({'Y'+E:1},1),(W(E),1),(k,-1)),F(1)) for k in ka]]
    return O
def run(j):
    st=[0,F(0),0,[]]
    for i in range(8):prove(j[0],j[1],j[2],F(i,8),F(i+1,8),7,st)
    return st
def prove(kind,ab,name,x0,x1,depth,st):
    R0=base(kind,ab[0],ab[1],x0,x1);t=2*x0/(1-x0**2);w=F(0)
    for o in cases()[name]:
        o=[(lin(({E:2,'Xp':1,'pc':1,'Y'+D:1},1),(W(D),1),({D:t,'Yp':t},1),(W('p'),t)),2+t) if r[0]=='SL' else r for r in o]
        w=max(w,certify(R0+o))
        if w>=2:break
    if w<2:st[0]+=1;st[1]=max(st[1],w);return
    if depth==0:st[2]+=1;st[3].append((float(x0),float(x1),float(w)));return
    m=(x0+x1)/2;prove(kind,ab,name,x0,m,depth-1,st);prove(kind,ab,name,m,x1,depth-1,st)
if __name__=='__main__':
    import concurrent.futures as cf
    jobs=[(k,ab,n) for k in(1,2) for ab in((1,0),(0,1),(0,0)) for n in('to the wall, slope>=1','to the wall, slope<=1','away from the wall') if not(n=='to the wall, slope<=1' and ab[1]==0)]
    tot=0;ok=True
    with cf.ProcessPoolExecutor(2) as ex:
        for (k,ab,n),(c,w,o,l) in zip(jobs,ex.map(run,jobs)):
            tot+=c;ok&=o==0;print('kind',k,'A',('below','above')[ab[0]],'B',('below','above')[ab[1]],'|',n,'| cells',c,'open',o,'largest bound %.5f'%float(w),l[:3],flush=True)
    print('cells',tot,'all closed:',ok)
