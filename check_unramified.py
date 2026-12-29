"""Arithmetic checks for K3-Unramified, Sections 8-10 and 18-20.

Python 3.9+. The companion GP file checks the geometric inputs.
The examples below use the modular degrees and localized class numbers
of that computation. They test the consequences of the indicated
numerical formulas, without computing Chow groups from cycles.
"""
from fractions import Fraction
from itertools import product
from math import gcd, prod


def prime(n):
    return n > 1 and all(n % d for d in range(2, int(n**0.5) + 1))


def valuation(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def invariant_factors(orders):
    """Smith factors for a direct sum of cyclic groups."""
    factors = [1] * len(orders)
    for p in range(2, max(orders) + 1):
        if prime(p):
            exponents = sorted(valuation(t, p) for t in orders)
            factors = [f * p**e for f, e in zip(factors, exponents)]
    return tuple(n for n in factors if n != 1)


def local_test(q, p, a):
    """A finite matrix check away from residue characteristic.

    Count trace-zero matrices commuting with a primitive unipotent
    and diagonal Frobenius. Then take twice the image modulo scalars.
    This only tests the matrix computation for p != q.
    """
    assert prime(q) and prime(p) and q != p and a > 0
    n = p**a
    image = set()
    count = 0
    for x, y, z in product(range(n), repeat=3):
        # X = [[x,y],[z,-x]]. Commute with [[1,1],[0,1]] and diag(q,1).
        if any(u % n for u in (z, 2*x, (q-1)*y, (q-1)*z)):
            continue
        count += 1
        image.add((4*x % n, 2*y % n, 2*z % n))
    assert count == gcd(n, 2) * gcd(n, q-1)
    assert len(image) == gcd(n, q-1) // gcd(gcd(n, q-1), 2)
    # Comparing with the full discrete image requires a sufficiently
    # deep layer. At two the doubled projection can lose one layer.
    if a >= valuation(q-1, p):
        assert len(image) == p**valuation((q-1)//gcd(q-1, 2), p)


def example(delta, primes, m, expected_sigma, expected_bad, expected_h4):
    N = abs(delta)
    r = len(primes)
    e = int(delta > 0)
    assert N == prod(primes) and len(set(primes)) == r
    assert N % 6 == 0 and all(prime(q) for q in primes)
    # Both localized class numbers in the companion examples are one.
    sigma = Fraction(m, 2**(r - 1 + e))
    assert sigma == expected_sigma
    sigma = int(sigma)
    assert all(valuation(sigma, p) <= 1 for p in range(2, sigma + 1) if prime(p))
    bad = [2] + [(q - 1)//2 for q in primes if q != 2]
    phi = prod(q - 1 for q in primes)
    assert prod(bad) * 2**(r-2) == phi
    assert invariant_factors(bad) == expected_bad
    assert gcd(sigma, N * prod(bad)) == 1
    h4 = invariant_factors(bad + [sigma])
    assert h4 == expected_h4
    leading = Fraction(2**(2*r - 4 + e) * prod(h4), N * phi)
    assert leading == Fraction(m, 2*N)
    print(f"N={N}   B={expected_bad}   H4 torsion (conditional)={h4}   normalized={leading}")


if __name__ == "__main__":
    for q in (2, 3, 7, 17, 983):
        for p, a in ((2, 5), (3, 3), (5, 2), (7, 1)):
            if p != q:
                local_test(q, p, a)
    example(-714, (2, 3, 7, 17), 40, 5, (2, 24), (2, 120))
    example(5898, (2, 3, 983), 920, 115, (982,), (112930,))
    print("Arithmetic checks passed.")
