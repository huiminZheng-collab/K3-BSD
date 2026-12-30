# A Kummer lift for a rigid Calabi–Yau threefold

[English manuscript](K3-KummerLift.pdf) · [Source and exact certificates](K3-KummerLift.zip)

This research draft has undergone internal adversarial checks. No external peer review or claim of priority is implied.

This note completes the upper bound left open in [Higher descent](https://github.com/huiminZheng-collab/K3-BSD/blob/2178f8b48f82444a7e482b6438cbde7026b2ce24/K3-HigherDescent.pdf). For the rigid Beauville threefold at parameter 4539 the discrete Bloch–Kato Selmer group at three for the free middle lattice twisted by two is (Z/27)^2. The kernel of localization at every place is Z/3 ⊕ Z/27.

| Quantity | Result |
|---|---|
| Order of the 3-primary Selmer group | 729 |
| Order of the strict kernel | 81 |
| Normalized relative central value against parameter 3 | (27/1513)^2 |
| Change in direct compact determinant exponent at three | 6 |

See [Split classes](https://github.com/huiminZheng-collab/K3-BSD/blob/f96da8d9b778d8d24820cdfabdd86ca1e89c788b/K3-SplitClasses.pdf), §28 for the conventions. The comparison is relative at one coefficient prime. Absolute normalization, other coefficient primes and the general K3 leading-term formula remain open here.

## Reproduction

Extract the ZIP. Use Python 3.10 or later, python-flint 0.9.0 and assertions enabled.

    python kdirect.py

The checker reads lift4539.json and kl_exact_Z.json. It verifies 344 principal factorizations, 3078 valuations and an integer identity in all 27 coefficients. These checks provide the arithmetic input of §3. The optional command below reconstructs the large root and checks it by exact powering.

    python kl_root.py

The earlier sufficient ray class test vanishes. The direct construction in §§3–7 avoids it. For the separate negative check in §9 run PARI/GP 2.15 in the directory containing smrel.json.

    gp -q -f -s 256M chkrayzero.gp

Compile with Typst 0.15, Libertinus Serif and New Computer Modern Math.

    typst compile K3-KummerLift.typ
