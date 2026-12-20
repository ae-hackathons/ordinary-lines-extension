from make import layers, bank
from pathlib import Path
HEADER='''namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
'''
def data(m):
    groups=[]
    with open(f'Rows{m}.lean','w') as w:
        print('import Packed\n'+HEADER,file=w)
        def emit(s,name):
            if len(s)<=96:
                value=bank(s)
            else:
                cut=len(s)//2
                emit(s[:cut],name+'a')
                emit(s[cut:],name+'b')
                value=f'(.node {s[cut][0]} {name}a {name}b)'
            print(f'noncomputable def {name} : Bank := {value}',file=w)
        for j,s in enumerate(layers(m),1):
            emit(s, f't{m}_{j}')
            groups.append(s)
        print('end Exclude',file=w)
    return groups
def proof(m,groups):
    b=6 if m<=4 else 8
    with open(f'Check{m}.lean','w') as w:
        print(f'import Rows{m}\n'+HEADER,file=w)
        print('''private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl''',file=w)
        print(f'theorem init{m} : mark {m} ({b}/{m}) t{m}_1.has 0 (List.range {15-m}) = true := by decide +kernel',file=w)
        for j,s in enumerate(groups,1):
            after=f't{m}_{j+1}' if j<m else 'Bank.nil'
            def prove(ss,name):
                prop=f'{name}.all (cell {m} ({j}*{b}/{m}) t{m}_{j} (follow {m} {b} {j} {after})) = true'
                if len(ss)<=384:
                    p='by decide +kernel'
                else:
                    cut=len(ss)//2
                    prove(ss[:cut],name+'a')
                    prove(ss[cut:],name+'b')
                    p=f'combine (pivot := {ss[cut][0]}) good_{name}a good_{name}b'
                print(f'theorem good_{name} : {prop} := {p}',file=w)
            prove(s, f't{m}_{j}')
            print(f'theorem ok{m}_{j} : check {m} {b} {j} t{m}_{j} {after} = true := good_t{m}_{j}',file=w)
        print(f'#print axioms ok{m}_{m}\nend Exclude',file=w)

def split(m):
    src=Path(f'Check{m}.lean')
    lines=src.read_text().splitlines()
    jobs=12 if m==3 else 2
    tasks=[l for l in lines if l.startswith('theorem good_') and l.endswith('+kernel')]
    imports=[]
    for i in range(jobs):
        stem=f'Proof{m}Part{i}'
        imports.append('import '+stem)
        Path(stem+'.lean').write_text(f'import Rows{m}\n'+HEADER+'\n'.join(tasks[i::jobs])+'\nend Exclude\n')
    src.write_text('\n'.join(imports+[l for l in lines[1:] if l not in tasks])+'\n')

if __name__=='__main__':
    for m in range(3,15):
        proof(m,data(m))
    for m in (3,4,5):split(m)
