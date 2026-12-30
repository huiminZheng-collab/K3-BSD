# Intermediate Tate–Shafarevich groups

An English research draft on changing the arithmetic of abelian varieties under isogeny, with a K3 application. It builds on [Realizing Selmer conditions by isogenies](https://github.com/huiminZheng-collab/K3-BSD/blob/c8d432d39177662fa0f0ee42625663349bba53aa/K3-Isogeny.pdf) and [K3 Selmer groups as torsion quotients](https://github.com/huiminZheng-collab/K3-BSD/blob/c8d432d39177662fa0f0ee42625663349bba53aa/K3-TorsionQuotients.pdf).

## Four results

* Theorem A (§§1, 10–14) treats the discrete transcendental Selmer group S of any K3 surface over a number field, at every prime. In a chain of auxiliary isogenies the two endpoint Tate–Shafarevich groups agree via the composite. At the intermediate step i the extra direct summand is S[p^(n−i)] / p^i S[p^n]. When both i and n−i are sufficiently large, this recovers S modulo its maximal divisible subgroup.
* Theorem B (§§2–9) bounds the dimension needed to realize arbitrary local conditions on finite free modules over Z/p^n. The second bound includes geometric torsion lifts for both Selmer groups and uses generators of those groups. The bounds are independent of the number of exceptional places.
* Theorem C (§§15–18) realizes any prescribed finite abelian group of exponent m as the entire extra direct summand between two isogenies with constant cyclic kernels of order m. The base number field and the abelian variety whose powers give the geometric isogeny class can be fixed in advance. The dimension may grow. The result controls the difference, leaving the common summand unspecified.

* Theorem D (§§21–22) shows that for the fixed geometric class of powers of y² = x³ − x, the dimension grows at least as a positive constant times p^n for fixed X, k and p. Even the coefficient embedding forces this bound.

Sections 19–20 and 23 analyze dual lift obstructions and the abelian BSD comparison. The argument gives no bound on the level required to recover the reduced group. It does not prove that S is finite or that the groups vanish for almost all primes. It does not prove a K3 leading-term formula. No assertion of priority or external peer review is made.

## Checks

The ZIP contains a self-contained Typst source, PDF, this guide, Python verification code and its output. Use Typst 0.15 with Libertinus Serif and New Computer Modern Math and Python 3.9 or newer with assertions enabled.

    typst compile K3-IntermediateSha.typ
    python check_intermediate_sha.py

The two examples verify the ray character input to Theorem C over the rationals. The other checks cover the lengths of the intermediate cyclic factors and of the kernels and cokernels of their transition maps. They do not compute the undisplayed common Tate–Shafarevich group, construct explicit equations for the auxiliary varieties or evaluate a global K3 Selmer group.
