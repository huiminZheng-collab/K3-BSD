# Split and inert primes for K3 surfaces with complex multiplication

Two research drafts, December 2026. All results are proposed arguments for independent verification. No priority claim is made.

## Reading guide

1. [The split prime formula for singular K3 surfaces](K3-SplitCM.pdf) treats geometric Picard number 20 over a totally real field at unramified split primes of good reduction, p ≥ 5. It uses Hida's anticyclotomic main conjecture theorem, including the repair discussed in the bibliography. The two examples over Q(√2) have normalized values 5/56 and 24/79 in the basis of page 27. A separate ray class calculation checks the subgroups killed by five.
2. [Adjoint congruences and K3 periods](K3-AdjointCM.pdf) gives an inert-prime Selmer length formula using a fixed determinant cotangent module. Its Hecke interpretation uses Fujiwara's minimal deformation theorem. Pages 9–15 give a separate symmetric square formula, using the rank-zero and rank-one cases of the OpenAI BSD preprint for the arithmetic substitution. Pages 22–28 address the Gaussian family. For a = 23 over the rationals, the normalized transcendental value is 28/23 and the Selmer group at the inert prime 7 is cyclic of order seven. Theorem C does not use the BSD substitution.

The Gaussian examples over Q(√2) use two different tangent bases. Page 17 of the adjoint draft gives one quarter of the normalized value on page 27 of the split draft. The difference is a unit at every odd prime.

## Verification and scope

The [source and verification archive](K3-CM-Comparison.zip) contains standalone Typst sources, PDFs, reproducible calculations, logs and a SHA-256 manifest in each directory. See each README for prerequisites and the scope of the computations. The individual companion application on page 14 of the split paper is optional. Neither main result depends on that application.

The desired comparison over a general totally real field at inert primes remains open here. The Selmer groups are defined by local conditions on the geometric Brauer module. The manuscripts do not claim finiteness of the full arithmetic Brauer group or a solution for arbitrary K3 surfaces. Internal adversarial reviews and arithmetic checks do not replace external refereeing.
