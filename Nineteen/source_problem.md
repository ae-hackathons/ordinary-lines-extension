# Ordinary lines at nineteen points

Determine the minimum number of lines containing exactly two points among nineteen distinct points in the real plane, not all collinear. Classify all configurations attaining this minimum up to real projective transformations and relabeling.

This is the finite-size ordinary-line problem recorded in [OEIS A003034](https://oeis.org/A003034), with the extremal classification question from [Green and Tao, Theorem 2.2](https://arxiv.org/abs/1208.4714) specialized to 19. Proposition 2.1(iii) supplies the upper example. The large-size theorem does not supply the required lower bound at 19.

The primary answer is Theorem 1 of [paper.md](paper.md). The computational proof should establish both minimality and projective uniqueness. Theorem 2 is a separate cross-check of previously reported orchard bounds for 15 through 20, where one maximizes lines containing exactly three points. It is not a premise of Theorem 1.
