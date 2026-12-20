# Ordinary lines from 16 onward under a collinearity hypothesis

Read [paper.md](paper.md) first. The main classification is conditional on one line containing enough of the points. Section 9 specifies the unresolved range. An unconditional threshold at 16 remains conjectural.

## Where to challenge the proof

1. In Section 5, try placing the extra point on an edge or on an unmarked diagonal. Check the ordered lists in fact 3 and the exclusion of one unmarked triple. The half-size classification depends on these details.
2. In Section 4, check the reflection lemma, especially the even case with a first partition having no singletons. The affine symmetries preserve only the finite set. Their common metric is used to propagate the absence of finite triples. Check the count of distinct short distances between charges across the cyclic cut.
3. In Section 8, the rotation is chosen for the internal singleton and gap budget. Only the total ordinary-line budget is imposed separately. Imposing both prefix bounds would require a further proof.
4. The computations prove emptiness only for the displayed pairs of size and maximum collinearity. For example the 57-point run tests a longest line of size 26.

## Reproduction

Run these commands from the extracted Threshold directory with a POSIX shell, Python 3 and a C++17 compiler (Clang or GCC). No external packages, network or solver are needed. Enable Python assertions.

```sh
./reproduce.sh quick
./reproduce.sh all
```

The quick check reads the saved outputs, recalculates all residual sizes and verifies the eight Pappus witnesses. The full check also recompiles the three programs, runs the searches and compares the counts and words byte for byte. It builds in a temporary directory. Set CXX to the compiler path if needed.

| File | Purpose |
|---|---|
| [near.cpp](near.cpp), [counts.txt](counts.txt) | One point short of half, including three extra regression runs |
| [audit.cpp](audit.cpp), [audit.txt](audit.txt) | Second implementation on the three required rows, without commutation or forced-slot pruning |
| [two.cpp](two.cpp), [two.txt](two.txt) | Two points short of half, all 18 required rows and a control at 15 |
| [bounds.py](bounds.py) | Recalculate all four residual lists and check the output tables |
| [words.txt](words.txt), [pappus.py](pappus.py), [witnesses.txt](witnesses.txt) | Eight words at 17, their replay and their incidence contradictions |

The two enumerators for the one-short case use the same geometric reduction. The two-short enumerator has a separate implementation and shares that reduction. Reproduction checks the computation. The proofs of the reductions and rigidity still need independent mathematical review.
