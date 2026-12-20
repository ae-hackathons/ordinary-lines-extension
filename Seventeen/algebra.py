"""Replay the terminal words and disprove each real realization, exactly."""
import hashlib
import json
import math
import sys
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path

if not __debug__:
    raise RuntimeError('Do not use -O. Checks must be enabled.')


def replay(word):
    name, *moves = word.split()
    N = {'F': 15, 'K': 13}.get(name[0], 17)
    m = int(name[1])
    n = N-m
    p = list(range(n))
    lines = [tuple(range(n, N))]
    label, cursor = n-1, n
    for token in moves:
        a, length = map(int, token.split(','))
        if a < 0:
            i = -a-1
            if i == 0:
                assert cursor == n
                label += 1
                cursor = 0
            assert i == cursor and n <= label < N and 1 <= length < m
            cursor += length
            extra = [label]
        else:
            i = a
            assert cursor == n and 2 <= length <= m
            extra = []
        assert i+length <= n
        block = p[i:i+length]
        assert block == sorted(block)
        lines.append(tuple(sorted(block+extra)))
        p[i:i+length] = reversed(block)
    assert cursor == n and label == N-1 and p == list(reversed(range(n)))
    assert sorted(e for l in lines for e in combinations(l, 2)) == list(combinations(range(N), 2))
    hist = Counter(map(len, lines))
    assert hist[2] == {'O4':10, 'O5':11, 'T3':13, 'K4':6, 'C8':12}[name]
    if name == 'T3':
        assert hist[3] == 41
    return name, tuple(sorted(lines))


def relabel(L, mapping):
    return tuple(sorted(tuple(sorted(mapping[i] for i in l)) for l in L))


def match(L, colors=(0,)*17):
    """Find a relabeling. The caller checks the entire image including two-point lines."""
    while True:
        stars = [[] for _ in colors]
        for l in L:
            sig = tuple(sorted(colors[i] for i in l))
            for i in l:
                stars[i].append(sig)
        signatures = [(c, tuple(sorted(s))) for c,s in zip(colors, stars)]
        index = {s:i for i,s in enumerate(sorted(set(signatures)))}
        new = tuple(index[s] for s in signatures)
        if new == colors:
            break
        colors = new
    counts = Counter(colors)
    if len(counts) == 17:
        return relabel(L, colors), colors
    color = min((size,c) for c,size in counts.items() if size>1)[1]
    return min(match(L, colors[:i]+(max(colors)+1,)+colors[i+1:])
               for i,c in enumerate(colors) if c==color)


# A polynomial is an exponent-pair -> integer dict. Missing terms are zero.
def sub(a,b):
    out = a.copy()
    for term,c in b.items():
        out[term] = out.get(term,0)-c
    return {t:c for t,c in out.items() if c}


def mul(a,b):
    out = {}
    for (i,j),c in a.items():
        for (r,s),d in b.items():
            t = (i+r,j+s)
            out[t] = out.get(t,0)+c*d
    return {t:c for t,c in out.items() if c}


def cross(a,b):
    return [sub(mul(a[j],b[k]),mul(a[k],b[j])) for j,k in [(1,2),(2,0),(0,1)]]


def det(P,i,j,k):
    f = {}
    for a,b in zip(cross(P[i],P[j]),P[k]):
        f = sub(f,mul(a,b))  # negative determinant
    return f


