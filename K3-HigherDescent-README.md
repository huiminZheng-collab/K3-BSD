# Higher descent on a rigid Calabi–Yau threefold

[English manuscript](K3-HigherDescent.pdf) · [Source and certificates](K3-HigherDescent.zip) · [Preceding paper](https://github.com/huiminZheng-collab/K3-BSD/blob/f96da8d9b778d8d24820cdfabdd86ca1e89c788b/K3-SplitClasses.pdf)

This research draft has undergone internal adversarial checks. No external peer review or claim of priority is implied.

For the Beauville threefold with parameter 4539, the manuscript derives the following groups for the free integral middle cohomology twisted by two at the prime three, with discrete coefficients.

- The Bloch–Kato Selmer group is a sum of two cyclic groups of order 3^a, with a finite and at least three.
- The everywhere locally trivial kernel is a sum of cyclic groups of orders 3 and 3^a. Its index in the Selmer group is 3^(a−1).
- The exact normalized relative central value is (27/1513)^2, of valuation six at three.

Sections 13–16 give a finite test for a = 3 and a sufficient ray class criterion. Nonvanishing of the degree-27 target is open in this draft. The lower bound alone does not give the exact leading-term identity. The general K3 question remains open here.

## Reproduction

Extract the ZIP and run the following in its directory. The tested versions are PARI/GP 2.15 and python-flint 0.9.0. Use Python 3.10 or later with assertions enabled.

    gp -q -f -s 256M check4539.gp
    python split_checks_71_89.py

The GP checker reads higher4539.in. It verifies the degree-nine ray identity with 276 principal factors, the cubic identities and the fifteen residue tests in the real cyclotomic field. Require a zero exit code and the final line “Exact ray identity verified with 276 principal factors.” The Python check covers the two analytic rows and finite-field probes. Neither program decides the degree-27 target.

Compile with Typst 0.15, Libertinus Serif and New Computer Modern Math.

    typst compile K3-HigherDescent.typ
