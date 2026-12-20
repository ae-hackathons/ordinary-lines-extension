# Ordinary lines on 15 and 17 points

**Status on December 18, 2026** — Lean proves the 15-point finite exclusion, the impossibility of all 40 supplied 17-point incidence patterns over the reals, and both matching real examples. The two minimum theorems still have explicit hypotheses. See [Corollaries.lean](Corollaries.lean) for their exact logical form and [verified.txt](verified.txt) for the statements and axiom reports.

## What can be claimed

| Result | Lean theorem | Scope |
|---|---|---|
| Every valid 15-point sweep costs at least 9 | `Exclude.fifteen_sweep` | Unconditional combinatorial theorem for the trace definition in [Raw.lean](Raw.lean) |
| There are 15 real points with 9 ordinary lines | `Ordinary.fifteen_upper` | Unconditional, including distinctness and noncollinearity |
| There are 17 real points with 12 ordinary lines | `Ordinary.seventeen_upper` | Unconditional, including distinctness and noncollinearity |
| No real configuration realizes any of the 40 listed 17-point patterns | `Ordinary.forty_unrealizable` | Unconditional for the supplied list. Exhaustiveness is open in Lean |
| Minimum for 15 equals 9 | `Ordinary.minimum15_given_encoding` | Requires `Ordinary.Encodes15` |
| Minimum for 17 equals 12 | `Ordinary.minimum17_given_coverage` | Requires `Ordinary.Covers17` |

No result on the 17-tree orchard or classification of minimizers is part of this package. No priority is claimed. The numerical results and the question of prior work should be reviewed separately.

## The remaining proof, in order

1. **Build one list of events for an arbitrary real configuration.** Choose a line with the largest number m of selected points, choose two of those points a and b and any outside point c. The case with no collinear triple is already handled for 15. [Chart.lean](Chart.lean) uses a itself as the vertical mark. It proves that the other marked directions are distinct slopes and that off-line points remain distinct. [Events.lean](Events.lean) proves each off-line pair ties at exactly one vertical or finite event and identifies all other points on that line. Include marks with no ties. Sort the finite slopes after the vertical event.
2. **Convert events to blocks.** Order off-line points by y − tx just before and just after each finite event. Break ties by x in opposite directions. Use `Frame.exchange` to prove the new row agrees with the next incoming row between events. At the vertical event use x as the primary key and opposite y tie breaks. The rows at opposite ends of the sweep must be reversals. At a marked event partition the row into tied groups. At an unmarked event reverse only groups of size at least two, one at a time. Maximality gives the two block-size bounds.
3. **Prove the counting identities.** Each off-line pair appears in a unique group, so total crossing weight is exactly n choose 2 for n = N − m. Map each singleton at a mark and each unmarked two-block to its ordinary pair in [Types.lean](Types.lean). Injectivity suffices for the 15-point bound. These facts deliver `Encodes15`. The geometry need not prove the increasing-label condition, the rotation lemma, or the small-line budget reductions again.
4. **For 17, keep the incidence history.** The terminal permutation alone loses the information needed for Pappus. Certify the search from `sweep.cpp` for the ordinary cases only. Prove the reduction for very long lines and the canonical ordering of commuting disjoint reversals, or use a checker that allows all orders. A possible compression is to merge states certified to have no completion, retaining every live history up to equal incidence lists. End with a proof that the decoded lines give the original collinear triples under one relabeling. This is the missing `Covers17` statement.

## How the 15-point search is certified

[Search.lean](Search.lean) checks proposed tables. [Sound.lean](Sound.lean) proves that all increasing partitions and all affordable gap reversals are checked. [Sequence.lean](Sequence.lean) proves closure under any number of these reversals. The initial check covers every possible first mark. At the last stage no stored row may equal the reverse order. Extra states can make a certificate harder to pass, but missing a necessary successor makes it fail. A numeric key guides lookup. The leaf compares the **entire row and exact cost**, so there is no assumption about hashes or the Python generator.

The input contains 31,871 stage states over m from 3 through 14. Each theorem in the generated files checks a small part using `decide +kernel`. The files beginning with Rows, Proof and Check contain data, checks and their composition. [Fifteen.lean](Fifteen.lean) puts the twelve cases together.

[Pairs.lean](Pairs.lean) derives the bound of six for m = 3 or 4 from inversion counting modulo three. [Raw.lean](Raw.lean) proves that a complete reversal with exactly one unit of total weight per pair must use increasing blocks. [Recut.lean](Recut.lean) proves that a trace may start at another mark by reflecting the wrapped prefix and relabeling. [Rotation.lean](Rotation.lean) supplies the prefix budgets. The proof uses neither Kelly–Moser nor an external line-count lower bound.

## The 17-point check and real examples

[Pappus.lean](Pappus.lean) decodes signed moves into an incidence relation. [Forty.lean](Forty.lean) checks all 40 witnesses. The real proof in [Determinant.lean](Determinant.lean), [Cross.lean](Cross.lean) and [RealPappus.lean](RealPappus.lean) puts the two base lines into homogeneous coordinates and proves the collinearity implication by determinant identities. Two additional noncollinearity tests in the decoder make the nonzero denominators explicit. All 40 cases satisfy them.

[Quad.lean](Quad.lean) proves that exact integer coefficient pairs represent arithmetic in ℤ[√2] faithfully in ℝ. [Examples.lean](Examples.lean) uses explicit affine coordinates and counts ordinary pairs. These proofs do not assume an octagon incidence rule.

## Reproduce

Lean 4.15.0, Python 3.9+ and a POSIX shell are sufficient for the finite exclusion. From this directory run

```sh
sh verify.sh finite
```

This rebuilds the finite theorem in a clean temporary directory. It can take several minutes. The default is two Lean processes, each with a 2300 MB budget. Use `JOBS=1 sh verify.sh finite` to reduce concurrent memory use.

For the real-coordinate theorems, use Mathlib at the revision pinned in [lakefile.toml](lakefile.toml). With a fresh online Lake project, fetch the dependency and its cache first.

```sh
lake update
lake exe cache get
sh verify.sh geometry
sh verify.sh all
```

Alternatively set MATHLIB_PATH to the colon-separated Lean library paths from an existing matching Mathlib installation. This is the path used in testing. Geometry mode includes the 40 cases, the examples, and the coordinate lemmas. All mode also checks both conditional corollaries, the negative controls and the final audit log. The build runs with warnings as errors. No compiled objects are distributed.

To regenerate and compare the data with the shipped Lean inputs, run `sh verify.sh inputs` with a C++17 compiler and Python assertions enabled. That test reruns the 17-point ordinary enumeration. Agreement is a reproducibility check. The Python and C++ programs are outside the trusted Lean proof.

[Negative.lean](Negative.lean) checks three failures. An empty first table cannot certify the search, a final table containing the target fails, and a repeated label cannot witness a Pappus contradiction.
