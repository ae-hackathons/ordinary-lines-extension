from fifteen import mark,gap,deque
from pathlib import Path
def layers(m):
    b=6 if m<=4 else 8
    s={ (tuple(range(15-m)),0) }
    for j in range(1,m+1):
        lim=j*b//m
        s={(q,d+c) for p,d in s for q,c in mark(p, lim-d,m)}
        todo=deque(s)
        while todo:
            p,d=todo.popleft()
            for q,c in gap(p,lim-d,m):
                if (q,d+c) not in s:
                    s.add((q,d+c))
                    todo.append((q,d+c))
        yield sorted((d+sum(x*16**(k+1) for k,x in enumerate(p)),p,d) for p,d in s)
def bank(s):
    if not s:return 'Bank.nil'
    if len(s)==1:
        k,p,d=s[0]
        return f'(.leaf {d} (unpack {k//16} {len(p)}))'
    k=len(s)//2
    return f'(.node {s[k][0]} {bank(s[:k])} {bank(s[k:])})'
