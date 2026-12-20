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
    total = {'K': 13, 'F': 15, 'A': 15, 'B': 16, 'D': 18, 'X': 20}.get(tag[0], 17)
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
    if tag.startswith('E'):
        assert tag in ('E5','E6','E7','E8') and 11 <= hist[2] <= 12
    elif tag[0] in 'ABDX':
        assert hist[2] == {'A': 9, 'B': 8, 'D': 9, 'X': 10}[tag[0]]
    else:
        assert hist[2] == {'O4': 10, 'O5': 11, 'T3': 13, 'C8': 12, 'K4': 6}[tag]
    if tag == 'T3':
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


def main():
    totals, rejected = Counter(), Counter()
    for row, line in enumerate(sys.stdin, 1):
        tag, L, blocks = read_word(line)
        totals[tag] += 1
        if tag in ('K4','C8'):
            continue
        witness = obstruction(L, blocks)
        assert witness is not None, 'No obstruction. Investigate this candidate.'
        certify(L, witness)
        key = tag, witness[0]
        if not rejected[key] and '--examples' in sys.argv:
            print('word', row, tag, witness)
            print('lines of size at least three', blocks)
        rejected[key] += 1
    assert totals == Counter(O4=32, O5=8, T3=1432, C8=21, K4=2)
    assert sum(rejected.values()) == 1472
    for key, count in sorted(rejected.items()):
        print(*key, count)
    print('All 1472 candidate words have a checked geometric contradiction.')
    print('Replayed both positive controls (21 and 2 words).')


if __name__ == '__main__':
    main()
