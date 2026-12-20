# Ordinary Lines Extension

![How small can we go? Two smiling dots balance on an ordinary line.](cover.png)

[Ben Green and Terence Tao](https://arxiv.org/abs/1208.4714) showed how to arrange sufficiently many dots in the plane to minimize the number of lines through **exactly two** dots, assuming the dots don’t all lie on one line. How far down does their classification hold?

**Our proposed extension reaches 16 dots when enough dots line up.** For every size from 16 onward, the argument covers arrangements with at least half the dots (rounded down) minus three on one line. For even sizes, half minus six suffices. Whether the classification always holds from 16 onward remains open.

We also propose complete classifications for **15–20 and 22 dots**. At 19 dots, the proposed minimum is 12, with just one winning arrangement up to perspective. At 17 dots, two different arrangements tie at 12.

[General extension](Shorter/paper.md) · [19-point proof](Nineteen/paper.md) · [Reproduce the search](Nineteen/README.md) · [Hackathon project](https://www.agencyhackathon.com/h/math-hackathon/p/cmxtlngcf007omo328rplku44)

## How the search works

Imagine rotating a ruler and watching the order of the dots projected onto it. When dots line up, a block reverses. Over half a turn every pair swaps once. The search lists possible sequences of reversals that stay within the ordinary-line budget. Geometry then rules out sequences that no real dots can produce. At 19 points the surviving pattern comes from a regular decagon.

## Proposed classification

The table counts arrangements up to real projective transformations and relabeling. Write $B_h$ for a regular polygon with $h$ vertices plus one point at infinity for each of its $h$ chord directions. A change of perspective brings all the points onto a finite page. A tangent direction is parallel to the tangent at a vertex.

| Dots | Minimum | All proposed winners |
|---:|---:|---|
| [15](Seventeen/paper.md) | 9 | $B_8$ minus a tangent direction, or the dual of Grünbaum’s $A(15,5)$ |
| [16](Seventeen/paper.md) | 8 | $B_8$ |
| [17](Seventeen/paper.md) | 12 | $B_9$ minus one direction, or $B_8$ plus its center |
| [18](Seventeen/paper.md) | 9 | $B_9$ |
| [19](Nineteen/paper.md) | 12 | $B_{10}$ minus a tangent direction |
| [20](Seventeen/paper.md) | 10 | $B_{10}$ |
| [22](Shorter/paper.md) | 11 | $B_{11}$ |

**21 remains open here.** The [first general argument](Threshold/paper.md) and [deletion bound](Shorter/paper.md) cover configurations with many points on one line. At 21, the cases with at most six points on any line remain. A general threshold of 16 is conjectural.

## Reproduce

Run from the repository root with Python 3.9+ and a POSIX shell. These quick checks replay saved data.

```sh
sh Nineteen/reproduce.sh quick
sh Seventeen/reproduce.sh quick
sh Threshold/reproduce.sh quick
sh Shorter/reproduce.sh quick
```

With a C++17 compiler, omit `quick` to regenerate the searches. For the four searches specific to 22, run `sh Shorter/reproduce.sh twenty-two`. The [original 15-point study](Ordinary-lines/README.md) also has Python and JavaScript implementations.

## What remains to verify

These are computer-assisted candidate proofs awaiting independent review. Replaying a list checks its entries. Completeness also depends on the geometric reduction and enumeration. A separate project check at 19 did not finish the case with four points on a longest line. That case accounts for 355 of the 370 ordinary-line candidates. See [Section 3](Nineteen/paper.md) for the pruning argument.

The [Lean proofs](SweepProof/README.md) cover the 15-point finite exclusion, real examples at 15 and 17, and 40 impossible patterns at 17. The full minimum theorems still require encoding or coverage hypotheses. There is no end-to-end formal proof of the classification.

The even minima follow from [Csima and Sawyer](https://doi.org/10.1007/BF02189318) and the polygon examples. We treat the 15-point value reported by [Bu, Gill and Yi](https://doi.org/10.5281/zenodo.23343345) and the Grünbaum example as prior work. The papers also cross-check [orchard results](https://github.com/ky-reflection/orchard-problem) about maximizing three-dot lines. We claim no priority.
