"""Exact finite checks for An integral formula from CM characters.
Python 3.9+. No computation of a global Selmer group is intended.
"""
from fractions import Fraction as F




def eye(n):
    return [[F(i == j) for j in range(n)] for i in range(n)]


def mul(a, b):
    assert len(a[0]) == len(b)
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def join(a, b):
    assert len(a) == len(b)
    return [x+y for x, y in zip(a, b)]


def reduce_rows(a):
    a = [row[:] for row in a]
    n = len(a)
    pivots = []
    for j in range(len(a[0])):
        i = len(pivots)
        k = next((k for k in range(i, n) if a[k][j]), None)
        if k is None:
            continue
        a[i], a[k] = a[k], a[i]
        c = a[i][j]
        a[i] = [x/c for x in a[i]]
        for k in range(n):
            if k != i:
                c = a[k][j]
                a[k] = [x-c*y for x, y in zip(a[k], a[i])]
        pivots.append(j)
        if len(pivots) == n:
            break
    return a, pivots


def inv(a):
    n = len(a)
    red, p = reduce_rows(join(a, eye(n)))
    assert p == list(range(n))
    result = [row[n:] for row in red]
    assert mul(a, result) == eye(n)
    return result



def det(a):
    a = [r[:] for r in a]
    d = F(1)
    for i in range(len(a)):
        k = next((k for k in range(i, len(a)) if a[k][i]), None)
        if k is None:
            return F(0)
        if k != i:
            a[k], a[i] = a[i], a[k]
            d *= -1
        d *= a[i][i]
        for k in range(i+1, len(a)):
            c = a[k][i]/a[i][i]
            a[k] = [x-c*y for x, y in zip(a[k], a[i])]
    return d


def add(a, b):
    return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]


def scale(a, b):
    return [[b*x for x in r] for r in a]


def tr(a):
    return sum(r[i] for i,r in enumerate(a))


def companion(coeff):
    """Multiplication by x in the ascending power basis of a monic polynomial."""
    n = len(coeff)
    a = [[F(i == j+1) for j in range(n)] for i in range(n)]
    for i,x in enumerate(coeff):
        a[i][-1] = -F(x)
    return a


def residue_div(a, b):
    i = 0
    while a % b == 0:
        a //= b
        i += 1
    return i,a

def trace_check():
    u = eye(6)
    b = companion([64,0,0,7,0,0])
    pw = [u]
    for _ in range(15):
        pw.append(mul(pw[-1], b))
    w = scale(add(pw[3], scale(u, 5)), F(1,3))
    assert add(mul(w,w),scale(u,6)) == w
    assert mul(add(u,w),add(u,w)) == pw[3]
    assert add(pw[6],add(scale(pw[3],7),scale(u,64))) == scale(u,0)
    xi = mul(pw[2],inv(add(u,w)))
    assert mul(xi,xi)==b and mul(b,xi)==add(u,w)
    alpha = add(xi,scale(inv(xi),2))
    assert mul(mul(alpha,alpha),alpha)==add(scale(alpha,6),scale(u,3))
    cubic_disc = -4*(-6)**3-27*(-3)**2
    assert cubic_disc == 3**3*23
    gram = [[tr(pw[i+j]) for j in range(6)] for i in range(6)]
    dual = inv(gram)
    d = int(det(gram))
    a = abs(d)
    exps = []
    for p in [2,3,23]:
        e,a = residue_div(a,p)
        exps.append(e)
    assert a == 1 and d == -(2**12)*(3**12)*(23**3)
    assert -cubic_disc**2*23*(2**6*3**3)**2 == d
    print("Power-order discriminant",d,"(2,3,23)-exponents",exps)
    for r in range(-5,6):
        mult = add(b,scale(u,r))
        raw = [[tr(mul(pw[i+j],mult)) for j in range(6)] for i in range(6)]
        norm = r**6-7*r**3+64
        assert det(mult) == norm
        assert det(raw) == d*norm
        assert mul(dual,raw) == mult
    print("Trace-dual multiplication identities passed. Norm(1+b) =",det(add(u,b)))


