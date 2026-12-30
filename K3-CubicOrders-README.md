# Selmer orders and leading terms for cubic Kummer twists

This 31-page working paper studies the two Kummer K3 surfaces over Q obtained from E_d × E_1, with and without a quadratic twist of the first factor by −3. Here E_d is given by y² + y = d x³, d is positive and cube-free, and v₃(d) = 1.

## What is computed

Section 14 gives the coefficient of the pole of order six at s = 2 of the finite L-function of H². The formula uses an explicit product of unit regulators and discriminants, the square of a real elliptic period, a factor determined by the prime divisors of d, and the order of a discrete Selmer group for full integral H²(1). Local conditions are the images of the rational Bloch–Kato conditions. A correction from ramified ideal classes distinguishes the two integral lattices.

The analysis covers every finite prime for this family. All the surfaces become isomorphic over an algebraic closure. This paper makes no claim for general K3 surfaces or for equivalence with a standard integral Tamagawa number conjecture. The Selmer group in the formula must be distinguished from the Brauer group of the surface over Q. Internal checks only. No claim of priority or external peer review.

## Reading order

- Sections 1–13 compute the transcendental order at two. They include a comparison with two elliptic Selmer groups, a cubic class group calculation and a lifting obstruction at d = 1590.
- Section 14 states the formula and fixes all normalizations.
- Sections 15–24 compute the remaining transcendental terms at primes at least five. The exceptional cases at seven are treated by a norm calculation.
- Sections 25–29 include the divisors and compute the effect of an index-four inclusion at two.
- Sections 30–31 give eleven examples and the verification procedure. The analytic values and number field data are checked separately. The Selmer orders in the table are consequences of the theorem.

The proof uses the earlier [Leading terms at three](https://github.com/huiminZheng-collab/K3-BSD/blob/3713c5028f3983a88bf087574a329d816911e72a/K3-CubicPeriods.pdf), including its normalization of the CM motive and its results at three. Its inputs include [The finite line at three](https://github.com/huiminZheng-collab/K3-BSD/blob/7f2523e87474a4f52b3eabe6cb7d65196090f91b/K3-RamifiedLine.pdf) and [Cubic fields and integral Kummer K3 groups](https://github.com/huiminZheng-collab/K3-BSD/blob/48ee410a74e387e19b2bf76af67cb90b5a809da3/K3-CubicRay.pdf).

## Reproduction

The zip file contains the source, six programs, sample output in the logs directory and this note. Use Typst 0.15 with Libertinus Serif and New Computer Modern Math, Python 3.9 or later and PARI/GP (tested with 2.15.4). From the extracted directory run

    typst compile K3-CubicOrders.typ
    python cubic_periods.py
    python dyadic_pairs.py
    gp -f -q dyadic_pairs.gp
    gp -f -q dyadic_covers.gp
    gp -f -q cubic_orders.gp > cubic_orders.txt
    python cubic_orders.py cubic_orders.txt

Check the exit status and the final success message of each test. A PARI stack growth warning is harmless. The analytic scripts import cubic_periods.py from the same directory. The final command consumes the CERT lines in the new GP transcript. The columns after ROW are d, R, n, s, lambda, P, Q, transcendental order on the twisted model, full order on the twisted model, full order on the untwisted model, and P times Q. Reproducing these finite calculations does not by itself verify the general cohomological arguments.
