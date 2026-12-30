# Two integral lattices in every dimension 6h + 3

[English paper](K3-WeightTransfer.pdf) · [Source and checks](K3-WeightTransfer.zip)

This working paper has undergone internal adversarial checks. It has not been externally peer-reviewed. It makes no claim of priority.

For each n = 3, 9, 15, … take the Cynk–Hulek resolution for the product of E_4539 with n − 1 copies of E_1, where E_d is given by y² + y = d x³. The group acting has order 3^(n−1). For the second model, first twist the initial factor by the quadratic character of −3. The rational middle representations agree. We use free integral middle cohomology with twist (n+1)/2. Write C_m for a cyclic group of order m.

| Model | Discrete 3-primary Bloch–Kato group | Everywhere locally trivial subgroup |
|---|---|---|
| Original | C_9 ⊕ C_9 | C_3 ⊕ C_9 |
| Quadratic twist | C_27 ⊕ C_27 | C_3 ⊕ C_27 |

Sections 4–5 give a root number criterion for the residual finite line at three under the stated level and extension hypotheses. Section 11 varies the first parameter. A single choice of primes works simultaneously in all the displayed dimensions.

These are CM examples. No general K3 leading-term formula, full Tamagawa number formula, or central nonvanishing theorem across all weights is asserted.

## Inputs

- [Split classes](https://github.com/huiminZheng-collab/K3-BSD/blob/f96da8d9b778d8d24820cdfabdd86ca1e89c788b/K3-SplitClasses.pdf) supplies the first test, the auxiliary weight-four sign and the prime selection.
- [Higher descent](https://github.com/huiminZheng-collab/K3-BSD/blob/2178f8b48f82444a7e482b6438cbde7026b2ce24/K3-HigherDescent.pdf) supplies the mod-nine computations and the correction of the mod-27 action.
- [Kummer lift](https://github.com/huiminZheng-collab/K3-BSD/blob/9ddc432441a4e996e330ab52a2f4548e9694786c/K3-KummerLift.pdf) supplies the certificate at 89. Its [reproduction archive](https://github.com/huiminZheng-collab/K3-BSD/blob/9ddc432441a4e996e330ab52a2f4548e9694786c/K3-KummerLift.zip) includes the exact polynomial checker.

## Additional checks

Extract the ZIP and run with Python 3.10 or later, python-flint 0.9.0 and assertions enabled.

    python weight_checks.py

The script checks the tensor coordinates and the alternating pairing by summing over complementary subsets, grouped by cardinality. In dimensions 3 through 45 in steps of six it also checks the sign of the auxiliary level-243 form. At a split prime the trace for exponent n has initial values the sum of the two cubic characters and the trace of E_3 at exponents zero and one. The recurrence uses the Frobenius polynomial of E_1. At inert primes the trace is zero, and the factor at three is one. The script uses the Fricke fixed point test in Split classes §21 with the current weight. The coefficient bound is 2 j^((n+1)/2), by the divisor bound. A geometric series bounds the tail from j = 1801. These finite checks supplement the all-weight argument.

Compile with Typst 0.15, Libertinus Serif and New Computer Modern Math.

    typst compile K3-WeightTransfer.typ
