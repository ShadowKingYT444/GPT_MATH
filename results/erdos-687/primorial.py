"""Exact covering lengths and witnesses over one full primorial period."""
from itertools import compress, pairwise
from math import prod


def longest_run(primes):
    period = prod(primes)
    coprime = bytearray([1]) * period
    for p in primes:
        coprime[::p] = bytes(period // p)
    best = (0, 0)
    for left, right in pairwise(compress(range(period), coprime)):
        best = max(best, (right - left - 1, left))
    # The boundary gaps between P-1 and P+1 cover only the residue zero.
    length, start = max(best, (1, period - 1))
    residues = [(-start) % p for p in primes]
    if not all(any(i % p == r for p, r in zip(primes, residues))
               for i in range(1, length + 1)):
        raise AssertionError((primes, length, start))
    return period, length, start, residues


if __name__ == "__main__":
    primes = [2, 3, 5, 7, 11, 13, 17, 19]
    for i, p in enumerate(primes, 1):
        period, length, start, residues = longest_run(primes[:i])
        print(f"x={p}  period={period}  Y={length}  shift={start}  residues={residues}")
