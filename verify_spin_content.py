"""Finite checks for Artin-Tate and the content of a Kuga-Satake endomorphism.

Python 3.9+. Uses no packages. The small field tests concern abstract groups,
not any assertion about whether a prime is exceptional for a specific K3.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import prod


def fixed(n, q):
    """Solve the n+1 frame moments in section 15 by exact elimination."""
    ks = list(range(1, 2*n+2, 2))
    rows = [[F(prod(q**k-q**i for i in range(r))) for k in ks]
            + [F(q**(r*(r+1)//2))] for r in range(n+1)]
    for a in range(n+1):
        pivot = next(b for b in range(a, n+1) if rows[b][a])
        rows[a], rows[pivot] = rows[pivot], rows[a]
        rows[a] = [x/rows[a][a] for x in rows[a]]
        for b in range(n+1):
            if b != a:
                rows[b] = [x-rows[b][a]*y for x, y in zip(rows[b], rows[a])]
    return {k: row[-1] for k, row in zip(ks, rows)}


def alternating(k, q):
    probabilities = {}
    for j in range(1, k+1, 2):
        d = k-j
        choose = prod(F(q**(k-i)-1, q**(j-i)-1) for i in range(j))
        gl = prod(q**d-q**i for i in range(d))
        sp = q**((d//2)**2)*prod(q**(2*i)-1 for i in range(1, d//2+1))
        probabilities[j] = choose * F(gl, sp*q**(k*(k-1)//2))
    return probabilities


def nullity(a, p):
    a = [row.copy() for row in a]
    n, r = len(a), 0
    for c in range(n):
        j = next((j for j in range(r, n) if a[j][c] % p), None)
        if j is None:
            continue
        a[r], a[j] = a[j], a[r]
        inv = pow(a[r][c], -1, p)
        for i in range(r+1, n):
            lam = a[i][c]*inv % p
            if lam:
                for b in range(c, n):
                    a[i][b] = (a[i][b]-lam*a[r][b]) % p
        r += 1
    return n-r


def frequencies(counts):
    return {k: F(c, sum(counts.values())) for k, c in counts.items()}


def check_alt(n, p):
    entries = list(combinations(range(n), 2))
    counts = Counter()
    a = [[0]*n for _ in range(n)]
    for xs in product(range(p), repeat=len(entries)):
        for (i, j), x in zip(entries, xs):
            a[i][j], a[j][i] = x, -x
        counts[nullity(a, p)] += 1
    assert frequencies(counts) == alternating(n, p)
    return sum(counts.values())


def check_so(n, p):
    # Enumerate orthonormal (m-1)-frames, m=2n+1. There is one completion
    # of determinant one, given by signed maximal minors (cross product).
    m = 2*n+1

    def dot(u, v):
        return sum(x*y for x, y in zip(u, v)) % p

    def det(a):
        if len(a) == 1:
            return a[0][0]
        return sum((-1)**i*x*det([row[:i]+row[i+1:] for row in a[1:]])
                   for i, x in enumerate(a[0]) if x) % p

    unit = [v for v in product(range(p), repeat=m) if dot(v, v) == 1]
    counts = Counter()

    def visit(frame, candidates):
        if len(frame) == m-1:
            last = tuple(((-1)**j*det([v[:j]+v[j+1:] for v in frame])) % p
                         for j in range(m))
            assert last in candidates and dot(last, last) == 1
            a = [[x-int(i == j) for j, x in enumerate(row)]
                 for i, row in enumerate(frame+[last])]
            counts[nullity(a, p)] += 1
            return
        for v in candidates:
            visit(frame+[v], [w for w in candidates if dot(v, w) == 0])

    visit([], unit)
    assert sum(counts.values()) == p**(n*n)*prod(p**(2*i)-1 for i in range(1, n+1))
    assert frequencies(counts) == fixed(n, p)
    return sum(counts.values())

def check_planes(h):
    # Integer complex pairs, with factors 2+i*b_j. Exhaust all signs.
    def mul(u, v):
        x, y = u
        a, b = v
        return x*a-y*b, x*b+y*a

    def cmul(factors):
        z = (1, 0)
        for w in factors:
            z = mul(z, w)
        return z

    bs = range(1, h+1)
    alphas = {s: cmul((2, e*b) for e, b in zip(s, bs))
              for s in product((-1, 1), repeat=h)}
    total = [sum(prod(t)*z[i] for t, z in alphas.items()) for i in (0, 1)]
    for s in alphas:
        parity = tuple(prod(s)*v for v in total)
        assert parity == cmul((0, 2*b*e) for b, e in zip(bs, s))
        assert mul(parity, parity) == ((-4)**h * prod(bs)**2, 0)
    return len(alphas)


def main():
    for q in (3, 5, 7, 9, 11, 13, 25, 61, 121):
        for n in range(1, 11):
            pi = fixed(n, q)
            c = alternating(2*n+1, q)
            assert sum(pi.values()) == sum(c.values()) == 1
            assert min(pi.values()) > 0 and min(c.values()) > 0
            assert 1-pi[1] <= F(2*q**6, (q**3-1)*(q**3-q)*(q**3-q**2))
            order = q**(n*n)*prod(q**(2*i)-1 for i in range(1, n+1))
            assert pi[2*n+1] == F(1, order)
            if n == 1:
                assert pi[3] == F(1, q*(q*q-1))
                assert c[3] == F(1, q**3)
    print("90 exact fixed-space and alternating-matrix distributions")
    print("SO elements:", sum(check_so(n, p) for n, p in ((1, 3), (1, 5), (1, 7), (2, 3))))
    print("Alternating matrices:", sum(check_alt(k, p) for k, p in ((3, 3), (3, 5), (3, 7), (5, 3))))
    print("Parity vertices:", sum(check_planes(h) for h in range(1, 11)))
    print("Example n=2, p=3:", fixed(2, 3))
    print("All finite checks passed.")


if __name__ == "__main__":
    main()
