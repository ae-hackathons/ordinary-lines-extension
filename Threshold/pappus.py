"""Replay a sweep and produce a Pappus witness checked on its original labels."""
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")

def replay(line):
    head, *steps = line.split()
    N = int(head)
    assert N == 17
    n, m = 11, 6
    order = list(range(n))
    blocks = [frozenset(range(n, N))]
    stage, cursor = 0, n
    for move in steps:
        slot, r = map(int, move.split(','))
        i = -1-slot if slot < 0 else slot
        assert 0 <= i < i+r <= n
        group = order[i:i+r]
        assert group == sorted(group)
        order[i:i+r] = group[::-1]
        if slot < 0:
            if i == 0:
                assert cursor == n
                stage += 1
                cursor = 0
            assert 1 <= stage <= m and cursor == i and 1 <= r < m
            cursor += r
            group.append(n+stage-1)
        else:
            assert 1 <= stage <= m and 2 <= r <= m and cursor == n
        blocks.append(frozenset(group))
    assert stage == m and cursor == n and order == list(reversed(range(n)))
    L = {}
    for block in blocks:
        for pair in permutations(block,2):
            assert pair not in L
            L[pair] = block
    assert set(L) == set(permutations(range(N),2))
    assert Counter(map(len,blocks))[2] <= 12
    return blocks,L

pairs = tuple(combinations(range(3),2))
def certify(L,A,B,X):
    assert len(set(A+B+X)) == 9
    assert A[2] in L[A[:2]] and B[2] in L[B[:2]]
    assert L[A[:2]].isdisjoint(B) and L[B[:2]].isdisjoint(A)
    for (i,j),x in zip(pairs,X):
        left, right = L[A[i],B[j]], L[A[j],B[i]]
        assert left != right and left & right == {x}
    assert X[2] not in L[X[:2]]

def find(blocks,L):
    triples = [t for block in blocks for t in combinations(sorted(block),3)]
    for A,D in combinations(triples,2):
        if not L[A[:2]].isdisjoint(D) or not L[D[:2]].isdisjoint(A):
            continue
        for B in permutations(D):
            intersections = [L[A[i],B[j]] & L[A[j],B[i]] for i,j in pairs]
            if not all(len(v)==1 for v in intersections):
                continue
            X = tuple(next(iter(v)) for v in intersections)
            if len(set(A+B+X))==9 and X[2] not in L[X[:2]]:
                certify(L,A,B,X)
                return A,B,X
    raise RuntimeError("No Pappus certificate")

words = (Path(__file__).parent/'words.txt').read_text().splitlines()
assert len(words)==8
for i,word in enumerate(words,1):
    print(i, *find(*replay(word)))
