"""Reproduce the finite tests in K3-Strict-v2 with Python 3.9 or newer.

The lattice comparison, reciprocity, and the local pairing lemma are inputs.
Projected vectors satisfying the tests need not lift to global classes.
"""
from itertools import product
from math import prod


def coordinate(x, ell):
    """A fixed additive coordinate for the cubic quotient of the units."""
    if ell == 3:
        return (1, 2, 4).index(min(x % 9, -x % 9))
    value = pow(x, (ell - 1) // 3, ell)
    roots = [i for i in range(1, ell) if pow(i, 3, ell) == 1]
    return roots.index(value)


def row(D, primes, ell):
    # Remove the valuation before reduction. D is squarefree.
    return [coordinate(pow(D // ell, -1, ell) if q == ell else q, ell)
            for q in primes]


def kernel(rows, n):
    return [v for v in product(range(3), repeat=n)
            if all(sum(x*y for x, y in zip(v, r)) % 3 == 0 for r in rows)]


def test(primes, expected):
    D = 3 * prod(primes)
    split = [q for q in primes if q % 3 == 1]
    B = [row(D, primes, ell) for ell in [3] + split]
    solutions = kernel(B, len(primes))
    # Second computation using sets of actual cubes, without coordinates.
    cubes = {m: {pow(x, 3, m) for x in range(1, m) if x % (3 if m == 9 else m)}
             for m in [9] + split}
    direct = []
    for v in product(range(3), repeat=len(primes)):
        x = prod(q**e for q, e in zip(primes, v))
        if x % 9 not in cubes[9]:
            continue
        for ell in split:
            e = v[primes.index(ell)]
            if (x // ell**e) * pow(D // ell, -e, ell) % ell not in cubes[ell]:
                break
        else:
            direct.append(v)
    if direct != solutions:
        raise ArithmeticError((D, direct, solutions))
    linear = kernel(list(zip(*B[1:])), len(split))
    paired = [a for a in linear if
              sum(((ell-1)//3)*c*c for ell, c in zip(split, a)) % 3 == 0]
    counts = len(solutions), len(linear), len(paired)
    if counts != expected:
        raise ArithmeticError((D, counts, expected))
    print(D, *counts, sep="\t")


if __name__ == "__main__":
    print("D\tKummer\tlinear\tpaired")
    test([], (1, 1, 1))
    test([17, 53], (9, 1, 1))
    test([5, 11, 17], (9, 1, 1))
    test([7, 11, 19], (1, 1, 1))
    test([61], (1, 3, 1))
    test([7, 43], (1, 3, 1))

