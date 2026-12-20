"""Check complete records for the ordinary-line and orchard searches.
Every geometric contradiction is verified on the replayed lines.
"""
import sys
from collections import Counter
from itertools import combinations, permutations

if not __debug__:
    raise RuntimeError("Run without -O. Assertions are part of the proof.")


def read_word(line):
    tag, *tokens = line.split()
    if tag.startswith('T'):
        total, m = int(tag[1:]), 3
    else:
        total = {'C':17, 'M':19}[tag[0]]
        m = int(tag[1:])
    n = total - m
    order = list(range(n))
    blocks = [frozenset(range(n, total))]
    marks, cursor = 0, n
    for token in tokens:
        slot, size = map(int, token.split(','))
        start = slot if slot >= 0 else -slot-1
        assert 0 <= start < start+size <= n
        piece = order[start:start+size]
        assert piece == sorted(piece)
        order[start:start+size] = piece[::-1]
        if slot < 0:
            if start == 0:
                assert cursor == n
                marks += 1
                cursor = 0
            assert 1 <= marks <= m and cursor == start and 1 <= size < m
            cursor += size
            piece.append(n+marks-1)
        else:
            assert 1 <= marks <= m and cursor == n and 2 <= size <= m
        blocks.append(frozenset(piece))
    assert marks == m and cursor == n and order == list(range(n))[::-1]
    through = {}
    for block in blocks:
        for pair in permutations(block, 2):
            assert pair not in through
            through[pair] = block
    assert set(through) == set(permutations(range(total), 2))
    hist = Counter(map(len, blocks))
    assert hist[2] <= (13 if tag in ('C3','T20') else 12)
    if tag == 'T20':
        assert hist[3] == 59
    if tag == 'C3':
        assert hist[3] == 41
    return tag, through, sorted(tuple(sorted(b)) for b in blocks if len(b) >= 3)


def certify(L, witness):
    """Check all hypotheses and the false conclusion using the original word."""
    kind, A, B, X, center = witness
    assert len(A) == len(B) == len(X) == 3
    labels = A+B+X
    if kind == 'Pappus':
        assert center is None and len(set(labels)) == 9
        assert A[2] in L[A[:2]] and B[2] in L[B[:2]]
        assert L[A[:2]].isdisjoint(B) and L[B[:2]].isdisjoint(A)
    else:
        assert kind == 'Desargues' and len(set(labels+(center,))) == 10
        assert A[2] not in L[A[:2]] and B[2] not in L[B[:2]]
        assert all(center in L[a,b] for a,b in zip(A,B))
        assert len({L[center,a] for a in A}) == 3
    for x, (i,j) in zip(X, combinations(range(3), 2)):
        if kind == 'Pappus':
            first, second = L[A[i],B[j]], L[A[j],B[i]]
        else:
            first, second = L[A[i],A[j]], L[B[i],B[j]]
        assert first != second and first & second == {x}
    assert X[2] not in L[X[:2]]


def obstruction(L, blocks):
    triples = [t for b in blocks for t in combinations(b, 3)]
    for A, D in combinations(triples, 2):
        if not L[A[:2]].isdisjoint(D) or not L[D[:2]].isdisjoint(A):
            continue
        a,b,c = A
        for u,v,w in permutations(D):
            X = L[a,v] & L[b,u]
            if not X:
                continue
            Y = L[a,w] & L[c,u]
            if not Y:
                continue
            Z = L[b,w] & L[c,v]
            if Z:
                x,y,z = map(min, (X,Y,Z))
                if x != y and z not in L[x,y]:
                    return 'Pappus', A, (u,v,w), (x,y,z), None
    for o in range(1 + max(a for a,b in L)):
        rays = [(a,b) for block in blocks if o in block
                for a,b in permutations([i for i in block if i != o], 2)]
        for (a,u),(b,v),(c,w) in combinations(rays, 3):
            if len({L[o,a],L[o,b],L[o,c]}) != 3 or len({a,b,c,u,v,w}) != 6 or c in L[a,b] or w in L[u,v]:
                continue
            X = L[a,b] & L[u,v]
            if not X:
                continue
            Y = L[a,c] & L[u,w]
            if not Y:
                continue
            Z = L[b,c] & L[v,w]
            if Z:
                x,y,z = map(min, (X,Y,Z))
                if len({a,b,c,u,v,w,x,y,z,o}) == 10 and z not in L[x,y]:
                    return 'Desargues', (a,b,c), (u,v,w), (x,y,z), o
    return None


def relabel(L, mapping):
    return tuple(sorted(tuple(sorted(mapping[i] for i in l)) for l in L))


