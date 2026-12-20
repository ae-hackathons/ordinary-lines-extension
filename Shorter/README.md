# Deleting one vertex

Read [paper.md](paper.md) for the new results. For the quickest substantive audit start with Section 9, the classification at 22. For the general bound focus on Sections 1–4. For the new pruning argument see Section 5. The [earlier proof](../Threshold/paper.md) supplies the four-direction and reflection lemmas, plus the classification at half and up to two points short of half. Both papers and both sets of reproduction files are in the review archive.

## What to review

- **Theorem 1 is geometric.** Try to break the deletion argument when the fourth mark has a triple at the support. Check the accounting in the case of just one long interval or one reflection center. The bound applies to any configuration in the stated range, even above the Green–Tao budget.
- **Theorem 2 is computer-assisted.** Review the status of a point that has met labels on both sides, retrospective charging, the remaining displacement estimate and the tie rule for choosing a cyclic cut. Confirm that a commutation of disjoint moves does not affect any of these arguments.
- Theorem 3 extends the gap to six short for every even size. A count in the table covers exactly one value of the longest line size at that total size. The search does not classify every configuration up to 57. At 21 the remaining lengths to study are 3 through 6.

## Commands

Use a POSIX shell in the Shorter directory with Python 3 and a C++17 compiler (GCC or Clang). Set CXX to the compiler path if necessary. Enable Python assertions. No network or solver is used.

```sh
./reproduce.sh quick
./reproduce.sh twenty-two
./reproduce.sh control
./reproduce.sh extra
./reproduce.sh all
```

The quick run derives the 24 three-short rows and the 33 additional even rows from the formulas, compares their budgets, replays the 733 saved words and checks every contradiction. The twenty-two command runs just the four needed searches for longest lines of 5 through 8. The control command runs 12 rows with the displacement test disabled, then reruns the four even three-short rows with a simpler program and a positive control. The extra command rebuilds just the 33 additional even rows. The full command rebuilds and runs the complete main and extension enumerations, which can take several minutes. Each search compares its outputs against the saved versions and builds in a temporary directory. To reproduce the earlier classification, run its own reproduction script in the neighboring Threshold folder.

In [counts.txt](counts.txt), [extensions.txt](extensions.txt) and [control.txt](control.txt) the columns are total size, longest line, ordinary-line budget, weight budget, weight coefficient, ordinary coefficient, terminal words, gap calls. [verify_rows.py](verify_rows.py) produces the required list, [three.cpp](three.cpp) performs the search, and [check.py](check.py) replays [words.txt](words.txt) to produce [witnesses.txt](witnesses.txt) and [checks.txt](checks.txt). A witness row gives its word number, total size, theorem, two triples, the three intersections and the center if applicable.

[even.cpp](even.cpp) and [even.txt](even.txt) are the simpler control for the even three-short rows. Each row gives the size, longest line, budget and number of terminal words. The 16-point regular octagon example is included as a positive control.
