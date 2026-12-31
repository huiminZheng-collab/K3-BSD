# Quadratic statistics for geometric Brauer coefficients

[English draft](K3-QuadraticStatistics.pdf) · [Source and checks](K3-QuadraticStatistics.zip)

For a fixed projective K3 surface over a number field, consider the degree-one Selmer group Z with discrete coefficients in the geometric Brauer group at two. Its two-torsion is the object of the distribution results.

- **Theorem A** gives a uniform bounded-error formula for all quadratic extensions. The exact identity for nonempty tame ramification outside a fixed finite set is on p. 5.
- **Theorem B** gives a normal limit and integer size moments. With full symplectic action in the geometric Picard rank one double-plane case, the mean of the size of Z[2] is asymptotic to a positive constant times the cube of the logarithm of the cutoff on the discriminant norm. The second moment has exponent 23. These statements apply to a fixed surface.
- **Theorem C**, pp. 15–17, gives the doubled group and its elementary divisors on a density-one set under the two cyclic-cohomology hypotheses on p. 6. The sign Selmer group remains an input. No finiteness is assumed for these three theorems.
- Pages 18–20 give a relative arithmetic identity, followed by a period comparison conditional on finiteness and compatible motivic bases. Use of the OpenAI analytic preprint is confined to regularity and nonvanishing of individual good-factor values on p. 20.

No absolute primitive leading coefficient or general finiteness theorem is claimed. This draft does not bound the size of the Brauer group of the surface over the quadratic field.

## Reproduction

Compile `K3-QuadraticStatistics.typ` in Typst 0.15 with Libertinus Serif. Run `python check_quadratic_statistics.py` using Python 3.10 or later with assertions enabled. The program checks exact finite group counts in the symplectic example. It does not compute Selmer groups of numerical K3 surfaces.
