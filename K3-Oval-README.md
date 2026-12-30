# Two regulator columns for quintic Kummer surfaces

English research draft following [Semilinear](https://github.com/huiminZheng-collab/K3-BSD/blob/cf958ddac000ebd3e829084123930f2e808c356a/K3-Semilinear.pdf). The PDF and the source and verification archive are named K3-Oval.pdf and K3-Oval.zip.

## Results and scope

Take the Kummer surface of the Jacobian of y² = x⁵ − a for a = 1 and 1/4. Write T for its untwisted transcendental degree-two motive.

* Theorem A gives higher Chow classes over the rationals, verifies the rational finite conditions at every coefficient prime and evaluates the determinant in a real regulator frame.
* Sections 8–18 give the CM Euler factors, period calculations, two rigorous numerical bounds, and the algebraic factors of the full L-function. The full poles at two have orders seven and four. The predicted exact determinant ratios 16000 and 50000 still require proof.
* Theorem B uses a dihedral extension, certified class groups and finite-level duality. At eleven the finite Selmer group for T(1) vanishes. For T(2) projection to one local character identifies the integral Selmer group with a free line.
* Theorem C proves that the classes of Theorem A generate those integral lines. The test uses a Poincaré line bundle on the special fiber at 23. In these frames the compact determinant exponent at eleven is zero.
* Theorem D gives a criterion using products in prime fields and a joint density formula under explicit residual nonvanishing hypotheses. The certificates prove primitivity for both cycles for all 166 primes below 1000 other than two and five. They do not compute the ranks at the other 165 primes.

The exact analytic identities, sufficiency of the simultaneous rational space of columns and the full integral formula remain open here. No priority or external peer review is claimed.

## Reproduction

Unpack K3-Oval.zip and work in its K3-Oval directory. Use ordinary Python assertions throughout.

1. Compile K3-Oval.typ with Typst 0.15.
2. Run `python check_oval.py` with Python 3.12 and python-flint 0.9.0. The Bessel enclosures can take several minutes. Compare the interval bounds to check_oval.log.
3. Run `gp -q -f -s 64000000 check_eleven.gp` with PARI/GP 2.15.4. Require both certified class-number blocks and the final PASS line, as in check_eleven.txt.
4. Run `python check_primitive.py` to generate the 166 data rows and header of primitive.csv. Run `python verify_primitive.py` to verify the supplied table by a separate point count. Both scripts use only the standard library.
5. SHA256SUMS covers the other files in this directory. The computations do not formally verify the comparison theorems or prove equalities from numerical proximity.
