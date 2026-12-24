# compiles skeleton.cpp and runs the 16 above/below choices of the bare skeleton (N29)
import os,re,subprocess,concurrent.futures as cf
edges=[(0,1,0),(1,3,0),(0,2,0),(2,4,0),(1,2,1),(3,4,1)]   # 0=A 1=P 2=Q 3=R 4=S; axis 0=x, 1=y
subprocess.run(['g++','-O3','-march=native','-w','-o','skeleton','skeleton.cpp'],check=True)
def one(sel):  # bits: 0 A above P, 1 A above Q, 2 R above P, 3 S above Q
    d=f'run/{sel}';os.makedirs(d,exist_ok=True)
    open(d+'/reps.txt','w').write('1\n6 '+' '.join(f'{a} {b} {z}' for a,b,z in edges)+'\n')
    open(d+'/uncovered.txt','w').write(f'0 1 {sel}\n')
    open(d+'/zones.txt','w').write(f'0 {sel} 1 1 {0 if sel>>2&1 else 1} 2 {0 if sel>>3&1 else 1}\n')   # corner left to N27
    return sel,subprocess.run(['../../skeleton','0','24','250','0','0'],cwd=d,capture_output=True,text=True).stdout.strip()
tot=0;ok=True;out=open('results.txt','w')
with cf.ThreadPoolExecutor(2) as ex:
    for sel,o in ex.map(one,range(16)):
        n=lambda w:int(re.search(w+r' (\d+)',o).group(1));tot+=n('cells<2');ok&=n('open cells')==0 and n('cells=2')==0
        l=f"{sel:2d} A{'BA'[sel&1]}P A{'BA'[sel>>1&1]}Q R{'BA'[sel>>2&1]}P S{'BA'[sel>>3&1]}Q  "+o;print(l);out.write(l+'\n')
l=f'cells {tot}, all closed: {ok}';print(l);out.write(l+'\n')
