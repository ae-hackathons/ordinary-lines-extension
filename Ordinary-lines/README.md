# Ordinary lines · Reproduction guide

Start with [paper.md](paper.md). This is a candidate computer-assisted proof. The principal claim is **f(15) = 9**. The lower bound includes exclusion of eight ordinary lines. The 17-point results are separate and leave the unrestricted minimum between 10 and 12 inclusive.

From the Math Hackathon directory run

```sh
./Ordinary-lines/reproduce.sh
```

The script uses Python 3 and modern Node.js, with a fallback to the local Codex runtime. It runs offline, compares both outputs byte for byte and leaves the reference files untouched. Set `NODE` to a Node executable if needed. The two programs are also printed in the paper.

- [check.py](check.py) tracks every permutation and cost separately for the 15-point lower bound and its budget-nine control. Look for `final []` and then `final [9]`.
- [sweep.js](sweep.js) keeps the cheapest cost per permutation, checks both sizes and counts the lines in the two examples using exact coordinates. The difference between 1,068 pairs and 1,057 distinct permutations at the end of the first test is expected.
- [python.txt](python.txt) and [javascript.txt](javascript.txt) record the expected outputs. The programs share the geometric reduction and rotation lemma. Agreement cannot detect a mistake in those arguments.

## Questions for review

1. Re-derive the reduction from Kelly–Moser, pair counting modulo three and the bound from joining an outside point to a rich line. Do all possible sizes get covered?
2. Check the direction convention, multiple simultaneous ties and marked directions with no ties. Can any ordinary line be missed or counted twice?
3. Try to break the cyclic change of starting angle. Does relabeling still permit every genuine configuration under the cumulative limits 1, 3, 4, 6, 8?
4. Audit the two recurrences, especially the re-expansion of a permutation reached more cheaply. Confirm the nine-line example independently.
5. Check priority separately. Cuntz’s classification already gives a route to excluding seven. The key question is whether eight has been excluded before.

No external review or formal proof is claimed. The [original research page](https://chatgpt.com/space/page_09e8ad3f436c819197fe699be3cd3f0f) is optional. All proof text and code needed for a local review are here.
