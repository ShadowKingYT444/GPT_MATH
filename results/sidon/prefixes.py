"""Exhaustive Sidon sets in [1,32], using uniqueness of positive differences."""
from itertools import combinations_with_replacement

ENDPOINTS = (2, 4, 8, 16, 32)


def sidon_sets(prefix=(), used=0):
    yield prefix
    for v in range(prefix[-1] + 1 if prefix else 1, ENDPOINTS[-1] + 1):
        new = sum(1 << (v - u) for u in prefix)
        if not used & new:
            yield from sidon_sets(prefix + (v,), used | new)


def main():
    maxima = [0] * len(ENDPOINTS)
    profiles = {}
    for seq in sidon_sets():
        profile = tuple(sum(x <= n for x in seq) for n in ENDPOINTS)
        maxima = list(map(max, zip(maxima, profile)))
        profiles.setdefault(profile, seq)
    print("endpoints", ENDPOINTS, "individual maxima", maxima)
    for k in range(1, len(maxima) + 1):
        best = max(((p[k - 1], seq) for p, seq in profiles.items()
                    if p[:k - 1] == tuple(maxima[:k - 1])), default=None)
        if best is None:
            break
        size, seq = best
        witness = tuple(x for x in seq if x <= ENDPOINTS[k - 1])
        sums = [a + b for a, b in combinations_with_replacement(witness, 2)]
        if len(set(sums)) != len(sums):
            raise AssertionError(witness)
        print("requiring all earlier maxima:", ENDPOINTS[k - 1], size, witness)


if __name__ == "__main__":
    main()
