# Quadratic descent for K3 Selmer groups

This is a working paper, internally checked and awaiting external review. There is no priority claim.

- Theorems A and B determine the two-torsion module and split off an elementary subgroup of the full discrete Bloch–Kato group in selected quadratic extensions. The local convention takes the image from rational cohomology.
- Theorem C compares reduced group orders over the extension and for the two base characters, keeping both integral indices.
- Theorems D and E control the kernel in the twist formula. Sections 20–22 include a Zariski dense set of degree-two K3 equations with geometric Picard rank one.
- Sections 17 and 23–24 depend on [Inose Orders](https://github.com/huiminZheng-collab/K3-BSD/blob/ad40ee8f017d9c95a9040b9bab3dc8d1fedf1636/K3-InoseOrders.pdf) and [Cubic Orders](https://github.com/huiminZheng-collab/K3-BSD/blob/b17d7ae8e7d0142cec4b6abb2403e0863dfe5897/K3-CubicOrders.pdf), including their inputs. Sections 23–24 compute two groups over Q(√97) for the model with coefficient 36. The general descent results are independent of those examples.

## Reproduction

Extract K3-CyclicBlocks.zip. Use Typst 0.15 with Libertinus Serif and New Computer Modern Math, Python 3.9 or later, and PARI/GP (tested with 2.15.4).

    typst compile K3-CyclicBlocks.typ
    python quadratic_matrices.py
    gp -f -q quadratic_97.gp

The Python program checks the matrix selection for r = 3, 4, with every smaller binary diagonal block. It includes a negative control of equal dimension and a filtration with 262144 choices of the off-diagonal block. The GP program verifies the class numbers, norms, congruences, residue symbols and independence used in the explicit example. Sample logs are included. Neither program verifies the Galois cohomology arguments or the inputs from the earlier papers.

The geometric Brauer coefficient refers to a degree-one Selmer group with coefficients in the two-primary geometric Brauer group. It is distinct from the Brauer group of the surface modulo constants. This paper does not establish the general K3 leading-term formula.
