# Two further calculations of K3 leading coefficients

These working papers use the normalization and results of [Cubic Orders](https://github.com/huiminZheng-collab/K3-BSD/blob/b17d7ae8e7d0142cec4b6abb2403e0863dfe5897/K3-CubicOrders.pdf) and [Cubic Periods](https://github.com/huiminZheng-collab/K3-BSD/blob/3713c5028f3983a88bf087574a329d816911e72a/K3-CubicPeriods.pdf), including their earlier inputs. Both use finite L-functions and the discrete Selmer groups of full H²(1) with the images of the rational Bloch–Kato conditions.

## Leading coefficients for K3 surfaces of discriminant three

- Theorem A treats two rational forms of a K3 surface of geometric Picard number twenty and absolute discriminant three. The arithmetic Picard ranks are twenty and nineteen. The geometric surface is known and is a generalized Kummer surface of order three. It cannot be a classical Kummer surface.
- Theorem B gives opposite Selmer extensions and their common three-torsion rank. For d = 219 neither splits. Section 11 gives infinite families.
- Theorem C uses the real periods of dt ∧ dx/(2y) on the surfaces themselves. For the negative twist, passing from fixed transcendental cycles to fixed integral homology changes the period by an index of three.
- The checks cover nine order calculations, 464 point counts using the fiber configurations and 30,024 evaluations of the rational map.

## Two cubic radicals in the cohomology of a Kummer surface

- The parameters separately specify the matching and mixed CM characters. Section 9 computes changes at primes ramified on just one side.
- The test in Section 2 keeps the exponents on the prime ideals. Section 11 includes a case where dropping them changes the answer.
- Section 12 treats rational two-torsion on the second factor, with an eighth-order pole in place of the usual sixth-order pole.
- The scripts check fourteen off-diagonal pairs and two exceptional pairs. The two exceptional reference orders, 3 and 21, are taken from Cubic Orders, Section 30.

## Reproduction

Extract the zip file. Rebuild with Typst 0.15, Libertinus Serif and New Computer Modern Math. Use Python 3.9 or later and PARI/GP (tested with 2.15.4). Run from the extracted directory.

    typst compile K3-InoseOrders.typ
    typst compile K3-TwoRadicals.typ
    python inose_orders.py
    gp -f -q two_radicals.gp > two_radicals.txt
    python two_radicals.py two_radicals.txt
    gp -f -q two_special.gp

The archive includes cubic_periods.py as a dependency and sample output under logs. Check each exit code and final success message. A PARI stack growth warning is harmless. In two_radicals.py the ROW columns are d, e, a, b, P, u, I, lambda, the reference order on the transcendental plane, and the two full Selmer orders. The orders in these tables are consequences of the theorems. Checking the analytic values, local data and class numbers does not independently verify the Selmer comparison.

These are research drafts with internal checks only. Neither priority nor external peer review is claimed. They concern two geometric isomorphism types with complex multiplication over the rational numbers. They do not establish a general K3 theorem or an equivalence with a canonical integral Tamagawa number conjecture.
