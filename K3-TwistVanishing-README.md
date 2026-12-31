# Vanishing on quadratic twists of K3 double planes

[English research draft](K3-TwistVanishing.pdf) · [Source and finite checks](K3-TwistVanishing.zip)

Fix a K3 double plane over the rationals with geometric Picard number one, eight real spheres, full symplectic image on the branch two-torsion, and the local conditions on p. 2. The input family uses [Branch descent](K3-BranchDescent.pdf) and [Two nodes](K3-TwoNodes.pdf).

## Results and hypotheses

- Pages 1–10 lower the residual dimension one prime at a time. For infinitely many actual quadratic twists, the discrete Selmer group on the orthogonal lattice vanishes at two and its dual compact group is free of rank two. The primes may be required to split the twist at any fixed finite set of places.
- Pages 11–16 and 18–20 add a smooth polarized model at two and use [the integral local calculation](K3-Coefficient.pdf). They prove vanishing with geometric Brauer coefficients for the selected twists. The full degree-two discrete Selmer group is elementary of rank n, with n the number of selected prime factors. The generators are explicit quadratic characters times half the line class.
- Page 17 assumes also the nonordinary special fiber. The primitive arithmetic exponent in the stated convention is 2n−1.

The vanishings concern first Selmer cohomology. They say nothing about vanishing of the Brauer group of a surface. The prime construction is existential. No explicit numerical twist or absolute leading coefficient is claimed. The comparison with a regulator determinant and the arithmetic at odd coefficient primes remain separate problems.

## Reproduction

Compile `K3-TwistVanishing.typ` in Typst 0.15 with Libertinus Serif. Run `python check_twist_vanishing.py` with Python 3.10 or later and assertions enabled. The script checks the finite linear algebra, including both lifts and their coinvariants. It does not compute the global Selmer groups. The earlier geometric and local drafts used as inputs remain subject to independent verification.
