"""Untrusted feasibility check for a 15-point sweep, with exact costs."""
from collections import deque
import sys


def mark(order, money, m):
    """All increasing partitions with blocks of at most m-1 finite points."""
    if not order:
        yield (), 0
        return
    for k in range(1, min(len(order), m - 1) + 1):
        if k > 1 and order[k - 2] >= order[k - 1]:
            break
        fee = int(k == 1)
        if fee <= money:
            for tail, d in mark(order[k:], money - fee, m):
                yield order[:k][::-1] + tail, fee + d


def gap(order, money, m):
    """One increasing block of 2 through m finite points."""
    for i in range(len(order) - 1):
        for j in range(i + 1, min(len(order), i + m)):
            if order[j - 1] >= order[j]:
                break
            fee = int(j == i + 1)
            if fee <= money:
                yield order[:i] + order[i:j+1][::-1] + order[j+1:], fee


def search(m, budget):
    start = tuple(range(15 - m))
    states = {(start, 0)}
    sizes = []
    for j in range(1, m + 1):
        limit = j * budget // m
        states = {(q, d + c) for p, d in states for q, c in mark(p, limit - d, m)}
        todo = deque(states)
        while todo:
            p, d = todo.popleft()
            for q, c in gap(p, limit - d, m):
                if (q, d + c) not in states:
                    states.add((q, d + c))
                    todo.append((q, d + c))
        sizes.append(len(states))
    hits = sorted(d for p, d in states if p == start[::-1])
    print(f"{m:2}  {budget:2}  {sum(sizes):7}  {hits!s:5}  {sizes}")
    return sum(sizes), hits


def main():
    print(" m   B   states  hits   sizes after each gap")
    total = 0
    for m in range(3, 15):
        budget = 6 if m <= 4 and "--no-mod" not in sys.argv else 8
        count, hits = search(m, budget)
        if hits:
            raise RuntimeError(f"Unresolved terminal state for m={m}")
        total += count
    print("Total stage states", total)
    print("Controls for the plastic configuration and the punctured octagon sizes")
    for m in (5, 7):
        if search(m, 9)[1] != [9]:
            raise RuntimeError(f"Control failed for m={m}")


if __name__ == "__main__":
    main()
