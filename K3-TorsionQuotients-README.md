# K3 Selmer groups as torsion quotients

This working paper concerns the discrete Bloch–Kato Selmer group of the transcendental lattice T_p Br(X̄) over a number field. For any fixed K3 surface and all sufficiently large coefficient primes with good reduction of finite height at each place over p, one auxiliary abelian variety over the original field realizes all levels through a prescribed n. The proof uses [Finite height and the square modulus](https://github.com/huiminZheng-collab/K3-BSD/blob/main/K3-TorsionQuotients.pdf).

## Reading guide

* Sections 1–10 construct isogenies with specified local kernels for a class of finite Galois modules. A further construction makes every global Selmer class come from rational torsion.
* Sections 11–15 verify the hypotheses for K3 surfaces and identify the lower levels including local invariants. No geometric product or large monodromy hypothesis is imposed in Theorem A.
* Sections 16–22 bound the dimension of a modified source by a constant depending on k and X times n p^((2d+3)n), with d the transcendental rank. The source may be taken geometrically isogenous to a power of one CM elliptic curve depending on p. The surface itself need not be of CM type.
* Sections 23–28 use the example of [Odd descent for an Asai representation](https://github.com/huiminZheng-collab/K3-BSD/blob/81c614409d1047773846c01a9e5598ae97fdde9e/K3-AsaiDescent.pdf). Smaller isogenies recover the local conditions at seven and leave one explicit valuation at five. A separate construction repairs the first level at five. The torsion assertion of Theorem A is not claimed for these smaller isogenies.
* Sections 29–31 give the dual Selmer ratio, a conditional abelian BSD comparison and a stopping criterion for a fixed coefficient prime.

The auxiliary variety depends on the prime and the requested precision. The result does not establish stabilization, vanishing for almost all primes, the conjectural global orders in the example or the analytic K3 leading term. The two abelian L-functions in the BSD comparison cancel. The proof has undergone internal adversarial review. Independent specialist review and priority assessment remain open.

## Reproduction

The ZIP contains the PDF, self-contained Typst source, this guide, a Python 3 program and its output. Use Typst 0.15 with Libertinus Serif and New Computer Modern Math, and Python with assertions enabled. No Python packages are required for this check.

    typst compile K3-TorsionQuotients.typ
    python check_torsion_quotients.py

The script counts points over the two residue fields of degree two, lifts each unit root, checks the scalar orbits and translation lengths through level three, and verifies the auxiliary point and residual dimension calculation. It does not compute a global Selmer group.
