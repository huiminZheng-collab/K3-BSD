"""Finite checks for the Kummer square of X0(15), Python 3.9+, no packages.
This verifies finite matrix and Euler calculations. The comparison theorems,
duality and deformation theory remain mathematical inputs to the manuscript.
"""
from fractions import Fraction as F
from itertools import product
if not __debug__:
    raise RuntimeError("Enable assertions")

def trace(q):
    return q - sum((y*y+x*y+y-x**3-x*x+10*x+10) % q == 0
                   for x,y in product(range(q),repeat=2))

assert [trace(q) for q in (2,3,5)] == [-1,-1,1]
b2,b4,b6 = 1+4,1-20,1-40
b8 = (b2*b6-b4*b4)//4
disc = -b2*b2*b8-8*b4**3-27*b6**2+9*b2*b4*b6
assert disc == 15**4 and (b2*b2-24*b4)**3 == 111284641
assert all(-7 % q not in {i*i % q for i in range(q)} for q in (3,5))
for x in (3,F(-13,4),-1):
    assert x**3+x**2-10*x-10+(x+1)**2*F(1,4) == 0

# Row-major matrices. Test g X = X g on B and det(g) g X = X g on M
# at the eighth layer. The two Tate shears matter only modulo eight.
I = (1,0,0,1)
C = (1,0,0,-1)
Ne = (0,1,0,0)
Ng = (-1,1,-1,1)
def mul(X,Y):
    a,b,c,d = X
    e,f,g,h = Y
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)

def shear(N):
    return tuple(i+4*n for i,n in zip(I,N))

def fixed(X,G,twist):
    a,b,c,d = G
    m = a*d-b*c if twist else 1
    return all((m*x-y)%8 == 0 for x,y in zip(mul(G,X),mul(X,G)))

def invariants(gens,twist):
    return {X for X in product(range(8),repeat=4)
            if all(fixed(X,G,twist) for G in gens)}

gens = (C,shear(Ne),shear(Ng))
B = {X for X in invariants(gens,False) if X[3]==0}
M = invariants(gens,True)
assert len(B) == 16 and len(M) == 64
assert all(all(i%2==0 for i in X) for X in B|M)
assert sum(all(i%4==0 for i in X) for X in B)==8
def v2(n):
    return (n & -n).bit_length()-1

bad = []
for q in (3,5):
    L = invariants((shear(Ne),(q,0,0,1)),True)
    bad.append(v2(len(L))-v2((q-1)*(q*q-1)))
    assert len(L) == 1 << v2(len(L))
assert bad == [3,4]
print("Invariants at 8: B modulo scalars = 16, M = 64. Local exponents",bad)

# Four bits in row-major order. A, D, H, J multiply -1, 2, -3, 5.
def bits(X):
    return sum((x%2)<<i for i,x in enumerate(X))

def allowed(A,D,H,J):
    if D or ((A^H)&9) or H not in (0,bits(Ne)):
        return False
    if J not in (0,bits(Ng),bits(I),bits(Ng)^bits(I)):
        return False
    # In basis (g,f), the lower-left entry of H equals the scalar
    # coefficient in J. The top-right entry of H+J must be zero at two.
    return (H.bit_count()%2 == (J^(bits(Ng) if J&2 else 0))%2
            and not ((H^J)&2))

upper = {s for s in product(range(16),repeat=4) if allowed(*s)}

# The boundary on X/8 from B^G / (scalars,2) at conjugation and the
# two inertia generators. Multiplication on the right by G^{-1}
# disappears on reduction since G = I mod 2.
def connect(X,G):
    return bits([(a-b)//8 for a,b in zip(mul(G,X),mul(X,G))])

lower = set()
for X in B:
    R,H,J = (connect(X,G) for G in gens)
    lower.add((R^H,0,H,J))
assert upper==lower and len(upper)==8
print("Residual tests: exactly 8 of 65536 tuples, all connecting")

# Good Euler identity with t=q^(-s-1):
# sum a(q^n)^2 t^n = (1+qt)/((1-qt)(1-(a^2-2q)t+q^2 t^2)).
for q in (2,7,11,13,17,19,23,29,31):
    a = trace(q)
    v = [1,a]
    for n in range(2,10):
        v.append(a*v[-1]-q*v[-2])
    den = [1,q-a*a,q*(a*a-q),-q**3]
    for n in range(10):
        assert sum(d*v[n-i]**2 for i,d in enumerate(den) if i<=n) == (
            1 if n==0 else q if n==1 else 0)
detF = (1-((-1)**2-2*2)+2**2)*(1-2)**2
assert detF==8
m = 4-v2(detF)-1
u = -m-(v2(detF)-4)
E2 = u+sum(bad)+2-v2(len(B)*len(M))
assert (m,u,E2)==(0,1,0)
# Residue divided by 2*pi*A, with A=4*pi^2*J. Cancel pi and J.
ratio = F(16,6)*F(4,3)*F(6,5)*F(1,8)*F(1,8)
assert ratio == F(2**E2,3*5) == F(1,15)
print("Euler recursions checked. m =",m,"u =",u,"E2 =",E2,"ratio =",ratio)
