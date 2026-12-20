# Can eight ordinary lines slip through the search?

**Adversarial self-review · 18 December 2026 · Math Hackathon**

**Verdict.** I found no mathematical or computational defect in the argument that the minimum for 15 real points is nine. I tried to produce a counterexample after removing both the cumulative cost limits and the least-cost optimization. The enlarged search still excluded eight. It also reproduced the unrestricted lower bound of ten for 17 points and the sharp bound of twelve when six or more are collinear.

This is the original author's self-check. It shares the projection argument with the paper. A separate reviewer should still scrutinize that implication. The exact unrestricted value for 17 points and priority for the 15-point result remain unresolved by this audit.

Reviewed [paper.md](../paper.md), SHA-256 `5a3c4a27ebc3cfd6509dce73d205b1ee9826dcff161340410514eb1f62bf8e6d`. The original checks reproduced byte for byte. The new files are confined to this audit directory.

## The attack that matters most

Both original programs use the rotation lemma. If some genuine arrangement could evade its early cost limits, agreement between those programs would miss the problem. [bridge.cpp](bridge.cpp) avoids the lemma altogether. It also avoids filtering by cheapest history and uses a different way to generate moves.

Pick **any** marked direction. Begin just after it, before the next event of either kind, and sweep through a half-turn. The last event is the chosen mark. Label the initial order increasingly. The final order must be its reverse.

A state stores an order, the number of marks already consumed, and the exact cost. A mask on the gaps between adjacent positions specifies which neighbors lie in the same block. It is legal precisely when no chosen gap is a descent. Each mask gives a marked partition. Masks with one nonsingleton block also give an unmarked move with its own cost. Reversals are implemented as disjoint swaps of positions.

Fix a total budget B and a cutoff K strictly below B.

1. From the increasing order enumerate every state reachable for cost at most K, using at most m marked events. This includes the empty prefix. If the whole path costs at most K, the target order with m marks is already here.
2. From the reversed order work backwards for cost at most B−K−1. The suffix is empty or starts in backwards time with a marked event. Backwards moves reverse decreasing blocks. Complementing labels by x ↦ n−1−x turns these into increasing blocks, so the same move generator suffices.
3. For any remaining candidate, take the first event that raises its cumulative cost above K. Its prefix occurs in the first search. Its suffix occurs in the second, since the cost just after that event is at least K+1. Try every such crossing event, including marks that charge several singletons. Match the entire resulting order against the complemented suffix order, requiring exactly m marks overall and cost at most B.

This covers every legitimate sweep. A search may accept extra paths when the suffix is empty, since it does not insist that the last event was marked in that case. Extra paths can only weaken an exclusion. The two tables merge only identical triples. The permutation fits in twelve four-bit slots, with distinct bytes for mark count and price. For these inputs neither field can overflow. A full state comparison resolves hashing collisions. Unmarked moves increase inversion count and marked moves increase mark count, including the all-singleton move.

| Total points | Marks | Budget | Cutoff | Left states | Right states | Result |
|---:|---:|---:|---:|---:|---:|---|
| 15 | 5 | 8 | 3 | 301,086 | 91,087 | No match |
| 15 | 5 | 8 | 4 | 1,098,119 | 19,107 | No match |
| 15 | 5 | 9 | 4 | 1,098,119 | 91,087 | Admits nine |
| 17 | 5 | 9 | 3 | 4,310,114 | 4,531,516 | No match |
| 17 | 6 | 11 | 4 | 5,219,613 | 4,377,507 | No match |
| 17 | 7 | 11 | 5 | 2,901,595 | 336,468 | No match |
| 17 | 8 | 11 | 5 | 485,577 | 84,546 | No match |

