# An integral formula from CM characters

[English research draft](K3-CMCharacters.pdf) · [Typst source](K3-CMCharacters.typ) · [Arithmetic checks](check_cmcharacters.py)

Let X be a K3 surface over a number field F with geometric Picard number twenty. Write T for the untwisted transcendental plane, K for its imaginary quadratic Hodge endomorphism field and H for the compositum FK.

The draft gives an argument for an exact scalar leading coefficient at 2 under the hypothesis that the induction from H to K of the transcendental representation at one prime has abelian image. The hypothesis is automatic over the rational numbers. Page 20 gives an equivalent test using a finite extension. It can fail for a quadratic twist even when H is abelian over K.

- Pages 2–5 fix the ordinary compact-support determinant, including the real places, and give quadratic descent.
- Pages 6–16 use a simultaneous decomposition by algebraic correspondences, Kato's explicit reciprocity law and the individual character main conjecture for imaginary quadratic fields. The argument keeps both trace duals in coefficient fields larger than K.
- Pages 17–18 describe the finite groups, local indices and divisor factor. The statement uses every finite Euler factor.
- Pages 19–25 include a CM self-product over a nonnormal cubic field with pole order 13, the twist failing the test, and an elliptic K3 surface over the rationals with pole order 18.

This AI-assisted draft is intended for independent mathematical scrutiny. It makes no priority claim. The general leading-term conjecture for K3 surfaces remains open here.

## Reproducing the checks

Run `python check_cmcharacters.py` with Python 3.9 or later and assertions enabled. Only the standard library is needed. The checks cover finite algebra and the explicit examples. They do not evaluate the global Selmer orders or certify the proof.

Use `typst compile K3-CMCharacters.typ rebuilt.pdf` with Typst 0.15, Libertinus Serif and New Computer Modern Math to build a reading copy.

