"""Independently derive the finite ranges from (1) and (2)."""
from pathlib import Path
if not __debug__:
    raise RuntimeError("Enable assertions")

def residual(indices=(5,6)):
    for k in indices:
        top=((k+1)*(7*k-1)//(5*k-1) if k%2 else (17*k+5)//4)
        for m in range(3,top+1):
            N=2*m+k+1
            if N<16:
                continue
            B=N//2 if not N%2 else 3*(N//4)
            R=(3*k-1)*B-2*k*(N-2*k-2)
            if R>=3*(k-1)*((m+1)//2):
                yield N,m,B,R

if __name__=='__main__':
    import sys
    rows=list(residual())
    if '--sizes' in sys.argv:
        print(*(x[0] for x in rows))
    else:
        wdir=Path(__file__).parent
        table=[list(map(int,x.split())) for x in (wdir/'counts.txt').read_text().splitlines()]
        assert [tuple(x[:4]) for x in table]==rows
        sizes=[int(w.split()[0]) for w in (wdir/'words.txt').read_text().splitlines()]
        for N,m,B,R,a,b,words,calls in table:
            assert words==sizes.count(N) and calls>0
            assert a+b==1 and min(a,b)==0
        assert sum(r[-2] for r in table)==len(sizes)
        print('Checked',len(rows),'rows and',len(sizes),'terminal words.')

        extra=list(residual((7,9,11)))
        table=[list(map(int,x.split())) for x in (wdir/'extensions.txt').read_text().splitlines()]
        assert [tuple(x[:4]) for x in table]==extra
        assert all(a==0 and b==1 and words==0 and calls>0 for N,m,B,R,a,b,words,calls in table)
        print('Checked',len(extra),'more even rows, all empty.')
