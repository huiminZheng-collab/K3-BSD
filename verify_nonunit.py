"""Finite linear algebra checks for Nonunit Euler factors and growing Selmer groups.

Python 3.10+ and python-flint 0.9.0. Run with assertions enabled.
The matrices are test inputs over F_61, not Frobenius data for named fields.
No Chebotarev search, regulator computation or Galois representation is simulated.
"""

from random import Random
from flint import nmod_mat, nmod_poly

if not __debug__:
    raise RuntimeError("Enable assertions to run this check.")
p = 61
rng = Random(20261229)


def matrix(rows):
    return nmod_mat(rows, p)


def col(xs):
    return matrix([[x] for x in xs])


def krylov(A, v):
    n = A.nrows()
    V = []
    for _ in range(n):
        V.append([int(x[0]) for x in v.tolist()])
        v = A * v
    return matrix(V).transpose()


def adjugate_test(A, w):
    # For D(T)=det(T-A), compute adj(T-A)w as a vector polynomial by
    # comparing descending coefficients in (T-A)adj(T-A)w = D(T) w.
    n = A.nrows()
    K = krylov(A, w)
    assert K.det()
    D = A.charpoly()
    last = K.inv().tolist()[-1]
    v = w
    for j in range(n - 1, -1, -1):
        last_coord = sum(int(last[i]) * int(v[i, 0]) for i in range(n)) % p
        assert last_coord == int(j == 0)
        v = A * v + w * int(D[j])
    assert v == col([0] * n)
    assert matrix([row + [int(w[i, 0])] for i, row in enumerate(A.tolist())]).rank() == n


def extend(A, v, mode):
    n = A.nrows()
    F = [[rng.randrange(p), rng.randrange(p)] for _ in range(n)]
    F[1][0] = rng.randrange(1, p)
    C = [[0] * n for _ in range(2)]
    C[1][1] = 1
    if n == 2:
        C[0][0] = (int(A[0, 0]) - int(A[1, 1]) + 1) % p
    D = [[rng.randrange(p) for _ in range(2)] for _ in range(2)]
    if mode == 0:
        D = [[0, 0], [0, 0]]
    if mode == 1:
        D[1][0] = 0
    if mode == 2:
        D = [[13, 0], [0, 13]]
    old = [[int(x) for x in row] for row in A.tolist()]
    w = col(v + [1, 0])

    def trial(t):
        top = [row + F[i] for i, row in enumerate(old)]
        bottom = [C[i] + [D[i][j] + t * int(i == j) for j in range(2)] for i in range(2)]
        return matrix(top + bottom)

    values = [int(krylov(trial(t), w).det()) for t in range(p)]
    roots = [t for t in range(1, p) if values[t] == 0]
    assert len(roots) <= 2 * n
    # Power sums test the degree <=60 interpolant in degrees 2n+1 .. 60.
    for k in range(p - 1 - 2*n):
        assert sum(pow(t, k, p) * y for t, y in enumerate(values)) % p == 0
    t = next(t for t in range(1, p) if values[t])
    B = trial(t)
    adjugate_test(B, w)
    return B, v + [1, 0], len(roots)


def main():
    # Residual norm polynomial at the two Frobenius types.
    X = nmod_poly([1, 1], p)
    for a, expected in [(0, 2), (2, 0)]:
        f = -X**4 - a*a*X**3 + (2 - 2*a*a)*X**2 - a*a*X - 1
        assert all(not f[i] for i in range(expected))
        assert int(f[expected]) == (-4 if not a else -16) % p
    tests = 0
    for mode in range(4):
        A = matrix([[3, 5], [int(mode == 3), 3]])
        v = [1, 0]
        counts = []
        for b in range(2, 16):
            A, v, count = extend(A, v, mode)
            counts.append(count)
            tests += p
        print("case", mode, "excluded nonzero shifts", counts)
    assert tests == 3416
    print(tests, "determinants and 56 adjugate identities checked.")


if __name__ == "__main__":
    main()

