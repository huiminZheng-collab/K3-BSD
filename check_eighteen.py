"""Exact finite checks for Eighteen. Python >=3.9, assertions enabled."""
from fractions import Fraction as F
from itertools import permutations
from math import gcd, prod

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def add(*args):
    return [sum(p[i] for p in args if i < len(p))
            for i in range(max(map(len, args)))]


def mul(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def product(*args):
    r = [1]
    for a in args:
        r = mul(r, a)
    return r


def value(f, t):
    return sum(x*t**i for i, x in enumerate(f))


def determinant(a):
    a = [list(map(F, row)) for row in a]
    n = len(a)
    assert all(len(r) == n for r in a)
    d = F(1)
    for i in range(n):
        j = next((j for j in range(i, n) if a[j][i]), None)
        if j is None:
            return 0
        if i != j:
            d *= -1
            a[i], a[j] = a[j], a[i]
        d *= a[i][i]
        for j in range(i+1, n):
            u = a[j][i]/a[i][i]
            if u:
                a[j] = [x-u*y for x, y in zip(a[j], a[i])]
    return d


A = [6, -25, 12, 25, 6]
B = [6, 25, 12, -25, 6]
W = [225, 0, -109, 0, 4]
assert A == product([3, 1], [2, 1], [-1, 3], [-1, 2])
assert W == product([-25, 0, 1], [-9, 0, 4])
P = {(0, 0): 4687500, (0, 1): -112890625, (0, 2): 612963125,
     (0, 3): 584141250, (0, 4): 125505072, (1, 1): 797511250,
     (1, 2): -3406406875, (1, 3): -1714770288, (2, 2): 6108217932}
P.update({(j, i): x for (i, j), x in P.items()})
assert gcd(*P.values()) == 1 and len(P) == 15
assert not any(add(*(product([x], *([A]*i+[B]*j+[W]*(4-i-j)))
                     for (i, j), x in P.items())))
assert [P[i, 0] for i in range(5)] == product(
    [25, 9], [-25, 264], [100, 49], [-75, 1078])


def pt(t):
    return tuple(value(f, F(t)) for f in (A, B, W))


def same(p, q):
    assert any(p) and any(q)
    return all(p[i]*q[j] == p[j]*q[i] for i, j in [(0, 1), (0, 2), (1, 2)])


roots = [-3, -2, F(1, 3), F(1, 2)]
ratios = [F(-25, 9), F(-100, 49), F(75, 1078), F(25, 264)]
for t, s in zip(roots, ratios):
    assert same(pt(t), (0, s, 1)) and same(pt(-t), (s, 0, 1))
nodes = [(1, -1, (1, 1, 5)), (5, F(3, 2), (147, 22, 0)),
         (-5, F(-3, 2), (22, 147, 0))]
assert len(set(roots+[-x for x in roots]+[s for a,b,_ in nodes for s in (a,b)])) == 14
for a, b, p in nodes:
    assert same(pt(a), p) and same(pt(b), p)
    def tangent(t):
        return [sum(i*x*F(t)**(i-1) for i,x in enumerate(f) if i) for f in (A,B,W)]
    assert determinant([p, tangent(a), tangent(b)])
print("Parametrization, four edge values, 14 distinct marks and split nodes OK")

# G + xyz L_star. Each monomial involving at most two of x,y,z
# appears exactly once in the inclusion-exclusion formula.
center = {}
for i, j in ((0, 1), (1, 2), (2, 0)):
    for (a,b), x in P.items():
        k = [0, 0, 0, 4-a-b]
        k[i], k[j] = a, b
        assert center.setdefault(tuple(k), x) == x
for i, x in enumerate([9999645288]*3+[-1653983125]):
    k = [1, 1, 1, 0]
    k[i] += 1
    center[tuple(k)] = x
assert len(center) == 35


def partial_at(p, *indices):
    s = 0
    for key, e in center.items():
        k = list(key)
        for i in indices:
            e *= k[i]
            k[i] -= 1
        if e:
            s += e*prod(x**a for x, a in zip(p, k))
    return s


for p in [(0,147,22,0), (0,1,1,5)]:
    for a,b,c in set(permutations(p[:3])):
        q = (a,b,c,p[3])
        assert partial_at(q) == 0
        assert all(not partial_at(q,i) for i in range(4))
        idx = [i for i in range(4) if i != next(j for j in range(4) if q[j])]
        assert determinant([[partial_at(q,i,j) for i in idx] for j in idx])
    idx = [0,1,3]
    minor = determinant([[partial_at(p,i,j) for i in idx] for j in idx])
    assert minor
    print("Hessian minor deleting z at", p, "=", minor)
assert determinant([[2,1,-4],[1,2,-4],[-4,-4,12]]) == 4

for a,b in [(100,1),(10000,1),(10000,100)]:
    pts = [-5, F(-5,2), 0, F(5,12), 2]
    vals = [a*x+b*y-w for x,y,w in map(pt,pts)]
    assert all((-1)**i*x > 0 for i,x in enumerate(vals))
    assert all(a*x+b*y-w for _,_,(x,y,w) in nodes)
    print((a,b), "sign certificate", *vals)
assert set(ratios).isdisjoint([F(1,k) for k in (1,100,10000)])
chi = (4*(1+3)-24) - 2*6*2 + 4*4
assert chi == -16 and 10-chi//2 == 18

# Ordered graph edges: nine loops, then four edges each in pairs 12,23,13.
edges = [(i,i,j) for i in (1,2,3) for j in range(1,4)]
edges += [(i,j,k) for i,j in [(1,2),(2,3),(1,3)] for k in range(1,5)]
tree = [(1,2,1),(2,3,1)]
non_tree = [e for e in edges if e not in tree]
omitted = (1,3,1)


def check_flow(f):
    for v in (1,2,3):
        assert sum(f[e]*((e[0]==v)-(e[1]==v)) for e in edges) == 0


flows = []
for e in non_tree:
    if e == omitted:
        continue
    f = dict.fromkeys(edges,0)
    f[e] = 1
    for a,b,k in tree:
        if e[0] <= a and b <= e[1]:
            f[a,b,k] -= 1
    check_flow(f)
    flows.append(f)
assert len(flows) == 18
tame = {(a,b,k): 0 if a == b else (-1 if (a,b)==(1,3) else 1)
        for a,b,k in edges}
check_flow(tame)
det = determinant([[f[e] for e in non_tree] for f in flows+[tame]])
assert abs(det) == 1
print("Graph determinant with tame flow =", det)
print("All finite checks passed.")
