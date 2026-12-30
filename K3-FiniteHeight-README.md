# Finite height and the square modulus

This English working note builds on [Descent on the isotropic cone](https://github.com/huiminZheng-collab/K3-BSD/blob/81c614409d1047773846c01a9e5598ae97fdde9e/K3-ConeDescent.pdf). At finite-height good reduction over an unramified local field it gives a square modulus at level one and a formal Kummer test at every level under the integral splitting assumptions. It also proves a density statement over rational primes and gives explicit Picard-rank-one surfaces.

## Reading guide

* Sections 1–9 prove the local conductor test, including the effect of the unipotent part of inertia. The distinction between level one and higher powers is essential.
* Sections 10–12 prove that under the global image hypotheses, every place above p has finite-height good reduction for a set of rational primes of natural density one.
* Sections 13–14 use a quartic of geometric Picard rank one with height two at 23.
* Sections 15–19 allow simultaneous height two at any prescribed finite set of primes at least five. The first example at 23 and the simultaneous examples use different reductions.
* Sections 20–25 give a Hilbert specialization ensuring the global descent criteria at every member of a prescribed finite set of primes at least 23. This is an existence theorem for other quartics. It does not claim those global image conditions for the two equations on page 19.
* Sections 26–31 give the test modulo every power of p. The kernel after restriction to the torsion field is identified explicitly and shown to consist of finite classes using finite flat models. See [Nekovář, Appendix A](https://webusers.imj-prg.fr/~jan.nekovar/pu/level.pdf#page=41) for the comparison theorem.
* Sections 32–34 explain how to work with one global character and one open coordinate, and how to use Frobenius to shorten the local candidate list. Over Q_p the last list has at most p^n entries at level n. This is a size bound on a local list. The computational cost of forming the fields is separate.

The note concerns the arithmetic side of a leading-term problem. It does not assert finite support, a Selmer order at a particular prime, or a general leading-term equality. A density-one set of applicability does not identify all primes for a fixed surface. The proof has undergone internal adversarial review. Independent specialist review and priority assessment remain open.

## Reproduction

Compile with Typst 0.15 and the Libertinus Serif and New Computer Modern Math fonts. Use Python 3 with assertions enabled. The first program uses the standard library. The last two were tested with python-flint 0.9.0.

    typst compile K3-FiniteHeight.typ
    python check_height23.py
    python check_charts23.py
    python check_height_family.py

The checks directory contains the three program outputs. In the family table each row gives p, two short Weierstrass coefficient pairs, the two point counts on the quartic, the two traces and the second elementary symmetric function. In these equations the elliptic curves are used to specify finite-field models. The characteristic-zero K3 surfaces have geometric Picard rank one.
