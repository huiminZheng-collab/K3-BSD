"""Exact test for a finite family in K3-CongruenceTest, sections 4 and 5.

Run python boundary_test.py input.json or python boundary_test.py --self-test.
Example JSON: {"matrix":[[1,1],[5,0],[0,5]], "target":[0], "p":5}
Each column is an integral boundary tuple. Rows are integral basis coordinates,
including every target row and the entire union of supports. Indices start at 0.
The user supplies the arithmetic input and its local integrality hypotheses.
This program checks only the finite matrix. It needs Python 3.10 or newer.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt, lcm
from pathlib import Path
import json
import random
import sys


def valuation(x, p):
    def count(n):
        k = 0
        while n % p == 0:
            n //= p
            k += 1
        return k
    if not x:
        return float("inf")
    return count(x.numerator) - count(x.denominator)


def test(matrix, target, p):
    """Return an exact certificate or identify a failed target row."""
    if type(p) is not int or p < 2 or any(p % n == 0 for n in range(2, isqrt(p)+1)):
        raise ValueError("p must be prime")
    if not matrix or not isinstance(matrix[0], list):
        raise ValueError("provide at least one matrix row")
    m, n = len(matrix), len(matrix[0])
    if any(not isinstance(r, list) or len(r) != n or any(type(x) is not int for x in r)
           for r in matrix):
        raise ValueError("the matrix must be rectangular with integer entries")
    if not target or any(type(i) is not int or not 0 <= i < m for i in target) or len(set(target)) != len(target):
        raise ValueError("provide distinct zero-based target rows")
    # Every vector carries its expression in the original columns.
    basis = {}
    columns_used = []
    for j in range(n):
        z = [Q(row[j]) for row in matrix] + [Q(j == k) for k in range(n)]
        for i, b in basis.items():
            if z[i]:
                z = [x - z[i]*y for x, y in zip(z, b)]
        pivot = min(range(m), key=lambda i: valuation(z[i], p))
        if not z[pivot]:
            continue
        # A least-valuation entry makes all the first m entries p-integral.
        z = [x/z[pivot] for x in z]
        for i, b in list(basis.items()):
            if b[pivot]:
                basis[i] = [x - b[pivot]*y for x, y in zip(b, z)]
        basis[pivot] = z
        columns_used.append(j)

    def works(i, exact):
        return i in basis and all(j == i or not x or
                                  (not exact and valuation(x, p) >= 1)
                                  for j, x in enumerate(basis[i][:m]))
    failed = [i for i in target if not works(i, False)]
    result = dict(rank=len(basis), pivot_rows=list(basis),
                  congruence=not failed, failed_rows=failed,
                  exact_support=all(works(i, True) for i in target))
    if failed:
        # A minimal-valuation minor omitting each failed row (section 5).
        result["basis_columns"] = columns_used
        result["omitting_minors"] = []
        for i in failed:
            rows = list(basis)
            if i in basis:
                j = next(k for k in range(m) if k not in basis and valuation(basis[i][k], p) == 0)
                rows[rows.index(i)] = j
            result["omitting_minors"].append(dict(failed_row=i, rows=sorted(rows)))
        return result
    den = lcm(*(x.denominator for i in target for x in basis[i][m:]))
    witnesses = []
    for i in target:
        coefficients = [int(x*den) for x in basis[i][m:]]
        values = [sum(x*y for x, y in zip(r, coefficients)) for r in matrix]
        assert all(values[k] == (den if k == i else 0) for k in target)
        assert all(valuation(x, p) > valuation(den, p)
                   for k, x in enumerate(values) if k not in target)
        witnesses.append(dict(row=i, coefficients=coefficients, boundary=values))
    result.update(multiplier=den, exponent=valuation(den, p), witnesses=witnesses)
    return result


def determinant(a):
    if not a:
        return 1
    return sum((-1)**k * x * determinant([r[:k]+r[k+1:] for r in a[1:]])
               for k, x in enumerate(a[0]))


def by_minors(a, target, p):
    # Independent small-matrix reference. Enumerate minors in decreasing size.
    for r in range(min(len(a), len(a[0])), -1, -1):
        for columns in combinations(range(len(a[0])), r):
            vals = {}
            for rows in combinations(range(len(a)), r):
                d = determinant([[a[i][j] for j in columns] for i in rows])
                if d:
                    vals[rows] = valuation(d, p)
            if vals:
                best = min(vals.values())
                return (r, all(set(target) <= set(s) for s, v in vals.items() if v == best),
                        all(set(target) <= set(s) for s in vals))


def self_test():
    rng = random.Random(12129)
    cases = [([[1], [5]], [0], 5), ([[1], [5]], [0], 7),
             ([[1, 1], [1, 6]], [0, 1], 5), ([[], []], [1], 2),
             ([[0], [0]], [0], 3), ([[5, 0], [0, 5], [25, 50]], [0, 1], 5)]
    for _ in range(2500):
        m, n = rng.randint(1, 5), rng.randint(1, 5)
        p = rng.choice([2, 3, 5, 7, 11])
        a = [[rng.randint(-6, 6)*p**rng.randint(0, 2) for j in range(n)] for i in range(m)]
        cases.append((a, rng.sample(range(m), rng.randint(1, m)), p))
    for a, t, p in cases:
        out = test(a, t, p)
        assert (out["rank"], out["congruence"], out["exact_support"]) == by_minors(a, t, p), (a, t, p, out)
        if not out["congruence"]:
            def minor_val(rows):
                return valuation(determinant([[a[i][j] for j in out["basis_columns"]] for i in rows]), p)
            best = min(minor_val(rows) for rows in combinations(range(len(a)), out["rank"]))
            for cert in out["omitting_minors"]:
                assert cert["failed_row"] not in cert["rows"]
                assert minor_val(cert["rows"]) == best
    print(f"Passed {len(cases)} synthetic matrix tests against the minor criterion.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    if sys.argv[1] == "--self-test":
        self_test()
    else:
        data = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8-sig"))
        print(json.dumps(test(**data), indent=2))
