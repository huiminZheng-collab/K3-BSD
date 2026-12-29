"""Check the finite character and integral Fourier calculations in K3-InertiaOrders.

Python 3.9+ with only the standard library. These are checks on finite groups.
The program does not compute Galois cohomology or enumerate number fields.
"""
from collections import Counter
from itertools import product
from math import gcd, lcm, prod


def order(x, moduli):
    return lcm(*(a // gcd(t, a) for a, t in zip(moduli, x)))


def valuation(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def elements(moduli):
    return list(product(*(range(a) for a in moduli)))


def orbits(p, moduli):
    left = set(elements(moduli))
    while left:
        x = min(left)
        n = order(x, moduli)
        orb = {tuple(t * k % a for t, a in zip(x, moduli))
               for k in range(n) if gcd(k, n) == 1}
        assert orb.issubset(left)
        assert len(orb) == (n - n // p if n > 1 else 1)
        left.difference_update(orb)
        yield x, n, len(orb)


def evaluate(chi, g, moduli):
    """Exponent in roots of unity of order max(moduli)."""
    m = max(moduli)
    return sum(x * t * (m // a) for x, t, a in zip(chi, g, moduli)) % m


def local(p, moduli, g, reps):
    m, size = max(moduli), prod(moduli)
    inertia = order(g, moduli)
    total = 0
    distribution = Counter()
    trivial = 0
    for chi, n, degree in reps:
        t = evaluate(chi, g, moduli)
        image = m // gcd(t, m)
        if image == 1:
            trivial += degree
        else:
            assert n % image == 0
            total += n // image  # one length per orbit, in rank one
            distribution[image] += degree
    assert trivial == size // inertia
    assert sum(distribution.values()) + trivial == size
    assert total == valuation(inertia, p) * (size // inertia)
    return total


def det(matrix):
    """Bareiss determinant with exact division."""
    a = [row[:] for row in matrix]
    old = sign = 1
    for k in range(len(a) - 1):
        if not a[k][k]:
            j = next(i for i in range(k + 1, len(a)) if a[i][k])
            a[j], a[k] = a[k], a[j]
            sign *= -1
        pivot = a[k][k]
        for i in range(k + 1, len(a)):
            for j in range(k + 1, len(a)):
                q, rem = divmod(pivot * a[i][j] - a[i][k] * a[k][j], old)
                assert rem == 0
                a[i][j] = q
        old = pivot
    return sign * a[-1][-1]


def fourier_check(p, moduli, reps):
    points = elements(moduli)
    m = max(moduli)
    rows = []
    field_disc = 0
    for chi, n, degree in reps:
        if n == 1:
            rows.append([1] * len(points))
            continue
        # Reduce zeta_n^t in the integral power basis, using Phi_n.
        block = [[0] * len(points) for _ in range(degree)]
        for j, point in enumerate(points):
            t, r = divmod(evaluate(chi, point, moduli), m // n)
            assert r == 0
            if t < degree:
                block[t][j] = 1
            else:
                for k in range(1, p):
                    block[t - k * (n // p)][j] = -1
        rows.extend(block)
        field_disc += valuation(n, p) * degree - n // p
    size = prod(moduli)
    assert len(rows) == size
    actual = abs(det(rows))
    # Compare the regular trace form with cyclotomic discriminants.
    assert actual**2 * p**field_disc == size**size
    return valuation(actual, p)


def main():
    if not __debug__:
        raise RuntimeError("Run without -O so that all checks execute.")
    count = 0
    for p, moduli in [(3, (3, 3)), (3, (9, 3)), (3, (9, 9)),
                      (3, (9, 3, 3)), (5, (5, 5)), (7, (7, 7)),
                      (7, (49,)), (7, (49, 7)), (13, (13, 13))]:
        reps = list(orbits(p, moduli))
        assert sum(deg for _, _, deg in reps) == prod(moduli)
        for g in elements(moduli):
            local(p, moduli, g, reps)
            count += 1
        h = fourier_check(p, moduli, reps) if prod(moduli) <= 81 else "not tested"
        print("group", moduli, "orbits", len(reps), "Fourier index length", h)
    print("inertia elements tested", count)

    # Page 13. The lines are indexed by (1,a) and (0,1).
    rows = [(1, a) for a in range(13)] + [(0, 1)]
    reps = list(orbits(13, (13,)))
    lengths = [6 * sum(local(13, (13,), (x,), reps) for x in row) for row in rows]
    assert Counter(lengths) == {6: 2, 12: 12}
    assert sum(lengths) == 156
    print("rank nineteen", Counter(lengths), sum(lengths))

    # Page 14. The two generators of the quotient have different orders.
    reps = list(orbits(7, (49, 7)))
    top = 4 * sum(local(7, (49, 7), g, reps) for g in [(1, 0), (0, 1)])
    reps = list(orbits(7, (49,)))
    quotient = 4 * sum(local(7, (49,), g, reps) for g in [(1,), (7,)])
    assert top == 2 * 28 + 196 == 252
    assert quotient == 36
    print("CM lengths", top, quotient)


if __name__ == "__main__":
    main()
