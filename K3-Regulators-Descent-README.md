# K3 higher regulators and cyclic descent

Three English research drafts, December 2026. The manuscripts have undergone internal adversarial checks. External review and priority remain open.

## A regulator on double plane K3 surfaces of geometric Picard number one

[K3-DoublePlane.pdf](K3-DoublePlane.pdf) constructs a Zariski dense set in the nineteen-dimensional degree-two moduli space. For any prescribed finite list of primes it gives K3 surfaces over the rationals with geometric Picard number one and Hodge endomorphism field Q. Their real loci consist of nine spheres. A single higher Chow symbol spans the primitive real regulator line, satisfies Bloch–Kato finite conditions at every finite place for all coefficient primes, and splits off an integral line modulo torsion for every listed prime, including two if requested.

The surfaces can depend on the list. The result gives no upper bound on the remaining Selmer rank. Sections 18–19 measure the exact corestriction obstruction on this line in selected cyclic extensions. Section 20 locates the method relative to prior work.

## Prescribing K3 Selmer groups in cyclic extensions of number fields

[K3-PrescribedGrowth.pdf](K3-PrescribedGrowth.pdf) covers projective K3 surfaces whose rational transcendental Hodge structure has endomorphism field Q. It allows an arbitrary base number field, sufficiently large coefficient primes and specially selected cyclic extensions. It does not determine the old group.

- Theorem A on page 1 gives the new elementary divisors, including lengthening of the old finite factors. The proof separates integral and residual constraints on pages 11–14.
- Theorem B on page 15 determines the integral Selmer module on the other side of duality. Pages 16–18 compute its augmentation kernel, trace image and direct summands.
- Corollary C on page 19 gives the minimum index of a set of full-rank Selmer orbits when the old discrete group is finite. This is a statement about the abstract lattice. Page 20 isolates the equality with the analytic value that is still needed. Page 22 illustrates the result in geometric Picard rank one.

## Higher regulators in cyclic extensions for K3 surfaces of Picard number eighteen

[K3-TamePowers.pdf](K3-TamePowers.pdf) studies the Kummer surface of the pair X0(11), X0(15) and its non-Kummer Inose partner. The two curves are geometrically nonisogenous. The comparison concerns the prime 23 in selected fields. Pages 3 and 19 specify the finite input. Pages 10–14 remove the cyclic-vector requirement on the original matrix. The determinant calculation uses the full local cone on page 20. Pages 23 and 25 give the transfer and an additional check on the integral index.

At degree 23 with two ramified primes the predicted lengths in the theorem are 4 for the dual group, 8 for the orbit index and 4 for the real determinant quotient. The primes are chosen by Chebotarev. This is not a numerical identification of a specific degree-23 field.

Both discrete groups use the geometric Brauer module. Neither result asserts finiteness of the full arithmetic Brauer group. None of the three manuscripts proves the exact leading term at every prime for general K3 surfaces.

## Reproduction

[Download all three PDFs, their sources and the checks](K3-Regulators-Descent.zip).

Compile each standalone source with Typst 0.15 using Libertinus Serif and New Computer Modern Math. Run the following commands from the extracted directory using Python with assertions enabled. The first script uses SymPy and the second uses only the standard library. The two companion scripts require python-flint and use finite arithmetic or interval enclosures.

```
python check_doubleplane.py
python check_growth.py
python verify_47.py
python verify_mixed.py --analytic-only
```

The logs record the outputs. The analytic computation uses the original unsmoothed class, whose multiplier is 3960. The smoothed class in the new paper is twice this class. The bundle includes the two earlier companion PDFs and Typst sources in the references directory for the finite specialization and base comparison. They are supporting material and retain their original scope.

The scripts test calculations and do not verify the global proofs. SHA256SUMS covers all bundle files except the manifest itself.
