# Prescribed supports and a density test for K3 surfaces

Two English research drafts, December 2026.

## Prescribing supports of two higher cycles on a K3 surface

[K3-Prescribed.pdf](K3-Prescribed.pdf) constructs a family of double planes over the rationals of geometric Picard rank one. Choose two nonempty finite sets of sufficiently large primes, allowing overlap. The two cycles have the prescribed supports after projecting off the polarization. At an overlap their boundaries generate the two new divisor directions over the residue field. Theorem B includes the matching coefficient prime. Sections 16 and 17 give a proof of the integral comparison needed here from Sato's results for good reduction in residue characteristic at least five.

For two singleton sets the global classes split off the entire relaxed quotient at those places. For longer lists they yield two equations. This is an existence theorem in which the surface varies with the lists. It gives no effective threshold. Sections 19 to 21 apply the height estimates of Tayou to a fixed degree-two polarized surface of geometric Picard rank one and give a lower bound for the degree needed at almost all primes. Section 22 links the family to the second paper. Sections 23 and 24 check the uniform estimates using a sum grouped by integral pairing at a type-III cusp.

## One divisor direction for K3 surfaces with real multiplication

[K3-OneDirection.pdf](K3-OneDirection.pdf) studies a fixed surface. With totally real endomorphisms and odd relative dimension it gives a density criterion for rational dual Selmer vanishing and an eventual exact ratio for finite-precision tests. The general statement uses one finite extension of the number field. Section 11 treats the scalar case over the original number field. The rational action on new divisors is developed in [Real Multiplication](K3-RealMultiplication.pdf). The prior example at three is in [Split Line](K3-SplitLine.pdf).

The first construction does not provide the positive-density hypothesis on one fixed surface required by the second. Neither paper claims a full leading coefficient formula, general Selmer vanishing or priority. These are research drafts for independent verification.

## Reproducing the checks

K3-SupportPair.zip includes both PDFs, standalone Typst 0.15 sources, standard-library Python programs with logs, this README and SHA256SUMS. Use Python 3.10 or later with assertions enabled.

- Run `python check_prescribed.py` for all 33,933 unit pairs at primes through 73. It performs exact row reduction and can take several minutes.
- Run `python check_one_direction.py` for finite lattice examples of the density calculation.

The programs do not verify the geometric monodromy, comparison theorems or the analytic estimates. They do not compute a global Selmer group.
