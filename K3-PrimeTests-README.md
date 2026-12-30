# K3 prime tests and the discrete Selmer group

Two English research drafts, December 2026. Both depend on the geometric and cohomological inputs of [Two regulator classes](https://github.com/huiminZheng-collab/K3-BSD/blob/ecbecb61f4f503749ef473f290b0ea8180e12743/K3-TwoNodes.pdf) and [Dyadic descent](https://github.com/huiminZheng-collab/K3-BSD/blob/e57d7a03f5edc2920e1a0c02ff54be332063ccfe/K3-FrobeniusTests.pdf). The setting is a Zariski dense set of degree-two K3 surfaces of geometric Picard number one over the rationals. The proofs and their inputs are subject to independent verification.

## Reading order

### 1. Frobenius tests for dyadic descent

- Sections 1–6. The two Frobenius tests take place in the degree-1,048,575 point field. They avoid computing in the degree-91,625,881,600 field attached to an unordered nondegenerate plane. Each failed lift of total norm zero is detected with natural density at least 0.139807480598. This is no assertion about a fixed sample of small primes.
- Sections 7–9 and 14. The prime three supplies a concrete test using the genus-ten branch curve specified in the marked family. Its Jacobian has 95,934 rational points over the field of three elements. For the family with the additional reduction sieve, an odd transvection is forced by the ramification bound, so tests involving exactly three degree-one primes alone suffice. Whether the product of ideals over three is independent of any particular finite sample has not been computed.
- Sections 10–13. The narrow ray test modulo eight necessarily leaves at least sixteen dimensions. Passing to the ordinary ray group modulo four gives a sharper test. An upper bound of two for the dimension of the surviving characters would prove vanishing of the whole discrete dual group at two.
- Sections 15–16. A single dyadic functional on the smaller space gives the exact dimension of the first dual layer by subtracting two from its kernel dimension. On the prescribed two-regulator subfamily the two residual regulator classes lie in this kernel and are independent.

### 2. Auxiliary primes for K3 Selmer groups

- Theorem A and §§3–12 give a density identity at every dyadic precision. An extra order-two direction in the local residue group is invisible to the global finite classes. This permits ordinary prime counts with no choice of local vector.
- Theorem B represents the remaining dyadic functional by a single degree-one prime ideal subject to an explicit global witness condition.
- Theorem C treats every prescribed finite list of odd coefficient primes, including three.
- Theorem D and §§22–30 use the Kuga–Satake construction on the generic fiber, effective open image for an auxiliary abelian scheme, and a sieve in integral parameter boxes. The same surfaces carry two separate density formulas for every coefficient prime. Splitting of the two regulator classes is asserted only for a finite list fixed before choosing the surfaces.
- Section 31 explains precisely when the two sequences recover the quotient of the integral index by the order of the discrete dual Selmer group.

## Limits

The prime counts involve a global existence test. No sufficient finite sample, stabilization, or computation of the large ray group for an individual surface is claimed. These papers do not prove the analytic leading-term conjecture for K3 surfaces. No priority claim is made.

## Reproduction

The archive includes both PDFs, standalone Typst sources, three Python scripts and their expected logs, and SHA256SUMS. Compile each source with Typst 0.15. Use Python 3.10 or later with assertions enabled.

- `python check_frobenius_tests.py` checks the finite symplectic counts.
- `python check_branch_at_three.py` checks the branch curve over the field with three elements.
- `python check_auxiliary.py` checks the one-dimensional fixed-space calculation, seven symmetries, the binary stabilizer in dimension six, a reflection commutator through twelve levels, odd orthogonal orbits in dimension five, and size identities.

These finite tests do not verify global Galois images, determine Selmer groups, or replace mathematical review.
