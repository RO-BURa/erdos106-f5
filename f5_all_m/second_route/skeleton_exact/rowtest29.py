# rows and separation options of skelexact.py against real layouts containing the skeleton (skellay.txt from laygen.py)
from skelexact import *
rng=np.random.default_rng(1);LL=[np.array(l.split()[2:],float) for l in open(sys.argv[1])];pick=rng.choice(len(LL),int(sys.argv[2]),replace=False);w1=w2=-9;cnt={}
for i in pick:
    z=LL[i];c=z[:10].reshape(5,2);s,t,H=z[10:15],z[15:20],z[20:25];val={}
    for k,q in enumerate(SQ):
        val[q]=s[k]
        if q in MID:val[q+'c']=s[k]*math.cos(t[k]);val[q+'s']=s[k]*math.sin(t[k])
        else:val['W'+q]=s[k]*H[k]
        for a in(0,1):val['XY'[a]+q]=c[k,a]-s[k]*H[k]/2
    x=np.array([val[v] for v in V]);bx=[]
    for k in(1,2):
        y=math.tan(t[k]/2);w=10**rng.uniform(-4,-1.2);bx.append((max(F(0),F(y-w*rng.random()).limit_denominator(10**5)-F(1,10**5)),min(F(1),F(y+w*rng.random()).limit_denominator(10**5)+F(1,10**5))))
    best=9
    for sel in itertools.product((0,1),repeat=4):
        C=Cell(sel,tuple(bx));M,b=dense(C.rows);v=(M[:,:-1]@x-b).max()
        if v<best:best=v;Cb=C;sb=sel
    w1=max(w1,best);cnt[sb]=cnt.get(sb,0)+1
    for pr in itertools.combinations(SQ,2):
        q=min(max(Mo[:,:-1]@x-bo) for Mo,bo in (dense(o) for o in Cb.options(*pr)));w2=max(w2,q)
print('layouts',len(pick),'| rows: worst %.1e | separation options: worst %.1e'%(w1,w2),'| positions',len(cnt))
