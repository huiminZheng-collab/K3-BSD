# Cofactors and higher regulators for a Kummer surface

[English manuscript](K3-Cofactor.pdf) · [Source, scripts and check logs](K3-Cofactor.zip)

A research draft for independent verification. It concerns the mixed summand of the Kummer surface attached to X₀(11) × X₀(15) at p = 23. The earlier [cyclic extension draft](https://github.com/huiminZheng-collab/K3-BSD/blob/5a246ed47446c42be8a53ed2c0a62c137823f5c4/K3-TamePowers.pdf) supplies the base calculation and the real comparison. Pages 3 and 18 specify those dependencies. See also the [earlier source bundle](https://github.com/huiminZheng-collab/K3-BSD/blob/5a246ed47446c42be8a53ed2c0a62c137823f5c4/K3-Regulators-Descent.zip).

## Reading guide

- **A, pp. 1–16.** Compare the exact-conductor class with all maximal minors. A row-space argument treats nonsemisimple Frobenius. For a fixed character, nonvanishing of the integral class and finiteness of the dual Selmer group are equivalent. The index in the finite case includes the local second cohomology lengths.
- **B, pp. 17–21.** Assemble primitive conductors over an abelian 23-extension of the rationals splitting 2, 3, 5, 7, 11 and 23. The integral comparison requires finite dual Selmer group. Orbit multiplicities are φ(q), including multiplicity one for the trivial character.
- **C and D, pp. 22–29.** Force finiteness in examples with arbitrarily large residual defect, or vary the higher digits of a given character at additional primes. The latter assertion changes the field.
- **E, pp. 30–37.** Prescribe the elementary divisors of a faithful twist within the stated range and compute the integral dual module over the entire cyclic field. At degree 529 the illustrated family gives lengths 1 for the faithful dual and 1174 for the field dual. The corresponding class indices have lengths 1197 and 2256. This is an existence calculation without an explicit conductor.

The paper does not prove finiteness for every fixed character, identify the entire motivic lattice or establish an exact BSD formula for general K3 surfaces. It concerns a Selmer group of the geometric Brauer module. The full arithmetic Brauer group is a different object.

## Reproduction

Compile `K3-Cofactor.typ` with Typst 0.15 and Libertinus Serif. Run `python check_cofactor.py` with Python 3.10 or later. It tests finite linear algebra, interpolation, differences and numerical formulas. The companion `check_growth.py` and `check_relative_regulator.py` test earlier auxiliary calculations. The specialization check `verify_47.py` uses python-flint 0.9.0. All four scripts must run with assertions enabled. Their outputs are in `checks/`. These tests do not prove the arithmetic theorems or replace independent review.
