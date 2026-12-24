import os
v=list(map(int,open('tree.txt').read().split()));P=[(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def end(i): # end index of the subtree at i
    n=1
    while n:
        n+= 3 if v[i]<10 else -1;i+=1
    return i
code=lambda z,i,j:25*z+5*i+j
def kids(i):
    o=[];k=i+1
    for _ in range(4):e=end(k);o.append((k,e));k=e
    return o
def ed(i):a,b=P[v[i]];return [code(0,a,b),code(0,b,a),code(1,a,b),code(1,b,a)]
D='../F5/Tree';os.makedirs(D,exist_ok=True);names=[];top=[]
for q,(k,e) in zip(ed(0),kids(0)):
    assert v[k]<10;row=[]
    for q2,(k2,e2) in zip(ed(k),kids(k)):
        n=len(names);names.append(n);w=v[k2:e2];ch=[w[i:i+400] for i in range(0,len(w),400)]
        s="/- One part of the decision tree for the covering lemma, written by a program and checked by the kernel. -/\nimport F5.Cover\nnamespace F5.Part%d\n"%n
        for i,c in enumerate(ch):s+=f"def r{i} : List Nat := [{','.join(map(str,c))}]\n"
        s+="def raw : List Nat := List.flatten ["+','.join(f"r{i}" for i in range(len(ch)))+f"]\ndef t : T := (parse 12 raw).1\nset_option maxRecDepth 100000 in\ntheorem ok : t.check [{q2},{q}] = true := by decide +kernel\nend F5.Part{n}\n"
        open(f'{D}/Part{n}.lean','w').write(s);row.append(n)
    top.append((P[v[k]],row))
s=''.join(f"import F5.Tree.Part{n}\n" for n in names)+"namespace F5\n/-- The whole tree. -/\ndef tree : T :=\n  .node %d %d\n"%P[v[0]]
s+='\n'.join("    (.node %d %d %s)"%(p[0],p[1],' '.join(f"Part{n}.t" for n in r)) for p,r in top)
s+="\n\ntheorem tree_ok : tree.check [] = true := by\n  simp only [tree, T.check, code]\n  simp [%s]\n#print axioms tree_ok\nend F5\n"%', '.join(f"Part{n}.ok" for n in names)
open('../F5/CoverTree.lean','w').write(s);print(len(names))
