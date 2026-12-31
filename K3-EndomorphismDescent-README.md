# Cyclic descent with endomorphisms

English research draft on the transcendental Selmer group of a projective K3 surface over a number field. The coefficient is the Tate module of the geometric Brauer group tensored with Qp/Zp, with the Bloch–Kato conditions defined by images of rational classes. The object Y is a degree-one Selmer group. It is distinct from the Brauer group of the surface, its quotient by constants and the kernel of localization at all places.

## Results

* Theorems A and B treat every sufficiently large prime for a fixed K3 surface and base field, including real and complex multiplication with nontrivial Galois action on the endomorphisms. In suitable cyclic extensions of degree p^n, every old finite cyclic factor gains n in length, the divisible corank stays unchanged, and the other factors and the dual integral lattice are determined explicitly. Sections 2 and 13 specify the number of marked coordinates.
* Theorem C gives the integral defect of evaluation at a primitive character. Section 21 cancels the auxiliary choices and all old finite multiplicities in a relative index. Section 22 formulates the remaining conditional special-value identity.
* Theorem D uses choices made from residual Selmer data. The resulting lengths test which residual classes lift. The stopping level for the finiteness criterion is not bounded.
* Theorems E–G treat towers of successive cyclic steps of degree p. Sections 31–34 give necessary and sufficient conditions on the integral norm chains and their intersections when the divisible coranks stay constant. Section 35 keeps the discrete groups with both transition maps fixed while varying the rank of the integral universal norms whenever the Euler difference is positive.
* Sections 28–30 give a separate finite-tower application. For the double plane w² = 3(x⁶ + y⁶) − z⁶ over Q(ζ₃), infinitely many extensions of relative degree 2401 obtained by successive cyclic steps of degrees 49, 7 and 7 give four factors of order 7⁴, two of order 7² and six of order 7. No defining polynomial for the extensions is given.

## Scope and background

The argument continues [Prescribing K3 Selmer groups](https://github.com/huiminZheng-collab/K3-BSD/blob/3761df6e900dc14cf71002bfe78703f7767f182e/K3-PrescribedGrowth.pdf) and uses the calculation in [Cyclic descent, §§15–17](https://github.com/huiminZheng-collab/K3-BSD/blob/3761df6e900dc14cf71002bfe78703f7767f182e/K3-Cyclic.pdf#page=15) for the example. For a related use of Selmer conditions to choose cyclic extensions see [Mazur and Rubin, Diophantine stability](https://bpb-us-e1.wpmucdn.com/sites.harvard.edu/dist/a/189/files/2023/01/DIOPHANTINE-STABILITY.pdf).

The towers need not be Galois over the original field. The proof gives no general finiteness theorem for the base Selmer group or proof of the K3 leading-term formula. The real and étale regulator comparison and analytic hypotheses remain open here. The manuscript has undergone internal adversarial checks. No external peer review or claim of priority is implied.

## Reproduction

Extract the ZIP and use Typst 0.15 with Libertinus Serif and New Computer Modern Math. The scripts use the Python standard library. Use Python 3.9 or newer with assertions enabled.

    typst compile K3-EndomorphismDescent.typ
    python check_endomorphism_descent.py
    python check_last_block.py
    python verify_cyclic.py

The first script tests length and index identities, the cut criterion for finite assignments, and the example's tower counts. The second tests the simultaneous choice of shifts, including a boundary failure of the basic counting argument. The last checks the finite norm and unit computations over the sextic field from the earlier paper. Sample logs are in the checks folder. These tests do not verify the global cohomology arguments or evaluate an L-function.
