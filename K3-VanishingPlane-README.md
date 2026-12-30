# Integral monodromy on K3 surfaces

[English draft](K3-VanishingPlane.pdf) · [Typst source and checks](K3-VanishingPlane.zip)

For unipotent inertia on K3 cohomology, the paper relates the elementary divisors of a specified regular Kuga–Satake variety to the integral content of K3 monodromy. The geometric component group has to be padded to toric rank. Its rational point count alone does not determine the answer.

A two-dimensional calculation then compares local factors for full cohomology, the perpendicular to divisors and the quotient by divisors. It works at coefficient two away from residue characteristic two. The two transcendental factors can differ by unbounded prime powers. On one fixed surface the change away from two is exactly offset by the other determinants.

The final application computes the transcendental arithmetic exponent at five in fixed rational frames for a different Kummer surface of Picard number 17, using [the earlier Selmer descent](https://github.com/huiminZheng-collab/K3-BSD/blob/5931838b1e3909754d3357b29c310391bc76c35a/K3-FiveDescent.pdf). It leaves the analytic leading coefficient and the all-prime identity open. This is a research draft without a priority claim or external peer review.

## Verification

Use Python 3.10 or later with assertions enabled. No third-party packages are required.

    python plane_check.py

The checks include a dyadic shear, 1,392 comparisons of the two Frobenius tests, the local matrices for isogenous products, the exterior squares at the three bad primes and independent point counts over F5 and F25. These finite tests do not certify the geometric or global arguments. For the input descent see the [companion archive](https://github.com/huiminZheng-collab/K3-BSD/blob/5931838b1e3909754d3357b29c310391bc76c35a/K3-FiveDescent.zip). Compile K3-VanishingPlane.typ with Typst 0.15, Libertinus Serif and New Computer Modern Math.
