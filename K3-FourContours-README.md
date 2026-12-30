# Brauer groups and special values on four Kummer surfaces

English research supplement to [Two Selmer classes without complex multiplication](https://github.com/huiminZheng-collab/K3-BSD/blob/ddc6e1bde46217b387cfce2c49c0d9854959ce6c/K3-TwoSelmer.pdf).

## Arithmetic results

Sections 8–16 give the unconditional results. For all four Kummer surfaces X the Brauer group consists of constants. In case 2 the unique nonzero Galois-invariant geometric Brauer class is realized over the rationals on the Jacobian A. It cannot be realized over the rationals on X. The proof uses the integral Kummer correspondence and a modulo-four obstruction at 157. The statement on A concerns Br(A) modulo its algebraic subgroup. It makes no assertion that all algebraic classes on A are constant.

Section 15 gives four local congruences sufficient for the result on X and vanishing of the geometric invariants. Section 16 gives a one-parameter family with different descent behavior on A and X. For background on the geometric Brauer comparison and Picard lattices see [Skorobogatov and Zarhin on Kummer surfaces](https://arxiv.org/abs/0911.2261) and [their paper on Kummer varieties](https://arxiv.org/abs/1612.05993).

## Analytic scope

The comparison in Section 1 concerns a convergent right-hand contour. Identifying the contour with the special value requires the strip hypothesis in Section 4. The multipliers 1, 1, 8, 1 were selected after looking at numerical results. The arithmetic identities, including rationality and the required denominator bound, remain open. No novelty or external peer review is claimed.

## Reproduction

Use a 64-bit Linux C11 environment with 32-bit int and 64-bit int64_t, Python 3.12 and python-flint 0.9.0. Leave assertions enabled. The scripts only use arithmetic and files in this directory. In a shell in the extracted directory run

```sh
cc -O3 -std=c11 -Wall -Wextra -o four four.c
./four 0 > ab.new
./four 2 > cd.new
cmp ab.new ts_60.dat
cmp cd.new ts_cd.dat
python four_small.py
python four_brauer.py
python four_real.py
python four.py
```

The two cmp commands should exit silently with status zero. The pair of C runs takes the data through 60000. Each line contains an odd prime and two pairs of coefficients a,b. The pair 0,0 is a placeholder at a bad prime. The Python contour test supplies the corresponding Euler factors separately. At five the C program uses the independent quadratic-field counts from four_small.py. The latter also checks the small good reductions through 101, the single-node traces and the quartic specialization tests in Section 2.

The script four_brauer.py checks the action on pairs and all matrices at 157 by finite arithmetic. Compare output with the four logs. The real integration and Mellin tests use rigorous balls and can take several minutes. The moment integral with constant kernel tests the root number under the analytic hypothesis. The second contour provides the values labeled I in the text. The script compares the rounded-out real intervals from four_real.py with those integrals. The error estimate uses the standard degree-five divisor bound.

Compile K3-FourContours.typ using Typst 0.15. SHA256SUMS records the distributed files except itself. For related work see [A’Campo, Bekki and Horawa](https://arxiv.org/abs/2612.03407), especially their discussion of determinants, torsion packets and numerical tests.
