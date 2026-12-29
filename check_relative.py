"""Finite checks for K3-ModelComparison, sections 61-64.

Python 3.9+, assertions on. No packages. This tests cochain algebra, not
Galois cohomology. Includes nonsplit quotients and transient images.
"""
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise RuntimeError("Enable assertions")


def val(g, p, power=False):
    k = 0
    assert g > 0
    while g % p == 0:
        g //= p
        k += 1
    assert not power or g == 1
    return k


def det(m):
    if len(m) == 1:
        return m[0][0]
    return sum((-1)**j * a * det([row[:j]+row[j+1:] for row in m[1:]])
               for j, a in enumerate(m[0]) if a)


def smith(m, p):
    """Integral elementary divisors via determinantal ideals."""
    v = []
    last = 0
    for k in range(1, min(len(m), len(m[0]))+1):
        g = 0
        for rows in combinations(m, k):
            for cols in combinations(range(len(m[0])), k):
                g = gcd(g, det([[row[j] for j in cols] for row in rows]))
        if not g:
            break
        now = val(g, p)
        v.append(now-last)
        last = now
    assert v == sorted(v)
    return v


def case(p, i, j, b, u, d, c, shift):
    # B in L=Z_p + C(p^b) has generators (p^i,u), (0,p^j).
    # A=L/B, with carry in the second coordinate.
    assert 0 <= j <= b
    pi, pj, pb = p**i, p**j, p**b

    def length(x):
        return val(x, p, True)

    def red(x, y):
        q, x0 = divmod(x, pi)
        return x0, (y-q*u) % pj

    def subgroup(gens):
        answer = {(0, 0)}
        for a, z in gens:
            t = (a, z)
            span = [(0, 0)]
            while red(*t) != (0, 0):
                span.append(red(*t))
                t = (t[0]+a, t[1]+z)
            answer = {red(x+s, y+t) for x, y in answer for s, t in span}
        return answer

    elts = list(product(range(pi), range(pj)))
    # H^3=Z_p + C(p^d), H^4=C(p^c). Map degree 3 to A.
    a = (p**shift, 1)
    z = (0, p**max(j-d, 0))
    w = (1, 0)
    assert red(0, z[1]*p**d) == (0, 0)
    # In the mapping fiber add relation columns (p^i,u), (0,p^j).
    out = [[0, 0, p**c, 0, 0],
           [a[0], z[0], w[0], pi, 0],
           [a[1], z[1], w[1], u, pj]]
    col = [0, p**d, 0, 0, -z[1]*p**d//pj]
    # Mark a multiple of the free generator.
    k = i+j+shift
    lift = [p**k, 0, 0, -p**k*a[0]//pi, 0]
    lift[4] = -(p**k*a[1] + u*lift[3])//pj
    for v in (col, lift):
        assert all(sum(x*y for x, y in zip(row, v)) == 0 for row in out)
    b3 = smith([[x] for x in col], p)
    marked = smith([[x, y] for x, y in zip(col, lift)], p)
    b4 = smith(out, p)
    assert len(b4) == 3 and len(b3) == 1 and len(marked) == 2
    idx = length(len(subgroup([a, z])))
    assert sum(b4) == c+i+j-idx
    assert sum(marked) == k+d-idx
    assert sum(b4)-sum(marked) == c+i+j-d-k

    def trunc(exps, r):
        return sum(min(e, r) for e in exps)

    def g(r):
        return trunc(marked, r)+trunc(b4, r)

    covered = 0
    for r in range(1, max(marked+b4+[2])+2):
        n = p**r
        # Reduction kernel B/n -> L/n, calculated in B coordinates.
        count = 0
        for x in range(0, n, p**max(r-i, 0)):
            for y in range(p**min(b-j, r)):
                if (x*u + y*pj) % min(pb, n) == 0:
                    count += 1
        ker = length(count)
        an = length(sum(red(n*x, n*y) == (0, 0) for x, y in elts))
        assert an == min(b, r)-min(b-j, r)+ker
        if r >= max(i+j, b):
            assert ker == i
        # Include the H^4[p^r] component that may vanish in the limit.
        base = [(n, 0), (0, n)]
        im = subgroup(base+[a, z, (p**max(r-c, 0), 0)])
        cok = i+j-length(len(im))
        assert trunc(b4, r) == min(c, r)+cok
        z_im = subgroup([(0, p**max(d-r, 0)*z[1])])
        left = an-length(len(z_im))
        # Compute H^3 modulo n from the two integral matrices.
        layer = r+trunc(b3, r)+trunc(b4, r)
        assert layer == r+min(d,r)+min(c,r)+left-(an-cok)
        if g(r+1) == g(r):
            # On H^4 torsion the transition from 2r is multiplication by n.
            trans = trunc(marked,r)+sum(max(0,min(2*r,e)-r) for e in b4)
            assert g(r)-2*trans == sum(b4)-sum(marked)
            covered += 1
    assert covered > 0


if __name__ == "__main__":
    tests = 0
    for p in (2, 3, 5):
        for i, j, u, d, c, shift in product(range(3), range(2), range(2),
                                            range(3), range(3), range(2)):
            case(p, i, j, j+1, u, d, c, shift)
            tests += 1
    print(tests, "integral complexes checked through stabilization.")
