# which of the 67 classes contain the shape of N28 and the skeleton of N29
import json,itertools
R=json.load(open('reps.json'))
def find(E,test):
    S={tuple(x) for x in E}
    for z,d,f in itertools.product((0,1),repeat=3):
        e=lambda a,b,ax,r:((a,b,ax) if r==0 else (b,a,ax)) in S
        for o in itertools.permutations(range(5)):
            if test(e,z,d,f,*o):return o
n28=lambda e,z,d,f,a,P,r,Q,x:e(a,P,z,d) and e(P,r,z,d) and e(P,Q,z,d) and e(r,Q,1-z,f) and e(Q,x,1-z,f)
n29=lambda e,z,d,f,A,P,Q,T,S:e(A,P,z,d) and e(P,T,z,d) and e(A,Q,z,d) and e(Q,S,z,d) and e(P,Q,1-z,f) and e(T,S,1-z,f)
a={i for i in range(67) if find(R[i],n28)};b={i for i in range(67) if find(R[i],n29)}
s3={15,18,57};one={9,12,28,30,32,56,63};mix={19,21,22,37,38,39,40,41,42,55,58,66}
print('N28',len(a),sorted(a));print('N29',len(b),sorted(b))
L=[a,b,s3,one,mix];print('sum',sum(map(len,L)),'union',len(set().union(*L)))