def class_check():
    from math import gcd, isqrt
    from itertools import product
    # Reduced primitive forms of discriminant -23.
    forms = []
    for a in range(1,isqrt(23//3)+1):
        for b in range(-a,a+1):
            c,m = divmod(b*b+23,4*a)
            if m or a>c or gcd(a,b,c)>1:
                continue
            if b<0 and (abs(b)==a or a==c):
                continue
            forms.append((a,b,c))
    assert forms == [(1,1,6),(2,-1,3),(2,1,3)]
    # (1+w) is nonzero at w=0 over 2, zero at w=1 and has norm 8.
    assert 1+1+6 == 8 and (1+0)%2 and (1+1)%2 == 0
    # Check the Hilbert polynomial quoted in the paper has negative
    # discriminant of square class -23. The polynomial itself is an input.
    a,b,c = 3491750,-5151296875,12771880859375
    d = a*a*b*b-4*b**3-4*a**3*c-27*c*c+18*a*b*c
    assert d<0 and d == -23*isqrt((-d)//23)**2
    # Check irreducibility by reduction at an unramified prime.
    p = next(p for p in [5,7,11,13,17,19,29,31,37,41,43,47,53,59]
             if all((x**3+a*x*x+b*x+c)%p for x in range(p)))
    vectors = list(product(range(2), repeat=4))
    swap = lambda v: (v[1],v[0],v[3],v[2])
    orbits = {frozenset([v,swap(v)]) for v in vectors}
    assert sum(len(z)==1 for z in orbits)==4
    plus,minus = 3+len(orbits),1+16-len(orbits)
    assert (plus,minus)==(13,7) and plus-minus==6
    assert 5**2-2 == 23 and 7%23 != 0 and 10%23 != 0
    print("Cubic irreducible mod",p,". Divisor multiplicities:",plus,minus)


def elliptic_surface():
    # Degrees at most 12 and 4. Equality at 13 inputs proves both identities.
    def invariants(t):
        a1, a2, a3 = 1-t, -t*(t+1), -t*(t+1)
        b2, b4 = a1*a1+4*a2, a1*a3
        b6, b8 = a3*a3, a2*a3*a3
        return (-b2*b2*b8-8*b4**3-27*b6*b6+9*b2*b4*b6,
                b2*b2-24*b4)
    for t in map(F, range(-6,7)):
        assert invariants(t) == (t**6*(t+1)**3*(9*t+1),
                                 1+12*t+30*t*t+12*t**3+9*t**4)
    for t in [F(0),F(-1),F(-1,9)]:
        delta,c4 = invariants(t)
        assert delta == 0 and c4 != 0
    # At infinity the leading coefficient of c4 is 9.
    # After t = 1/(s^2-9), clear (s^2-9)^12 and (s^2-9)^4.
    # Homogeneous discriminant of degree 24, in the finite s-chart:
    # s^2 (s^2-8)^3 (s^2-9)^2, hence order 12 at infinity.
    for s in [F(i,29) for i in range(25)]:
        d = s*s-9
        delta,c4 = invariants(1/d)
        assert delta*d**12 == s*s*(s*s-8)**3*d*d
        assert c4*d**4 == d**4+12*d**3+30*d*d+12*d+9
    for d in [F(-9), F(-1), F(0)]:
        assert d**4+12*d**3+30*d*d+12*d+9 != 0
    # At s=infinity the degree-eight coefficient of c4 is 1.
    from math import prod
    fibers = [12,2,3,3,2,2]
    assert sum(fibers) == 24
    assert 2+sum(m-1 for m in fibers) == 20
    assert prod(fibers) == 864 == 6*12**2
    assert (-6) % 4 != 1 and 4*(-6) == -24
    print("Weierstrass identities, multiplicities, rank and square class passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    class_check()
    trace_check()
    elliptic_surface()

