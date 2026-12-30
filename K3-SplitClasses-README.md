# Selmer groups of K3 surfaces and Calabi–Yau threefolds

[English manuscript](K3-SplitClasses.pdf) · [Source and computational checks](K3-SplitClasses.zip)

This research draft has undergone internal checks. No external peer review or claim of priority is implied.

- **K3 surfaces, §§1–11.** For each of 13, 17 and 19, twists of a fixed non-Kummer surface over the rationals give arbitrarily large elementary abelian direct summands in two reduced Selmer groups. The strict kernels on the geometric Brauer module and full cohomology differ. See [Inertia bounds](https://github.com/huiminZheng-collab/K3-BSD/blob/3451745fb936a675c6f9ffec0272cb216ca5203b/K3-InertiaBounds.pdf).
- **Rigid threefolds, §§12–23.** Two families of Beauville threefolds have discrete 3-primary Selmer groups of coranks zero and one. In either family the finite quotient can be (Z/3)^n for every positive even n. The examples 2703 and 8109 have analytic orders zero and one, and finite quotients of order nine.
- **Exact values, §§24–28.** After the period normalization of §28, the ratio of the central values for 2703 and 3 is (174/901)^2. Its valuation at three agrees with the change of the direct compact determinant exponent. See [Integral monodromy](https://github.com/huiminZheng-collab/K3-BSD/blob/7c27b99a279c29529c184343cc033fc674654814/K3-VanishingPlane.pdf).

The relative calculation leaves the absolute integral normalization at three and other coefficient primes open. The general K3 leading term and a cycle-height formula for the rank-one example remain open here.

## Reproduction

Use Python 3.10 or later with assertions enabled and python-flint 0.9.0.

    python split_classes.py

The script checks four analytic rows, the tails, the finite-field calculation at 53 and the integer certificates in §27. The mathematical arguments are separate. Compile with Typst 0.15.2, Libertinus Serif and New Computer Modern Math.

    typst compile K3-SplitClasses.typ
