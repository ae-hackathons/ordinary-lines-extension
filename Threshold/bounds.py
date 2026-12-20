"""Check the residual sizes and budgets in Sections 7 and 8."""
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")

def rows(path):
    return [tuple(map(int,s.split())) for s in
            (Path(__file__).parent/path).read_text().splitlines()[1:]]

def residual(k):
    # Theorem 2 supplies the cap, so no numerical size cutoff is presumed.
    top = ((k+1)*(7*k-1)//(4*k) if k%2 else (17*k*k+5*k)//(2*k+2))
    for m in range(3,top+1):
        N = 2*m+k+1
        if N < 16:
            continue
        B = (N//2 if N%2==0 else 3*(N//4))
        slack = (3*k-1)*B - 2*k*(N-2*k-2)
        if slack >= 3*(k-1)*(m//3+1):
            yield N,m,B,(slack//(3*(k-1)) if k>1 else -1)

assert not list(residual(1)) and not list(residual(3))
first = list(residual(2))
assert [x[0] for x in first] == [17,21,25]
for file in ('counts.txt','audit.txt'):
    table = rows(file)
    assert table[0][:3]==(17,8,12) and table[0][-1]>0
    assert all((N,m,B,0) in table for N,m,B,_ in first)
second = list(residual(4))
table = rows('two.txt')
assert table[0][:4]==(15,5,9,6) and table[0][4]>0
assert [x[:4] for x in table[1:]]==second
assert table[1][4]==8 and all(x[4]==0 for x in table[2:])
print('Residual sizes, budgets and terminal counts agree.')
print('Sizes for k=2:',*(x[0] for x in first))
print('Sizes for k=4:',*(x[0] for x in second))
