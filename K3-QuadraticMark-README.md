# A quadratic regulator on a K3 double plane

[English draft](K3-QuadraticMark.pdf) · [Source and finite checks](K3-QuadraticMark.zip)

## Main conclusions

- **Fixed K3 surfaces, pp. 34–36.** Theorem F applies over any number field. For a fixed projective K3 surface of geometric Picard number ρ and suitable quadratic extensions ramified at n finite places, the two-torsion dimension in the corestriction kernel for first Selmer cohomology with geometric Brauer coefficients is at least (22−ρ)n−δ−u. The constants are defined on p. 34. This uses neither the double-plane construction nor any Selmer finiteness or analytic hypothesis. It concerns degree-one cohomology with the indicated coefficients.
- **Geometric Picard number one, pp. 1–17.** In a dense family of double planes we construct an integral regulator in a real quadratic sign component. A mod-two pairing proves primitivity after taking the quotient by base classes. Theorems B and C give a norm sequence and a quadratic residue test. The existence construction on p. 17 uses varying surfaces and fields.
- **Full and primitive sign terms, pp. 18–31.** Theorem D compares the integral Selmer groups including a unit-norm correction. The normalized analytic ratio is half the ordinary class number. Theorem E verifies the corresponding relative dyadic identity under finiteness of the primitive sign group. The individual twisted values use [OpenAI, Theorem 9.2 and Corollary 9.5](https://github.com/openai/math/tree/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026) as preprint input. The right limit of the quotient is independent of this input.
- **Examples, pp. 32–33.** A minimal local dimension at five and four real quadratic fields illustrate the corrections. These checks do not evaluate a primitive K3 L-value or determine the full Selmer group of a numerical surface.

The absolute primitive formula, including finiteness of the sign group, remains open here. This is a working paper. The double-plane results use the earlier research drafts [DP](K3-DoublePlane.pdf), [TN](K3-TwoNodes.pdf) and [LF](K3-Coefficient.pdf) as specified. The example at five also uses [branch descent](K3-BranchDescent.pdf). Those inputs remain subject to independent verification.

## Reproduction

Compile `K3-QuadraticMark.typ` using Typst 0.15 and Libertinus Serif. Run `python check_quadratic_mark.py` with Python 3.10 or later and assertions enabled. Run `gp -q -f check_mark_fields.gp` with PARI/GP. The bundle includes the checked output of each program.
