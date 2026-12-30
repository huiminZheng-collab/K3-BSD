# Two Selmer classes without complex multiplication

English research draft on K3 surfaces over the rationals. Theorems A and B begin on pages 10 and 22. The real and étale conventions and some proofs used by reference are in [Oval](https://github.com/huiminZheng-collab/K3-BSD/blob/4063a2428ce3a4b7def9e9e6c45f0980633c0249/K3-Oval.pdf) and [Semilinear](https://github.com/huiminZheng-collab/K3-BSD/blob/cf958ddac000ebd3e829084123930f2e808c356a/K3-Semilinear.pdf).

## Scope

For h = 2x − 1 and h = x² + x − 1 take the Kummer surface of the Jacobian of y² = x⁵ − h². Both Jacobians have geometric endomorphism ring Z. Each K3 surface has geometric Picard number 17 and transcendental rank 5.

* On each surface two explicit higher Chow classes span the real regulator target. Their projected étale realizations satisfy the rational Bloch–Kato finite conditions at every prime.
* At all 167 odd coefficient primes below 1000 the two classes span a free direct summand of rank two in the integral finite Selmer group of the transcendental part twisted twice. This includes the nodal residue characteristic and the coefficient five.
* Theorem B gives the absolute determinant for the chosen columns in specified rational bases. It equals 40π I₀₀ |Δ| / det M. The two certified intervals lie within (542.246387, 542.246393) and (562.888968, 562.888972).
* The full degree-two L-function has a pole of order six at two. Section 21 separates the positive transcendental value from the zeta residues.
* Sections 1–9 give a separate construction with varying parameters. The integral lower bounds there concern unrestricted cohomology.

The work leaves open a Selmer upper bound, the exact regulator to L-value ratio and the general K3 leading-term conjecture. The checks below cover the explicit computations. They do not formally verify the mathematical proof. No priority or external peer review is claimed.

## Reproduction

Unpack K3-TwoSelmer.zip. In its K3-TwoSelmer directory use Python 3.12 with assertions enabled. Only the fourth script requires an external package.

1. Run `python check_two_symbols.py` for the arithmetic in Sections 2–6.
2. Run `python selmer_rows.py` and compare standard output to selmer_rows.csv. Each of the 334 records contains two auxiliary primes and the two evaluations and relative exponent for each prime.
3. Run `python check_selmer.py` for a separate verification by quadratic characters, including all 668 auxiliary evaluations, the branch quartics and the node and determinant tests.
4. Run `python frame_real.py` with python-flint 0.9.0. Compare the certified bounds in frame_real.log. This can take a few minutes.
5. Compile K3-TwoSelmer.typ with Typst 0.15 to reproduce the text. SHA256SUMS covers the remaining files in this directory.
