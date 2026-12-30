# K3 descent at two and local divisor lattices

Two English research drafts, December 2026. These notes treat separate parts of a Bloch–Kato leading-term problem over number fields. The new global calculation is in the first paper.

## Reading guide

1. [Dyadic descent on K3 double planes](K3-BranchDescent.pdf), 26 pages. Under the hypotheses on page 2, Theorem 1 identifies the 2-torsion of the discrete dual Selmer group with a subgroup of first cohomology of the branch Jacobian's 2-torsion, modulo the theta-characteristic class. At odd primes the projected condition is unramified. At two the unramified subspace has codimension one in the projected condition. The real calculation uses the eight-sphere topology. These conditions hold together on a Zariski-dense set in degree-two moduli with geometric Picard number one, using the earlier two-regulator construction.

   Sections 12–13 retain full symplectic image. Sections 14–22 give an exact test using quadratic ray class characters and norms. In particular the total norm and a single nondegenerate plane norm suffice before the dyadic local test. The unordered plane is essential. For dimension twenty the point field has degree 1,048,575. Section 22 gives a group-theoretic counterexample to replacing the unordered test by pointwise tests. Sections 23–25 give the corrected descent sequence for arbitrary number fields and primitive polarization square congruent to two modulo four, assuming no invariant vector in the residual quotient by the polarization. The real and bad-place conditions are retained in that sequence.

2. [Unramified descent of K3 divisor lattices](K3-DivisorDescent.pdf), 20 pages. This paper computes the correction for removing the entire geometric divisor lattice from the local determinant, including splitting degrees divisible by the residue characteristic. For unramified local bases the normalized exponent vanishes at odd primes and at two for nonordinary reduction. In the range 1 < e < p − 1 it is −d_K + f n with 0 ≤ n ≤ floor(e/2), using the notation on page 1. Every such n occurs on a surface of geometric Picard number one over some number field. The field and polarization degree may vary.

## Dependencies and limits

The drafts use [Two regulator classes on a K3 double plane](https://github.com/huiminZheng-collab/K3-BSD/blob/ecbecb61f4f503749ef473f290b0ea8180e12743/K3-TwoNodes.pdf) and [Integral local factors for K3 surfaces](https://github.com/huiminZheng-collab/K3-BSD/blob/ecbecb61f4f503749ef473f290b0ea8180e12743/K3-Coefficient.pdf). The geometric branch description uses [Ingalls, Obus, Ozman and Viray](https://arxiv.org/abs/1310.8005). See the papers for further references.

The finite test has not been evaluated on an individual surface. These results do not establish global dual Selmer vanishing, analytic continuation or a full leading-term identity. In particular the arithmetic Brauer group and a degree-one Selmer group with geometric torsion coefficients are different groups. Internal adversarial checks do not replace independent peer review. No priority claim is made.

## Files and verification

The K3-DescentPair archive includes both PDFs and their standalone Typst sources, two standard-library Python scripts, expected outputs and SHA256SUMS. Compile with Typst 0.15. Run with assertions enabled using Python 3.10 or later.

- `python check_branch_descent.py` checks incidence ranks, invariants of a quotient in dimension six, triple identities, stabilizer products and the sign example.
- `python check_divisor_descent.py` checks the elementary index identities and negative controls described in the local paper.

These finite checks do not verify the geometric comparison theorems, compute a number-field Selmer group or prove the analytic conjectures.
