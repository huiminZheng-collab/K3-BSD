# Artin twists and prescribed K3 Selmer groups

English working paper. The arithmetic results in §§12–17 and §§19–27 do not require the scalar special-value formula. The individual Artin valuations and the valuation in §28 are conditional on the inputs of §2.

## One surface, all finite abelian seven-groups

On X given by w² = 3(x⁶ + y⁶) − z⁶ over Q, let Y be the degree-one Bloch–Kato Selmer group for the seven-primary geometric Brauer module with the image convention on discrete coefficients. For every n ≥ 1 and every finite abelian group B killed by 7^n, §12 constructs infinitely many cyclic extensions of Q of degree 7^n with Y isomorphic to B and trivial Galois action. Every nontrivial character twist through that extension has vanishing discrete Selmer group. This includes groups with unequal elementary divisors and a single factor of largest order.

* Sections 19–21 specify a degree-49 subfield of a cyclotomic field using the five primes 197, 491, 883, 3823 and 20287. Its group is Z/49 ⊕ Z/7. The unique degree-seven subfield has group Z/7. The proof uses a principal prime in a sextic field to exclude the forbidden local slope.
* Sections 26–28 determine the rational Picard representation from twelve point counts and express the divisor contribution by ordinary zeta residues. The pole at 2 has order three. For this specified degree-49 field the normalized relative leading coefficient of §28 has seven-adic valuation three under §2.
* For arbitrary projective K3 surfaces, §§22–25 add prescribed shorter factors in a single cyclic extension while retaining the bottom degree-p field and the integral module types. This result concerns sufficiently large primes, retains the old group and uses [Cyclic descent with endomorphisms](https://github.com/huiminZheng-collab/K3-BSD/blob/feba8d6bd45a2316a4f190a898a9aaf6aed10918/K3-EndomorphismDescent.pdf).

## Conditional transfer

Sections 1–9 start from scalar formulas and CM realizations over every intermediate field in the setting of [The split prime formula for singular K3 surfaces](https://github.com/huiminZheng-collab/K3-BSD/blob/feba8d6bd45a2316a4f190a898a9aaf6aed10918/K3-SplitCM.pdf). They give individual valuations for Artin twists with one prime above p in the character field. A ramified local correction explains the positive valuations even in examples where the discrete twists vanish. The statement is restricted to the hypotheses of §1.

The Selmer group here is distinct from the arithmetic Brauer group modulo constants and the everywhere locally trivial kernel. This work does not establish the full leading-term identity for general K3 surfaces or determine the previously unknown Selmer group over the original number field. Internal adversarial checks do not replace independent refereeing. No priority claim is made.

## Reproduction

Extract the ZIP and use Typst 0.15 with Libertinus Serif and New Computer Modern Math and Python 3.9 or later with assertions enabled.

    typst compile K3-ArtinDescent.typ
    python check_artin_descent.py
    python verify_cyclic.py

The first script checks the residue symbols, the prime of norm 197², local unit values, the finite counting identities, the twelve point counts and the permutation character. The second checks finite inputs for the base field in the earlier [Cyclic descent paper](https://github.com/huiminZheng-collab/K3-BSD/blob/feba8d6bd45a2316a4f190a898a9aaf6aed10918/K3-Cyclic.pdf#page=15). The checks directory contains sample output. No numerical special-value evaluation or computer verification of the cohomological arguments is claimed.