The search also admits the known configurations at sizes 7, 13 and 14 with costs 3, 6 and 7, respectively, using the line multiplicities from [Cuntz’s table](https://arxiv.org/pdf/1108.3000#page=15). It accepts the octagon controls at (N,m,B) = (15,7,9) and (17,8,12). The final column in [bridge.txt](bridge.txt) counts successful state joins at the least cost found. Those counts have no interpretation as numbers of geometric configurations.

## Attempts to break the other steps

**A missed multiplicity.** [Kelly and Moser](https://doi.org/10.4153/CJM-1958-024-6) give integer lower bounds of seven and eight after rounding up. The remaining pair counts 98, 97, 128 and 127 are nonzero modulo three. A contributing multiplicity must be 2 modulo 3 after removing all ordinary pairs. For any line with m points, each of the n outsiders spoils at most n−1 of its own joins via other outsiders. The resulting lower bound n(m−n+1) is valid even if several spoilers coincide on a join. It excludes m ≥ 8 for 15 points and m ≥ 9 for 17 at these budgets. As a separate check, I enumerated multiplicity profiles using just the exact pair sum, Kelly–Moser and the join bound. All 290 profiles for 15 points have a five-point line. All 1,318 profiles for 17 have a five- or eight-point line. These profiles need not be geometrically realizable.

**Parallel ties or a direction with no finite tie.** In the transformed chart each selected point at infinity represents one direction. Every finite point belongs to exactly one parallel line of that direction. A singleton at a mark therefore accounts for exactly one ordinary line. A two-point tie at a mark has a third point at infinity. At an unmarked event parallel tied blocks occupy disjoint intervals and remain legal in either order. No other ordinary lines are possible because the line at infinity contains at least five points in the target cases.

**A bad cut of the half-turn.** The individual projections change on the next half-turn, but the lines supporting ties and their costs repeat. Relabeling must take place *after* choosing the starting angle. For the five costs (0,4,0,2,2), choosing the first zero fails the second limit. Choosing the other zero works. The paper's maximum-partial-sum rule correctly handles this. Of 1,287 nonnegative ordered five-tuples of total at most eight, 680 admit just one valid starting index and none admit zero. I checked all cost tuples for every marked-count and budget pair in the paper's verifier.

**Direct geometry test.** [stress.py](stress.py) constructs all noncollinear subsets of a 4 by 3 integer grid having at least four points. For each of the 3,794 sets it sends each line of size at least three to infinity in turn, giving 7,913 charts. It adds 960 targeted charts across the five (n,m) pairs used for the exclusions. It sorts by exact rational projections y−sx and handles the vertical direction separately. It compares the sets of ordinary pairs before and after the transformation and checks the predicted reversal and increasing-label property through every starting gap. Across both runs there were 68,993 starting gaps, 13,181 marks without a finite tie and 11,431 unmarked events with multiple tied blocks. All passed. These are stress tests, not an exhaustive argument over real coordinates.

**A false numerical witness.** I independently generated the octagon's directions as slopes 0, ±1, ±(√2−1), ±(√2+1), plus vertical for 17. I evaluated each incidence determinant modulo 1009 using both square roots 439 and 570 of 2. For the chosen homogeneous representatives every coordinate is a+b√2 with |a|, |b| ≤ 2. Expansion bounds the corresponding determinant coefficients by 336 and 240. Vanishing in both images forces both coefficients to be divisible by 1009, hence exactly zero. This check is deterministic. It recovers nine doubles, 25 triples and one seven-point line for 15, and twelve doubles, 24 triples, four four-point lines and one eight-point line for 17.

## What I would flag for a referee

- Explicitly say the cut is in the open gap immediately after a marked event and before the next event of any kind. Shifting a list with the original labels frozen would be unsound. The proof does relabel.
- Keep the geometric witness separate from the search. The five-direction positive control alone cannot certify a real example. The [Green–Tao construction](https://arxiv.org/pdf/1208.4714#page=10) used for 15 has **seven** marked directions. The coordinate test verifies it.
- The numerical reference files detect changes. They are not formal proof certificates. The C++ search supplies a second route through the finite part. It still assumes the same line-to-block correspondence.
- Treat priority separately. Seven is excluded by the equality case of Melchior together with the older simplicial classification. Cuntz's 15-line table contains 15, 13, 12, 12 and 9 double points outside the near-pencil. Equality in Melchior is not forced for eight. The [September 2026 search](https://fabianarevalo.com/ordinary-lines) leaves seven unresolved in its own pipeline. [OEIS A003034](https://oeis.org/A003034) has gaps for both sizes. I found no earlier exclusion of eight in the sources checked. Those records cannot establish priority.

## Comparison with Fable’s review

I checked round eleven of the internal project review log after completing the tests above. Fable independently reported the same verdict and matched all five counts of final orders by decomposing increasing runs and using a priority queue. That helps check the original recurrence. The two-ended search tests a separate concern by dropping the rotation bound. Neither removes the need for the geometric proof.

I followed up on three gaps in that review.

- The printed [Kelly–Moser paper, page 213](https://doi.org/10.4153/CJM-1958-024-6) states the non-strict inequality m ≥ 3n/7 in Theorem 3.6. The page image resolves the ambiguous greater-than sign in some text extractions. I used the theorem as a published input.
- I inspected the original [Cuntz table, page 15](https://arxiv.org/pdf/1108.3000#page=15). The five values of t₂ quoted above match the rows (15,1) through (15,5). This is corroboration for seven only.
- The [Borwein–Moser survey](https://www.cecm.sfu.ca/~pborwein/PAPERS/P48.pdf) leaves 15 and 17 blank in its table following the pair count. Brass, Moser and Pach, *Research Problems in Discrete Geometry* (2005), also show both entries as unknown. Searches for later work, including work after Arevalo's note, did not locate a prior proof of the eight-line exclusion. This is a bounded literature check.

Fable’s comments on submission packaging concern how to present the result. A review submission should isolate f(15) = 9 and its dependencies. No submission was made.

## Reproduce

From the project root run the two commands below. The audit needs Python 3.9 or later and a C++17 compiler. It uses no network access. The second command may take about a minute and several hundred megabytes of memory. An additional build with Clang's undefined-behavior sanitizer produced the same C++ output.

```sh
./Ordinary-lines/reproduce.sh
./Ordinary-lines/audit/reproduce.sh
```

The [stress output](stress.txt) and [search output](bridge.txt) are included. No source changes to the reviewed paper or original programs are required.
