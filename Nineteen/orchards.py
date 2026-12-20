"""Exact lower constructions for the orchard problem. No floating point."""
from itertools import combinations
from collections import Counter

if not __debug__:
    raise RuntimeError('Assertions must be enabled.')


def sporadic(n):
    # Keep integers in the indicated power basis. A coefficient tuple is
    # constant term first. The tuple 'rule' represents the highest power.
    if n==16:
        rule=(1,-4)            # y^2 = 1-4y
    elif n==19:
        rule=(-7,7,0)          # y^3 = 7y-7
    else:
        raise ValueError(n)
    d=len(rule)
    def element(*a):
        return a+(0,)*(d-len(a))
    def add(a,b):
        return tuple(x+y for x,y in zip(a,b))
    def scale(c,a):
        return tuple(c*x for x in a)
    def mul(a,b):
        w=[0]*(2*d-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                w[i+j]+=x*y
        for i in range(2*d-2,d-1,-1):
            for j,r in enumerate(rule):
                w[i-d+j]+=w[i]*r
        return tuple(w[:d])
    def cross(P,Q):
        return tuple(add(mul(P[i],Q[j]),scale(-1,mul(P[j],Q[i])))
                     for i,j in ((1,2),(2,0),(0,1)))
    def dot(P,Q):
        return tuple(map(sum,zip(*(mul(a,b) for a,b in zip(P,Q)))))
    def rotate(P):
        a,b,c=P
        return add(scale(-1,a),scale(-3,b)),add(a,scale(-1,b)),scale(2,c)
    h=n-1
    z,u=element(0),element(1)
    if n==16:
        a,b,c=u,element(0,1),u
    else:
        a,b,c=element(0,1),element(0,-3,2),element(-6,4)
    base={0:(z,u,z), 1:(a,b,c), h-1:(a,scale(-1,b),c),
          2:(scale(-1,a),b,scale(2,c)), h-2:(scale(-1,a),scale(-1,b),scale(2,c))}
    if n==19:
        base[9]=(u,z,u)
    P={h:(z,z,u)}
    for i,V in base.items():
        for j in range(3):
            k=(i+j*(h//3))%h
            assert k not in P
            P[k]=V
            V=rotate(V)
    assert sorted(P)==list(range(n))
    lines=set()
    for i,j in combinations(range(n),2):
        normal=cross(P[i],P[j])
        assert normal!=(z,z,z)
        line=tuple(k for k in range(n) if dot(P[k],normal)==z)
        assert i in line and j in line
        lines.add(line)
    assert max(map(len,lines))==3
    expected={t for t in combinations(range(h),3) if sum(t)%h==0}
    for j in range(3):
        for offset in (1,-1):
            i=(offset+j*h//3)%h
            expected.add(tuple(sorted((i,(-2*i)%h,h))))
    assert expected=={line for line in lines if len(line)==3}
    return Counter(map(len,lines))


def main():
    for n,t in [(15,31),(16,37),(17,40),(18,46),(19,52),(20,57)]:
        if n in (16,19):
            counts=sporadic(n)
            assert counts[3]==t and counts[2]+3*t==n*(n-1)//2
            print(n,t,'three-point lines, exact determinant count')
        else:
            triples=[s for s in combinations(range(n),3) if sum(s)%n==0]
            assert len(triples)==t
            assert len({e for s in triples for e in combinations(s,2)})==3*t
            print(n,t,'three-point lines, cyclic cubic')


if __name__=='__main__':
    main()
