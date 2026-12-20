# Ordinary lines on small point sets

The 15-point value and the dual of Grünbaum’s arrangement are prior work. See the [attribution notes](../README.md).

**Ordinary lines on 15, 16, 17, 18 and 20 points, and the 17-tree orchard problem**

Math Hackathon · 18 December 2026 · Candidate computer-assisted proof for independent review

An ordinary line contains exactly two selected points. Write $t_k$ for the number of lines containing exactly $k$ selected points and $f(N)$ for the minimum of $t_2$ over sets of $N$ distinct real plane points, excluding collinear sets. We work projectively. Any finite projective point set fits in an affine chart by choosing a line at infinity missing it.

**Theorem 1.** The table gives the minima and all equality cases up to real projective transformations, with labels disregarded. Write $B_h$ for the vertices of a regular $h$-gon together with its $h$ chord directions on the line at infinity.

| $N$ | $f(N)$ | Equality cases |
|---:|---:|---|
| 15 | 9 | $B_8$ with one direction parallel to a diameter removed, or the configuration in Section 1 |
| 16 | 8 | $B_8$ |
| 17 | 12 | $B_9$ with one direction removed, or $B_8$ with the center added |
| 18 | 9 | $B_9$ |
| 20 | 10 | $B_{10}$ |

**Theorem 2.** Seventeen distinct points determine at most **40 lines containing exactly three points**, with equality attainable. Equivalently, the most three-tree rows in a 17-tree orchard is 40.

The geometric part of the proof has two features. First, the extra 15-point example is governed by the plastic constant. Its construction, incidence count and rigidity can all be checked by hand. Second, just four prescribed classes of parallel chords force an affine image of a regular polygon of any size (Section 2). We use finite searches to exclude other incidence patterns (Sections 3–6). The computations, exact outputs and replay instructions accompany the paper.

