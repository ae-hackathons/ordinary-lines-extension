# Ordinary lines and orchards · Reproduction guide

Start with [paper.md](paper.md). The folder is self-contained and leaves the earlier proof in the neighboring Ordinary-lines directory intact. Section 1 can be checked with a pencil. The lower bounds and exhaustiveness claims use computation. This is an unrefereed candidate proof.

## Claims to try to break

1. The second 15-point configuration uses the real root of $r^3=r+1$. Check the ten types of line normals, the 105-pair count and the forced parameter. This establishes the example and its rigidity independently of the search.
2. For 17 points the minimum number of ordinary lines is 12, and the maximum number of lines with exactly three points is 40. The examples for the two extrema are different. The 17-point lower bound and orchard upper bound need no Fourier lemma or polynomial solver.
3. The proposed classification at 15, 16, 17, 18 and 20 is up to projective equivalence. Inspect the four prescribed sums in Section 2, including the alternating mode for an even number of vertices and the possible relabeling by a unit modulo the polygon size. We make no assertion about 19.
4. Independently check priority, particularly the plastic-constant configuration, real orchards of size 17, and the four-direction criterion. The paper does not presume novelty.

## Reproduce

The checks run offline with Python 3.9 or newer and a C++17 compiler. From this directory run any of the following.

```sh
./reproduce.sh quick
./reproduce.sh
./reproduce.sh layers
./reproduce.sh unpruned
```

The quick check takes a few seconds on the development machine. The default run takes roughly a minute and regenerates both lists before comparing them byte for byte. The layered version orders commuting moves differently and compares all counts and verdicts, allowing different word order. The last command disables only the optional parity shortcut. The script fails on any mismatch. The compiler can be set with `CXX`.

To inspect the first witness of each type, run `python3 -B check.py --examples < words.txt`. To inspect the equality witnesses, start with `python3 -B equality.py < equal-words.txt` and see the explicit label permutations in that file. The program `algebra.py` is a supplementary independent coordinate test on the same 17-point candidate words.

## Data and coverage

| Generator invocation | Cases | Reference data |
|---|---|---|
| Default | 17-point exclusions, orchard and controls | [counts.txt](counts.txt), [words.txt](words.txt), [checks.txt](checks.txt) |
| `equality` | 15, 16, 17, 18 and 20 at the proposed minima | [equal-counts.txt](equal-counts.txt), [equal-words.txt](equal-words.txt), [equality.txt](equality.txt) |
| Coordinate replay | 52 representatives of the default exclusion cases | [plans.json](plans.json), [algebra.txt](algebra.txt) |

Each line of a word list begins with a case tag followed by pairs `slot,length`. The numeric part of the tag is the number of marks. A negative slot encodes a block of a marked partition starting at index `-slot-1`. A nonnegative slot describes a gap reversal starting there. Positions and point labels are zero-based. A marked block starting at zero introduces the next label at infinity.

- `O` means 17 ordinary-line exclusion. `T` means 17-tree orchard exclusion.
- `A,B,E,D,X` mean 15, 16, 17, 18 and 20 in the equality run. The cases `O3` and `O4` also serve as the first two 17-point equality cases.
- `C8` is the 17-point control at budget 12. `F3` tests 15 points with maximum line size three and budget nine. `K4` is the 13-point control at budget six.

A plan entry consists of a complete line list and a projective construction. The construction consists of a frame of four labels followed by steps `[new label, first pair, second pair]`. A null second pair introduces a new nonzero parameter on the first line. Full incidence lists are compared, including all ordinary lines. Hashes in the printed output are only for reference.

## Where the argument could fail

The most valuable independent test is to derive the marked sweep from scratch, including simultaneous ties, cyclic budgets, and the degree-zero choice of the orchard line. Both C++ modes use the same marked partitions. The geometry checker does not certify that the word lists are exhaustive. That part rests on the proof of the recurrence, the generator and its execution. No formal verification or independent review of the expanded results is claimed.
