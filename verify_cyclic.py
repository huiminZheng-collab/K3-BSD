"""Finite computations for the p=7 example in K3-Cyclic. Python 3.9+."""
from math import factorial, isqrt

# Exact arithmetic in Z[zeta], zeta^2 + zeta + 1 = 0.
def multiply(x, y):
    a, b = x
    c, d = y
    return a*c - b*d, a*d + b*c - b*d


def mul(*args):
    w = (1, 0)
    for t in args:
        w = multiply(w, (t, 0) if isinstance(t, int) else t)
    return w


def norm(a, b, c):
    w = (5, 1)
    terms = mul(a,a,a), mul(w,b,b,b), mul(w,w,c,c,c), mul(-3,w,a,b,c)
    x, y = map(sum, zip(*terms))
    return x, y, x*x-x*y+y*y


def prime(k):
    return k > 1 and all(k % j for j in range(2, isqrt(k)+1))


table = {
    (13,3): ((0,2),-1,0), (13,9): (-1,1,0),
    (19,7): (1,1,-1), (31,25): (1,1,0),
    (37,26): (2,1,1), (43,6): ((3,1),2,1),
    (43,36): ((3,1),1,1), (61,47): ((4,1),(2,1),1),
    (67,37): (1,(1,-1),1),
}


def check():
    # pi > 3.14159.
    assert (4*100000)**6 * factorial(6)**2 * 3**9 * 21**2 < (
        314159**6 * 6**12 * 94**2)
    pairs = {(q,z) for q in range(8,94) if prime(q) and q % 3 == 1
             for z in range(q) if (z*z+z+1) % q == 0
             and pow(5+z,(q-1)//3,q) == 1}
    assert set(table) == pairs
    for (q,z), triple in table.items():
        x,y,N = norm(*triple)
        assert N == q and (x+y*z) % q == 0, (q,z,x,y,N)
    assert norm(3,2,1)[2] == 3
    assert norm((2,-1),1,1)[2] == 7
    assert norm(4,(1,-1),(1,-1))[:2] == (1,0)
    # log(1 + a*u + a*u^2) mod u^3 at zeta = 2, then apply u -> zeta*u.
    a = -pow(4,-1,7) % 7
    b = (a - a*a*pow(2,-1,7)) % 7
    c,d = 2*a % 7, 4*b % 7
    assert (a,b,c,d,(a*d-b*c) % 7) == (5,3,3,5,2)
    print("All nine split prime pairs, norms at 3 and 7, and unit determinant verified.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so the assertions are executed.")
    check()

