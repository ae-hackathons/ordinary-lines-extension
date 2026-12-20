# Deleting one vertex in the ordinary-line problem

**A bound for all configurations, a wider gap and equality at 22**  
Math Hackathon · 18 December 2026 · Candidate proof for review

This note continues [the first threshold paper](../Threshold/paper.md). The general bound uses its four-direction and reflection lemmas. The classification also uses its results for longest lines up to two points short of half. No asymptotic threshold is used. [Green and Tao, Proposition 2.1 and Theorem 2.2](https://arxiv.org/abs/1208.4714) give the list and prove the classification for all sufficiently large sets.

Write $N$ for the number of distinct, noncollinear real projective points, $t$ for the number of lines containing exactly two of them, and $m$ for the maximum number on a line. Put $F(N)=N/2$ for even $N$ and $F(N)=3\lfloor N/4\rfloor$ for odd $N$.

**Theorem 1 (geometric bound).** Suppose $N\ge16$, $m\ge3$ and $k=N-2m-1\ge4$. Then

$$
(3k-1)t\ge 2k(N-2k-2)+3(k-1)\lceil m/2\rceil. \tag{1}
$$

For example, if $m\ge2N/5$, this gives $t\ge(19m-4N)/6$ under the stated restriction on $k$. Indeed replacing the ceiling in (1) by $m/2$ gives this expression plus $(m-2k-2)/(3(3k-1))$. The extra term is nonnegative when $5m\ge2N$. For a numerical example, 100 points with exactly 45 on their longest line have $k=9$. Equation (1) gives $26t\ge1992$, or at least **77 ordinary lines**.

If additionally $t\le F(N)$, then

$$
(5k-1)m\le(k+1)(7k-1)\quad(N\text{ even}),\qquad
4m\le17k+5\quad(N\text{ odd}). \tag{2}
$$

In particular $19m\le7N$ for even $N$ and $38m\le17N-12$ for odd $N$. For the first implication, divide by $5k-1$ to get $5m<7k+8$, so $5m\le7k+7$. This gives $19m\le7N$.

**Theorem 2 (computer-assisted).** For $N\ge16$, if $t\le F(N)$ and $m\ge\lfloor N/2\rfloor-3$, then $m=\lfloor N/2\rfloor$, $t=F(N)$, and the configuration is one of the Böröczky examples of Green and Tao. In particular, a longest line exactly three short of half cannot occur at that budget.

Theorem 3 in Section 8 improves the even case to six short and yields a complete equality classification at 22 in Section 9. Already Theorems 1 and 2 give the following necessary conditions on any exception to the proposed classification from 16 onward.

$$
m\le\lfloor N/2\rfloor-4,\qquad
m\le\begin{cases}
7N/19 & (N\text{ even}),\\
(17N-12)/38 & (N\text{ odd}).
\end{cases}
$$

At 21 points, for instance, only $m\le6$ still needs attention in these arguments. No unrestricted threshold, priority claim or independent verification is asserted.

## 1. Quantities recorded during a rotation

Put a longest line at infinity. Its $m$ points mark directions. There are $n=N-m=m+k+1$ finite points. Let $h$ be their number of convex hull vertices and $\ell=n-h$ the number of other finite points, called members of $I$. The finite points span the plane since $n>m$. The direction circle is taken modulo a half-turn. Sort the points by projection on a rotating normal. At each event a block of points on a common line perpendicular to the normal reverses in place. Multiple disjoint blocks at one angle commute.

At marked directions every singleton block gives an ordinary line. Let $s$ count them, $p$ count just the internal ones, and $p_Q$ count internal ones that are hull vertices. A singleton at an end means a supporting line with one point. Let $u$ count ordinary finite two-point lines in unmarked directions, and $e$ count hull edges in unmarked directions, including edges with additional points. Set $J=p+u+e$. The $2m$ supports at marks comprise $h-e$ edges and the remaining singleton supports. Thus

$$ t=s+u=2m-h+J=n-2(k+1)+\ell+J. \tag{3} $$

For a finite point $x$, let $s_x$ count its singletons. At a block of length $r\ge2$ assign each member weight $b=r-2$ if marked and $b=r-1$ otherwise. The weights for $x$ sum to $k+s_x$, since they count all $n-1$ partners with one subtracted at each nonsingleton mark. Define

$$ H=\sum_{r\ge3} rb,\qquad
\Delta=3\sum_{x\in I}(k+s_x)-H. $$

The first sum runs over finite blocks of size at least three. A block of size $r\ge3$ has its $r-2$ intermediate points in $I$. If $a$ of the two endpoints are in $I$, its contribution to $\Delta$ is $b(2(r-3)+3a)$. An unmarked pair contributes $3a$, and all other terms vanish. These contributions are nonnegative. Summing over all points gives $2u+H=nk+s$, hence $2t=3s+nk-H$. Using (3) to substitute for $\ell$ gives the exact identity

$$
(3k-1)t-2k(N-2k-2)=3(k-1)J+3(e+p_Q)+\Delta. \tag{4}
$$

It remains to prove $2J\ge m$. If $H=0$ then $2u=s+nk>m$, which already suffices. Assume henceforth that $H>0$.

## 2. Runs of marked directions

A **run** is a maximal string of marks with no internal singletons and empty intervening gaps. In a string of at least two such marks, all blocks have size at most two. Otherwise three consecutive slots in a block at one mark require an internal singleton in the adjacent mark, since a pair cannot meet twice. Thus the marks are alternating adjacent matchings, with singleton slots possible only at the two ends. If all marks had no internal singletons and all gaps were empty, $H$ would vanish.

We recall two consequences from Sections 2 and 4 of the first paper.

- Four consecutive alternating matchings force an affinely regular polygon. The matchings prescribe four consecutive chord sums by labeling the slots alternately $0,1,-1,2,-2,\ldots$ and reversing the order of the sweep if needed. This also applies after deleting points, provided the four surviving partitions have the same property.
- Three such matchings make the middle direction the minus-one eigendirection of an affine reflection preserving the finite points. Between successive such centers there must be a tie of three or more finite points. Indeed a common inner product makes all these reflections orthogonal. A sector between two axes free of such ties would propagate by reflection around the whole direction circle, contrary to $H>0$. With only one center, its complementary open arc has a multiple tie simply because the center itself has none.

Consequently a run has length at most three. A gap adjoining a mark without internal singletons is empty unless it has an unmarked pair. This follows from the same first-tie argument. In particular, a gap with exactly one unmarked pair between two such marks contains just that one swap. Its first and last events can consist only of pairs, so they must coincide.

## 3. Deletion lemma

Suppose four successive distinct marks $A,B,M,D$ have empty intervening gaps and no internal singletons except for one at $M$. We claim that this forces $2u>m$, already enough for the theorem. The same holds in reverse order.

The partitions at $A,B$ are alternating matchings. At $M$ the only usable boundaries between slots are the complement of the paired boundaries at $B$. They form a matching. To have precisely one internal singleton at $M$ one must omit exactly one of these pairs, at an end. Number slots from that end starting at zero. Thus $M$ leaves slots 0 and 1 single, then pairs $2,3$ and $4,5$ and so on. At $B$ slot 0 was single and $1,2$ were paired.

At $D$ slots 1 and 2 must be together. Indeed slot 2 cannot be single or meet slot 3. The first block is therefore either the singleton at 0 followed by the pair $1,2$, or the triple $0,1,2$. All remaining internal slots pair in the alternating pattern, because the boundaries used at $M$ are forbidden. Here $n\ge9$.

Delete the point at slot 0 just before $M$. It was single at $B,M$ and in an end pair at $A$. Its removal leaves four matchings with singletons only at the ends, including when $D$ began with a triple. They alternate since no pair repeats. The remaining $n-1$ points therefore form an affinely regular polygon. In particular there is no triple among them.

All finite triples must contain the deleted point, so there are at most $(n-1)/2$ such triples and no larger finite block. Each triple contributes at most six to $H$. Therefore

$$ 2u=nk+s-H\ge(k-3)n+3+s>m, $$

as claimed. In fact for $k\ge5$ and $t\le F(N)$ this is impossible, since $(k-3)n+3>2F(N)$ for $k\ge6$, and $2n+3>N$ for $k=5$. If $m=3$, seeing three marks with just one internal singleton and all gaps empty is already impossible. The two clean marks have only pairs and singletons, and the third is a submatching by the boundary argument. There are no finite triples.

## 4. Charging the spaces between runs

We can now assume $2u\le m$, so the patterns just excluded do not occur. Place a symbol $P$ at each mark with $p_i>0$ internal singletons and a symbol $U$ in each gap with $u_i>0$ unmarked pairs. Give the symbols weights $p_i$ and $u_i$ respectively. There must be a symbol, since otherwise all gaps are empty and there are no finite triples. Between consecutive symbols let $g$ be the number of intervening marks, possibly zero. They have no internal singletons, and all intervening gaps without a $U$ adjacent to one of these marks are empty. Thus $g\le3$. Every mark is counted either at a $P$ or in such an interval.

Give each $P$ capacity $2p_i-1$ and each $U$ capacity $2u_i$. The sum of capacities is $2(p+u)-\#P$. We need to pay for $\sum g=m-\#P$. Call an interval long if $g\ge2$. With no long intervals, each symbol pays for the following interval. Otherwise consider a group of symbols between consecutive long intervals, including all intervening intervals with $g\le1$. If only one long interval occurs, go from it back to itself. Subtract the lengths of the intervening short intervals from the group's capacity.

**Every group has at least two units left.** If a group consists of one symbol of weight one, it cannot be $P$, by the deletion lemma applied with two clean marks on one side and one on the other. It cannot be $U$ either. The marks flanking that gap are complete matchings, since each belongs to a long interval. The single intervening swap avoids the paired boundaries on both sides. This forces the same parity of matched boundaries on the two marks, so some pair away from the swap repeats. There are at least four pairs at each mark since $n\ge9$. A heavier single symbol has at least three units.

For a group of at least two symbols, an end symbol of capacity one is a $P$ of weight one. The adjoining short interval inside the group must have length zero by the deletion lemma. If there are two symbols the remaining capacity is therefore at least two, with equality possible only for two unit $P$ symbols separated by zero clean marks. For $r\ge3$ symbols the $r-2$ interior symbols have capacity at least one each. Each end either has capacity at least two or saves the cost of its adjacent short interval. These are two distinct savings. Hence at least $r-(r-1)+2=3$ units remain.

**A group with just two units has no multiple tie unless it uses an unmarked edge.** In this case the two adjacent $P$ marks each have one internal singleton. On the outside each abuts a long interval, with an empty gap to the nearest mark. Each is therefore an alternating matching with one end pair omitted by the argument of Section 3. There are no marked triples. In the gap between them there are no unmarked pairs. If it contains an event, the first tie must use the only three consecutive slots not obstructed by the preceding matching. They are the three slots at the end with the omitted pair. This tie is a supporting line, hence costs an unmarked hull edge.

Give two units from each group to the next long interval. For every length-three interval we still owe one. Take successive middle directions of these length-three intervals. Each open arc between them must contain a multiple tie by Section 2. Long intervals themselves have none. Thus in each arc some group either has a spare unit or uses an unmarked edge. The arcs are disjoint and their endpoint marks have only pairs and singletons. This pays every remaining unit, proving the slightly stronger inequality

$$ m\le2(p+u)+e\le2J. \tag{5} $$

This proves (1). Substituting $N=2m+k+1$ and the bounds $t\le N/2$ for even $N$ or $t\le3(N-1)/4$ for odd $N$ gives (2).

## 5. From the general bound to three short

For $m=\lfloor N/2\rfloor-3$ we have $k=5$ or $6$. Inequality (2) gives $m\le8$ and $m\le26$ respectively. Apply (1) with $t\le B=F(N)$ to retain exactly 24 rows.

| $k$ | $N$ |
|---|---|
| 5 | 16, 18, 20, 22 |
| 6 | 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 57 |

[verify_rows.py](verify_rows.py) derives both integer limits and the list directly from the formulas. Under the ordinary-line budget neither four complete marks nor the four marks in the deletion lemma can occur. Indeed $H=0$ gives $2t\ge nk>2B$, and the deletion lemma gives the stronger contradiction at the end of Section 3. These facts also hold when $2u>m$.

### Recognizing interior points while the projection turns

Put $D=3(k-1)$ and $R=(3k-1)B-2k(N-2k-2)$. In addition to the ordinary-line count, track the nonnegative weight

$$ W=DJ+3(e+p_Q)+\Delta\le R. $$

All terms are sums over individual events. An unmarked block at an end counts one hull edge. The same block cannot meet both ends since the finite points span the plane. A singleton at a mark contributes to $J$ only if internal. In particular, the symbols $p_Q$ and $e$ count separate terms in (4). The remaining terms are given by Section 1.

To track the weight during a partial rotation we need not know the entire hull. Label points by their initial order $0,\ldots,n-1$. Any point seen at an end at a generic time is a hull vertex. Every hull vertex occurs at one end or the other during any full half-turn, since it has a nonempty open interval of supporting normals and one can reverse the normal. A point that has exchanged with both a smaller and a larger label can never reach either end during the remainder of this half-turn. The smaller label is now above it and the larger one below it. Thus if it has not already been seen at an end it is in $I$. This status is permanent. Every intermediate member of a reversing block exchanges with both kinds of labels and cannot be a hull vertex.

At each marked block or gap reversal the program uses these tests. It records a new end point after each outer reversal. Disjoint simultaneous reversals cannot affect the same end. For each label the program stores the sum of $b$ from its past occurrences as a block endpoint. As soon as the label is proved to lie in $I$, those endpoint weights are charged retrospectively with factor three. Future endpoint contributions are charged immediately. The $3p_Q$ term is counted only for hull vertices already recognized when the singleton occurs. Consequently the running quantity $w$ never overestimates the true weight of the processed events. The sums stored in the byte counters cannot exceed the number $n-1\le31$ of other labels.

### How far can an interior point still move?

Suppose $j$ marks are processed, the rest of the current gap is still available, and $x$ is a known member of $I$ at slot $i_x$. There are $m-j$ remaining marked directions. The final slot must be $n-1-x$. Define

$$
M=\sum_{x\ \mathrm{known\ in}\ I} \max\{0,|i_x-(n-1-x)|-(m-j)\}.
$$

**Lemma.** The remaining contribution to $\Delta$ is at least $3M$.

Allow each point one slot of free travel at each remaining mark and none in gaps. By the triangle inequality the total distance in excess of those allowances is at least $M$. The excess for a point of $I$ that is a block endpoint is exactly $b$, so its $3b$ contribution pays for it. For intermediate members of a block of length $r\ge3$, the total absolute displacement before allowances is $\lfloor(r-2)^2/2\rfloor$. In a gap,

$$ 3\lfloor(r-2)^2/2\rfloor\le2(r-3)(r-1). $$

For $r=3$ both sides vanish. For $r\ge4$ this follows from $(r-2)^2\ge4$. At a mark the excess of the intermediate members after allowing one free slot each is at most $(r-2)(r-3)/2$. To see this, put $q=r-2$. For $q$ even subtract $q$ from $q^2/2$, and for $q$ odd subtract $q-1$ from $(q^2-1)/2$. Three times the resulting upper bound is at most $2(r-3)(r-2)$. The available terms in both cases are precisely $2b(r-3)$ in $\Delta$. This proves the lemma.

Write $J_0$ for the exact costs already incurred toward $J$, $J_* = \max(J_0,\lceil m/2\rceil)$, and $i_0$ for the number of recognized members of $I$. Equations (3)–(5) and the lemma give two necessary tests

$$ i_0+J_*\le B-2m+n,\qquad w+3M+D(J_*-J_0)\le R. $$

The second adds only future motion and future $J$ costs. The same event may contribute to both, as prescribed by the separate summands in (4). The displacement test can be omitted by compiling with the flag in the reproduction guide.

### An intrinsic restriction on the depth of every nonvertex

For each $x\in I$, let $d_x$ be its least zero-based rank in any generic projection. Equivalently this is the smallest number of other finite points in one of the two open half-planes through $x$ with no other finite point on the dividing line. The displacement argument gives a geometric inequality independent of the search,

$$
\Delta\ \ge\ 3\sum_{x\in I}\max(0,k+s_x-2d_x). \tag{6}
$$

For each point separately, sum the excess travel at its incident blocks over a half-turn. This sum does not depend on the starting angle, because the absolute displacement and the type of every block repeat after a half-turn. Choose the start for this point at its minimum rank $d_x$. The end rank is $n-1-d_x$, and at most $m-s_x$ marks can contribute any free travel. Thus the excess for this point is at least the positive part of $n-1-2d_x-(m-s_x)$. Summing is legitimate even with a different chosen start for each point, since the per-point sums are invariant and the blockwise proof bounds three times their total by $\Delta$.

For instance, at $N=57,m=25,B=42$, we have $k=6$, $R=198$, $D=15$ and $J\ge13$. Thus $\Delta+3(e+p_Q)\le3$. Every member of $I$ must have $d_x\ge3$. No finite block can have length four or more, because the smallest contribution from such a block to $\Delta$ is four. These are necessary conditions even before running the finite search.

## 6. Coverage of the search

The sweep uses the marked partitions and unmarked increasing-block reversals of Section 7 in the first paper. We spell out the details for [three.cpp](three.cpp).

A stage starts at a mark and includes its following gap. For each row choose one cost, either the true weight $W$ or the number of ordinary lines. Write $A$ for its budget ($R$ or $B$), $v_i$ for the cost of stage $i$, $b_i$ for the number of finite pairs reversed there, and $P=\binom n2$. The total number of reversed pairs is $P$. Take a cyclic cut just after a maximum partial sum of

$$ (mP+1)(mv_i-A)-(mb_i-P). $$

The total is nonpositive, so every new partial sum is nonpositive. The stage data repeat after a half-turn. Through $j$ stages the accumulated cost is at most $\lfloor jA/m\rfloor$, since a positive integer violation would contribute at least $mP+1$ and the pair correction is at most $mP$. At exact equality $m\sum_{i\le j}v_i=jA$ at least $jP/m$ pairs must already have reversed. The code uses this latter test only when leaving a gap, and only if the lower bound on cost gives exact equality. The true cost must then agree by the prefix bound. The prefix budget applies throughout a stage because contributions are nonnegative. The other cost is checked only against its global budget. The same cut works with opposite normal and reversed slot order. Thus at the first mark keep only the numerically smaller of the mask of its internal boundaries and its bit reflection, including equality.

Every pair exchanges exactly once, so each reversing block consists of increasing initial labels. At a mark, try every complete ordered partition with block sizes from 1 through $m-1$. In a gap, either finish the stage or reverse an increasing block of size 2 through $m$. Any simultaneous events can be processed in an arbitrary order on disjoint slots. Among orders related by commuting adjacent disjoint gap moves, a lexicographically least sequence of starting slots never takes a move wholly to the left of its immediate predecessor. The program keeps this representative. These commutations leave stage totals unchanged and preserve the permutation at stage boundaries.

The following checks further restrict the enumeration.

1. Four successive marks with empty intervening gaps and no internal singleton are forbidden. So is the pattern in Section 3. The program tests the displayed orientation of the latter. A gap move resets the consecutive-mark record.
2. A slot with no increasing neighbor is a forced singleton at the next mark if we stop the gap now. All these slots require ordinary lines. The internal ones also require $D$ units each of weight. After a reversal of length at least three, some cost is necessary by the next mark, if one remains. Either there is an intervening unmarked pair or the last long block forces an internal singleton at that mark. The same applies if one proposes to continue a gap with any nonempty move sequence.
3. Use the tests from Section 5 and the available-boundary count below.

**Available boundaries.** Index the $n-1$ boundaries between adjacent slots. Let $G$ be the reflected mask of the boundaries internal to the blocks at the first mark. After that mark call a boundary available if its pair is increasing or if it belongs to $G$ with both labels in their final positions. The two tests are disjoint. Each final pair at a boundary in $G$ met at the first mark. No later reversing block can include such a pair. If $a$ boundaries are available now, at the end there must be $|G|$.

A gap reversal of length $r$ consumes $r-1$ available boundaries, leaving none of its internal boundaries available. It can create at most two available boundaries at the ends. Thus its gain is at most $3-r$. A mark with $f$ blocks and $s'$ singletons consumes $n-f$ available boundaries and leaves at most $f-1$, giving a gain at most $2f-n-1\le s'-1$. After mark $j$, at ordinary cost $t_0$ so far, this yields

$$ \sum_{\text{future gap blocks}}\max(0,r-3)\le a+(B-t_0)-(m-j)-|G|. $$

The right side is the variable called slack. Negative slack or a proposed gap move with $r-3$ larger than the slack rules out completion.

The search accepts only the reversed permutation after all $m$ marks, including the final gap. A nontrivial reversal increases the number of inverted pairs, so recursion terminates. The output may still include words that cannot be realized by real points.

## 7. Geometric checks and conclusion

[The count table](counts.txt) records $N,m,B,R$, the coefficients of $W$ and $t$ used to choose the cut, the number of terminal words, and the number of calls to the gap routine. The cut uses $t$ for $N\le29$ and for $N=33,37$, and $W$ in the other rows. Each choice separately has the coverage proof above.

| $N$ | $m$ | Words | Pappus | Desargues | Left |
|---:|---:|---:|---:|---:|---:|
| 17 | 5 | 713 | 709 | 4 | 0 |
| 19 | 6 | 3 | 3 | 0 | 0 |
| 21 | 7 | 17 | 17 | 0 | 0 |
| Other 21 rows | | 0 | 0 | 0 | 0 |

Each [word](words.txt) begins with $N$. A marked block of length $r$ starting at slot $i$ is encoded by $(-1-i,r)$ and a gap move by $(i,r)$. [check.py](check.py) replays the word, appends the appropriate marked point to each block at a mark and includes the line at infinity. It verifies that each pair of labels belongs to exactly one recorded line. In particular this determines both which triples are collinear and which are not. The [witnesses](witnesses.txt) use the original labels.

**Pappus.** Given two triples $A,B$ on distinct lines with no vertex on the other line, the three intersections $X_{ij}=A_i B_j\cap A_j B_i$ for $i<j$ are collinear. In homogeneous coordinates take $A_i=(1,0,a_i)$ and $B_i=(0,1,b_i)$. Then $X_{ij}$ is represented by the difference of the two vectors $(b_i,a_i,a_i b_i)$ and $(b_j,a_j,a_j b_j)$. The three differences are dependent.

**Desargues.** Given two triangles $A,B$ with corresponding vertices joined through a common center $O$ on three distinct lines, the three intersections $A_iA_j\cap B_iB_j$ are collinear. With distinct vertices and center as checked here, rescale representatives so $B_i=A_i+O$. Then $A_i-A_j=B_i-B_j$ represents the corresponding intersection. These differences again are dependent.

The checker verifies distinct labels, all defining incidences, distinct intersecting lines, unique recorded intersections and the failure of the forced collinearity. For instance word 717 has $N=21$, $A=(0,6,16)$ and $B=(15,9,12)$. Pappus forces $2,17,13$ onto one line, contradicting that word. All 733 words have checked contradictions. A control run removing the displacement test on 12 rows, including all the nonempty ones, gives the identical list of words. The control tests the impact of one pruning rule and shares the rest of the code.

Thus, subject to correctness of the enumeration and checker, the case exactly three short is excluded. The first threshold paper handles all larger values of $m$. Its list consists of a regular polygon with all its direction points in even size, the deletion of a tangent direction in size $4d-1$, and either the deletion of a direction from the odd polygon example or addition of the center to the even polygon example in size $4d+1$. This proves Theorem 2 with the stated qualification.

## 8. Six short for even sizes

**Theorem 3 (computer-assisted).** If $N\ge16$ is even, $t\le N/2$ and $m\ge N/2-6$, the configuration is projectively equivalent to the regular $(N/2)$-gon with all its chord directions on the line at infinity. In particular $t=N/2$.

Theorem 2 covers $m\ge N/2-3$. In the remaining three cases $k=7,9,11$. The argument at the end of Section 3 rules out the one-missing-pair pattern for every such $k$. All the search tests in Sections 5 and 6 apply unchanged. Here are the residual rows from (1) and (2). Every even size in each range is included.

| Short of $N/2$ | $k$ | Sizes | Rows | Total terminal words |
|---:|---:|---|---:|---:|
| 4 | 7 | 16 through 28 | 7 | 0 |
| 5 | 9 | 16 through 38 | 12 | 0 |
| 6 | 11 | 18 through 44 | 14 | 0 |

The smallest possible $m$ in this enumeration is three. Smaller $m$ means every pair is ordinary. Compile [three.cpp](three.cpp) in the additional even-size mode. It chooses the cyclic cut by the ordinary cost throughout. The [extension table](extensions.txt) contains the complete results. The independent formula loop in [verify_rows.py](verify_rows.py) checks the coverage of all 33 rows. No projective rejection tests are needed in these rows. As a control on the earlier even rows at $k=5$, [even.cpp](even.cpp) also runs the simpler enumeration with no hull, deletion, symmetry, movement or available-boundary cuts. It leaves all four rows empty and accepts the polygon control at $N=16,m=8$.

Combining Theorems 1–3, an exception in even size must satisfy both $m\le N/2-7$ and $19m\le7N$. An exception in odd size must satisfy both $m\le\lfloor N/2\rfloor-4$ and $38m\le17N-12$.

## 9. Twenty-two points

**Corollary (computer-assisted).** The unique configuration of 22 noncollinear real projective points with 11 ordinary lines, up to projective transformations, is the regular 11-gon with its 11 chord directions.

The numerical minimum already follows from [Csima and Sawyer (1993)](https://doi.org/10.1007/BF02189318) and the polygon construction. The dual of their bound gives $t\ge\lceil6\cdot22/13\rceil=11$. For uniqueness, if $m\le4$ then pair counting gives

$$ 231=\binom{22}{2}=t+3t_3+6t_4, $$

where $t_i$ counts lines containing exactly $i$ points. Thus $t$ is a multiple of three, precluding 11. If $m\ge5$ then $m\ge22/2-6$ and Theorem 3 applies.

Here is a shorter audit route specific to this size. The $m=5,6,7$ rows are in [extensions.txt](extensions.txt), and $m=8$ is in [counts.txt](counts.txt). All four searches are empty. For $m=9,10$, (1) in the **first** threshold paper already gives $t>11$ at $k=3,1$ respectively. For $m\ge11$ use the half-size classification in that paper, which is purely geometric. No odd-size computation or Pappus certificate enters this corollary. The corollary is a proposed equality classification. The search has not been independently refereed or formally verified.
