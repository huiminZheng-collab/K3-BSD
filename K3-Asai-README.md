# An Asai factor of a K3 surface

English research draft. Sections 1–22 give an explicit critical rank-four transcendental motive and Sections 23–31 treat twists, base change and towers. Sections 32–38 return to full integral degree two and Sections 39–40 establish the analytic continuation and the pole order. The surface is a quadratic twist of the Kummer surface attached to the restriction of scalars of an elliptic curve over the field of discriminant −23. The two geometric elliptic factors are nonisogenous.

## Mathematical scope

* Theorem A determines the arithmetic side of a scalar compact determinant test under finiteness of the dual discrete Selmer group. The dyadic descent is independent of odd-primary finiteness. The local determinant calculation uses the preprint of Flach, Krause and Morin cited in the text.
* Theorems B and I give a rigorous interval for the normalized special value. Sections 39–40 verify the strip hypothesis of Section 19 by checking the residual condition of [Caraiani and Newton, Corollary 6.1.1 and Lemma 6.1.3](https://arxiv.org/pdf/2301.10509#page=90) and applying [Asai transfer and its cuspidality criterion](https://www.math.iitb.ac.in/~dprasad/jnt2012.pdf#page=4). The full degree-two function has pole order four at two. The interval around 175 proves neither exact equality nor that the odd-primary group has this order.
* Theorems C and E compare arithmetic terms for critical K3 motives with explicit hypotheses on splitting, ramification and finiteness. The real comparison needs no higher-cycle columns here. Neither theorem evaluates an arbitrary absolute transcendental leading term.
* Corollaries D and F propagate the vanishing at two. The tower statement allows nonabelian Galois groups of two-power order.
* Theorem G gives the full discrete group as the sum of the transcendental group and three divisor factors of orders 3, 9 and 3. The Brauer quotient by constants vanishes. Corollary H gives the candidate leading term in full degree two. The proposed order 14175 for the initial full group remains open.

This version has undergone internal adversarial checks. It is a working paper without independent peer review or a priority claim.

## Reproduction

Use a fresh directory. Tested with PARI/GP 2.15.4 and Python with python-flint 0.9.0. Keep Python assertions enabled. Typst 0.15 uses Libertinus Serif and New Computer Modern Math.

    typst compile K3-Asai.typ
    gp -fq asai_dyadic.gp
    gp -fq asai_fields.gp
    gp -fq asai_twist.gp
    gp -fq asai_coeff.gp
    python asai_contour.py

The dyadic script includes a slow unconditional class group check. Its group certification uses the same reduced field as the separate field calculation in the logs. For testing only the local square classes and the row and column ranks, call certificate(0) instead of certificate(1). That abbreviated run omits class group certification.

The coefficient script writes 2,400 blocks of 1,000 integers to asai_coeff.txt by appending. Do not reuse an existing coefficient file. The contour script requires that file in its own directory. It checks truncation, quadrature and Taylor errors. The contour can be recomputed without assuming analytic continuation. The tables of coefficients are generated on demand.

## Companion texts

The determinant normalizations and small-prime comparisons use [K3-Fifteen](https://github.com/huiminZheng-collab/K3-BSD/blob/85b8648cccce36256fe31af6b10bd52c906683d0/K3-Fifteen.pdf), [K3-Coefficient](https://github.com/huiminZheng-collab/K3-BSD/blob/85b8648cccce36256fe31af6b10bd52c906683d0/K3-Coefficient.pdf) and [K3-Semilinear](https://github.com/huiminZheng-collab/K3-BSD/blob/85b8648cccce36256fe31af6b10bd52c906683d0/K3-Semilinear.pdf). Section 30 uses K3-QuadraticOrders from the same release.
