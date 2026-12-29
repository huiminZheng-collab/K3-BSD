# Realizing Selmer conditions by isogenies

[English research draft](K3-Isogeny.pdf) · [Typst source](K3-Isogeny.typ) · [Finite algebra checks](check_isogeny.py)

This draft studies a finite Galois module over a number field with arbitrary subgroups of local degree-one cohomology at finitely many places and the unramified conditions elsewhere.

- Theorem A constructs an isogeny with precisely those local Kummer images. Both its Selmer group and the dual Selmer group admit rational torsion representatives simultaneously. The varieties are isogenous over the ground field to products of Weil restrictions of powers of the elliptic curve given by y² = x³ − x.
- Sections 5–9 give the forward construction without first finding the global Selmer subgroup. The simultaneous proof in sections 10–11 uses global generators. Section 12 treats the induced maps on the Mordell–Weil groups modulo torsion and on the Tate–Shafarevich groups.
- Theorem B expresses a finite-level Selmer order for the geometric Brauer module of any K3 surface over a number field as a ratio of rational torsion orders. Sections 14–15 include the invariant correction, all primes and a chain of any prescribed finite length. Section 17 gives an alternative in terms of a finite Galois group.

The dimensions and fields in these constructions depend on the level. A repeated torsion order on the finite chain would establish finiteness of the discrete Selmer group. The draft gives no bound ensuring such a repetition. It does not establish an exact leading coefficient formula for general K3 surfaces. The abelian BSD comparison in section 16 is separate from the two theorems.

## Verification

Run `python check_isogeny.py` with Python 3.10 or later and assertions enabled. The script uses only the standard library. It checks 136,104 pairs of group elements in cocycle calculations, 203 finite fixed-group models and 27,648 successive ratios. These are tests of finite algebra, not computations on K3 surfaces.

Build a reading copy with `typst compile K3-Isogeny.typ rebuilt.pdf` using Typst 0.15, Libertinus Serif and New Computer Modern Math.

This is an AI-assisted research draft for independent mathematical review. No priority claim is made.
