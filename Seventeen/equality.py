"""Verify equality cases by direct comparison to explicit geometric models."""
from collections import Counter
from itertools import combinations
import sys
from check import read_word, obstruction, certify

# Compute over Z[r]/(r^3-r-1) using triples of integer coefficients.
zero, one, neg, minus_r = (0,0,0), (1,0,0), (-1,0,0), (0,-1,0)
minus_inverse = (1,0,-1)       # r^(-1) = r^2 - 1


def mult(a,b):
    f = [0]*5
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            f[i+j] += x*y
    for i in (4,3):
        f[i-2] += f[i]
        f[i-3] += f[i]
    return tuple(f[:3])


def cross(a,b):
    return tuple(tuple(x-y for x,y in zip(mult(a[j],b[k]),mult(a[k],b[j])))
                 for j,k in ((1,2),(2,0),(0,1)))


def perpendicular(a,b):
    return all(sum(column)==0 for column in zip(*(mult(x,y) for x,y in zip(a,b))))


def plastic_lines():
    z,u,v,r,t = zero,one,neg,minus_r,minus_inverse
    # See the table in the paper. The order is the labeling of the first A5 word.
    points = [(u,u,r), (u,z,z), (u,z,t), (u,r,u), (u,z,v),
              (u,t,z), (u,z,r), (u,v,z), (r,u,u), (u,r,z),
              (z,u,r), (z,u,v), (z,u,t), (z,u,z), (z,z,u)]
    lines = set()
    for i,j in combinations(range(15), 2):
        normal = cross(points[i], points[j])
        assert normal != (z,z,z)
        line = frozenset(k for k,p in enumerate(points) if perpendicular(p,normal))
        assert {i,j} <= line
        lines.add(line)
    assert Counter(map(len,lines)) == Counter({2:9, 3:22, 5:3})
    assert sum(len(b)*(len(b)-1)//2 for b in lines)==105
    return lines


def check_plastic(L, model):
    # Allow either of two explicit permutations. Always compare entire line sets.
    for perm in (list(range(15)), [10,3,11,5,12,7,0,9,13,8,2,4,6,14,1]):
        assert sorted(perm)==list(range(15))
        if {frozenset(perm[i] for i in b) for b in L.values()} == model:
            return 'plastic'
    raise AssertionError('Unrecognized 15-point incidence structure')


# Entries are (index of each finite point, first marked sum). None means center.
odd = ([0,8,1,7,2,6,3,5,4], 0)
even = ([0,1,7,2,6,3,5,4], 1)
templates = {
    'A7': [even],
    'B8': [even],
    'E8': [odd, ([4,5,3,6,2,7,1,8,0], 0), ([0,1,7,2,None,6,3,5,4], 1)],
    'D9': [odd, ([0,1,8,2,7,3,6,4,5], 1)],
    'X10': [([0,1,9,2,8,3,7,4,6,5], 1)]
}


def polygon(tag,L):
    m = int(tag[1:])
    for q,first in templates[tag]:
        n = len(q)
        vertices = [i for i in range(n) if q[i] is not None]
        h = len(vertices)
        assert sorted(q[i] for i in vertices)==list(range(h))
        assert L[n,n+1] == frozenset(range(n,n+m))
        pairs = list(combinations(vertices,2))
        def residue(pair):
            i,j = pair
            return (q[i]+q[j]) % h
        # Each of four consecutive sums must supply the whole prescribed class.
        if not all(n+s in L[pair] for s in range(4) for pair in pairs
                   if residue(pair)==(s+first)%h):
            continue
        # By the four-direction lemma the finite vertices are now forced.
        for k in range(n,n+m):
            sums = {residue(pair) for pair in pairs if k in L[pair]}
            if len(sums)>1:
                return 'mixed sums (impossible)'
            assert sums == {(k-n+first)%h}
        center = q.index(None) if None in q else None
        if center is not None:
            assert tag=='E8' and h==8
        for i,j in pairs:
            expected = {i,j}
            index = (residue((i,j))-first)%h
            if index<m:
                expected.add(n+index)
            if center is not None and (q[i]-q[j])%h == h//2:
                expected.add(center)
            assert L[i,j] == expected
        # With a center, at least two distinct diameters force its position.
        # All remaining pairs are singles joining the infinity line to finite points.
        assert all(len(b)==2 or b==L[n,n+1] or len(b.intersection(vertices))>=2
                   for b in set(L.values()))
        return 'octagon with center' if center is not None else 'regular '+str(h)+'-gon'
    raise AssertionError('No verified system of four consecutive sums')


def main():
    counts = Counter()
    model = plastic_lines()
    for row in sys.stdin:
        tag,L,blocks = read_word(row)
        witness = obstruction(L,blocks)
        if witness is not None:
            certify(L,witness)
            result = witness[0]
        elif tag=='A5':
            result = check_plastic(L,model)
        else:
            result = polygon(tag,L)
        counts[tag,result] += 1
    assert sum(counts.values())==1070
    for key,num in sorted(counts.items()):
        print(*key,num)
    print('All cases accounted for. Plastic model has 9 doubles, 22 triples, 3 quintuples.')


if __name__=='__main__':
    main()
