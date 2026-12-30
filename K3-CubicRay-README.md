# Cubic fields and integral Kummer K3 groups

[English working paper](K3-CubicRay.pdf) · [Source and two PARI/GP certificates](K3-CubicRay.zip)

This working paper has passed internal adversarial checks. It has not undergone independent external peer review. No claim of priority is intended.

For E_d given by y² + y = d x³ over the rationals, take the Kummer surface X_d of E_d twisted by −3 in the first factor and E_1 in the second. The other model X′_d omits the quadratic twist. Write C_j for a cyclic group of order j.

## Main results

- **Theorem A** considers d equal to three times a product of n distinct primes congruent to −1 modulo nine. The strict kernel on the 3-primary geometric Brauer module of X_d is exactly the three-torsion in its discrete Bloch–Kato group. The subgroup of three-torsion classes divisible by three within that Selmer group is computed by characters of the class group of the pure cubic field of radicand d modulo the specified ramified primes. The geometric Brauer coefficient groups in degree one with the finite conditions are C_9 at d = 51 and C_9 ⊕ C_9 at 4539 and 5457.
- **Theorem B** gives the complete discrete Selmer groups on the whole H²(1) tensored with ℚ₃/ℤ₃ for both models at four parameters, and the structure up to one exponent for 1590. For example at 4539 the groups have orders 3^13 and 3^14. The class groups of the exceptional curve orbits contribute 3^8 in both.
- **Theorem C** shows that for the family of Theorem A the ratio of the second order to the first is either one or three. Multiplying it by the index on the global free part for the dual tensor lattices gives three. This last theorem does not include 1590.

These are individual integral factors. They do not establish the absolute leading-term formula for a general K3 surface.

## Related inputs

- [The finite line at three](https://github.com/huiminZheng-collab/K3-BSD/blob/7f2523e87474a4f52b3eabe6cb7d65196090f91b/K3-CubicRay.pdf) supplies the local Bloch–Kato line and the reciprocity calculation. The present paper uses its local theorem throughout.
- [Higher descent](https://github.com/huiminZheng-collab/K3-BSD/blob/2178f8b48f82444a7e482b6438cbde7026b2ce24/K3-HigherDescent.pdf) explains a related augmentation-lattice calculation. The action correction in the present §6 is specific to the K3 representation.

## Verification

Extract the archive and run with PARI/GP (tested with version 2.15.4).

    gp -f -q cubic_ray.gp
    gp -f -q orbit_cert.gp

Expect the final messages “Three ray tests passed.” and “Five orbit certificates passed.” and zero exit codes. The first program verifies the Smith invariants in §7. The second certifies the three-primary parts in §§13–15 using cubic subfields, exact unit identities, ideal comparisons and independent reduction tests in degree nine. The computations support the stated finite calculations. They do not certify the cohomological arguments.

The paper compiles with Typst 0.15, Libertinus Serif and New Computer Modern Math.

    typst compile K3-CubicRay.typ
