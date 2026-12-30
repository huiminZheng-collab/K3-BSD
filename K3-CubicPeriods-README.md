# Leading terms at three for Kummer K3 surfaces

This 27-page working paper treats two CM Kummer models over the rational numbers, built from the curves y² + y = d x³ and y² + y = x³. The first model twists the first curve by −3. Here d is positive and cube-free with v₃(d) = 1.

## Main claims and scope

Theorem 1 compares the groups for full second cohomology, with a correction for the integral lattice. Theorem 2 controls the transcendental 3-torsion by a matrix of cubic residues. Theorem 3 identifies the 3-adic valuation of the leading coefficient at a pole of order six at s = 2, after division by an explicit regulator factor and the square of a CM period. In particular, for d = 1590 the remaining exponent in the earlier calculation is one. Section 26 gives a residual rank-two family.

The groups measured here are discrete Bloch–Kato groups with the images of the rational local conditions. No assertion is made about all primes, arbitrary K3 surfaces, or equivalence with a full integral Tamagawa number conjecture. The paper has had internal checks only. No claim of priority is made.

## Reading the argument

- Sections 1–8 separate the Artin factors and track the two integral lattices.
- Sections 9–14 prove the residual criterion and its reciprocity refinement.
- Sections 15–22 apply the individual character main conjecture and reciprocity at exponent two. The specialization proof tracks the integral determinant generator before localization.
- Sections 23–24 establish the three calibration values by an independent integrality bound and real intervals.
- Sections 25–27 give applications. The transcendental 3-primary group for d = 38793 has order nine and exponent three.

## Reproduction

The accompanying archive contains the Typst source, three programs, sample standard output, and this note. Rebuild using Typst 0.15 with Libertinus Serif and New Computer Modern Math. Run the arithmetic checks with Python 3.9 or later and PARI/GP (tested with 2.15.4).

    typst compile K3-CubicPeriods.typ
    python cubic_periods.py
    gp -f -q k3_artin_units.gp
    gp -f -q cubic_orbits.gp

Check the exit codes and the respective last lines.

    All 15 analytic certificates passed.
    All 36 unit and ideal comparisons passed.
    Eight orbit certificates passed.

The Python program uses integer bounds and rational arithmetic. It computes the normalized values before evaluating the predicted lengths. A missing target length in its input means that the order is being deduced. The first GP program also checks the four small residual matrices in §12. A displayed obstruction of −1 marks an invertible matrix. The second GP program certifies the cubic subfield data, checks the unit identities and residue witnesses in degree nine, and checks the products in §§14 and 27. Stack growth warnings can be expected. Generators and witnesses may vary. These programs check the computations only.

## Dependencies

- [The finite line at three for Kummer K3 surfaces](https://github.com/huiminZheng-collab/K3-BSD/blob/7f2523e87474a4f52b3eabe6cb7d65196090f91b/K3-RamifiedLine.pdf)
- [Cubic fields and integral Kummer K3 groups](https://github.com/huiminZheng-collab/K3-BSD/blob/48ee410a74e387e19b2bf76af67cb90b5a809da3/K3-CubicRay.pdf)
- [Johnson-Leung and Kings, Theorem 5.2 and Corollary 5.3](https://arxiv.org/pdf/0804.2828#page=24)
- [Burungale and Flach, Theorem 4.1](https://arxiv.org/pdf/2206.09874#page=27)
- [Kato, §§15.8–15.9](https://www.numdam.org/article/AST_2004__295__117_0.pdf#page=141)

The two earlier working papers are inputs to this one. More detailed attributions and links appear next to the corresponding arguments.
