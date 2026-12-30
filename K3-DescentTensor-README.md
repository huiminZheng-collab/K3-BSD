# Semilinear descent and boundary tensors for K3 surfaces

Two English research drafts, December 2026. The archive contains both papers, their sources, finite checks and logs. These results leave the general leading-term conjecture open.

## Descent along the endomorphism field of a K3 surface

[K3-Semilinear.pdf](K3-Semilinear.pdf) has three parts.

- Sections 1–14 transfer the scalar leading-term test for the transcendental factor between a number field and intermediate fields of the extension obtained by adjoining the Hodge endomorphism field. The test uses the simultaneous image of the regulators. For surface classes the argument applies when the endomorphisms are algebraic, including CM. A second source uses classes on an abelian square projected in realizations. Its transfer does not require algebraicity of the Kuga–Satake map. The paper distinguishes the two sources. The extension may be trivial.
- Sections 15–17 bound the kernel and cokernel of integral Selmer descent by the relative different. Section 26 computes a nonzero kernel.
- Sections 18–32 compute the arithmetic Brauer group modulo constants of the Kummer surface of the Jacobian of y² = x⁵ − a for all nonzero rational a. Over the rationals it is cyclic of order five if 4a is a fifth power and trivial otherwise. Theorem D also covers the real quadratic subfield and the fifth cyclotomic field itself. The group of geometric invariants in compact degree three can be different.

The explicit example has a nonempty real regulator target. The manuscript does not supply the missing comparison column or prove the absolute analytic identity.

## Boundary tensors and Selmer dimensions on K3 surfaces

[K3-BoundaryTensor.pdf](K3-BoundaryTensor.pdf) continues [One Direction](K3-OneDirection.pdf). It gives lower bounds on the variation of tensors attached to new divisors on one fixed surface under the real multiplication and odd relative dimension hypotheses. Theorem B gives a restriction injection for every projective K3 surface with the fixed finite list of auxiliary abelian varieties described there. The positive-density hypothesis for vanishing remains unproved.

## Reproduction

Use Typst 0.15 for each standalone source. Run the standard-library Python scripts with Python 3.10 or later and assertions enabled.

- `python check_semilinear.py` checks discriminants, the mod-five exterior square calculation, the two norm rows and 3,840 finite-field triples.
- `python check_boundary_tensor.py` checks square lists, trace tests and small Gram matrices.

The scripts check finite claims only. These are research drafts for independent verification. No priority or external peer review is claimed.
