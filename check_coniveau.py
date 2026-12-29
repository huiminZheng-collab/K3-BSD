"""Numerical checks for the five-adic example in Local volumes and coniveau.
Run with ordinary Python 3.8+ and assertions enabled. No packages required.
Only the local arithmetic is tested here.
"""
from fractions import Fraction
from math import comb
if not __debug__:
    raise RuntimeError("Run this check with assertions enabled")
mod = 5**8
cyclo = [comb(5, i + 1) for i in range(5)]


class R:
    """O/(5^8), in the basis 1, l, l^2, l^3 with l = zeta_5 - 1."""
    def __init__(self, x):
        if isinstance(x, R):
            self.c = x.c
        elif isinstance(x, int):
            self.c = (x % mod, 0, 0, 0)
        else:
            self.c = tuple(a % mod for a in x)
            assert len(self.c) == 4

    def __add__(self, x):
        return R(a + b for a, b in zip(self.c, R(x).c))

    __radd__ = __add__

    def __neg__(self):
        return R(-a for a in self.c)

    def __sub__(self, x):
        return self + (-R(x))

    def __rsub__(self, x):
        return -self + x

    def __mul__(self, x):
        w = [0] * 7
        for i, a in enumerate(self.c):
            for j, b in enumerate(R(x).c):
                w[i+j] += a*b
        for i in (6, 5, 4):
            for j in range(4):
                w[i-4+j] -= w[i]*cyclo[j]
        return R(w[:4])

    __rmul__ = __mul__

    def __eq__(self, x):
        return self.c == R(x).c

    def __pow__(self, n):
        assert n >= 0
        a = R(1)
        for _ in range(n):
            a *= self
        return a

    def inverse(self):
        assert self.c[0] % 5 != 0
        z = R(pow(self.c[0], -1, 5))
        for _ in range(5):
            z = z * (2 - self*z)
        assert self*z == 1
        return z

    def val(self):
        # The four terms have distinct valuations modulo 4.
        v = 32
        for i, a in enumerate(self.c):
            if a:
                while a % 5 == 0:
                    a //= 5
                    i += 4
                v = min(v, i)
        return v


l = R([0, 1, 0, 0])
assert (1+l)**5 == 1 and l.val() == 1
assert (5+l**4).val() >= 5
assert sum(i*cyclo[i]*l**(i-1) for i in range(1, 5)).val() == 3
b = 2 + l**5
points = [(x, y) for x in range(5) for y in range(5)
          if (y*y - x**3 - 3*x - 2) % 5 == 0]
assert len(points)+1 == 5 and (1, 1) in points
assert (4*3**3+27*2**2) % 5
y = R(1)
for _ in range(5):
    y -= (y*y - (4+b)) * (2*y).inverse()
assert y*y == 4+b


def double(x, y):
    slope = (3*x*x+3)*(2*y).inverse()
    xx = slope*slope-2*x
    yy = slope*(x-xx)-y
    assert yy*yy == xx**3 + 3*xx + b
    return xx, yy


# Clear the denominators in [4]P + P before reducing.
x4, y4 = double(*double(R(1), y))
d, s = x4-1, y4-y
nx = s*s-(x4+1)*d*d
ny = s*(d*d-nx)-y*d**3
assert ny**2 == nx**3 + 3*nx*d**4 + b*d**6
assert (d.val(), nx.val(), ny.val()) == (5, 0, 0)
t = -nx*d*ny.inverse()
assert t.val() == 5
c, = [i for i in range(5) if (t-i*l**5).val() >= 6]
assert c != 0 and len({i*c % 5 for i in range(5)}) == 5


def g(z):
    return 32*(z+4)**2*(-56+8*z-8*z*z)-1728*(1+z)**3


assert g(2) == -129600
derivative = (g(3)-g(1))*Fraction(2, 3)-(g(4)-g(0))*Fraction(1, 12)
assert derivative == -101952 and g(b).val() == 5
coef = Fraction(6, 5)*(5-5**5)
assert coef == 6*(1-5**4) and coef % 5 == 1
print("E0(F5) has 5 points. The different exponent is 3.")
print("g(2) =", g(2), "and g'(2) =", derivative)
print("Direct group law gives v_lambda(t([5]P)) =", t.val())
print("Artin-Schreier equation z^5 - z =", c, "has orbit length 5.")

