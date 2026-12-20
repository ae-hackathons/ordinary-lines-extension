# Review kit for nineteen points

Start with [paper.md](paper.md). [source_problem.md](source_problem.md) identifies the principal question. This folder stands alone. The earlier classification up to 20 omitted 19, the case treated here. The orchard results have prior public claims, cited in the paper.

## Reproduce offline

Use Python 3.9 or newer and a C++17 compiler supporting the GCC/Clang bit-count intrinsics. In this directory run

```sh
./reproduce.sh quick
./reproduce.sh
./reproduce.sh wide
```

The first command checks the saved words and the orchard examples in a few seconds. The default command also rebuilds both the word list and the ledger. The wider run removes two restrictions, keeps both orientations and compares its resulting ledger and geometric checks. The full searches take minutes. Set `JOBS=1` for a serial run, or `CXX` for a different compiler. The default is three workers. Each worker traverses the same ordered list of first partitions. An atomic counter assigns each index to exactly one worker. Sorting after the search makes the output independent of assignment order.

These direct commands in a scratch copy regenerate every reference output. The shell script uses a temporary directory so the checked-in references stay untouched.

```sh
c++ -std=c++17 -pthread -O3 -Wall -Wextra sweep.cpp -o sweep
./sweep 3 all > words.txt 2> counts.txt
python3 -B check.py < words.txt > checks.txt
python3 -B orchards.py > examples.txt
c++ -std=c++17 -pthread -O3 -Wall -Wextra -DWIDE sweep.cpp -o wide
./wide 3 all > wide-words.tmp 2> wide-counts.txt
python3 -B check.py < wide-words.tmp > wide-checks.txt
```

`wide-words.tmp` is a disposable intermediate. To reproduce only the primary theorem, use the same executable and run `./sweep 3 four` and `./sweep 3 rest`, concatenate their standard outputs, retain the lines starting with `M` and pass them to `python3 -B check.py`. The proof of the 19-point orchard upper bound uses the `M3` row alone together with the pair count and Kelly–Moser.

## Reading the records

- `M3` through `M9` refer to 19 points, with the maximum line size given by the suffix. `M3` also handles the 19-tree orchard.
- `C3` and `C4` are the two 17-point runs. `T15`, `T18` and `T20` use three points at infinity for the indicated orchard sizes.
- After the tag, each word consists of pairs `slot,length`. A negative slot encodes a marked block starting at `-slot-1`, with a new mark when that start is zero. A nonnegative slot is the start of a gap move. Slots and labels are zero-based.
- Every emitted record is verified as a complete list of joining lines. A saved list by itself cannot certify a missing branch. Inspect the recursion in [sweep.cpp](sweep.cpp) against Sections 1–3 and rerun it before relying on the exclusion.

## Adversarial review priorities

1. Check why the target-boundary count cannot increase inside a later reversed block, including one immediately after the first mark. Both runs use this argument.
2. Check the marked singleton prescriptions for maximum line size three. For 19 points the fallback triple has degrees $(0,0,2)$, and all positions of its exceptional mark must be covered.
3. Inspect [check.py](check.py) for false rejections. All 369 non-decagon cases at 19 have a short incidence obstruction. The one-parameter algebra only concerns the additional 20-tree upper bound.
4. Confirm that knowing the chords with four specified index sums proves rigidity of the decagon. In the decagon the omitted direction is parallel to a vertex tangent. In the earlier octagon example it is also parallel to a diameter.
5. Check priority separately from correctness. The earlier review of the 15–20 classification excluded 19 and did not examine this new search.
