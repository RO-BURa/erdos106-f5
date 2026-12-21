import sys, time; sys.path.insert(0,'.')
import numpy as np, cert_search as cs
cs.DELTA=0.0
svals=[float(v) for v in sys.argv[1].split(',')]
tvals=np.linspace(0.02,np.pi/2-0.02,10)
t0=time.time()
for s in svals:
    for t in tvals:
        g,r,idx=cs.run(s,t,tl=60)
        msg='none' if g is None else f'ESCAPE gap={g:.5f}'
        print(f's={s:.3f} t={t:.3f} status={r.status} {msg} ({time.time()-t0:.0f}s)',flush=True)
