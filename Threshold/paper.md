# A gap in the possible longest lines of ordinary-line minimizers

Math Hackathon · 18 December 2026 · Research draft for adversarial review

Let $P$ be a noncollinear set of $N\ge16$ distinct points of the real projective plane. Let $t$ be the number of lines containing exactly two of them, and let $m$ be the maximum number on any line. Put

$$
F(N)=\begin{cases}N/2&N\text{ even},\\3\lfloor N/4\rfloor&N\text{ odd}.\end{cases}
$$

Write $B_r$ for the vertices of a regular $r$-gon and its $r$ chord directions on the line at infinity. A tangent direction is parallel to the tangent to the circumcircle at a vertex. All classifications are up to projective transformations.

**Main consequence.** If $t\le F(N)$, the list below is exhaustive as soon as **any one** of these conditions holds.

- A line has at least $\lfloor N/2\rfloor-2$ points.
- $N$ is even and a line has at least $7N/18$ points.
- $N$ is odd and a line has at least $17(N-1)/36$ points.

In particular, at or below the proposed minimum, **the longest line cannot be one or two points short of half**, rounded down. The starting size 16 is sharp for this assertion. The example in the appendix has 15 points, nine ordinary lines and a longest line of size five. Only the first assertion for odd $N$ uses a computer. The two proportional bounds are purely geometric.

The proof uses two kinds of rigidity. Four prescribed parallel chord classes determine the polygon. Three consecutive classes already determine a symmetry. Two such symmetries can propagate the absence of collinear triples from one angular interval to the whole plane. This restricts how often a configuration with triples can look like a polygon as its projection rotates.

**Theorem 1.** If $t\le F(N)$ and $m\ge\lfloor N/2\rfloor$, then $m=\lfloor N/2\rfloor$, $t=F(N)$ and the list is exactly the following.

| Size | Configurations |
|---|---|
| $2r$ | $B_r$ |
| $4d-1$ | $B_{2d}$ with one tangent direction removed |
| $4d+1$ | $B_{2d+1}$ with any one direction removed, or $B_{2d}$ with the center added |

**Theorem 2.** If $3\le m<\lfloor N/2\rfloor$, write $k=N-2m-1\ge1$. Then

$$
(3k-1)t\ \ge\ 2k(N-2k-2)+3(k-1)\big(\lfloor m/3\rfloor+1\big). \tag{1}
$$

Consequently a configuration outside the list at or below the budget has $4km\le(k+1)(7k-1)$ for even $N$ and $(2k+2)m\le17k^2+5k$ for odd $N$. These latter conditions are necessary and can be weaker than (1). Sections 7 and 8 exclude all the remaining cases with $1\le k\le4$.