def match(L, colors=(0,)*20):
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
    if len(counts) == 20:
        return relabel(L, colors), colors
    color = min((size,c) for c,size in counts.items() if size>1)[1]
    return min(match(L, colors[:i]+(max(colors)+1,)+colors[i+1:])
               for i,c in enumerate(colors) if c==color)


# Two one-variable constructions for the remaining 20-point incidence lists.
# Each row is (point made, first supporting line, second supporting line).
# A missing second line means use the parameter x on the first line.
A = ([0,3,12,17], [
    (16,(0,17),(3,12)), (13,(0,12),(3,17)), (5,(12,17),(13,16)),
    (7,(0,3),None), (11,(3,5),(7,13)), (14,(0,11),(5,7)),
    (2,(11,12),(13,14)), (10,(0,5),(3,14)), (1,(10,13),(14,17)),
    (4,(1,5),(2,3)), (8,(0,4),(1,11)), (9,(1,7),(2,10))])
B = ([0,3,4,7], [
    (13,(0,4),None), (9,(3,13),(4,7)), (11,(0,9),(7,13)),
    (17,(3,7),(4,11)), (1,(0,3),(13,17)), (6,(1,7),(3,11)),
    (8,(0,17),(6,9)), (2,(3,4),(7,8)), (19,(0,2),(1,4)),
    (5,(1,8),(2,6))])


def cross(u,v):
    return tuple(u[i]*v[j]-u[j]*v[i] for i,j in ((1,2),(2,0),(0,1)))


def coordinate_obstruction(L):
    key, mapping = match(tuple(sorted(tuple(sorted(b)) for b in set(L.values()))))
    assert sorted(mapping) == list(range(20))
    assert key == relabel(set(L.values()),mapping)
    line = {(a,b):bunch for bunch in key for a,b in permutations(bunch,2)}
    first = len(line[0,1])==2
    frame,steps = A if first else B
    assert all(c not in line[a,b] for a,b,c in combinations(frame,3))
    degree = dict.fromkeys(frame,0)
    assert sum(v is None for _,u,v in steps)==1
    for k,u,v in steps:
        assert k not in degree and k in line[u]
        if v is None:
            degree[k] = max(degree[u[0]],1+degree[u[1]])
        else:
            assert k in line[v] and line[u]!=line[v]
            degree[k] = sum(degree[i] for i in u+v)
    if first:
        assert 17 in line[9,11] and 9 not in line[0,5]
        bound = max(degree[0]+degree[5]+degree[9],
                    1+degree[9]+degree[11]+degree[17])
    else:
        bound = degree[5]
    # Interpolation. The raw homogeneous coordinates at all samples are
    # polynomial evaluations. Even singular samples are legitimate here.
    for x in range(bound+1):
        P = dict(zip(frame,[(1,0,0),(0,1,0),(0,0,1),(1,1,1)]))
        def join(i,j):
            return cross(P[i],P[j])
        def det(i,j,k):
            return sum(a*b for a,b in zip(join(i,j),P[k]))
        for k,u,v in steps:
            if v is None:
                P[k] = tuple(a+x*b for a,b in zip(P[u[0]],P[u[1]]))
            else:
                P[k] = cross(join(*u),join(*v))
        if first:
            assert 2*det(0,5,9)+x*det(9,11,17)==0
        else:
            assert P[5]==(0,0,0)
    return ('identity A' if first else 'identity B')+' (degree <= '+str(bound)+')'


def decagon(L):
    # Labels 0..9 are indexed by these residues. The marked sums are 1..9.
    q = [0,1,9,2,8,3,7,4,6,5]
    assert sorted(q)==list(range(10))
    assert L[10,11] == frozenset(range(10,19))
    for i,j in combinations(range(10),2):
        s=(q[i]+q[j])%10
        assert L[i,j] == ({i,j,s+9} if s else {i,j})
    assert Counter(map(len,set(L.values())))==Counter({2:12,3:41,9:1})


def main():
    counts=Counter()
    for row in sys.stdin:
        tag,L,blocks=read_word(row)
        if tag=='M9':
            decagon(L)
            reason='decagon'
        else:
            witness=obstruction(L,blocks)
            if witness is not None:
                certify(L,witness)
                reason=witness[0]
            else:
                assert tag=='T20', 'Unresolved candidate'
                reason=coordinate_obstruction(L)
        counts[tag,reason]+=1
    assert counts['M9','decagon']==1
    for key,count in sorted(counts.items()):
        print(*key,count)
    print('Checked',sum(counts.values()),'words. Every non-decagon word is impossible.')


if __name__=='__main__':
    main()
