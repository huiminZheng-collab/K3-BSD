"""Exact checks for Regulator orbits for a Kummer K3 surface.
Python 3.10+ and python-flint 0.9.0. No network or other data needed.
Run with assertions enabled. All computations use exact arithmetic.
"""

from flint import fmpz, nmod_poly, nmod_mat
from math import isqrt
from itertools import combinations_with_replacement

if not __debug__:
    raise RuntimeError("Remove -O to enable verification.")
p, N = 21961, 176
PREC = 1110
DS = tuple(d for d in range(1, N + 1) if N % d == 0)


def poly(a):
    return nmod_poly(a, p)


def rn(x):
    return x.truncate(PREC)


def inv(x):
    assert x[0] != 0
    return x.inverse_series_trunc(PREC)


def powq(x, j):
    return x.pow_trunc(j, PREC)


def vals(x, n=PREC):
    a = [int(v) for v in x.truncate(n).coeffs()]
    return a + [0] * (n - len(a))


q = poly([0, 1])
one = poly([1])


def dilate(x, j):
    y = [0] * PREC
    for i in range((PREC - 1) // j + 1):
        y[i * j] = int(x[i])
    return poly(y)


def euler():
    x = [0] * PREC
    x[0] = 1
    for n in range(1, isqrt(PREC) + 2):
        for s in (-1, 1):
            k = n * (3 * n + s) // 2
            if k < PREC:
                x[k] = (-1) ** n
    return poly(x)


eta = {d: dilate(euler(), d) for d in DS}


def quotient(powers):
    x = one
    for d, r in powers.items():
        if r:
            y = powq(eta[d], abs(r))
            x = rn(x * (y if r > 0 else inv(y)))
    return x


f = rn(q * quotient({1: 2, 11: 2}))
g = poly([int(f[j]) * (0, 1, 0, -1)[j % 4] for j in range(PREC)])
delta = rn(q * powq(eta[1], 24))
delta_N = dilate(delta, N)


def curves(form, A, B, m, eta_unit):
    # q^2 X and q^3 Y on the short model. Start with z = integral f(q) dq/q.
    v = poly([int(form[j]) * pow(j, -1, p) for j in range(1, 10)])
    X = (
        powq(inv(v), 2)
        - A * pow(5, -1, p) * q**4 * v**2
        - B * pow(7, -1, p) * q**6 * v**4
    ).truncate(7)
    Y = (
        -powq(inv(v), 3)
        - A * pow(5, -1, p) * q**4 * v
        - 2 * B * pow(7, -1, p) * q**6 * v**3
    ).truncate(7)
    # Eta unit with only a pole of order m at infinity. Recover it
    # in the basis 1,X,Y,X^2,XY by its principal part and constant.
    r = eta_unit
    coeff = {}
    for j, U in [(5, X * Y), (4, X**2), (3, Y), (2, X), (0, one)]:
        if j <= m:
            c = int(r[m - j] / U[0])
            coeff[j] = c
            r -= c * U * q ** (m - j)
    assert not r.truncate(m + 1)
    h = {j: coeff.get(j, 0) * q ** max(0, m - j) for j in [0, 2, 3, 4, 5]}
    for _ in range(14):
        F = rn(Y**2 - X**3 - A * q**4 * X - B * q**6)
        G = rn(h[0] + h[2] * X + h[3] * Y + h[4] * X**2 + h[5] * X * Y - eta_unit)
        if not F and not G:
            break
        fx = -3 * X**2 - A * q**4
        fy = 2 * Y
        gx = h[2] + 2 * h[4] * X + h[5] * Y
        gy = h[3] + h[5] * X
        den = inv(rn(fx * gy - fy * gx))
        X, Y = rn(X - (F * gy - G * fy) * den), rn(Y - (G * fx - F * gx) * den)
    assert not F and not G and X[0] == 1 and int(Y[0]) == p - 1
    assert not rn(q * (q * X.derivative() - 2 * X) - 2 * form * Y)
    return X, Y


def forms2():
    # Holomorphic Eisenstein differences, oldforms, and holomorphic eta products.
    h = [0] * PREC
    h[0] = 1
    for j in range(1, PREC):
        for a in range(j, PREC, j):
            h[a] -= 24 * j
    e2 = poly(h)
    out = [e2 - d * dilate(e2, d) for d in DS[1:]]
    out += [dilate(f, d) for d in (1, 2, 4, 8, 16)] + [g]
    for D in combinations_with_replacement(DS, 4):
        if sum(D) % 24 or sum(N // d for d in D) % 24:
            continue
        a, b, c, d = D
        t = a * b * c * d
        if isqrt(t) ** 2 != t:
            continue
        out.append(rn(q ** (sum(D) // 24) * eta[a] * eta[b] * eta[c] * eta[d]))
    ech = poly([h[j] * (0, 1, 0, -1)[j % 4] for j in range(PREC)])
    out.extend([ech, dilate(ech, 11)])
    return out


def select(forms, weight):
    # One pivot per initial q-order, computed by exact elimination.
    bound = 24 * weight
    dim = bound - 18 if weight > 2 else 30
    basis = {}
    for x in forms:
        a = rn(x)
        for i in range(bound + 1):
            if a[i]:
                if i not in basis:
                    basis[i] = a * pow(int(a[i]), -1, p)
                    break
                a -= int(a[i]) * basis[i]
        else:
            assert not a
        if len(basis) == dim:
            break
    assert len(basis) == (20 if weight == 2 else dim)
    if weight in (2, 18, 30):
        print("weight", weight, "independent forms", len(basis))
    return [basis[i] for i in sorted(basis)]


def mult(b, c):
    # Try shifted order products first.
    used = set()

    def order(x):
        return next(j for j in range(PREC) if x[j])

    u, v = [order(x) for x in b], [order(y) for y in c]
    for n in [0, 1]:
        for i in range(len(b) - 1, -1, -1):
            for j in range(len(c) - 1, -1, -1):
                if n == 0:
                    e = u[i] + v[j]
                    if e in used:
                        continue
                    used.add(e)
                yield b[i].mul_low(c[j], PREC)


def piv(A):
    B, r = A.rref()
    j = 0
    J = []
    for i in range(r):
        while not B[i, j]:
            j += 1
        J.append(j)
        j += 1
    return J


def spaces():
    b = select(forms2(), 2)
    a = b
    for j in range(4, 31, 2):
        a = select(mult(a, b), j)
        if j == 18:
            V = a
    assert len(V) == 414 and len(a) == 702
    return V, a


def unit(v):
    return pow(v, -1, p)


A, B = -13392 % p, -1080432 % p


def check(X, Y, a=A, b=B):
    assert not rn(Y**2 - X**3 - a * q**4 * X - b * q**6)


def endo(X, Y):
    r = 6967
    assert (r**3 + A * r + B) % p == 0
    t = (3 * r * r + A) % p
    D = inv(X - r * q**2)
    X = rn(X + t * q**4 * D)
    Y = rn(Y * (1 - rn(t * q**4 * D**2)))
    a, b = (A - 5 * t) % p, (B - 7 * r * t) % p
    assert (a, b) == (18305, 3682)
    check(X, Y, a, b)
    s = 15586
    assert (3 * s**4 + 6 * a * s * s + 12 * b * s - a * a) % p == 0
    v, u = 2 * (3 * s * s + a) % p, 4 * (s**3 + a * s + b) % p
    assert u and (v, u) == (3455, 3296)
    D = inv(X - s * q**2)
    X = rn(X + v * q**4 * D + u * q**6 * D**2)
    Y = rn(Y * (1 - rn(v * q**4 * D**2 + 2 * u * q**6 * D**3)))
    a, b = (a - 5 * v) % p, (b - 7 * (u + s * v)) % p
    check(X, Y, a, b)
    d = 6954
    assert (a, b) == (1030, 15726)
    assert (d * d + 6) % p == 0 and (A * d**4 - a) % p == (B * d**6 - b) % p == 0
    X, Y = rn(X * unit(d * d)), rn(Y * unit(d**3))
    check(X, Y)
    assert not rn(q * (q * X.derivative() - 2 * X) - 2 * d * unit(6) * f * Y)
    return X, Y


def twist(X, Y):
    i = 5643
    assert (i * i + 1) % p == 0

    def sh(H, k, d):
        return poly([int(H[j]) * pow(k, (j - d) % 4, p) for j in range(PREC)])

    x1, y1 = sh(X, i, 2), sh(Y, i, 3)
    x2, y2 = sh(X, -i, 2), -sh(Y, -i, 3)
    check(x1, y1)
    check(x2, y2)
    S = rn((x1**2 + x1 * x2 + x2**2 + A * q**4) * inv(y1 + y2))
    x = rn(S**2 - x1 - x2)
    y = rn(S * (x1 - x) - y1)
    check(x, y)
    assert not rn(q * (q * x.derivative() - 2 * x) - 4 * i * unit(6) * g * y)
    return x, y


def run():
    assert fmpz(p).is_prime() and (p - 1) % 61 == 0 and (p - 1) % 61**2
    X, Y = curves(
        f, A * unit(6**4) % p, B * unit(6**6) % p, 5, quotient({1: 12, 11: -12})
    )
    X, Y = 36 * X, 216 * Y
    check(X, Y)
    X1, Y1 = endo(X, Y)
    X2, Y2 = twist(X, Y)
    size = 368
    assert PREC > 24 * 30 + size and 24 * 18 - size > 36
    V, W = spaces()
    H = nmod_mat([vals(x) for x in W], p)
    K, k = H.nullspace()
    assert k == PREC - 702 and not H * K
    L = nmod_mat([[int(z) for z in row[:k]] for row in K.tolist()], p)
    assert L.rank() == k
    for label in (0, 1):
        assert pow((label**3 + A * label + B) % p, (p - 1) // 2, p) == p - 1
        norms = []
        for sign in (1, -1):
            slope = rn((Y2 - sign * Y1) * inv(X2 - X1))
            xH = rn(slope**2 - X2 - X1)
            assert xH[0]
            psi = rn(q**2 * inv(xH - label * q**2))

            def mat(v):
                w = rn(v * psi)
                return nmod_mat([vals(w.mul_low(y, PREC)) for y in V], p) * L

            U, Z = mat(dilate(delta, 16)), mat(delta_N)
            I = piv(U.transpose())
            print(label, sign, len(I), Z.rank())
            assert len(I) == Z.rank() == size

            def rows(H):
                return nmod_mat([[int(H[i, j]) for j in range(k)] for i in I], p)

            U0, Z0 = rows(U), rows(Z)
            J = piv(U0)

            def cols(H):
                return nmod_mat([[int(H[i, j]) for j in J] for i in range(size)], p)

            m = cols(Z0) * cols(U0).inv()
            assert m * U0 == Z0
            norms.append(int(m.det()))
        value = norms[0] * unit(norms[1]) % p
        print("norms", norms, "value", value, "test", pow(value, 360, p))
        assert norms == [[18712, 9453], [6347, 17770]][label]
        assert value == 4725 and pow(value, 360, p) == 19520
        assert pow(19520, 61, p) == 1


def rational_map(a, b, r, t, u, c, d):
    # R=n/m. Clear denominators in R'(x)^2 E(x)=R(x)^3+cR(x)+d.
    x = poly([0, 1])
    m = x - r if not u else (x - r) ** 2
    n = x * m + t if not u else x * m + t * (x - r) + u
    assert n.gcd(m) == 1 and n.degree() == (2 if not u else 3)
    assert (n.derivative() * m - n * m.derivative()) ** 2 * (
        x**3 + a * x + b
    ) == m * (n**3 + c * n * m**2 + d * m**3)


def local():
    from fractions import Fraction

    rational_map(A, B, 6967, 2445, 0, 18305, 3682)
    rational_map(18305, 3682, 15586, 3455, 3296, 1030, 15726)
    assert 6954**2 % p == p - 6
    # Principal parts sizes and the two translations.
    assert (
        int(f[2]) == p - 2 and int(f[3]) == p - 1 and int(f[5]) == 1 and int(f[11]) == 1
    )
    for j in range(1, PREC):
        assert (-1) ** j * f[j] == -f[j] + (
            2 * f[2] * f[j // 2] if not j % 2 else 0
        ) - (4 * f[j // 4] if not j % 4 else 0)
    deg_a = 24
    cross = deg_a * (-1 + Fraction(4, 3) - Fraction(1, 6))
    assert cross == 4 and 2 * (2 * (deg_a - cross) + 6 * deg_a) == 368
    assert (5**2 - 1) // 24 == 1
    assert int(g[3]) == 1 and int(g[11]) == p - 1
    assert 44 * 24 == 1056 and 1056 % 61 and 11**2 + 1 == 2 * 61
    # At g and g_0, -X P(1/X) times X^3 has valuation two and zero at X=1.
    X = nmod_poly([1, 1], 61)
    for eigs, order in [([1, 1, -1, -1], 2), ([-1] * 4, 0)]:
        val = nmod_poly([-1], 61)
        for a in eigs:
            val *= X - a
        assert all(not val[i] for i in range(order)) and val[order]
    print("Rational maps, translation, traces, and local polynomial checks passed.")


def conductor_check(r=367):
    # A faithful character on the unique quotient of order 61.
    from flint import fmpz_poly, fmpz_mat
    from math import gcd
    from fractions import Fraction
    assert fmpz(r).is_prime() and r % 4 == 3 and (r - 1) % 61 == 0
    def leg(t):
        c = pow(t, (r - 1) // 2, r)
        return -1 if c == r - 1 else c
    a = -sum(leg(1 + 4 * (x**3 - x**2 - 10*x - 20)) for x in range(r))
    assert a % 61
    if r < PREC:
        assert int(f[r]) % p == a % p
    j = (r - 1) // 61
    assert all(pow(l, j, r) != 1 for l in [2, 5, 11, 61])
    logbase = pow(5, j, r)
    logs = {pow(logbase,k,r): k for k in range(61)}
    assert len(logs) == 61
    # B(zeta) gives L(chi psi,0) by the generalized Bernoulli formula.
    raw = [0] * 61
    for t in range(1,4*r):
        if gcd(t,4*r) == 1:
            raw[logs[pow(t,j,r)]] -= (1 if t%4 == 1 else -1)*t
    den = 4*r
    assert sum(raw) == den
    cycl = fmpz_poly([1] * 61)
    norm = Fraction(int(cycl.resultant(fmpz_poly(raw))), den**60)
    # Independent determinant in the integral power basis.
    data = [x-raw[60] for x in raw]
    assert all(x % den == 0 for x in data)
    row = [x//den for x in data]
    norm2 = int(fmpz_mat([[row[(i-k)%61]-row[(60-k)%61]
                           for k in range(60)] for i in range(60)]).det())
    assert norm == norm2 and norm2 > 0 and norm2 % 61 == 1
    total = 44**61*r**60*(25**61-1)*4*a*a*norm2
    assert total % 61 != 0
    print("conductor",r,"trace",a,"Euler at one",-4*a*a)
    print("Bernoulli product",norm2)
    print("determinant ratio mod 61, 61^2",total%61,total%61**2)
    return a,norm2,total


if __name__ == "__main__":
    local()
    run()
    a, norm, total = conductor_check()
    assert a == -17 and (total % 61, total % 3721) == (4, 2200)
    assert norm == 74371670530133324403258740548827592264668056845813035618726313984
    print("All finite certificate checks passed.")