[Green and Tao](https://arxiv.org/abs/1208.4714), Proposition 2.1 and Theorem 2.2, give the polygon examples and classify the minimizers for sufficiently large sets. Their Theorem 1.3 treats large orchards. No large-size threshold is assumed here. The even numerical minima in the table already follow from the Csima–Sawyer lower bound $6N/13$ and the polygon examples. The equality analysis is a separate assertion. No priority claim is made.

## 1. The plastic constant and three ordinary triangles

Let $r$ be the unique real root of $r^3=r+1$. It lies strictly between $1$ and $\sqrt{2}$. Indeed the cubic $x^3-x-1$ has both its local extrema below zero and changes sign between these bounds. Use the three coordinate vectors $e_i$ in homogeneous coordinates. For distinct $i,j,k$ put

$$
X_i=e_i,\quad D_{ij}=e_i-e_j,\quad
F_{ij}=-r e_i+e_j,\quad A_i=-r e_i+e_j+e_k.
$$

Here $D_{ij}=D_{ji}$ projectively. The $F_{ij}$ use ordered pairs. The four families give $3+3+6+3=15$ distinct points. The nine ordinary lines form **three disjoint triangles** on the point set. Each triangle has vertices $X_i,A_i,D_{jk}$.

### A direct count

Each row below gives a line by its normal in the coordinate order $i,j,k$. Take all coordinate permutations, identifying proportional normals. In particular $(0,1,-1)$ and $(0,-1,1)$ define the same line. For example, the normal $(r^2,r,1)$ gives a line through $A_i$ because $-r^3+r+1=0$.

| Normal | Specified points | Number of lines |
|---|---|---:|
| $(1,0,0)$ | $X_j,X_k,D_{jk},F_{jk},F_{kj}$ | 3 |
| $(1,1,1)$ | $D_{ij},D_{ik},D_{jk}$ | 1 |
| $(1,1,r-1)$ | $A_i,A_j,D_{ij}$ | 3 |
| $(1,r,0)$ | $X_k,A_i,F_{ij}$ | 6 |
| $(1,r,r)$ | $D_{jk},F_{ij},F_{ik}$ | 3 |
| $(r,1,1)$ | $D_{jk},F_{ji},F_{ki}$ | 3 |
| $(r^2,r,1)$ | $A_i,F_{ji},F_{kj}$ | 6 |
| $(0,1,-1)$ | $X_i,A_i$ | 3 |
| $(0,1,1)$ | $X_i,D_{jk}$ | 3 |
| $(2,r,r)$ | $A_i,D_{jk}$ | 3 |

Every listed incidence follows by a dot product. After identifying proportional copies within each row, the normals give distinct lines. In the only potentially ambiguous group, with two equal positive entries and one different positive entry, the ratios of the single entry to the repeated one are ordered by
$r-1<1/r<r<2/r$. This follows from $1<r<\sqrt{2}$. The specified points therefore account for

$$
3\binom52+22\binom32+9=105=\binom{15}{2}
$$

different pairs. There are no further incidences. Thus $(t_2,t_3,t_5)=(9,22,3)$ and the longest line has five points. This distinguishes the configuration from the octagon example, which has seven collinear points.

### Why the cubic is forced

Suppose a real configuration has precisely this incidence table. Normalize the noncollinear $X_i$ to the coordinate vectors. A diagonal change of coordinates places $D_{12},D_{13}$ at $e_1-e_2,e_1-e_3$. Their line meets $X_2X_3$ at $e_2-e_3$, forcing $D_{23}$.

Write $F_{ij}=-s_{ij}e_i+e_j$ with $s_{ij}\ne0$. The line through $F_{ij},F_{ik},D_{jk}$ gives $s_{ij}=s_{ik}=s_i$. Intersecting $X_kF_{ij}$ and $X_jF_{ik}$ now gives $A_i=-s_i e_i+e_j+e_k$. Since $A_i,A_j,D_{ij}$ are collinear, $s_i=s_j$. Call the common value $s$. Finally $F_{ji}$ and $F_{kj}$ have joining line with normal $(s^2,s,1)$, and $A_i$ is on it. Hence $s^3=s+1$ and $s=r$. This proves projective uniqueness for this incidence structure.

## 2. Four parallel chord classes force the polygon

**Lemma.** Let $P_i$ be $h\ge4$ distinct real affine points indexed by $\mathbb Z/h$. Suppose there are four consecutive sums $s=s_0,s_0+1,s_0+2,s_0+3$ with distinct directions $d_s$, such that every pair $i\ne j$ with $i+j=s\bmod h$ has $P_iP_j$ parallel to $d_s$. Then for an invertible real matrix $M$, a point $C$ and an integer $a$ coprime to $h$,

$$
P_i=C+M\begin{pmatrix}\cos(2\pi ai/h)\\\sin(2\pi ai/h)\end{pmatrix}.
$$

In particular, two chords are parallel if and only if their index sums coincide modulo $h$. No cyclic or convex ordering of the given points is assumed.

**Proof.** Expand $P_i$ in real discrete Fourier modes. Apart from the constant term, a frequency $1\le a<h/2$ contributes $U_a\cos(2\pi ai/h)+V_a\sin(2\pi ai/h)$. For even $h$ there is also the term $U_{h/2}(-1)^i$, for which we set $V_{h/2}=0$.

For each prescribed $s$, every $P_i-P_{s-i}$ lies in the one-dimensional space $d_s$, including the zero differences at fixed indices. Project perpendicular to $d_s$ and use uniqueness of Fourier coefficients. At frequency $a$ the difference is

$$
2\sin(2\pi ai/h-\pi as/h)\,W_s,\qquad
W_s=-\sin(\pi as/h)U_a+\cos(\pi as/h)V_a.
$$

Consequently $W_s\in d_s$. For the even endpoint frequency the sine factor can vanish identically in $i$ when $s$ is even, but then $W_s=0$ as well.

For any nonzero mode, if $U_a,V_a$ are dependent, all nonzero $W_s$ lie on one fixed line. Two adjacent $W_s$ cannot both vanish since $\sin(\pi a/h)\ne0$. Thus at least two of the four directions would be the same. This excludes every rank-one mode, including the even endpoint.

Every remaining nonzero mode gives four nonzero vectors in the four specified directions. Put $w_j=W_{s_0+j}$ and write $[u,v]$ for a two by two determinant. The quantity

$$
\frac{[w_0,w_2][w_1,w_3]}{[w_0,w_1][w_2,w_3]}
=4\cos^2(\pi a/h)
$$

depends only on the directions. The equality follows by taking determinants before applying the matrix with columns $U_a,V_a$. The right hand side strictly decreases on $0<a<h/2$. Hence only one frequency occurs. Distinct points force $\gcd(a,h)=1$. The displayed formula for $P_i$ now gives the assertion about every chord. $\square$

For comparison, [Coxeter’s affine regularity criterion](https://doi.org/10.1007/BF02941630) concerns the condition on all sums. Here the four sums are used to eliminate a pattern which agrees over seven classes but assigns chords of two different sums to the eighth direction.

**Three classes do not suffice, even for strictly convex polygons.** For any $h\ge5$, set $R_i=(\cos(2\pi i/h),\sin(2\pi i/h))$ and $Q_i=R_{2i}$. For either sequence, the chord differences with sums $s=0,1,2$ in the original indices belong to three respective direction spaces. The three spaces for each sequence are distinct since the orders of frequencies 1 and 2 modulo $h$ are at least three. A zero difference in the second sequence imposes no condition.

Choose an invertible linear map $T$ sending the three directions for $Q$ to their respective counterparts for $R$. Such a map exists because after taking the first two directions as coordinate axes one can adjust the ratio of the two scales to align the third. Then $R_i+\varepsilon TQ_i$ has all three prescribed parallel classes. For sufficiently small nonzero $\varepsilon$ the vertices remain strictly convex in their original cyclic order. An affine image of a regular polygon in cyclic order has only the first nonconstant Fourier frequency, even after shifting or reversing the order. The nonzero second frequency rules this out. Thus four is sharp for this criterion.

### Counting the polygon examples

In a regular $h$-gon, chord directions are indexed by the sums $s=i+j\bmod h$. At a selected direction each fixed vertex of $i\mapsto s-i$ gives one ordinary line. Every other vertex belongs to a pair giving a three-point line. At an omitted direction each pair gives an ordinary line. The vertices lie on a circle, so no three of them are collinear.

Selecting all directions gives $h$ ordinary lines, one tangent per vertex. Deleting a direction when $h=9$ loses one tangent and gains four chords, giving 12. For $h=8$ deleting an even sum loses two tangents and gains three chords, giving nine. Those even sums are the diameter directions. Adding the center to $B_8$ keeps all eight tangents and adds four ordinary lines from the center in the four non-diameter directions. The other four joins through the center lie on diameters with two vertices. This gives 12 and four lines of size four, distinguishing it from the nonagon example. Rotations identify all allowed choices of the omitted direction in each row.

## 3. Reducing the search to sequences of reversals

Let $m$ be the maximum number of points on a line $L$, and put $n=N-m$. If $m=2$ every pair is ordinary. Each outside point has $m$ joins to the points on $L$. At most $n-1$ of these joins contain another outside point. Ordinary joins from distinct outside points are distinct, giving

$$t_2\ge n(m-n+1)=n(N+1-2n).$$

For $m>N/2$ the right side is at least $N-1$, by concavity on the integer interval $1\le n\le\lfloor(N-1)/2\rfloor$ and evaluation at the two ends. This exceeds every target in Theorem 1. It suffices to test $3\le m\le\lfloor N/2\rfloor$.

If $m\le4$ then pair counting gives

$$\binom N2=\sum_{k\ge2}\binom k2t_k,\qquad t_2\equiv\binom N2\pmod3.$$

Consequently for $N=16$ a budget of eight becomes six, and for $N=17$ a budget of twelve becomes ten. For $N=20,m=3$ each point has odd ordinary degree, since 19 partners are covered by ordinary lines and pairs of partners on three-point lines. A budget of ten therefore forces degree one at every point.

### The sweep

Send $L$ to infinity. Its points mark $m$ directions. Rotate a unit normal $u$ through half a turn and order the remaining points by scalar product with $u$. Label the finite points $0,\ldots,n-1$ in increasing order just before a chosen mark. Here a mark occurs when $u$ is perpendicular to its direction. This is the rotating projection behind [Goodman and Pollack’s allowable sequences](https://doi.org/10.1016/0097-3165(80)90011-4).

The difference of any two projections changes sign exactly once. Equal projections form contiguous blocks. Each such block is increasing in its original labels immediately before the tie because none of its pairs has previously reversed. It reverses at the tie. Several parallel lines at the same angle act on disjoint blocks. At the end the initial order is reversed.

Each of the $m$ stages starts with a marked direction and continues until just before the next one.

1. **At the mark**, partition the whole permutation into increasing blocks of lengths $1,\ldots,m-1$. Reverse each. Record a line containing every point of the block and the point at infinity for this mark. Each singleton contributes one ordinary line. Include the all-singleton partition. In the 20-point case with $m=3$, require exactly one singleton at every mark by the degree argument.
2. **In the gap**, take any number of increasing contiguous blocks of lengths $2,\ldots,m$, reversing one at a time. Record the finite points of each block as a line. Each two-block contributes one ordinary line. Simultaneous parallel events can be taken in any order.

Also record $L$ itself, which is never ordinary here. These rules charge each ordinary line once. Every finite pair is reversed once in a completed sequence, every finite point lies in one block per mark, and $L$ accounts for all pairs of marks. Thus the line list for a real configuration is complete, including the absence of any other collinear triples. The search permits additional sequences which might have no realization.

### Choosing a start

For stage costs $c_1,\ldots,c_m$ of total at most $B$, some cyclic shift has cumulative cost at most $\lfloor jB/m\rfloor$ through every stage $j$. Put $S_0=0$ and $S_j=\sum_{i=1}^j(mc_i-B)$. Start after an index $r$ maximizing $S_r$ for $0\le r<m$. Before wrapping the new sums are $S_j-S_r\le0$, including at $j=m$ since $S_m\le0$. After wrapping they are $S_m-S_r+S_j\le0$. Costs repeat after a half-turn even though the projection order reverses. Relabel at this chosen start. All contributions are nonnegative, so the bound applies throughout the stage.

### Exhaustion and two choices of order

The program [sweep.cpp](sweep.cpp) recursively tries every increasing first block at a mark, then partitions the suffix. In a gap it can end the gap immediately or try another increasing block. A length-$k$ reversal adds $\binom k2$ inversions. The variable `rem` counts finite pairs still to reverse. The only accepted words have all marks and zero remaining pairs. The search is finite because each gap move adds an inversion and there are only $m$ marked partitions.

Two moves within a gap on disjoint intervals of positions commute. Swapping their order preserves their labels, incidences, final permutation and stage cost. The following two ordering rules were tested separately.

- **Default.** Disallow a move entirely to the left of the immediately preceding disjoint move. Of all reorderings obtained by commuting adjacent disjoint moves, a lexicographically least sequence of starting positions satisfies this rule. Commutations inside a stage respect the budget because all costs are nonnegative.
- **Layers.** Assign each move to one plus the maximum layer of an earlier move meeting its interval, with an empty maximum taken as zero. Order by layer and then from left to right. Only disjoint moves change relative order. Each layer is disjoint and every move beyond the first layer meets the preceding layer. The alternative program enumerates these rounds, allowing the empty gap.

There is one optional shortcut for $m=3$. After the last mark, triples preserve the parity of each label’s position, whereas a two-block changes two parities. If more than twice the remaining budget of labels occupy slots of the wrong parity for the reverse order, completion is impossible. Compile with `-DUNPRUNED` to disable this shortcut.

## 4. Short certificates of impossible incidence patterns

[check.py](check.py) replays the words, checks that every pair is covered exactly once, and forms the set $L(a,b)$ of labels on the line through each pair. An obstruction is checked directly on the original labels. Both tests below force three specified labels to be collinear, contradicting the recorded list. They require no classification of the words up to relabeling.

**Pappus.** Take two collinear triples $(A_1,A_2,A_3)$ and $(B_1,B_2,B_3)$ on different lines, with no vertex on the other line. Let $X_{ij}=A_iB_j\cap A_jB_i$ for $i<j$. These three intersections are collinear. Indeed choose coordinates $A_i=(1,0,a_i)$ and $B_i=(0,1,b_i)$ by putting the common point of the two lines at $(0,0,1)$. A representative of $X_{ij}$ is

$$
(b_i,a_i,a_i b_i)-(b_j,a_j,a_j b_j).
$$

The three differences are dependent.

**Desargues.** Take nondegenerate triangles $A,B$ whose corresponding vertices join through a center $O$ on three distinct lines. Let $X_{ij}=A_iA_j\cap B_iB_j$. Rescale homogeneous representatives so that $B_i=A_i+O$, possible because each vertex is distinct from its mate and the center. Then $A_i-A_j=B_i-B_j$ represents $X_{ij}$, and again the three differences are dependent.

In each case the checker requires nine or ten distinct labels, checks all defining incidences, ensures the two lines defining each intersection are distinct and meet in the stated label, and verifies $X_{23}\notin L(X_{12},X_{13})$.

For example, in the first word in [words.txt](words.txt), take $A=(1,4,12)$ and $B=(6,15,10)$. The crossed joins intersect in $7,3,0$, respectively. Yet $L(7,3)=\{3,7,16\}$. The Pappus obstruction fits on nine points.

## 5. Finite results and equality

First, independently of the classification, test $N=17$ at $t_2\le11$. For $m=3,4$ use the congruence above. For $m=3,4,5,6,7,8$ the terminal counts in order are **0, 32, 8, 0, 0, 0**. Pappus rejects all 40 words. The examples give $f(17)=12$.

For the equality analysis test every cost at or below the target. The table gives the full range of $m$, including the empty searches, and the terminal counts in increasing order of $m$. A word is one retained sweep, so the same configuration can give several words.

| $N$ | $m$ | Budget | Terminal counts |
|---:|---|---|---|
| 15 | 3 through 7 | 9 | 0, 48, 2, 0, 1 |
| 16 | 3 through 8 | 6 for 3 and 4, otherwise 8 | 0, 0, 0, 0, 0, 1 |
| 17 | 3 through 8 | 10 for 3 and 4, otherwise 12 | 0, 32, 990, 4, 0, 21 |
| 18 | 3 through 9 | 9 | 0, 0, 0, 0, 0, 0, 2 |
| 20 | 3 through 10 | 10 | 0, 0, 0, 0, 0, 0, 0, 1 |

For 17 points the first two counts reuse the previous test. The 990 words at $m=5$ include words below twelve. A larger budget also relaxes the cyclic prefix limits, so this rerun can keep more starting positions for the same incidence pattern.

[equality.py](equality.py) checks the following outcomes. The full text outputs are [equal-counts.txt](equal-counts.txt) and [equality.txt](equality.txt).

- For 15 points, all 48 words at $m=4$ violate Pappus. The two $m=5$ words are precisely the incidence structure of Section 1. The program compares all lines under explicit permutations against exact coordinates in $\mathbb Z[r]$, reducing $r^3=r+1$. This arithmetic is exact since the monic cubic has no rational root and is irreducible. The $m=7$ word gives the octagon with an even direction removed.
- For 16, 18 and 20 points all surviving words give the full polygon examples.
- For 17 points with $m=5$, Pappus rejects 982 and Desargues rejects eight. At $m=6$ Pappus rejects four. At $m=8$ it rejects sixteen. Of the five remaining words, two violate the four-direction lemma, two give the nonagon and one gives the octagon with center.

**Checking each polygon identification.** The program supplies a permutation of indices to the proposed polygon vertices. It checks that *every* chord with one of four consecutive sums contains the corresponding marked point. By Section 2, the vertices are now affinely regular. Two rejected words use a single marked point for chords of sums 7 and 8 modulo 9, which is impossible. For each accepted word the program verifies the sum of each marked direction and the full lines on pairs of vertices. In the centered case the ninth finite point lies on four diameters, forcing the center. The remaining lines are exactly the prescribed singleton joins and $L$.

The frequency $a$ in Section 2 can permute the vertices, but it sends sum $s$ to $as\bmod h$. For even $h$, $a$ is odd and preserves parity. Thus the omitted direction at $h=8$ still belongs to the diameter class. Sections 1 and 2 show that each surviving incidence type has exactly the asserted projective realization up to equivalence. This proves Theorem 1 subject to the reproducible finite enumerations.

## 6. The 17-tree orchard

If the points are all collinear there are no three-point lines. Otherwise $t_2\ge12$ by Section 5. There are 136 pairs, so $t_3\le41$. If $t_3=41$ there are only 13 pairs left. A line with at least four points would consume at least six of those and leave too few ordinary pairs. Hence $m=3$ and $t_2=13$.

**Choosing a useful triple.** Let $d(v)$ be the number of ordinary lines through $v$. It is even because each triple through $v$ accounts for two of its 16 partners. The sum of degrees is 26. There must be at least four points of degree zero. Let their number be $p$ and fix one of them, $z$.

There is a triple whose degrees are $(0,0,0)$ or $(0,0,2)$. Otherwise the lines from $z$ to the other $p-1$ zero-degree points each have a third point of degree at least four. Those third points are distinct, since two sharing a third point would put four points on a line. The degree sum would be at least

$$2(17-p)+2(p-1)=32,$$

a contradiction.

Send this particular triple to infinity. The three marked partitions on 14 finite labels have respectively zero, zero and either zero or two singletons, in some order. A singleton is precisely an ordinary join at that marked point. Charge only the two-blocks in the gaps. Their budget is 13 if all marks are perfect pairings and 11 if one mark has two singletons. Apply the rotation argument to these gap costs alone. The code tries the all-perfect case and all three positions of the exceptional mark, so the shift imposes no further assumption.

The `T3` search produces **1,432 words**. Pappus rejects 934 and Desargues rejects 498. This excludes 41.

**Attainment.** Use a cyclic cubic construction as in the [classical orchard problem](https://neilsloane.com/doc/Me34.pdf). For $i=0,\ldots,16$ put $\theta_i=\pi/6+\pi i/17$ and

$$P_i=[\cos\theta_i:\sin\theta_i:\cos^3\theta_i].$$

The first two coordinates distinguish all the points and none of the cosines vanishes. Dividing by $\cos^3\theta_i$ gives representatives $(1+t_i^2,t_i+t_i^3,1)$ with $t_i=\tan\theta_i$. For three distinct indices the determinant is, up to sign, the Vandermonde product in the three tangents times $t_it_j+t_jt_k+t_kt_i-1$. It vanishes exactly when $\cos(\theta_i+\theta_j+\theta_k)=0$, or $i+j+k=0\bmod17$. A pair determines at most one third index, so there are no four collinear points. There are $17^2$ ordered zero-sum triples before removing repeats. The three pair-equality conditions each have 17 solutions and intersect pairwise and jointly only at $(0,0,0)$. Therefore the number of distinct unordered triples is

$$\frac{17^2-3\cdot17+2}{6}=40.$$

This proves Theorem 2 subject to the finite searches. The assertion concerns the real plane. The sweep uses its ordering and gives no conclusion over arbitrary fields.

## 7. Reproducibility and limits of the checks

Run `./reproduce.sh` from this directory with a C++17 compiler and Python 3.9 or newer. For the second treatment of disjoint moves use `./reproduce.sh layers`. For a short replay of the bundled words use `./reproduce.sh quick`. Both full runs regenerate the search. The quick replay checks the stored words only. See [README.md](README.md) for the file format and additional tests.

The full and layered runs agree on all search counts and geometric outcomes. Two positive controls in the main run return 21 words at $(N,m,B)=(17,8,12)$ and two at $(13,4,6)$. Their role is to check reachability of the reverse order. The $15$-point control at $(m,B)=(3,9)$ gives no words.

A separate [coordinate check](algebra.py) covers the 40 ordinary-line and 1,432 orchard candidates at 17 points. It maps their complete line lists by verified permutations onto 52 representatives in [plans.json](plans.json). It fixes a projective frame of four points, constructs intersections of distinct forced lines, and parametrizes any remaining choices on a line through $P,Q$ as $P+xQ$ with $x\ne0$. There are at most two parameters. Required determinants must vanish and all other triple determinants must be nonzero. Integer polynomial elimination gives a zero vector, a forced nonzero monomial equal to zero, or an extra collinearity in every case. Dividing by powers of parameters is safe since each chosen point differs from both endpoints. Degree cutoffs limit the attempt to find a contradiction. Failure to find one is an error. This coordinate route is supplementary. The short certificates in Section 4 suffice for all these words.

The two enumeration modes share the reduction and the marked-partition generator. Their agreement does not independently prove that every real configuration enters the search. No proof assistant or independent referee has certified this write-up.

### Context for review

- [Green and Tao, On sets defining few ordinary lines](https://arxiv.org/abs/1208.4714) gives the large-size results, the Böröczky examples and the classical lower bounds.
- [OEIS A003034](https://oeis.org/A003034) and [A003035](https://oeis.org/A003035) are useful pointers to the finite questions. The orchard entry records 40, 41 or 42 as historical possibilities for 17. Such tables can lag behind current work.
- [Line arrangements with many triple points](https://doi.org/10.1007/s12215-024-01047-x), Section 1.1, asks a related question for 17 lines over a broader range of fields. Restricting to the reals is essential here.
- [No Thirty-Second Row](https://artwaste.land/strata/no-thirty-second-row/) reports a SAT approach for the 15-tree orchard problem. That is a separate finite problem. The present argument uses a rotating projection with local projective obstructions.
