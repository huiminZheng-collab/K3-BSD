"""Finite checks for the Clifford norm identity in K3-SpinResidues, section 5.

Run with python3 verify_spin_residues.py. No third-party dependencies.
Reflection products in an orthonormal basis are evaluated in two ways.
The finite samples check constants, signs and projection conventions.
They do not verify the arithmetic hypotheses or prove any density statement.
"""
from math import prod
from random import Random


def det(a, p):
    a = [row[:] for row in a]
    result = 1
    for i in range(len(a)):
        k = next((k for k in range(i, len(a)) if a[k][i] % p), None)
        if k is None:
            return 0
        if i != k:
            a[i], a[k] = a[k], a[i]
            result *= -1
        result = result * a[i][i] % p
        for j in range(i + 1, len(a)):
            c = a[j][i] * pow(a[i][i], -1, p) % p
            a[j] = [(x - c * y) % p for x, y in zip(a[j], a[i])]
    return result % p


def clifford_times_vector(coeffs, vector, offset, p):
    # Each bit set in mask records a basis vector in increasing order.
    out = {}
    for mask, a in coeffs.items():
        for j, x in enumerate(vector, offset):
            if a and x:
                sign = -1 if bin(mask >> (j + 1)).count("1") % 2 else 1
                key = mask ^ (1 << j)
                out[key] = (out.get(key, 0) + sign * a * x) % p
    return {k: a for k, a in out.items() if a}


def one_block(m, vectors, p):
    matrix = [[int(i == j) for j in range(m)] for i in range(m)]
    for u in vectors:
        t = 2 * pow(sum(x * x for x in u), -1, p) % p
        for i, row in enumerate(matrix):
            a = t * sum(x * y for x, y in zip(row, u))
            matrix[i] = [(x - a * y) % p for x, y in zip(row, u)]
    # f'(1) equals the sum of the principal minors of size m-1 of I-g.
    minus = [[(int(i == j) - x) % p for j, x in enumerate(row)]
             for i, row in enumerate(matrix)]
    plus = [[(int(i == j) + x) % p for j, x in enumerate(row)]
            for i, row in enumerate(matrix)]
    slope = sum(det([row[:k] + row[k+1:] for row in minus[:k] + minus[k+1:]], p)
                for k in range(m))
    return slope % p, det(plus, p) * pow(2, -1, p) % p


def vectors_for_case(rng, m, p, case):
    if case == 0:  # Identity
        return []
    if case == 1:  # Half turn on a plane
        return [[int(j == k) for j in range(m)] for k in (0, 1)]
    result = []
    while len(result) < m + 1:
        u = [rng.randrange(p) for _ in range(m)]
        if sum(x*x for x in u) % p:
            result.append(u)
    return result

def verify():
    rng = Random(760021)
    checked = nonzero = 0
    for p in (3, 5, 23, 61, 257):
        for m, d in ((3, 1), (3, 2), (3, 3), (5, 1), (5, 2), (7, 1), (9, 1)):
            for case in range(20):
                scalar = rng.randrange(1, p)
                z = {0: scalar}
                norm = scalar * scalar % p
                data = []
                for j in range(d):
                    vecs = vectors_for_case(rng, m, p, case if j == 0 else 2)
                    data.append(one_block(m, vecs, p))
                    for u in vecs:
                        norm = norm * sum(x*x for x in u) % p
                        z = clifford_times_vector(z, u, j*m, p)
                for i in range(d):
                    full = ((1 << m) - 1) << (i*m)
                    lhs = sum(z.get(full ^ (1 << (i*m+j)), 0)**2 for j in range(m)) % p
                    rhs = norm * pow(4, -(m//2)*d, p) * data[i][0]
                    rhs = rhs * prod(pair[1] for j, pair in enumerate(data) if i != j) % p
                    if lhs != rhs:
                        raise ArithmeticError((p, m, d, case, i, lhs, rhs))
                    checked += 1
                    nonzero += int(lhs != 0)
    print(f"Clifford block identities checked: {checked} "
          f"({nonzero} nonzero and {checked - nonzero} zero)")


if __name__ == "__main__":
    verify()
