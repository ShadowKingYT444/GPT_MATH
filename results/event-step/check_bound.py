"""Exact finite product bound for Erdős 1052, reduction R6, hypothesis H3."""

from fractions import Fraction
from math import isqrt


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def two_valuation(n):
    exponent = 0
    while n % 2 == 0:
        n //= 2
        exponent += 1
    return exponent


def correction(p, cutoff, weight):
    best = Fraction(1)
    q = p
    while q < cutoff:
        if q % 3 == 1:
            cost = two_valuation(q + 1)
            best = max(best, Fraction(q + 1, q) / weight**cost)
        q *= p
    return best


def main():
    cutoff = 3000
    weight = Fraction(cutoff + 1, cutoff)
    upper = weight**242
    for prime in range(5, cutoff, 2):
        if is_prime(prime):
            upper *= correction(prime, cutoff, weight)

    # The target product increases with a for a >= 50.
    lower = Fraction(2**51, 2**50 + 1)
    if not upper < lower:
        raise ArithmeticError("The product bound does not exclude this interval.")
    # The 243rd unit of cost at a=242 is spent on this compulsory factor.
    p = 3389
    if not (is_prime(p) and (2**242 + 1) % p == 0 and p % 3 == 2
            and p >= cutoff and upper * Fraction(p*p + 1, p*p) < lower):
        raise ArithmeticError("Forced-prime comparison failed.")
    scale = 10**8
    print(f"Upper bound <= {-((-upper.numerator * scale) // upper.denominator)}/{scale}")
    print(f"Required product >= {lower.numerator}/{lower.denominator}")
    print("Excluded 50 <= v2(n) <= 242 in R6.H3; the next even exponent is 244.")


if __name__ == "__main__":
    main()