def construct(L, frame, steps):
    assert sorted(frame+[k for k,_,_ in steps]) == list(range(17))
    assert len(frame)==4 and all(len(set(frame).intersection(l))<=2 for l in L)
    z,u = {},{(0,0):1}
    P = dict(zip(frame,[(u,z,z),(z,u,z),(z,z,u),(u,u,u)]))
    variables = iter([{(1,0):-1},{(0,1):-1}])
    for k,a,b in steps:
        def support(pair):
            assert len(pair)==2 and pair[0]!=pair[1] and set(pair)<=P.keys()
            line, = [l for l in L if set(pair+[k])<=set(l)]
            return line
        first = support(a)
        if b is None:
            # P[k] ~ P[a0] + t P[a1]. The new parameter t is nonzero.
            minus_t = next(variables)
            P[k] = [sub(x,mul(minus_t,y)) for x,y in zip(P[a[0]],P[a[1]])]
        else:
            assert first != support(b)
            P[k] = cross(cross(P[a[0]],P[a[1]]),cross(P[b[0]],P[b[1]]))
        if not any(P[k]):
            return None  # Forced point would have homogeneous coordinates (0,0,0).
    return P


def primitive(f):
    # Dividing by a nonzero integer and powers of nonzero parameters is safe.
    if not f:
        return {}
    a,b = min(i for i,j in f),min(j for i,j in f)
    g = math.gcd(*f.values())
    return {(i-a,j-b):c//g for (i,j),c in f.items()}


def order(e):
    return sum(e),e[0]


def cancel(f, rows):
    # At every admissible pair of parameters, cancellation preserves
    # vanishing AND nonvanishing since the pivot row must vanish.
    while f:
        t = max(f,key=order)
        if t not in rows:
            break
        h = rows[t]
        g = math.gcd(f[t],h[t])
        left = {s:c*(h[t]//g) for s,c in f.items()}
        right = {s:c*(f[t]//g) for s,c in h.items()}
        f = primitive(sub(left,right))
    return f


def disprove(L,plan):
    frame,steps = plan
    P = construct(L,frame,steps)
    if P is None:
        return 'zero vector'
    required = {t for l in L for t in combinations(l,3)}
    variables = sum(b is None for k,a,b in steps)
    bound = 10 if variables==2 else 40
    equations = []
    for t in sorted(required):
        f = primitive(det(P,*t))
        if len(f)==1:
            return 'nonzero required determinant '+str(t)
        if f:
            equations.append(f)
    rows = {}
    for f in sorted(equations,key=lambda h:max(map(sum,h))):
        degree = max(map(sum,f))
        for s in range(bound-degree+1):
            for r in range(s+1 if variables==2 else 1):
                xpower = r if variables==2 else s
                w = {(i+xpower,j+s-xpower):c for (i,j),c in f.items()}
                w = cancel(w,rows)
                if len(w)==1:
                    return 'nonzero monomial'
                if w:
                    rows[max(w,key=order)] = w
    for t in combinations(range(17),3):
        if t in required:
            continue
        f = primitive(det(P,*t))
        if f and max(map(sum,f))>bound:
            continue
        if not cancel(f,rows):
            return 'extra triple '+str(t)
    raise AssertionError('No contradiction. Do not count this as a rejection.')


def main():
    base = Path(__file__).resolve().parent
    plans = {}
    for lines,plan in json.loads((base/'plans.json').read_text()):
        key = tuple(map(tuple,lines))
        assert key not in plans
        plans[key] = plan
    seen = defaultdict(Counter)
    count = Counter()
    for line in sys.stdin:
        name,L = replay(line)
        count[name] += 1
        if name[0] in 'OT':
            key,mapping = match(L)
            assert sorted(mapping)==list(range(17))
            assert key in plans and key==relabel(L,mapping)
            seen[name][key] += 1
    assert count['O4']==32 and count['O5']==8 and count['T3']==1432
    assert count['C8']>0 and count['K4']>0
    assert set(plans)=={key for group in seen.values() for key in group}
    print('terminal words',sorted(count.items()))
    for name in sorted(seen):
        print(name,len(seen[name]),'representatives')
        for L,num in sorted(seen[name].items()):
            identifier = hashlib.sha256(repr(L).encode()).hexdigest()[:12]
            print(name,identifier,num,disprove(L,plans[L]))
    print('Every candidate contradicted by exact arithmetic.')


if __name__=='__main__':
    main()
