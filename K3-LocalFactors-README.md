# K3 double planes and integral local factors

Two English research drafts for independent review. December 2026.

## Reading order

1. [Two regulator classes on a K3 double plane](K3-TwoNodes.pdf) (20 pages). Read with [the earlier double-plane construction](K3-DoublePlane.pdf). Sections 10–13 vary the marked configuration to obtain a Zariski-dense set in the 19-dimensional degree-two moduli space. The surfaces are defined over Q and have geometric Picard number one. The two real regulator images span the target. Integral primitivity in Selmer cohomology is simultaneous for any prescribed finite list of primes, with the surface allowed to depend on that list. Sections 14–20 address Brauer invariants, dual torsion and inertia at primes distinct from the coefficient prime.
2. [Integral local factors for K3 surfaces](K3-Coefficient.pdf) (24 pages). Theorems 1 and 2 concern smooth projective K3 models over local integer rings. Section 2 fixes the Euler and lattice conventions. For the double planes above the normalized exponent for the quotient by the polarization is zero at the good polarized models, including at two. Over ramified fields a discriminant term is necessary. The remaining degree-four torsion vanishes when the absolute ramification index is less than p minus one. Theorem 3 treats several model divisors, including possible nonsaturation at specialization. Section 23 uses an integral Bockstein, which can require higher precision than its source.

## What is left open

These calculations do not prove a global leading-value formula. In particular, two independent Selmer classes need not exhaust the global group. The integral comparison at the coefficient prime for a singular model is outside the hypotheses of the second note. The unramified dyadic criterion can have a remaining transgression in the ordinary case. There is no general evaluation here of the corresponding finite group for arbitrary large ramification.

For the second cohomology of a surface over a number field in the usual motivic normalization, the predicted pole at s = 2 is distinct from the symmetry center s = 3/2. The arithmetic Brauer group of a surface with a rational point contains the infinite group of constants. Its quotient by constants does not replace the full degree-one dual Selmer group.

## Reproducing the checks

Download [the source and verification archive](K3-LocalFactors.zip). It contains the two notes, their Typst sources, the earlier companion note, three Python scripts and their reference logs. Typst 0.15 was used for compilation. The scripts require Python 3, with NumPy and SymPy for the double-plane checks. Run with assertions enabled.

- `python check_twonodes.py` checks polynomial identities and local choices.
- `python check_two_frobenius.py` checks the residue model, counts points and reconstructs Frobenius determinants.
- `python check_coefficient.py` tests the tame congruences and finite lattice identities. It also includes negative controls for saturation and Bockstein precision.

The computational checks cover the indicated steps only. The manuscripts have undergone internal adversarial review. They have not been independently peer reviewed and no claim of priority is made.
