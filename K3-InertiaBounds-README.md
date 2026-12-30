# Sharp inertia bounds for K3 surfaces

[English draft](K3-InertiaBounds.pdf) · [Source and exact checks](K3-InertiaBounds.zip)

For a K3 surface with finite inertia on second cohomology, the largest possible prime away from residue characteristic in the full local factor is 11. The perpendicular to divisors and the quotient by divisors reach 19. Sections 1–9 give the optimal primewise exponents, an extension to infinite inertia using a specified Kuga–Satake variety and explicit examples.

Sections 10–19 treat twists of three non-Kummer K3 surfaces over the rationals. For each of 13, 17 and 19, Theorem F gives a family for which the kernel of localization in first cohomology of the geometric Brauer module at that prime is exactly an elementary abelian group of any prescribed positive rank. The arithmetic Brauer group modulo constants has trivial primary part at the same prime. The proof also compares the integral determinants for the two transcendental lattices. The large strict group need not give the order of the quotient of a Selmer group by its maximal divisible subgroup. The full leading term remains open.

This is a research draft without external peer review or a priority claim. It uses [Integral monodromy on K3 surfaces](https://github.com/huiminZheng-collab/K3-BSD/blob/7c27b99a279c29529c184343cc033fc674654814/K3-VanishingPlane.pdf). The geometric classification and the relation with fixed curves are credited in §§6–7.

## Verification

Run Python 3.10 or later with assertions enabled. Only the standard library is needed.

    python inertia_bounds.py

The tests cover the numerical lattice table, all twelve possible semilinear Frobenius matrices in the example at 131, weights of the three equations, Bernoulli numerators and the linear terms at the coefficient prime. They do not check the global proof. Compile the self-contained source with Typst 0.15, Libertinus Serif and New Computer Modern Math.
