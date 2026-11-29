"""Classify cycles of length 4 or 8 in two n-cycles with matched spokes.

Label each matched pair by its outer vertex. Fix outer cyclic order 0,...,n-1
and enumerate undirected inner orders on the same labels (no quotient by
outer symmetries). With --verify, cross-check every graph by a separate DFS.
"""
import argparse
from collections import Counter
from itertools import permutations


def edges(order):
    return {tuple(sorted((u, order[i - 1]))) for i, u in enumerate(order)}


def first_witness(inner):
    n = len(inner)
    if n in (4, 8):
        return "ring"
    outer = range(n)
    outer_edges, inner_edges = edges(outer), edges(inner)
    if outer_edges & inner_edges:
        return "square"
    pos = {v: i for i, v in enumerate(inner)}
    for u in outer:
        for v in range(u):
            a, b = u - v, abs(pos[u] - pos[v])
            if any(x + y == 6 for x in (a, n - a) for y in (b, n - b)):
                return "two-spoke octagon"
    for u, v in outer_edges:
        for i in (-1, 1):
            x = inner[(pos[v] + i) % n]
            for j in (-1, 1):
                y = inner[(pos[u] + j) % n]
                if len({u, v, x, y}) == 4 and tuple(sorted((x, y))) in outer_edges:
                    return "four-spoke octagon"
    return "survivor"


def dfs_has_target(inner):
    n = len(inner)
    adj = [set() for _ in range(2 * n)]
    for order in (list(range(n)), [v + n for v in inner]):
        for i, u in enumerate(order):
            v = order[i - 1]
            adj[u].add(v)
            adj[v].add(u)
    for u in range(n):
        adj[u].add(n + u)
        adj[n + u].add(u)

    def visit(start, u, seen):
        if len(seen) in (4, 8) and start in adj[u]:
            return True
        if len(seen) == 8:
            return False
        return any(visit(start, v, seen | {v}) for v in adj[u] - seen if v > start)

    return any(visit(u, u, {u}) for u in range(2 * n))


def census(n, verify):
    counts = Counter()
    for tail in permutations(range(1, n)):
        if tail[0] > tail[-1]:
            continue
        inner = (0,) + tail
        witness = first_witness(inner)
        if verify and dfs_has_target(inner) != (witness != "survivor"):
            raise AssertionError(inner)
        counts[witness] += 1
    return counts


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int, nargs="+")
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    if args.verify:
        fixtures = (
            (tuple(3 * i % 17 for i in range(17)), "four-spoke octagon"),
            ((0, 4, 13, 2, 5, 3, 7, 1, 10, 14, 8, 11, 9, 6, 12), "survivor"),
        )
        for inner, expected in fixtures:
            if first_witness(inner) != expected or dfs_has_target(inner) != (expected != "survivor"):
                raise AssertionError(inner)
    for size in args.n:
        if size < 3:
            parser.error("each ring needs at least three vertices")
        print(size, dict(census(size, args.verify)))
