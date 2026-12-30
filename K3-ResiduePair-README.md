# K3 divisors, Brauer weights and integral residue relations

Two English research drafts, December 2026. Read [A divisor test for K3 Selmer groups](K3-DivisorTests.pdf) first and then [Brauer weights for K3 residue relations](K3-BrauerWeights.pdf). Both use the Picard rank one double planes over the rationals and the Galois image inputs of [Auxiliary primes for K3 Selmer groups, Theorem D](https://github.com/huiminZheng-collab/K3-BSD/blob/aa6b81c22b67820170d634113bb447531906bcc1/K3-Auxiliary.pdf#page=22). All claims depend on the indicated companion results and require independent peer review.

## What is proved in the drafts

- The first note counts integral lifts of a generator of the new divisor line on a reduction of arithmetic Picard rank two. It gives a common test at all coefficients other than the residue characteristic and treats the implication from actual higher Chow boundaries.
- The second uses the positive square root of the order of the finite-field Brauer group as a weight. Artin–Tate determines the norm of the resulting vector, leaving only signs in a conditional count. Dividing a tuple of weights by its gcd ensures a primitive entry at every coefficient. Theorem B computes an exact sign average for integral cohomological lifts, allowing the signs to vary across coefficients.
- Theorems A and C give implications of positive upper density of actual higher Chow relations with controlled support. With varying common multiplier, each dual discrete Selmer group is finite and the map from the direct sum of the specified primary boundary torsion groups to the direct sum of the Pontryagin duals has finite cokernel. For pairs, an upper density of at least 0.538 suffices for surjectivity. Section 16 recovers the group from finite support under the stated regulator hypothesis. A fixed multiplier gives finiteness of the whole discrete direct sum already at positive upper density.
- Sections 17–21 give the residual orthogonal image and the distribution of the ranks of the finite-field Brauer groups at one or several coefficients, including two. These statements do not require existence of global lifts. Sections 22–24 isolate a large-prime obstruction for unweighted pairs.

## Limits

The positive-density hypotheses on actual cycles remain open here. The value 0.538 is a sufficient threshold. The actual frequency is unknown. The geometric lifting problem is stronger than the sign-averaged cohomological one. The drafts do not prove finiteness of the full arithmetic Brauer group over a number field, the required general Selmer finiteness, or an analytic leading-term formula. No priority claim is made.

## Reproducibility

K3-ResiduePair.zip contains both PDFs, standalone Typst sources, this file, two Python scripts with expected logs, and SHA256SUMS. Use Typst 0.15 and Python 3.10 or later with assertions enabled.

- `python check_divisor_tests.py` checks finite character orders, pair collisions and determinant tests.
- `python check_brauer_weights.py` checks primitive sign averages, enumerates small orthogonal groups, and verifies the rank distributions, signed moments and threshold with exact fractions.

These finite calculations do not construct any global cycle or compute a number-field Selmer group.
