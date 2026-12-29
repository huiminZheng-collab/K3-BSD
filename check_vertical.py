"""Finite numerical checks for K3-ModelComparison, sections 43-51.

Run with Python 3.8+ and assertions enabled.  These checks do not construct
the number fields or compute Chow or cohomology groups.
"""
from fractions import Fraction
from math import gcd

if not __debug__:
    raise RuntimeError("Enable assertions")

A, B = 3, 7
disc = -16 * (4*A**3 + 27*B**2)
assert disc == -16*27*53
assert Fraction((-48*A)**3, disc) == Fraction(6912, 53)


def count(p):
    squares = [0]*p
    for y in range(p):
        squares[y*y % p] += 1
    return 1 + sum(squares[(x**3 + A*x + B) % p] for x in range(p))


def division5(x):
    # Evaluate psi_4 psi_2^3 - psi_3^3 after eliminating y^2.
    y2 = x**3 + A*x + B
    r = x**6 + 5*A*x**4 + 20*B*x**3 - 5*A*A*x*x - 4*A*B*x - 8*B*B - A**3
    s = 3*x**4 + 6*A*x*x + 12*B*x - A*A
    return 32*y2*y2*r - s**3


assert count(5) == 5
assert division5(1) == -2402560 and division5(1) % 25 == 15
# Check t([5]P) with the group law. Hensel lift the ordinate of P.
mod = 5**14
y = 1
for _ in range(5):
    y = (y - (y*y-11)*pow(2*y, -1, mod)) % mod
assert y % 5 == 1 and y*y % mod == 11


def double(x, y):
    slope = (3*x*x + A)*pow(2*y, -1, mod) % mod
    u = (slope*slope - 2*x) % mod
    return u, (slope*(x-u) - y) % mod


u, v = double(*double(1, y))
# Add 4P and P using common denominators; do not invert x(4P)-1.
d, w = u-1, v-y
xx = w*w - (u+1)*d*d
yy = w*(d*d-xx) - y*d**3
t = -xx*d*pow(yy, -1, mod) % mod
assert t % 5 == 0 and t % 25 != 0
print("E: discriminant", disc, "a5", 6-count(5), "t(5P) mod 25", t % 25)


def matmul(a, b, n):
    return tuple(sum(a[2*i+k]*b[2*k+j] for k in range(2)) % n
                 for i in range(2) for j in range(2))


def test(p, ap, h, r, s):
    m = h+r
    n = p**m
    e = (1, 0, 0, 1)
    f = (ap, -p, 1, 0)
    v = (0, p, -1, ap)
    fm = vm = e
    t0, t1 = 2, ap
    for _ in range(m):
        fm = matmul(fm, f, n*n)
        vm = matmul(vm, v, n*n)
        t0, t1 = t1, ap*t1-p*t0
    assert matmul(fm, vm, n*n) == (n, 0, 0, n)
    assert (vm[0]+vm[3]-t0) % (n*n) == 0
    assert t0 % p == pow(ap, m, p) != 0
    value = -2*s*p**r*t0
    assert n // gcd(value, n) == p**h
    lift = (0, 0, 1, 0)
    for a in (0, 1, 2, p, n-1):
        rho = (1, a*p**r, 0, 1)
        delta = tuple((j-k) % n for j, k in zip(matmul(rho, lift, n), lift))
        assert delta == (a*p**r % n, 0, 0, 0)


cases = 0
for p in (5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47):
    ap = p + 1 - count(p)
    if disc % p and ap % p:
        for h in range(1, 13):
            for r in (0, 1, 2, 4):
                for s in (1, 3, p*p+2):
                    test(p, ap, h, r, s)
                    cases += 1
print(cases, "matrix and order checks passed (r and s are test parameters).")