[Green and Tao, Proposition 2.1 and Theorem 2.2](https://arxiv.org/abs/1208.4714) give these examples and the classification for sufficiently large $N$ without a hypothesis on $m$. The aim here is an explicit threshold. Theorems 1 and 2 use no enumeration or asymptotic classification. They leave open the case of smaller $m$. The companion finite searches through 20 are independent of the arguments in Sections 1–6. No priority or external verification is claimed.

## 1. Counting from the convex hull

Choose a line $L$ with $m$ points and send it to infinity. Write $n=N-m$. The $m$ selected points at infinity mark $m$ directions. If $m>N/2$, every finite point has at least $m-(n-1)$ ordinary joins to infinity. Thus $t\ge n(N+1-2n)\ge N-1$, by concavity on $1\le n\le\lfloor(N-1)/2\rfloor$. Henceforth $3\le m\le N/2$. The $n$ finite points are noncollinear by maximality of $m$.

Let $Q$ be their hull vertices, $h=|Q|$, and let $I$ consist of the other $\ell=n-h$ points, including any lying strictly inside hull edges. A singleton is a finite point alone on its line in a marked direction. Let $s_Q,s_I$ count singleton incidences on these two sets, $s=s_Q+s_I$, and $u$ count lines with exactly two finite points in unmarked directions. Then $t=s+u$.

Each marked direction has two supporting lines. A support that is not a singleton contains a hull edge, and that edge can be used only once. Hence

$$ s_Q\ge 2m-h. \tag{2} $$

Equality means that every hull edge has a marked direction and every singleton on $Q$ is a support.

For a finite point $x$ let $s_x$ count its singleton incidences. Counting its $n-1$ partners, with $r$ denoting the number of finite points on a line, gives

$$
s_x+k=\sum_{\substack{\text{marked through }x\\ r\ge3}}(r-2)
        +\sum_{\substack{\text{unmarked through }x\\ r\ge2}}(r-1),
\qquad k=n-m-1. \tag{3}
$$

Define

$$
H=\sum_{\text{marked},\ r\ge3}r(r-2)
+\sum_{\text{unmarked},\ r\ge3}r(r-1).
$$

Summing (3) over all finite points and then separately over $I$ gives

$$
s+nk=2u+H,\qquad 2t=3s+nk-H,\qquad H\le3(s_I+k\ell). \tag{4}
$$

The last inequality is the useful one. Every line with $r\ge3$ contains at least $r-2$ members of $I$, and $r\le3(r-2)$. Equality precludes unmarked two-point lines meeting $I$. Each line contributing to $H$ must then have exactly three finite points, two in $Q$ and one in $I$. **Both marked and unmarked triples are allowed.**

Combining (2) and (4) yields

$$ 2t\ge 3s_Q+nk-3k\ell\ge (k+3)n-6(k+1)+3(1-k)\ell. \tag{5} $$

To get (1) it remains to save $\lfloor m/3\rfloor+1$ for $k\ge2$ in the trivial estimate $\ell\le t-n+2(k+1)$ coming from (2). Section 4 proves this by finding a reflection symmetry every time three successive stages avoid an extra cost.

## 2. A rigidity fact for four directions

We include the argument from our earlier seventeen-point paper so the proof can be read independently.

**Lemma.** Let $p_i$ be $b\ge4$ distinct affine points indexed modulo $b$. Suppose that for each of four consecutive sums $j$, all chords $p_i p_{j-i}$ with distinct endpoints have a common direction $D_j$, with the four directions distinct. Then the points are an affine image of a regular $b$-gon. In these indices two chords are parallel exactly when their endpoint sums agree modulo $b$.

Expand $p_i$ in real Fourier modes. At a nonconstant frequency $1\le a\le b/2$ write the coefficients as $U,V$ for cosine and sine, taking $V=0$ at the even endpoint. The difference $p_i-p_{j-i}$ has contribution

$$
2\sin(2\pi ai/b-\pi aj/b) W_j,\qquad
W_j=-U\sin(\pi aj/b)+V\cos(\pi aj/b).
$$

Project perpendicular to $D_j$ and use uniqueness of the Fourier expansion. Thus $W_j\in D_j$. If the sine factor vanishes identically at the even endpoint then $W_j=0$ anyway. A nonzero mode of rank one cannot vanish for two successive $j$, so it would give the same direction at least twice. For any remaining mode put $w_i=W_{j_0+i}$. The determinant ratio

$$
\frac{[w_0,w_2][w_1,w_3]}{[w_0,w_1][w_2,w_3]}=4\cos^2(\pi a/b)
$$

depends only on the directions. This follows by canceling the determinant of the matrix with columns $U,V$. The right side is strictly decreasing in the frequency range. Thus there is just one nonconstant mode, of rank two. Distinct points force $a$ coprime to $b$, proving both assertions.

**Convex consequence.** Index a strictly convex polygon cyclically. If all vertices in a direction pair off by parallel chords except possibly singleton supports, the pairing is $i\leftrightarrow j-i$ for some sum $j$. Indeed, order the vertices by projection perpendicular to the direction. The two boundary chains from minimum to maximum are strictly monotone away from any supporting edges. Every internal level has one vertex on each chain. Starting from a singleton $q_i$ gives sum $2i$, and starting from an edge $q_iq_{i+1}$ gives sum $2i+1$. The chains advance by opposite index steps. For polygons here each such sum has a chord, so distinct directions give distinct sums. All sums, or all but one, therefore suffice to invoke the lemma.

## 3. The cases with no extra point

When $m=n$, (4) reads $t=n+3u+H$. Thus $t\le n$ forces every finite chord marked and no three finite points collinear. Also $s=n$ and (2) forces $h=n$ and equality there. All $n$ directions give the convex pairings of Section 2, proving the even case.

When $m=n-1$, (5) becomes

$$ 2t\ge 3(n-2+\ell). \tag{6} $$

For even $n$, $2F(2n-1)=3(n-2)$ forces $\ell=0$ and equality in (2). There are $n-1$ convex pairings. The omitted sum is even, since every edge is marked and the edge sums are precisely the odd sums. The invertible frequency in Section 2 is odd for even $n$, so it preserves the parity of a sum. This deletes a tangent direction.

For odd $n$, $2F(2n-1)=3(n-1)$ forces $\ell\le1$. If $\ell=0$, every marked direction has at least one singleton by parity. Since $H=0$ and $2t=3s$, each has exactly one. At least one support is an edge in each direction. There are just $n$ edges, so at most one of the $n-1$ directions can use two. The other directions have a singleton support and give at least $n-2$ distinct sums. Omitting two sums from a cycle of length $n\ge9$ still leaves four consecutive sums, since $n-2>6$. The lemma now gives the regular polygon. Each direction already has chords, so the marks are exactly its directions with one omitted.

## 4. Rotating the projection

Rotate a unit vector through a half-turn and sort the finite points by scalar product with it. An event is a direction perpendicular to this vector in which some projections agree, or a marked direction. Each tie reverses a contiguous block of the sorted order, and disjoint ties at the same angle reverse simultaneously. Each unordered pair meets once per half-turn. A gap is the open angular interval between successive marks. Cyclic arguments continue the rotation past the half-turn, where the same directions recur with projection order reversed. At a generic angle we call a point's zero-based position its rank.

### A symmetry from three consecutive directions

Here we assume $k\ge1$. A singleton is internal if it is not at either end of the projection order. Write $p_i$ for the number of internal singletons at mark $i$, and $u_i$ for the number of ordinary two-point lines in the gap following it. Put $c_i=p_i+u_i$ and $C=\sum_i c_i$. Counting the supporting singletons separately gives

$$ t\ge 2m-h+C=n-2(k+1)+\ell+C. \tag{7} $$

Two observations about a line containing at least three finite points will be useful.

- If its direction is in gap $i$, then $p_i+u_i+p_{i+1}\ge2$. Indeed, the first tie after a mark without internal singletons can involve only pairs. A longer block would use three consecutive positions. No two of those positions could have been paired or grouped together at the mark, forcing an internal singleton at the middle position. The same applies in reverse at the other end of a gap. Thus, if both ends have no internal singletons, the first and last events must cost at least one ordinary line each, and they are distinct if the gap contains a triple or larger tie. With just one end free of internal singletons, at least one ordinary line is needed.
- If the direction is mark $i$ itself, then $p_{i-1}+u_{i-1}\ge1$ and $p_{i+1}+u_i\ge1$. The same first-tie argument applies, including the case when the gap is empty.

Three successive zero charges give three partitions into adjacent pairs, with singleton slots possible only at the ends, and empty intervening gaps. Indeed, both gaps are empty by the first-tie argument, and a block of size at least three at any of these marks would force an internal singleton at an adjacent mark within the run. The partitions must alternate, since an adjacent pair cannot meet twice. For odd $n$ this alternates the end that is single. For even $n$ it alternates no singletons with both ends single.

**Reflection lemma.** The finite point set then has an affine reflection whose minus-one eigendirection is the middle mark.

To see the indexing, label the initial slots $0,1,-1,2,-2,\ldots$ modulo $n$, stopping after $n$ entries, when the first slot is single. At the first partition each pair sums to zero. At the second each pair sums to $-1$. After the two reversals the list is the initial list translated by $-1$, so the third pairs sum $-2$. Reverse the slot order if needed for odd $n$. For even $n$ when the first partition has no singleton, use the list just after the hypothetical first sum-zero reversal instead. This gives sums $-1,-2,-3$. Thus the three pairings are the reflections of indices with sums $s-1,s,s+1$ in some order with $s$ in the middle.

Choose linear coordinates so the middle direction is vertical, the $s+1$ direction has slope $1$, and the $s-1$ direction has slope $-1$. Such a choice is possible for any three distinct directions. Then $x_i=x_{s-i}$, and

$$
y_i-y_{s+1-i}=x_i-x_{i-1},\qquad
y_{s-i}-y_{i-1}=-(x_i-x_{i-1}).
$$

These equalities include fixed indices. Adding shows $y_i+y_{s-i}$ is constant, so reflection in a horizontal line permutes the points as asserted. The symmetry concerns only the finite points. It need not preserve the marks.

### Counting the interruptions

Assume $H>0$, so at least one line contains three or more finite points. We call a tie of three or more points a multiple tie. The affine symmetry group of the finite points is finite, since permutations determine affine maps on a spanning set. Translate the centroid to zero and average an inner product over this group. In this common metric all the affine reflections above are orthogonal reflections. On the circle of unoriented directions each acts by reflection about the angle of its middle mark, since angles are taken modulo $\pi$.

**Between any two distinct such middle marks, each open arc contains a direction with at least three collinear finite points.** The bounding marks themselves have only pairs and singletons. An arc lacking a multiple tie could be reflected successively in its two bounding angles to cover the direction circle with copies having no multiple tie. More explicitly, lift the angles to $0,\alpha$ after a rotation. The two reflections generate $x\mapsto x+2\alpha$ and $x\mapsto -x$, and the images of $[0,\alpha]$ tile the real line. This contradicts $H>0$.

In particular four consecutive zero charges are impossible. For $m\ge4$ they would yield two adjacent reflection centers with an empty gap. For $m=3$ all three zero charges would leave no multiple tie anywhere. Therefore $C>0$.

List the $C$ charge units cyclically at their mark indices, repeating an index when its charge is larger than one. The forward distances $d$ from one unit to the next sum to $m$, with zero distances allowed. Every $d\le4$. Each distance four supplies three consecutive zero charges, hence a reflection center in their middle.

If there are at least two such centers, the arc between successive centers must contain a multiple tie. If there is only one, the whole circle from it back to itself contains a multiple tie. Each such arc contains two charge units at distance at most two. Indeed, for a tie in gap $i$ the first observation above places two units at $i,i+1$ combined. For a tie at mark $i$ the second observation places one at $i-1$ and another at $i$ or $i+1$. These units lie inside the arc, as each center and its immediate neighbors have zero charge. Taking consecutive units between the two if needed gives a distance at most two. Different arcs supply distinct such distances.

Thus every distance four can be matched with a different distance at most two. All other distances are at most three. It follows that $m\le3C$.

In fact if $k\ge2$ we have $m<3C$. Otherwise every distance is at least two, since a distance zero or one gives strict inequality in the pairing argument. So all positive charges are single and no two are adjacent. There are no unmarked multiple ties by the first observation. A marked multiple tie at $i$ requires positive charges at $i-1$ and $i+1$, with $c_i=0$ and $p_{i+1}=1$. The following gap is empty. Each interior position of every nonsingleton block at $i$ must be a singleton at $i+1$, so there is just one triple at $i$ and no larger tie. There are at most $C$ such marks. Now (4) gives $nk\le2u+H\le5C=5m/3$, impossible for $k\ge2$ and $n>m$.

### Finishing Theorem 2

For $k\ge2$ we have proved

$$ \ell\le t-n+2(k+1)-\big(\lfloor m/3\rfloor+1\big). \tag{8} $$

If $H=0$, the same estimate follows directly from $2t=3s+nk$ and $s\ge n-2(k+1)+\ell$, since $t-n+2(k+1)-\ell\ge (k+1)(n-2)/2$. Substitution of (8) into (5) proves (1). For $k=1$ the coefficient of $\ell$ in (5) vanishes, giving (1) directly.

For even $N$, put $t\le N/2$ in (1) and use $\lfloor m/3\rfloor+1\ge m/3$. With $N=2m+k+1$ this gives

$$ 4km\le (k+1)(7k-1), $$

so $4m<7k+6$ and $18m<7N$. For odd $N$ use $t\le3(N-1)/4$ instead, giving

$$ (2k+2)m\le17k^2+5k, $$

hence $2m<17k$ and $36m<17(N-1)$. The largest-line case $m=2$ always exceeds the budget since every pair is ordinary.

## 5. The case of one extra point

It remains to treat odd $n$ with $\ell=1$. Now $h=m=n-1$ is even, $h\ge8$. Call the extra point $z$. It is in the closed convex hull of the $h$ vertices and is not a vertex. Equality throughout (6) gives the following facts.

- Every hull edge is marked. Every hull vertex alone at a mark is on a support.
- An unmarked line through $z$ and a vertex must contain a second vertex.
- A finite triple consists of $z$ between two hull vertices. There are no larger finite blocks.

Write $c$ for the number of finite triples through $z$, marked or unmarked. Call a mark a **step** when $z$ meets exactly one vertex there. At a step the rank of $z$ changes by one. It stays fixed at every other event, including a triple. Since every vertex meets $z$ once per half-turn, the number of steps is $h-2c$. The remaining $2c$ marks are stationary for $z$.

In a gap the rank of $z$ is constant, even when the identities on its two sides change. The two sides have lengths $r$ and $h-r$ if $z$ has rank $r$. Each length is positive at generic angles, since $z$ is not a vertex. Use the word **outer** for the end away from $z$. At either bounding mark the support on a given side is either an edge ($E$) or a lone hull vertex ($S$). The extreme vertex in the gap never changes, since each hull edge is marked.

### Three facts about one side of a gap

Let $D$ be the side length. At either bounding mark, use the order on the gap side of that mark. Some $b\in\{0,1\}$ innermost vertices on this side meet $z$ at the mark. A triple uses one on each side. The other $D-b$ vertices occur in pairs, with an outer singleton precisely in case $S$. This parity rule includes the possibility that $z$ lies on a hull edge, when the outer triple has $D=b=1$ on that side.

1. **Two $S$ supports require $D=1$.** For $D\ge3$, the next two vertices after the extreme are paired at both marks. They are the two hull neighbors of the same extreme, by strict monotonicity along the two hull chains. This repeats a chord. For $D=2$, the inner vertex meets $z$ at the first mark. It cannot change in the gap, since the extreme is fixed and the first exchange across $z$ would have to use that same inner vertex again. The second mark then repeats its meeting with $z$.

2. **Two $E$ supports with $D$ even require an unmarked triple in the gap.** Otherwise the vertices on the side form the same consecutive interval of the hull cycle throughout the gap. At each end of the gap $b=0$ by parity. All $D$ vertices pair off, starting at the supporting edge. Successive pairs extend the interval by one vertex at each end. The edge is therefore the middle edge of the same interval at both marks, impossible. The interval is proper because the other side is nonempty.

3. **An $E,S$ or $S,E$ transition without an unmarked triple leaves the order on that side unchanged across the gap.** Here are details of the order argument. Index hull vertices locally so that $q_0$ is the extreme during the gap and the extreme advances in increasing cyclic order as the normal rotates. At a minimum this uses the order of the polygon's inward normals, and at a maximum its outward normals. For $E,S$, just after the first mark and just before the second the order from the outside is the same alternating list
   $q_0,q_{-1},q_1,q_{-2},q_2,\ldots$
   through at least the first $D-1$ entries. Indeed the pairs at the first mark are $(q_{-j-1},q_j)$ for $j\ge0$, with the forward vertex $q_j$ now farther out. At the second they are $(q_{-j},q_j)$ for $j\ge1$ after the singleton, with the backward vertex still farther out. These statements concern only complete pairs on this side. The order inside each tie follows by rotating the normal slightly, since the two vertices lie on opposite chains. For $S,E$ the common list begins $q_0,q_1,q_{-1},q_2,q_{-2},\ldots$ by the same reasoning. Only the innermost vertex might be used by $z$. With no unmarked triple the side has the same vertex set at both ends, so the last entry also agrees. No pair can reverse and reverse back in a gap.

### If there is a step, the extra point comes within one place of the end

Let $a$ be the minimum rank of $z$ over a full turn at generic angles. If $a\ge2$, neither side of any gap can have two $S$ supports. Over a full turn there are $2h$ marks with two supports each. Each hull edge occurs twice, giving $2h$ occurrences each of $E$ and $S$. Consequently the two types strictly alternate on each side, since there are no consecutive $S$ and the total numbers agree.

By the parity rule, on each side exactly one bounding mark meets $z$ there. A step must therefore be followed by a step in the same sense. For example, just after $z$ moves to higher rank its mate is on the lower side, so the next mark must meet it on the higher side only. This cannot continue for a full turn. Thus if there is a step then $a=1$.

Start a half-turn at rank one. It ends at rank $h-1$, so $h-2c\ge h-2$, or $c\le1$. We will show that a step forces four successive steps in the same sense with no intervening event.

### Eliminating the unmarked triple

If $c=1$ and the triple is unmarked, there are $h-2$ steps, all increasing in this half-turn. The other two marks have $z$ alone. A step has exactly one $E$ support, by the parity rule, since $h$ is even. A mark with $z$ alone has zero or two. The $h$ edges are all marked, so one stationary mark has two $E$ supports and the other has none. At the one with two $E$ supports the rank is even. Its neighbors are both steps, because the other stationary mark has odd rank and there can be no rank change between adjacent stationary marks. There is a repeated $E$ on an even side in each adjacent gap. Fact 2 requires two different unmarked triples, a contradiction.

### Four consecutive steps

There are now no unmarked triples. Two successive steps in the same sense have opposite support types on each side of the intervening gap, by the parity rule. Fact 3 therefore makes the gap empty.

If $c=0$, all $h$ marks are steps, with just one decreasing step in the chosen half-turn. A run of at least $\lceil(h-1)/2\rceil\ge4$ increasing steps follows.

If $c=1$ and the triple is marked, there are $h-2$ increasing steps, one mark with $z$ alone, and one triple mark. Each stationary mark is adjacent to at least one step in the cyclic list. At even rank a stationary mark has either two $S$ or two $E$ supports. With a neighboring step this repeats a support type on an even side, forbidden by facts 1 and 2. Thus both stationary marks occur at odd rank. The one with $z$ alone has two $S$ supports, so by fact 1 it occurs at rank $1$ or $h-1$. It cannot interrupt the increasing steps in the chosen half-turn. Only the triple can split them into two runs. For $h\ge10$ one run has length at least four. For $h=8$ the only split avoiding four is $3+3$, which puts the triple at even rank four, already excluded.

At a step the $h+1$ finite points consist of pairs and one extreme singleton. Consecutive steps in this run alternate the end carrying the singleton. Reverse the order if needed, and label the initial slots by residues modulo $h+1$ in the order

$$ 0,1,-1,2,-2,\ldots,h/2,-h/2. $$

Reversing the adjacent pairs at the four steps gives exactly the four chord sums $0,-1,-2,-3$. For instance after the first step the order is $0,-1,1,-2,2,\ldots,-h/2,h/2$, and after the second it is the initial list translated by $-1$. The lemma in Section 2 forces all $h+1$ points to be vertices of a convex polygon, contrary to the choice of $z$.

### No steps

We have $c=h/2$. If $w$ of these triples are unmarked, then $H=3(c+w)$. Since $s_Q=h$, equation (3) gives $s=h+c+w$. Now $2u=s-H=-2w$, so $w=u=0$. Every chord of the hull vertices is marked. At every mark they pair off except for singleton supports, because deleting $z$ removes no two-point block containing it. Section 2 gives an affinely regular $h$-gon with all its directions. Every vertex lies on a chord through $z$ with another vertex. The point $z$ is interior since it is on at least two distinct chords between their endpoints. The line through each pair splits all other pairs with one endpoint on each side. Thus its endpoints lie $h/2$ places apart in cyclic order. After undoing the affine map these chords are diameters, and $z$ is the center.

## 6. Attainment and scope

For a regular $r$-gon, chord directions correspond exactly to index sums modulo $r$. With all directions present, each vertex gives one ordinary tangent, so $t=r$. For even $r$ removing an even sum loses two tangents and adds $(r-2)/2$ ordinary chords. For odd $r$ removing a sum loses one tangent and adds $(r-1)/2$ chords. Adding the center for even $r$ preserves the tangents and adds $r/2$ ordinary joins to infinity in the non-diameter directions. These give precisely the values in Theorem 1. Rotations identify the choices of deleted direction within each case. The two $4d+1$ examples differ by the presence of four-point lines in the centered example.

## 7. A line one short of half

Take $m=\lfloor N/2\rfloor-1$. When $N$ is even, $k=1$ and (1) gives $t\ge N-4>N/2$. When $N$ is odd, $k=2$ and the odd bound in Section 4 gives $6m\le78$, hence $N\le29$. Testing (1) itself against $t\le F(N)$ leaves only the following three rows. The last column counts all terminal words from [near.cpp](near.cpp).

| $N$ | $m$ | $n$ | Budget | Words |
|---:|---:|---:|---:|---:|
| 17 | 7 | 10 | 12 | 0 |
| 21 | 9 | 12 | 15 | 0 |
| 25 | 11 | 14 | 18 | 0 |

Here is the complete coverage argument. This is a simplified version of the rotating-projection search in the companion finite papers.

1. A stage consists of a marked direction followed by its open gap. Its cost is the number of singletons at that mark plus the number of unmarked two-point lines in the gap. The costs sum to $t$. For a budget $B$, take the partial sums of $m\cdot\text{cost}-B$ over the stages, starting at zero. Start the sweep just after a maximum partial sum. The total is nonpositive, so every new partial sum is nonpositive, including after wrapping. Costs recur every half-turn. Thus cost through stage $j$ is at most $\lfloor jB/m\rfloor$. Since all costs are nonnegative this can be enforced during the stage.
2. Label the finite points in increasing order just before that first mark. Every pair exchanges order exactly once. Immediately before a tie the labels in its block are therefore increasing. At a mark enumerate every partition into increasing contiguous blocks of sizes $1$ through $m-1$, reversing each. This upper limit follows since the mark itself adds a point. A slot having no neighbor with which it makes an increasing pair must be a singleton. This gives the lower bound used before beginning a mark.
3. In a gap either stop or reverse an increasing contiguous block of size $2$ through $m$. Simultaneous ties can be taken in any order. Adjacent disjoint moves in a gap commute. Keep only orderings in which a move never lies wholly to the left of the immediately preceding one. A lexicographically least list of starting positions under such commutations satisfies this condition, and stage totals do not change.
4. After $m$ marks accept exactly the reverse permutation, allowing the last gap before testing completion. A gap move strictly increases the inversion count, so recursion terminates. The search may accept words lacking geometric realizations, which does not affect an empty result.

The code does not use any geometric rejection test after enumeration in this section. A second implementation, [audit.cpp](audit.cpp), packs permutations in four-bit slots, tries all orders of disjoint moves and omits the forced-singleton test. It gives zero in all three cases. A positive control at $(N,m,B)=(17,8,12)$ gives 21 terminal words with commutations reduced and 129 without. Words can differ for the same example. Three extra regression runs at 19, 29 and 33 are included for comparison with the purely geometric bound. All search results are conditional on correctness of the implementation.

## 8. A line two short of half

For even $N$ this is $k=3$. The even estimate in Section 4 implies $12m\le80$, or $m\le6$. Thus only $N=16,m=6$ could occur, and (1) gives $8t\ge66>64$ there.

For odd $N$ this is $k=4$. The odd estimate gives $10m\le292$, or $N\le63$. We can do more than discard sizes with (1). We can use the count from the proof to limit the shape of a possible counterexample.

**The budget for the second sweep.** Write $B=F(N)$. If $H=0$, then (4) and (2) give $2t\ge7n-30>2B$ for $n\ge11$ and $N=2n-5$. Thus $H>0$. In (5) substitute the full estimate $\ell\le t-n+2(k+1)-C$ from (7), without replacing $C$ by its lower bound. This gives

$$
(3k-1)t\ge2k(N-2k-2)+3(k-1)C,\qquad
\lfloor m/3\rfloor+1\le C\le A=\left\lfloor\frac{11B-8(N-10)}{9}\right\rfloor.
$$

The bounds on $C$ specialize to $k=4$. At 57 points the ordinary-line budget is 42 and the charge budget is only 9. The latter counts all internal singletons and all ordinary two-point lines in the open gaps.

The [search program](two.cpp) uses the enumeration in Section 7 with three changes.

- Rotate after a maximum of partial sums of $mc_i-A$, so cumulative charge through stage $j$ is at most $\lfloor jA/m\rfloor$. The same proof applies since reversing projection order preserves internal singletons. Enforce the ordinary-line budget only against the total $B$. The two separate choices of best rotation need not agree.
- Before entering the next mark, count all slots having no increasing neighbor, and count the internal ones separately. They are forced singletons for the two respective budgets.
- Abandon a branch when four completed stages in a row have zero charge, by Section 4 and $H>0$. The program checks only runs before the final stage and does not check across the cut. Dropping some rejection tests can only enlarge the search.

Here are all the rows with $A>\lfloor m/3\rfloor$. Each entry is a separate value of $N$.

| Charge budget $A$ | Sizes with zero terminal words | Other sizes |
|---:|---|---|
| 6 | 19, 23, 27 | |
| 7 | 31, 35, 39, 43 | |
| 8 | 21, 25, 29, 33 | 17 gives eight words |
| 9 | 37, 41, 45, 49, 53, 57 | |

The line at infinity has $m=(N-5)/2$ points in these rows. As a positive control the same code at $N=15,m=5,B=9$ gives two words. See [two.txt](two.txt) for all counts.

**The eight words at 17.** The code logs each reversal by its starting slot $i$ and length $r$, with a marked block encoded by $-1-i,r$ and a gap move by $i,r$. [pappus.py](pappus.py) replays [words.txt](words.txt) in increasing initial label order. It appends the corresponding point at infinity to each block of each marked partition and includes the line at infinity. It checks all pairs are covered exactly once, so even a claim that three points are *not* collinear can be checked from this record.

The [certificates](witnesses.txt) give two collinear triples $A,B$ on different lines, with no vertex on the other line, and three distinct intersections $X_{ij}=A_i B_j\cap A_j B_i$ for $i<j$. None of the three intersections is a vertex. Pappus forces these three intersections to be collinear. Indeed put $A_i=(1,0,a_i)$ and $B_i=(0,1,b_i)$ in homogeneous coordinates. Then each intersection is represented by the difference of the corresponding two vectors $(b_i,a_i,a_i b_i)$. The three differences are dependent. In the first word $A=(11,12,13)$, $B=(10,8,6)$ and the three intersections are $7,5,3$. The recorded line through $7,5$ excludes $3$. The script checks the analogous contradiction on all eight words. This finishes the computer-assisted part of the main consequence.

## 9. What remains

The remaining threshold conjecture is that **every** $N\ge16$ configuration with $t\le F(N)$ has $m\ge\lfloor N/2\rfloor$. By Theorem 1 this would give the sharp classification from 16 onward. The example on 15 points with three five-point lines shows why starting at 15 would fail. Combining the results, a counterexample at $N\ge16$ would require

$$
m\le \lfloor N/2\rfloor-3,\quad
m<\begin{cases}7N/18 & N\text{ even},\\17(N-1)/36 & N\text{ odd}.\end{cases}
$$

It must also satisfy (1) with $t\le F(N)$. In particular, testing the $N=57,m=26$ row does not settle the ordinary-line problem at 57. Configurations with a shorter longest line remain to be studied.

## Appendix. Why 15 is different

The following construction and incidence count are reproduced from our earlier finite paper. The project review identifies the configuration as the dual of Grünbaum’s $A(15,5)$. Neither this attribution nor any priority claim is needed for the count.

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

