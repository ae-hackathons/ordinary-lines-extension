"""Adversarial checks using exact coordinates and the standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, groupby, product
from math import gcd, isqrt

if not __debug__:
    raise RuntimeError("Run without -O to retain all checks")


def cross(p, q):
    x, y, z = p
    a, b, c = q
    return y*c-z*b, z*a-x*c, x*b-y*a


def normal(v):
    g = gcd(*v)
    if next(x for x in v if x) < 0:
        g = -g
    return tuple(x//g for x in v)


def rotation_tests(m, B):
    # Stars and bars, leaving one slack variable. Check every candidate start.
    total = some_bad = tight = 0
    for bars in combinations(range(m+B), m):
        a = [j-i-1 for i,j in zip((-1,)+bars, bars)]
        works = 0
        for r in range(m):
            cost = 0
            for k in range(1, m+1):
                cost += a[(r+k-1)%m]
                if cost*m > k*B:
                    break
            else:
                works += 1
        assert works
        total += 1
        some_bad += works < m
        tight += works == 1
    print("rotation", m, B, "vectors", total, "some starts fail", some_bad,
          "one valid start", tight)


def geometric_test(P, lines, L, on_L, counts):
    # Choose x', y' as two old coordinates and z'=L dot P.
    h = next(i for i in range(3) if L[i])
    i, j = (h+1)%3, (h+2)%3
    def slope(x,y):
        return (0,F(y,x)) if x else (1,0)
    marked = {}
    finite = {}
    for u, point in enumerate(P):
        x,y = point[i],point[j]
        z = sum(a*b for a,b in zip(L,point))
        if z:
            finite[u] = F(x,z),F(y,z)
        else:
            marked[slope(x,y)] = u
    assert set(marked.values()) == on_L and len(marked) == len(on_L)
    directions = set(marked)
    for (x,y),(a,b) in combinations(finite.values(),2):
        directions.add(slope(a-x,b-y))
    ordinary = set()
    previous = None
    events = []
    for event in sorted(directions):
        vert,s = event
        # Sweep y-s*x for s from -infinity to infinity, then cross vertical.
        # Rows use exact values at the tie and the one-sided derivative.
        rows = [(-x,y,u) if vert else (y-s*x,x,u)
                for u,(x,y) in finite.items()]
        rows.sort()
        before = [u for v,d,u in rows]
        after = [u for v,d,u in sorted(rows,key=lambda t:(t[0],-t[1]))]
        if previous is not None:
            assert before == previous
        previous = after
        groups = [[u for _,_,u in G] for _,G in groupby(rows,key=lambda t:t[0])]
        assert [u for g in groups for u in reversed(g)] == after
        events.append((before,groups,after))
        ties = sum(len(g)>1 for g in groups)
        if event in marked:
            counts["marks with no tie"] += ties==0
            counts["marks with multiple ties"] += ties>=2
        else:
            counts["unmarked with multiple ties"] += ties>=2
        for g in groups:
            if event in marked:
                ids = g+[marked[event]]
                charge = len(g)==1
            else:
                if len(g)==1:
                    continue
                ids = g
                charge = len(g)==2
            # Check against the whole original projective line.
            real = lines[normal(cross(P[ids[0]],P[ids[1]]))]
            assert set(ids) == real
            if charge:
                pair = tuple(sorted(ids))
                assert pair not in ordinary
                ordinary.add(pair)
    assert ordinary == {tuple(sorted(S)) for S in lines.values() if len(S)==2}
    # Try ALL seams in the half-turn rather than only those after marks.
    # At the seam the order in the second half is reversed, labels are fixed.
    assert events[-1][-1] == events[0][0][::-1]
    for cut,(initial,_,_) in enumerate(events):
        labels = {u:i for i,u in enumerate(initial)}
        for t in range(cut,cut+len(events)):
            _,blocks,_ = events[t%len(events)]
            for g in blocks:
                a = [labels[u] for u in g]
                if t >= len(events):
                    a.reverse()
                assert a == sorted(a)
        counts["seams"] += 1
    counts["charts"] += 1


def grid():
    counts = Counter()
    grid_points = [(x,y,1) for x,y in product(range(4),range(3))]
    for size in range(4,len(grid_points)+1):
        for P in combinations(grid_points,size):
            lines = {}
            for u,v in combinations(range(size),2):
                line = normal(cross(P[u],P[v]))
                lines.setdefault(line,set()).update([u,v])
            if len(lines)==1:
                continue
            counts["point sets"] += 1
            for L,pts in lines.items():
                if len(pts)>=3:
                    geometric_test(P,lines,L,pts,counts)
    for name in sorted(counts):
        print(name,counts[name])
    assert all(v>0 for v in counts.values())


def target_sizes():
    # Use both heavily tied directions and directions with no finite pair.
    # Sample contiguous windows and reorder the windows deterministically.
    finite = [(x,y,1) for x,y in product(range(4), range(4))]
    marks = [(0,1,0),(1,0,0),(1,1,0),(1,-1,0),(2,1,0),(1,-2,0),
             (3,1,0),(2,3,0),(1,7,0),(7,1,0),(3,-1,0),(5,3,0)]
    counts=Counter()
    for n,m in [(10,5),(12,5),(11,6),(10,7),(9,8)]:
        for offset in range(16):
            for phase in range(len(marks)):
                P=[finite[(offset+5*i)%16] for i in range(n)]
                P.extend(marks[(phase+j)%len(marks)] for j in range(m))
                lines={}
                for a,b in combinations(range(n+m),2):
                    L=normal(cross(P[a],P[b]))
                    lines.setdefault(L,set()).update([a,b])
                horizon=(0,0,1)
                geometric_test(P,lines,horizon,lines[horizon],counts)
    for name in sorted(counts):
        print("target",name,counts[name])
    assert counts["charts"]==960


def octagon(size):
    # Calculate in both images of Z[sqrt(2)] mod p. All coordinates
    # have coefficients <=2 in absolute value. For 3x3 determinants
    # the two coefficient bounds are 6*8*7=336 and 6*8*5=240.
    p=1009
    assert all(p%i for i in range(2,isqrt(p)+1))
    roots=[s for s in range(p) if s*s%p==2]
    assert len(roots)==2
    charts=[]
    for s in roots:
        P=[(2,0,2),(s,s,2),(0,2,2),(-s,s,2),(-2,0,2),(-s,-s,2),
           (0,-2,2),(s,-s,2)]
        P += [(1,y,0) for y in (0,1,-1,s-1,1-s,s+1,-1-s)]
        if size==17:
            P += [(0,1,0),(0,0,1)]
        for i,j in combinations(range(size),2):
            assert any(z%p for z in cross(P[i],P[j]))
        charts.append(P)
    lines=set()
    for i,j in combinations(range(size),2):
        def hits(P,k):
            L=cross(P[i],P[j])
            return sum(x*y for x,y in zip(L,P[k]))%p==0
        lines.add(tuple(k for k in range(size) if all(hits(P,k) for P in charts)))
    hist = dict(sorted(Counter(map(len,lines)).items()))
    print("octagon",size,"roots",roots,"histogram",hist)
    assert hist==({2:9,3:25,7:1} if size==15 else {2:12,3:24,4:4,8:1})


def profiles(N,B):
    # Include every multiset of multiplicities with the correct pair sum,
    # subject only to Kelly-Moser and the elementary join bound.
    T=N*(N-1)//2
    allowed=[m for m in range(3,N) if (N-m)*(2*m-N+1)<=B]
    def rec(t,left,idx,used):
        if left==0:
            assert set(used).intersection([5,8])
            if N==15:
                assert 5 in used
            return 1
        return sum(rec(t,left-w,i,used+[m])
                   for i,m in enumerate(allowed) if i>=idx
                   and (w:=m*(m-1)//2)<=left)
    print("profiles",N,[(t,rec(t,T-t,0,[])) for t in range(B+1) if 7*t>=3*N])


if __name__=="__main__":
    profiles(15,8)
    profiles(17,9)
    for m,b in [(5,8),(5,9),(6,11),(7,11),(8,11),(7,9),(8,12)]:
        rotation_tests(m,b)
    for n in (15,17):
        octagon(n)
    grid()
    target_sizes()
