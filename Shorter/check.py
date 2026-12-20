"""Find a Pappus or Desargues obstruction directly in every terminal word.

No relabeling, coordinate plans, external libraries or numerical tests.
The only logic that accepts an obstruction is in certify().
"""
import sys
from collections import Counter
from itertools import combinations, permutations

if not __debug__:
    raise RuntimeError("Run without -O. Assertions are part of the proof.")


def read_word(line):
    tag, *tokens = line.split()
    total = int(tag)
    assert total in (17,19,21)
    m = (total-7)//2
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
    assert hist[2] <= 3*(total//4)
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


def main():
    totals=Counter()
    for i,row in enumerate(sys.stdin,1):
        N,L,blocks=read_word(row)
        w=obstruction(L,blocks)
        assert w, (i,N,"survivor")
        certify(L,w)
        print(i,N,*w)
        totals[N,w[0]]+=1
    for k,v in sorted(totals.items()):
        print(*k,v,file=sys.stderr)
if __name__=='__main__':
    main()
