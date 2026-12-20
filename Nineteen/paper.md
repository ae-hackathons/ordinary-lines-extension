# Nineteen points determine at least twelve ordinary lines, with a unique minimizer

**Computer-assisted proof for independent review · Math Hackathon · 18 December 2026**

For a finite set of distinct points in the real plane, let $t_k$ count lines containing exactly $k$ points of the set. Let $f(N)$ be the minimum of $t_2$ over noncollinear $N$-point sets. Let $g(N)$ be the maximum of $t_3$ over all $N$-point sets. These are different optimization problems.

**Theorem 1.** $f(19)=12$. There is one minimizer up to real projective equivalence and relabeling. Take the ten vertices of a regular decagon and the ten points at infinity representing its chord directions. Delete one direction parallel to a tangent at a vertex.

**Theorem 2 (orchard cross-check).** The orchard values $g(N)$ for $N=15,16,17,18,19$ are respectively **31, 37, 40, 46 and 52**. Also $57\le g(20)\le58$. The search reported here leaves the possibility of 58 open.

All assertions about finite searches below are subject to the correctness of the supplied enumeration and verification programs. These results have not been formally verified or independently refereed. No priority claim is made.

[Green and Tao](https://arxiv.org/abs/1208.4714) describe the decagon example in Proposition 2.1(iii) and prove the ordinary-line classification and the orchard formula for sufficiently large sets. Their results do not supply the small-size exclusions needed here. The 52-row construction is due to [Burr, Grünbaum and Sloane (1974), Theorem 2](https://neilsloane.com/doc/Me34.pdf). The question for 19 trees is whether a 53rd row can occur. The [MathWorld table](https://mathworld.wolfram.com/Orchard-PlantingProblem.html) gives the intervals 46–48 at 18, 52–54 at 19 and 57–60 at 20. A [separate SAT project](https://artwaste.land/strata/no-thirty-second-row/) has reported 31 for 15. The [public working proof by ky-reflection](https://github.com/ky-reflection/orchard-problem#earlier-manuscript-results) already reports all four orchard results here for 17–20, including the same interval for 20. Theorem 2 supplies a separate computational route. We give priority to checking the minimum and uniqueness claim of Theorem 1, which concerns all allowed multiplicities of a line.

We pass freely between affine and projective configurations. A projective transformation preserves incidences and any finite real projective point set can be moved into an affine chart.

## 1. A short list of searches

Suppose a line $L$ contains a maximum of $m$ points. Let $n=N-m$. Each outside point has $m$ joins to the selected points on $L$, of which at most $n-1$ contain another outside point. Ordinary joins are counted just once. Hence

$$t_2\ge n(m-n+1).$$

For $N=19,m\ge10$, noncollinearity gives $1\le n\le9$ and $n(20-2n)\ge18$. For $m=2$ all 171 pairs are ordinary. Consequently the only cases to test for Theorem 1 have $3\le m\le9$ and $t_2\le12$.

For the orchard problem, count unordered pairs and use the [Kelly–Moser bound](https://doi.org/10.4153/CJM-1958-024-6) for noncollinear sets,

$$\sum_{k\ge2}\binom{k}{2}t_k=\binom{N}{2},\qquad t_2\ge\lceil3N/7\rceil.$$

A collinear set of these sizes has $t_3=0$. The table gives the target to exclude and the largest possible number of pairs left over.

| $N$ | Suppose $t_3$ is at least | Pairs left | Minimum $t_2$ |
|---:|---:|---:|---:|
| 15 | 32 | 9 | 7 |
| 16 | 38 | 6 | 7 |
| 17 | 41 | 13 | 8 |
| 18 | 47 | 12 | 8 |
| 19 | 53 | 12 | 9 |
| 20 | 59 | 13 | 9 |

The row at 16 is impossible immediately. In every other row even one line of size at least four would use at least six leftover pairs, leaving too few for the ordinary lines. Thus it suffices to exclude $m=3$ at the stated budgets. In particular, **the two problems at 19 share exactly the same $m=3$ search**. The orchard upper bound at 19 can be checked without any of the searches at $m\ge4$.

### Choosing a triple for $L$

When $m=3$, write $d(v)$ for the number of ordinary lines through a point. Then $d(v)\equiv N-1\pmod2$ and $\sum_v d(v)=2t_2$.

For odd $N=15,17,19$ in the table there are at least $N-t_2\ge4$ degree-zero points. At least one triple has degrees $(0,0,0)$ or $(0,0,2)$. Indeed, let $p$ be the number of zeros and join a fixed zero to each other zero. If neither kind of triple exists, all $p-1$ third points must be distinct points of degree at least four. The degree sum is then at least $2(N-p)+2(p-1)=2N-2$, above every applicable budget. Choose a triple of one of these two types.

For even $N=18,20$, each degree is positive odd. At most $(2t_2-N)/2\le3$ points have degree at least three. Each such point is on at most $(N-4)/2$ triples. The total number of triples meeting them is therefore at most 21 or 24, respectively. Choose a triple of degrees $(1,1,1)$.

## 2. From a point set to a word

Send $L$ to infinity. Its $m$ points now mark $m$ directions. Rotate a unit normal $u$ through half a turn starting just before one marked direction, with directions understood as perpendicular to $u$. Label the finite points $0,\ldots,n-1$ in increasing projection order. Each difference of projections has exactly one zero and changes sign. At a tie, equal projections form a contiguous block, increasing in original labels immediately before the tie because its pairs have yet to cross. Reverse that block. The final order is the reverse permutation.

There are $m$ stages. Each starts with a mark and ends just before the next one.

- At a mark, partition the entire permutation into contiguous increasing blocks of sizes $1$ through $m-1$ and reverse each block. Include even an all-singleton partition when allowed. Each block together with the marked point is one line. A singleton is an ordinary line.
- In the following gap take any number of contiguous increasing reversals of sizes $2$ through $m$. Each reversal is a line on its finite labels. A two-block is ordinary. Parallel ties at one angle are disjoint and can be processed separately.

Record $L$ itself as well. In a completed word each finite pair has crossed exactly once, each finite point has met each mark, and pairs of marked points lie on $L$. Thus the recorded lines cover every pair once. In particular the absence of a triple from this record is information we may use against a proposed realization.

For $m\ge4$ charge every singleton and every gap two-block. For $m=3$ the singleton counts are prescribed by Section 1, so charge only gap two-blocks and subtract all prescribed singletons from the budget. For odd $N$ try no exceptional mark or each of the three possible positions for the mark with two singletons. For even $N$ every mark has one singleton.

### Choosing a cut and removing duplicate orders

Let $B$ be the budget after this adjustment and $P=\binom n2$. Let $c_i$ be the charges in stage $i$ and $v_i$ the number of finite pairs reversed there. A reversal of length $k$ contributes $\binom k2$ to $v_i$. We have $\sum c_i\le B$ and $\sum v_i=P$. For weights

$$w_i=(mP+1)(mc_i-B)-(mv_i-P),$$

the total is nonpositive. Start after a maximum partial sum, including the initial zero. Every partial sum in the shifted list is nonpositive, since a wrapping sum also includes the nonpositive total. This rotation is legitimate because the costs and pair counts repeat after a half-turn. Relabel in the new initial order.

Write $d$ for cumulative cost and $V$ for cumulative pair count through stage $j$. We obtain

$$(mP+1)(md-Bj)\le mV-jP.$$

The right side is at most $mP$. Thus $md\le Bj$, and in case of equality $mV\ge jP$. The cost bound is valid throughout a stage since charges are nonnegative. The pair-count condition at equality is tested **only when ending the gap**, since later free moves can increase $V$.

Index the $n-1$ gaps between slots from zero. Encode the first marked partition by a bit mask $F$ whose set bits are the internal boundaries of its blocks. Replacing $u$ by $-u$ throughout the sweep reverses all slot orders and reflects $F$ to its bit reversal $G$ without changing costs or pair counts. Keep $F\le G$. The broader run removes both this restriction and the tie condition $mV\ge jP$, retaining only the ordinary cumulative budget.

Inside a gap, disjoint moves commute. Disallow a move lying wholly to the left of the immediately preceding move if they are disjoint. A lexicographically least sequence of starts among equivalent reorderings satisfies this condition. All moved labels, incidences and stage totals are preserved. One representative suffices.

## 3. Why the four-point search terminates quickly

The following bound cuts off sequences that cannot return to the required order. It is especially useful when four-point reversals are free.

After the first mark, call a boundary available if either its adjacent labels are increasing, or it lies in $G$ and both adjacent labels are in their final reverse-order positions. Let $H$ count available boundaries and $g$ count the bits of $G$. The two conditions are disjoint. At the end $H=g$.

**Observation.** After any subsequent reversal, none of its interior boundaries is available. The new order inside is decreasing. At a boundary of $G$ the two target labels were in the same block of the first mark. They crossed there and can never again occur together in an increasing block. Thus a later reversal cannot place such a target pair inside its block.

A gap reversal of length $k$ consumes $k-1$ available boundaries and can create at most two at its ends. Hence $\Delta H\le3-k$. A later mark with $b$ blocks consumes $n-b$ internal boundaries and leaves at most $b-1$ available. If it has $s$ singletons and $q$ triples, its change is at most $2b-n-1=s-q-1$ for $m=4$.

After mark $j$ and any part of its following gap, let $d$ be the cost so far. If $Q$ is the number of future four-point lines other than $L$, the preceding inequalities give

$$g\le H+(B-d)-(m-j)-Q.$$

Thus `slack` in [sweep.cpp](sweep.cpp) is an upper bound on $Q$. A negative value precludes completion. In the last gap let $W$ be the number of labels whose positions have the wrong parity for the reverse order. A triple leaves all parities unchanged, a double changes two and a four-block changes four. Therefore

$$W\le 2(B-d)+4\,\mathrm{slack}.$$

For $m=3$ only the simpler last-gap bound $W\le2(B-d)$ is needed. One further shortcut before a mark in the unrestricted searches counts slots with no incident increasing pair. Every such slot must be a singleton.

The generator tries all allowed increasing first blocks at a mark and recurs on the suffix. At each gap it tries ending the stage or making another allowed reversal. Every gap move strictly increases the inversion count, and there are finitely many marks. Only words with every mark and all $P$ inversions are emitted. This proves termination and coverage by induction, conditional on the implementation of these rules.

## 4. From words to a classification

The default search gives the following ledger at 19 points. Several retained sweeps can encode one incidence structure.

| Maximum line size | Words | Pappus obstruction | Desargues obstruction | Realizable |
|---:|---:|---:|---:|---:|
| 3 | 0 | 0 | 0 | 0 |
| 4 | 355 | 351 | 4 | 0 |
| 5 | 11 | 11 | 0 | 0 |
| 6 | 3 | 3 | 0 | 0 |
| 7 | 0 | 0 | 0 | 0 |
| 8 | 0 | 0 | 0 | 0 |
| 9 | 1 | 0 | 0 | 1 |

[check.py](check.py) replays every word and checks that every unordered pair is covered once. It looks up the full set of labels on each joining line. The following two tests force three labels to be collinear when the word says they are not. The verifier checks the hypotheses and the false conclusion on the original labels.

**Pappus.** For triples $A_1,A_2,A_3$ and $B_1,B_2,B_3$ on distinct lines with no vertex common to the two lines, the intersections $A_iB_j\cap A_jB_i$ for $i<j$ are collinear. In coordinates $A_i=(1,0,a_i)$, $B_i=(0,1,b_i)$, each intersection is represented by the difference of the vectors $(b_i,a_i,a_ib_i)$ and $(b_j,a_j,a_jb_j)$. The three differences are dependent.

**Desargues.** Suppose two nondegenerate triangles have joins of corresponding vertices through a common center $O$ on three distinct lines. Their corresponding side intersections are collinear. Indeed representatives can be scaled so that $B_i=A_i+O$. The three side intersections are represented by $A_i-A_j=B_i-B_j$ for $i<j$.

In both tests every intersection is verified to be the unique common label on two distinct recorded lines. Nine labels in the first test and ten in the second are required to be distinct. The tests are sufficient grounds for rejection whenever found. There is no assumption that they decide general realizability.

### The surviving word

Place the nine-point line at infinity. Index finite labels $0,\ldots,9$ by residues in the order

$$(0,1,9,2,8,3,7,4,6,5).$$

The checker verifies that the chord between residues $i,j$ contains marked label $9+s$ exactly when $s=i+j\bmod 10$ lies in $1,\ldots,9$. At sum zero the chord is ordinary. Each direction of even nonzero sum leaves two unpaired vertices because $2i=s$ has two solutions. Those eight singleton joins and the four chords of sum zero are all the ordinary lines. A regular decagon realizes precisely this pattern by the sine and cosine subtraction formulas. The omitted direction is parallel to the tangents at two opposite vertices.

For completeness, the pattern is rigid. Write the ten affine vertices $P_i$ in real Fourier modes on $\mathbb Z/10$. For every selected $s$, all $P_i-P_{s-i}$ are parallel to the marked direction $d_s$, or zero. Project perpendicular to $d_s$ and use uniqueness of Fourier coefficients. A mode $U\cos(2\pi ai/10)+V\sin(2\pi ai/10)$ must satisfy

$$W_s=-U\sin(\pi as/10)+V\cos(\pi as/10)\in d_s.$$

Indeed its difference is $2\sin(2\pi ai/10-\pi as/10)W_s$. For $a=5$ use $V=0$, in which case any identically zero sine factor also has $W_s=0$.

Consider just $s=1,2,3,4$. A nonzero mode of rank one would give at least two nonzero vectors $W_s$ on the same line, since consecutive $W_s$ cannot both be zero. This is impossible. Every remaining nonzero mode has rank two and gives the same ratio of determinants, determined by the four directions,

$$\frac{[W_1,W_3][W_2,W_4]}{[W_1,W_2][W_3,W_4]}=4\cos^2(\pi a/10).$$

The values for $a=1,2,3,4$ are distinct. Thus precisely one nonconstant mode occurs and it has frequency coprime to 10 since the vertices are distinct. The vertices are an affine image of a regular decagon, with residues possibly multiplied by a unit. This preserves the omitted sum zero. The points at infinity are determined by the chord lines. This completes the classification.

## 5. The other orchard exclusions

At 15, 18 and 19 the triple searches produce no words. The 17-point search produces 1,237 words, of which 800 violate Pappus and 437 violate Desargues. A separate control for $N=17,m=4,B=10$ gives 20 words rejected by Pappus. This control is outside the orchard proof.

The exclusion of 59 rows at 20 points produces 161 words. Pappus eliminates 81. The remainder admit explicit relabelings to two incidence structures, with 39 and 41 words respectively. We give a short exact polynomial test for these. It does not use a solver or a numerical tolerance.

Fix four points in general position at $e_1,e_2,e_3,(1,1,1)$ by a projectivity. Choose one further point on a prescribed line $UV$ as $U+xV$. This describes every allowed position because the point differs from both endpoints. Construct additional points by intersections $(U\times V)\times(W\times Z)$ of prescribed distinct lines. The checker verifies all the incidence prerequisites and the permutation of the original labels. In each case the construction needs only part of the twenty points.

- In construction A, with $D(i,j,k)$ the determinant of the three constructed vectors, the identity $2D(0,5,9)+xD(9,11,17)=0$ holds. The second determinant must vanish while the first must be nonzero.
- In construction B, the intersection prescribing point 5 always gives the zero vector. A genuine realization of distinct lines would give a nonzero vector.

The explicit steps appear as `A` and `B` in the checker. Degrees of cross products are bounded by adding the degree bounds of the two arguments. The first identity has degree at most 12 and the second at most 24. Evaluating the raw integer expressions at all integers from zero to the bound proves each polynomial identity by interpolation, even when an individual evaluation is degenerate. Thus the remaining words are impossible.

## 6. Checking the orchard examples exactly

**The cyclic examples.** For $h=15,17,18,20$ take $\theta_i=\pi/6+\pi i/h$ and

$$P_i=[\cos\theta_i:\sin\theta_i:\cos^3\theta_i],\qquad 0\le i<h.$$

The first two coordinates distinguish the points. For three indices the determinant is, up to sign, the cosine of the sum of the angles times the product of the sines of their three pairwise differences. This follows by division of each row by its cubed cosine and expansion with $t=\tan\theta$, giving the Vandermonde determinant times $t_it_j+t_jt_k+t_kt_i-1$. Continuity includes a zero cosine. Thus three distinct points are collinear exactly when their indices sum to zero modulo $h$. Every pair has at most one third point. Removing repetitions from the $h^2$ ordered zero-sum triples gives

$$\frac{h^2-3h+2\gcd(3,h)}6$$

unordered triples with distinct indices. This gives 31, 40, 46 and 57.

**The exceptional examples at 16 and 19.** The [1974 paper](https://neilsloane.com/doc/Me34.pdf) gives the constructions. The following homogeneous coordinates reproduce the six additional triples directly. Let $h=N-1$ and use the transformation $R(x,y,z)=(-x-3y,x-y,2z)$, with $R^3=8I$. Choose parameters as follows.

| $N$ | Real parameter | $(a,b,c)$ |
|---:|---|---|
| 16 | $u=\sqrt5-2$ | $(1,u,1)$ |
| 19 | $u^3-7u+7=0$ with $1<u<3/2$ | $(u,2u^2-3u,4u-6)$ |

The cubic changes sign across the given interval and is irreducible by the rational root test. Start with the following points, with indices read modulo $h$.

$$
P_0=(0,1,0),\quad P_{\pm1}=(a,\pm b,c),\quad
P_{\pm2}=(-a,\pm b,2c).
$$

For $N=19$ include $P_9=(1,0,1)$. Set $P_{i+jh/3}=R^jP_i$ for each starting index and $j=0,1,2$. Add $O=(0,0,1)$. The starting indices represent distinct classes modulo $h/3$.

[orchards.py](orchards.py) reduces all products by $u^2=1-4u$ or $u^3=7u-7$. It forms all pairwise cross products, checks they are nonzero and checks every point on every resulting line. Among the $P_i$ the triples are exactly the distinct zero-sum triples. In addition there are six lines

$$O,\ P_i,\ P_{-2i},\qquad i=\pm1+jh/3,\quad j=0,1,2.$$

No line contains four points. The counts are $31+6=37$ and $46+6=52$. This supplies the matching examples for Theorem 2. In particular, the 19-point orchard and the 19-point ordinary-line minimizer have different line multiplicities.

## 7. Reproduction and what remains open

Run `./reproduce.sh` in this directory to regenerate and check the [default words](words.txt). For the broader search run `./reproduce.sh wide`. The [default ledger](counts.txt) and [broader ledger](wide-counts.txt) include empty cases. The corresponding [default checks](checks.txt) and [broader checks](wide-checks.txt) list the reasons for every rejection. `./reproduce.sh quick` only replays the saved words and verifies the point constructions.

The broader search keeps both initial orientations and allows any inversion count at a cost tie. Its 19-point counts for $m=3,\ldots,9$ are $0,884,12,3,0,0,1$. The eight Desargues and 891 Pappus obstructions leave the same decagon. Its 17-point counts agree with the earlier study. The generator and geometric reduction are shared, so agreement tests the extra restrictions without providing an independent proof of enumeration completeness.

For $N=20$, an arrangement with 58 triples would have 16 pairs left. That possibility falls outside the 13-pair orchard test here. In particular the 20-point result in this paper is an interval. No claim about a uniform threshold for the Green–Tao theorems follows from this finite computation.
