"""Verify the A5 permutation relation over every Z_p by exact determinants.

Python 3.10 or later. No third-party packages or external data are required.
The program constructs orbit matrices, then checks three fixed matrices.
A successful run proves the assertion simultaneously for all primes by gcd.
"""
from itertools import permutations
from math import gcd

def even(x):
    return sum(a > b for i, a in enumerate(x) for b in x[i+1:]) % 2 == 0

def mul(x, y):
    return tuple(x[i] for i in y)

def cycle(*a):
    s = list(range(5))
    for i, j in zip(a, a[1:]+a[:1]):
        s[i] = j
    return tuple(s)

G = tuple(filter(even, permutations(range(5))))
identity = G[0]

def subgroup(*gens):
    elems = {identity}
    frontier = [identity]
    while frontier:
        x = frontier.pop()
        for s in gens:
            y = mul(s, x)
            if y not in elems:
                elems.add(y)
                frontier.append(y)
    return tuple(sorted(elems))

r = cycle(0, 1, 2, 3, 4)
s = cycle(0, 1, 2)
b = mul(cycle(1, 2), cycle(3, 4))
a4 = subgroup(s, mul(cycle(0, 1), cycle(2, 3)))
d10 = subgroup(r, mul(cycle(1, 4), cycle(2, 3)))
s3, c3, c2 = subgroup(s, b), subgroup(s), subgroup(b)
assert list(map(len, (G, a4, d10, s3, c3, c2))) == [60,12,10,6,3,2]
assert len(subgroup(r, s)) == 60

def action(blocks, gen):
    image = []
    for h in blocks:
        side = {x:min(mul(x,y) for y in h) for x in G}
        reps = sorted(set(side.values()))
        offset = len(image)
        image.extend(offset+reps.index(side[mul(gen,x)]) for x in reps)
    assert sorted(image) == list(range(len(image)))
    return image

left = (a4,d10,s3,(identity,))
right = (G,c3,c2,c2)
gens = [(action(left,g),action(right,g)) for g in (r,s)]
n = len(gens[0][0])
assert n == 81 == len(gens[0][1])
orbits = [[-1]*n for i in range(n)]
m = 0
for i in range(n):
    for j in range(n):
        if orbits[i][j] >= 0:
            continue
        stack = [(i,j)]
        while stack:
            x,y = stack.pop()
            if orbits[x][y] >= 0:
                assert orbits[x][y] == m
                continue
            orbits[x][y] = m
            for p,q in gens:
                stack.append((p[x],q[y]))
        m += 1

def det(mat):
    """Fraction-free Gaussian elimination with row pivoting."""
    a = [row[:] for row in mat]
    sign, last = 1, 1
    for i in range(n-1):
        p = next((j for j in range(i,n) if a[j][i]),None)
        if p is None:
            return 0
        if p != i:
            a[p],a[i] = a[i],a[p]
            sign = -sign
        pivot = a[i][i]
        for j in range(i+1,n):
            u = a[j][i]
            for k in range(i+1,n):
                a[j][k], rem = divmod(a[j][k]*pivot-u*a[i][k],last)
                assert rem == 0
        last = pivot
    return sign*a[-1][-1]

print("Rank:",n,"Pair orbits:",m)
# Subtract 3 from each digit to obtain the coefficient on its pair orbit.
vectors = (
    "23262113522433421211033660605653155532654054546641356512633505530603404001435446201120265404015420001414005450423145454",
    "00144536220355564405455114202103205434413261213053145640415415052025334331451133514002445153056061416425344636204462233",
    "64056045365054163653126230112110210320101164504231135505146636432545246510663052346633403024056552130131601132036265615",
)
common = 0
for digits in vectors:
    assert len(digits) == m == 119
    coeffs = [int(k)-3 for k in digits]
    mat = [[coeffs[k] for k in row] for row in orbits]
    for p,q in gens:
        assert all(mat[p[i]][q[j]] == mat[i][j] for i in range(n) for j in range(n))
    d = det(mat)
    common = gcd(common,d)
    print("Determinant",d,"running gcd",common)
if common != 1:
    raise RuntimeError("Certificate failed")
print("Verified over Z_p for every prime p.")
