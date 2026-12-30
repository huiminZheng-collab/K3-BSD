# A leading coefficient for a Kummer surface over Q(√2)

**Conditional research draft, December 2026.** The example is Km(Y × Yᵃ), where Y has coefficients [1, −1, 0, −2, −1] and a = 5 + √2. Its CM induction is nonabelian. The comparison concerns the transcendental plane T. A separate product of zeta functions accounts for the divisors. The full degree-two L-function has a pole of order 12 at 2.

See the first two pages of **K3-Dihedral-All-Primes.pdf** for the statement, hypotheses and page map. Each manuscript retains its original pagination and citations. **K3-Dihedral-All-Primes.zip** includes English sources, individual PDFs, verification programs and logs.

## What is compared

For the determinant coordinate z of the analytic manuscript, the proposed identity is

    L_F(T, 2) / D_F(z) = 833/11776 = 2^(−9) × 7^2 × 17 × 23^(−1).

See the dyadic chapter, page 15, for the synthesis. The earlier questions about lifting at 17 are addressed in the integral projectors manuscript, page 14.

| Prime | Exponent | Argument |
| --- | ---: | --- |
| 2 | −9 | Ray quotients, integral exponentials and the quadratic descent index |
| 7 | 2 | Selmer calculation and two rational controls |
| 17 | 1 | Residual lower bound and integral upper bound |
| 23 | −1 | Local correction at the ramified twist |
| Remaining primes | 0 | Uniform bounds and local comparisons, including 3 |

## Dependencies and limits

The 7-adic Selmer calculation is independent of a leading-term formula. The determinant comparison at 7 uses rational finite acyclicity and the two identities stated on page 12 of the chapter at seven. These are instances of Theorem A of the earlier research draft [An integral formula from CM characters](https://github.com/huiminZheng-collab/K3-BSD/blob/5d3091e6407e3447ae1d4648b3cd7b690ef2fa76/K3-CMCharacters.pdf) for two auxiliary twists over Q. Its induction hypothesis fails for the target surface. Its pages 2–4 and 17 specify the common conventions and duality calculation.

The odd-prime argument uses the cited versions of Fujiwara's deformation theorem and Berger's crystalline Tamagawa result, together with the residual calculation at 17. Internal AI-assisted checks and finite computations do not constitute external peer review. The general K3 conjecture and the comparison with a single integral motivic complex for the full cohomology remain outside the scope of this example.

## Reproduction

Check the archive's SHA256SUMS from its top directory before running the programs. Use PARI/GP 2.15.4 or compatible. Each GP run should finish with PASS and no errors.

```sh
cd dyadic
gp -fq verify_selmer_two.gp
gp -fq verify_period_two.gp
cd ../seven
gp -fq verify_seven.gp
cd ../integral
python check_brandt_uniform.py
python value/check_dihedral_value.py
```

Use 64-bit CPython 3.12 with python-flint 0.9.0 and assertions enabled. The separate residual calculation requires a C++17 compiler and GMP. Follow integral/residual/README.md. The accompanying logs document the expected results. The programs check the finite calculations. The cohomological deductions and analytic error estimates are explained in the manuscripts.

Compile each .typ file with Typst 0.15, Libertinus Serif and New Computer Modern Math. The combined PDF consists of Guide, K3-DyadicTwist, K3-Seven, K3-IntegralProjectors, K3-Residual17 and K3-DihedralValue in that order.
