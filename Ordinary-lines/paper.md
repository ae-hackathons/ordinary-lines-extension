# Fifteen points determine at least nine ordinary lines

**Computer-assisted proof for review · Math Hackathon · 18 December 2026**

An ordinary line contains exactly two of the chosen points. Let f(N) be the minimum number of ordinary lines determined by N distinct real plane points that do not all lie on one line.

**Theorem.** Every set of 15 such points determines at least **nine** ordinary lines, and nine is attainable. For 17 points the same method gives **10 ≤ f(17) ≤ 12**. Among 17-point sets having at least six points on one line, the minimum is exactly 12.

The key move is to send five collinear points to infinity. They become five directions. In each of those directions, a line through a single remaining point is ordinary, while a line through two remaining points is already a three-point line. This reversal of what costs one makes an exhaustive search small.

## How many directions must be tested?

Write tᵣ for the number of lines containing exactly r points. The [Kelly–Moser theorem](https://doi.org/10.4153/CJM-1958-024-6) gives t₂ ≥ 3N/7, hence t₂ ≥ 7 for N = 15 and t₂ ≥ 8 for N = 17. This is the only external lower bound used. Counting unordered pairs gives

```math
\binom N2=\sum_{r\ge2}\binom r2t_r,\qquad
\binom N2-t_2\equiv t_5+t_8+t_{11}+t_{14}+\cdots\pmod3.
```

This works because r(r−1)/2 is 1 modulo 3 for r ≡ 2 modulo 3 and 0 otherwise.

Suppose a line L contains exactly m points with n = N−m others. Each point outside L makes m joins to L. At most n−1 of these joins contain another outside point, since each other outside point determines just one line through the first. The ordinary joins counted for two different outside points are distinct. This gives the bound

```math
t_2\ \ge\ n(m-n+1)=n(N+1-2n).
```

For N = 15 and m ≥ 8 this is at least 14. Indeed 1 ≤ n ≤ 7 and the concave quadratic takes the value 14 at both ends. For N = 17 and m ≥ 9 the analogous minimum is 16.

**Fifteen points.** If t₂ ≤ 8, it is 7 or 8. Subtracting it from 105 leaves 98 or 97. Neither is divisible by 3. The congruence forces a line of size 5, 8, 11 or 14, and the join bound leaves only 5. It remains to disprove a budget of eight with ten other points.

**Seventeen points.** If t₂ ≤ 9, it is 8 or 9. Subtracting it from 136 leaves 128 or 127, so a line of size 5 or 8 must exist. We test five directions on twelve points with budget nine. For the stronger conditional result we also test six, seven and eight directions with budget eleven. The last test includes the outstanding eight-direction case.

## Turning geometry into a finite search

Work in the real projective plane. Choose a projective transformation taking L to the line at infinity. Incidences and multiplicities are preserved, and exactly n points remain finite. The m selected points at infinity mark m distinct parallel directions. The line at infinity itself contains at least five selected points.

Rotate a unit vector u through half a turn, ordering the finite points x by their scalar products u·x. Start at a generic angle and label the points 0 through n−1 in increasing order. At the end u has changed sign, so the labels must be in reverse order. This is the rotating projection behind [Goodman and Pollack’s allowable sequences](https://doi.org/10.1016/0097-3165(80)90011-4).

For each pair x,y, the function u·(x−y) has exactly one zero in the sweep and changes sign there. At a tie, each set of equal projections forms a contiguous block of points on a line perpendicular to u. Immediately before their common tie, the labels in that block are increasing, since no pair in it has yet reversed. Immediately afterwards the whole block is reversed.

Use two rules. A direction refers to the direction perpendicular to u.

1. **Unmarked direction.** Reverse any contiguous increasing block of length at least two. Charge one for length two and zero for longer blocks. Several parallel tied lines give disjoint blocks. Processing those blocks separately in any order has the same effect and cost.

2. **Marked direction.** Partition the entire order into contiguous increasing blocks, allowing singletons. Reverse each block. Charge one for each singleton. The point at infinity in this direction lies on every one of these lines, so a singleton means exactly two selected points on the projective line. Include the all-singleton event even if there is no tie.

Every ordinary line contributes once. A line through two finite points is ordinary precisely when it is a two-element block in an unmarked direction. A line through one finite point and one selected point at infinity is ordinary precisely when it is a singleton at that marked event. Two selected points at infinity determine L, which is never ordinary here.

The search allows block orders that might have no geometric realization. This is safe for exclusion. Every genuine configuration supplies a path, and a missing path rules it out. Positive results need separate coordinates.

## Choosing where the sweep begins

Divide the cyclic half-turn into m intervals. Each starts just after one marked event and ends just after the next. It consists of zero or more unmarked reversals followed by one full marked partition. Let cᵢ count the ordinary lines in interval i. The costs repeat after a half-turn even though the projected order reverses.

**Rotation lemma.** If the total cost is at most B, the starting interval can be chosen so that for every k from 1 to m, the first k intervals together cost at most ⌊kB/m⌋.

To prove this, set S₀ = 0 and let Sⱼ be the sum of m cᵢ − B through interval j. We have Sₘ ≤ 0. Start just after an index r maximizing Sᵣ over 0 ≤ r < m. Before wrapping, each new partial sum is Sⱼ − Sᵣ ≤ 0, including j = m. After wrapping it is Sₘ − Sᵣ + Sⱼ ≤ 0. Dividing by m proves the claim. Relabel the finite points in projection order at this chosen start.

For 15 points the cumulative limits become **1, 3, 4, 6, 8**. We can enforce each limit throughout its interval because all costs are nonnegative. In particular the first interval can spend at most one ordinary line.

## Exhaustion and checks

Start with the identity permutation at cost zero. At step k, close the current set under all unmarked reversals up to the kth cost limit. From every result try all marked partitions under the same limit. This includes doing no unmarked moves. Only the permutations immediately after the marked event pass to the next step.

The recurrence is exhaustive by induction. Each unmarked reversal increases the inversion count by the number of pairs in its block, so the closure terminates. Marked partitions are generated by trying every legal first block and recurring on the suffix. At a given stage and permutation the cheaper history permits every continuation available to a more expensive one. Only the least cost need be retained. A state reached more cheaply later is expanded again.

Here are the JavaScript verifier’s counts of distinct permutations. The last column reports whether the required reverse order occurs after the final marked step.

| Finite points | Marked directions | Budget | Final orders | Reverse |
|---:|---:|---:|---:|---|
| 10 | 5 | 8 | 1,057 | Absent |
| 12 | 5 | 9 | 42,292 | Absent |
| 11 | 6 | 11 | 10,117 | Absent |
| 10 | 7 | 11 | 538 | Absent |
| 9 | 8 | 11 | 30 | Absent |

The first row rules out both seven and eight for 15 points. The remaining rows prove the lower bounds for 17 points. In particular, an improvement over twelve for 17 points must have at most five points on every line.

A separately implemented Python breadth-first search retains every pair of permutation and cost. In the first row it has 396, 1,026, 265, 596 and 1,068 states after successive marked events. The final 1,068 pairs represent 1,057 different orders. Neither implementation reaches the reverse order at budget eight. Both do at nine with ten finite points and five directions.

## Matching examples

The examples are the [Böröczky configurations in Green and Tao, Proposition 2.1(ii)–(iii)](https://arxiv.org/pdf/1208.4714#page=10). Place the eight vertices Vᵢ of a regular octagon at angles iπ/4 on the unit circle. A chord VᵢVⱼ has direction π/2 + (i+j)π/8 modulo π, by subtracting the two unit vectors. For i = j the same formula is the tangent direction.

**Fifteen points.** Add the seven points at infinity representing all these directions except the vertical one. Equivalently use the seven chord directions from V₀. Six tangents retain a marked direction. Three vertical chords, between Vᵢ and V(8−i) for i = 1, 2, 3, lose their direction point. These give exactly nine ordinary lines. Every other chord has three selected points, and a marked line through a vertex meets a second vertex unless it is tangent.

**Seventeen points.** Restore the vertical point at infinity and add the center. There are eight ordinary tangents. Of the eight lines through the center in the marked directions, four are diameters with two vertices and four contain just the center and the direction point. This gives twelve ordinary lines and an eight-point line. A generic change of the line at infinity makes either example entirely affine.

The coordinate check below works over the integers adjoined with √2. A direct incidence count gives (t₂,t₃,t₇) = (9,25,1) for 15 points and (t₂,t₃,t₄,t₈) = (12,24,4,1) for 17. All other multiplicities vanish. These examples complete the claims.

## Context and scope

[Green and Tao](https://arxiv.org/pdf/1208.4714#page=3) proved the Dirac–Motzkin bound for sufficiently large sets and suggested it might hold from 14 onward. [Fabian Arevalo’s September 2026 note](https://fabianarevalo.com/ordinary-lines) reports a range of seven to nine for 15 points and describes 151,309 fillings still to test for seven. The sweep uses neither those case files nor the correctness of that reduction.

There is a second way to rule out seven using older results. Pair counting and Melchior’s inequality force two five-point lines and equality in Melchior’s inequality, as observed in Arevalo’s note. Indeed at least two five-point lines are needed modulo 3 and they exhaust the allowance t₂ − 3 = 4. Equality means that all regions of the dual line arrangement are triangular. [Cuntz’s classification, table on page 15](https://arxiv.org/pdf/1108.3000#page=15), lists 15-line realizable simplicial arrangements with 15, 13, 12, 12 and 9 double points, apart from the near-pencil which has 14. The extra step is excluding **eight** without assuming triangular regions.

The method borrows two habits from recent AI-assisted mathematics. The [unit-distance result](https://openai.com/index/model-disproves-discrete-geometry-conjecture/) suggests changing the representation of a geometric problem. [AlphaEvolve](https://deepmind.google/blog/alphaevolve-a-gemini-powered-coding-agent-for-designing-advanced-algorithms/) illustrates the value of an automatic check. Here the search deliberately gives a hypothetical counterexample extra freedom, then tests whether it can finish a half-turn at all.

This is a computer-assisted argument awaiting independent review. The argument does not determine the general threshold or the exact unrestricted minimum for 17 points. No claim of publication priority or proof-assistant verification is made.

## Reproduction

### Short check for the 15-point lower bound

Run this block in Python 3. It uses only the standard library. The columns are the step, the cumulative limit, the state count before and after the marked event, and the breakdown by cost after that event. The final lines for the two runs should be `final []` and `final [9]`.

```python
from collections import Counter,deque
def free(p,b):
    for i in range(len(p)-1):
        for j in range(i+1,len(p)):
            if p[j-1]>p[j]: break
            c=(i+1==j)
            if c<=b:
                yield p[:i]+p[i:j+1][::-1]+p[j+1:],c
def marked(p,b):
    if not p:
        yield (),0
        return
    for j in range(len(p)):
        if j and p[j-1]>p[j]:break
        c=(j==0)
        if c<=b:
            for r,d in marked(p[j+1:],b-c):
                yield p[:j+1][::-1]+r,c+d
def layers(N,M,B):
    start=tuple(range(N))
    current={(start,0)}
    for k in range(1,M+1):
        limit=k*B//M
        todo=deque(current)
        while todo:
            p,d=todo.popleft()
            for q,c in free(p,limit-d):
                s=(q,d+c)
                if s not in current:
                    current.add(s)
                    todo.append(s)
        nxt={(q,d+c) for p,d in current for q,c in marked(p,limit-d)}
        print(k,limit,len(current),len(nxt),sorted(Counter(d for p,d in nxt).items()),flush=True)
        current=nxt
    print("final",sorted(d for p,d in current if p==start[::-1]),flush=True)
if __name__=='__main__':
    layers(10,5,8)
    layers(10,5,9)
```

### Full check for both sizes and the coordinates

Run the complete block with a modern Node.js installation. There are no dependencies. Each search prints n, m, B, the least admitted terminal cost or `null`, and the before-and-after counts for each marked step. The last two lines count projective lines by multiplicity. A diagnostic exception signals a mismatch with the stated terminal results.

The strings use single-character labels in increasing order. In `expand` each new block grows to the right while the input is increasing, with the most recent label prepended to build the reversed block. In `mark` the same rule also allows singletons. `octagon` uses homogeneous coordinates and tests incidence by a zero determinant. All its integer coefficients are small enough for exact JavaScript arithmetic.

```javascript
function sweep(n, m, B) {
  const start = '0123456789abcdef'.slice(0,n);
  const goal = start.split('').reverse().join('');
  let frontier = new Map([[start,0]]);
  const stats = [];
  function put(M,p,d) {
    if (!M.has(p) || M.get(p)>d) M.set(p,d);
  }
  for (let k=1; k<=m; ++k) {
    const limit = Math.floor(B*k/m);
    const next = new Map();
    function mark(p,i,out,d) {
      if (d>limit) return;
      if (i===n) { put(next,out,d); return; }
      let block = '';
      for (let j=i; j<n; ++j) {
        if (j>i && p[j-1]>p[j]) break;
        block = p[j]+block;
        mark(p,j+1,out+block,d+Number(j===i));
      }
    }
    const best = new Map();
    function expand(p,d) {
      if (d>limit || (best.has(p) && best.get(p)<=d)) return;
      best.set(p,d);
      mark(p,0,'',d);
      for (let i=0; i<n-1; ++i) {
        let block = p[i];
        for (let j=i+1; j<n && p[j-1]<p[j]; ++j) {
          block = p[j]+block;
          expand(p.slice(0,i)+block+p.slice(j+1),d+Number(j===i+1));
        }
      }
    }
    for (const [p,d] of frontier) expand(p,d);
    stats.push([best.size, next.size]);
    frontier = next;
  }
  return [frontier.get(goal) ?? null, stats];
}

const cases = [
  // finite points, directions, budget, expected cost or null
  [10,5,8,null], [10,5,9,9], [8,7,9,9],
  [12,5,9,null], [11,6,11,null], [10,7,11,null],
  [9,8,11,null], [9,8,12,12]
];
for (const [n,m,B,want] of cases) {
  const [got,counts] = sweep(n,m,B);
  console.log(n,m,B,got,JSON.stringify(counts));
  if (got !== want) throw Error("Mismatch");
}

function octagon(size) {
  // [a,b] represents a + b*sqrt(2).
  const mul = ([a,b],[c,d]) => [a*c+2*b*d,a*d+b*c];
  const sub = ([a,b],[c,d]) => [a-c,b-d];
  function cross(x,y) {
    return [0,1,2].map(i => {
      const j=(i+1)%3, k=(i+2)%3;
      return sub(mul(x[j],y[k]),mul(x[k],y[j]));
    });
  }
  const zero = x => x.every(([a,b]) => a === 0 && b === 0);
  const P = [[1,0],[1,1],[0,1],[-1,1],[-1,0],[-1,-1],[0,-1],[1,-1]]
    .map(([x,y])=>[[x,0],[y,0],x*y ? [0,1] : [1,0]]);
  for (let i=1; i<=7; ++i) {
    const [x,y,z] = P[i];
    P.push([sub(x,z),y,[0,0]]);
  }
  if (size === 17) {
    P.push([[0,0],[1,0],[0,0]],[[0,0],[0,0],[1,0]]);
  }
  const lines = new Set(), hist = {};
  for (let i=0; i<P.length; ++i) for (let j=0; j<i; ++j) {
    const L = cross(P[i],P[j]);
    if (zero(L)) throw Error("Repeated point");
    const on = [];
    P.forEach((p,k) => {
      if (zero([L.reduce((s,v,t) => sub(s,mul(v,p[t])),[0,0])])) on.push(k);
    });
    const key = on.join(',');
    if (!lines.has(key)) hist[on.length] = (hist[on.length]||0)+1;
    lines.add(key);
  }
  return hist;
}

for (const size of [15,17]) {
  const hist = octagon(size);
  console.log(size,JSON.stringify(hist));
  if (hist[2] !== (size === 15 ? 9 : 12)) throw Error("Check incidence count");
}
```

### Audit priorities

The most important checks are that a marked direction charges exactly its singletons, that simultaneous unmarked ties can be processed independently, and that relabeling after the cyclic shift preserves completeness. The Python check deliberately omits the least-cost optimization to isolate errors in that part of the JavaScript search.
