# Quadratic twists and transcendental factors of K3 surfaces

Three English working papers. Internal adversarial review and exact arithmetic checks do not establish priority or replace independent peer review.

## Reading order

1. **[Selmer orders in quadratic extensions](K3-QuadraticOrders.pdf)** gives an integral identity at two for the quotient of a discrete Selmer group by its maximal divisible subgroup. Both compact reductions include torsion. Sections 9–17 treat fields with prescribed ramification, K3 surfaces and odd-dimensional Calabi–Yau hypersurfaces. Sections 18–20 compare base change and a character twist of the whole representation. These applications use [Quadratic descent for K3 Selmer groups](https://github.com/huiminZheng-collab/K3-BSD/blob/85b8648cccce36256fe31af6b10bd52c906683d0/K3-CyclicBlocks.pdf) and its arithmetic inputs.
2. **[Leading terms of Nikulin twists](K3-NikulinOrders.pdf)** compares every prime, including the gluing of the two integral eigenspaces at two. The quotient of Euler products and the relative arithmetic formula for the ten-dimensional family do not require a meromorphic continuation theorem. The discussion of individual Laurent coefficients in Section 2 explicitly identifies its additional preprint input. In Section 10 the real quadratic discriminant 1931737 gives a ratio of 2^48 at two. The absolute formula of Theorem D concerns forms of a single geometric surface and uses [Inose Orders](https://github.com/huiminZheng-collab/K3-BSD/blob/ad40ee8f017d9c95a9040b9bab3dc8d1fedf1636/K3-InoseOrders.pdf) and its upstream working papers. The eight class group summands in Section 13 come from exchanged divisors.
3. **[Recovering the transcendental factor](K3-BrauerTraces.pdf)** uses finitely many good reductions, with an explicit but very large bound, to compare transcendental motives. The Brauer groups in the local input are over finite fields. Theorem B transports simultaneous regulator images projected from Kuga–Satake squares. The corresponding argument for cycles on the surfaces assumes algebraicity of both embeddings. Section 7 gives a reconstruction procedure at good primes when the dimension is known. The finite comparison theorem itself needs no such input.

The pole from rational divisors at s = 2 and the transcendental value are separate. These papers leave open the absolute transcendental leading-term identity for general K3 surfaces over number fields.

## Reproduction

Extract `K3-TwistsBundle.zip`. The source archive contains this guide, the three Typst sources, four arithmetic scripts and their output in `logs/`. The three PDFs accompany the archive. Use Typst 0.15 with Libertinus Serif and New Computer Modern Math, Python 3.9 or later, and PARI/GP (tested with 2.15.4).

    typst compile K3-QuadraticOrders.typ
    typst compile K3-NikulinOrders.typ
    typst compile K3-BrauerTraces.typ
    python quadratic_order_blocks.py
    gp -fq quadratic_orders.gp
    gp -fq nikulin_orders.gp
    python brauer_trace_counts.py

The first Python script reports the size and number of binary matrices and singular controls. The first GP script reports discriminants, cubic tests, certified class groups, unit norms, ramified ideal coordinates and quotient orders. The second checks two reductions and the quadratic field of Section 10. The last script checks the numerical frequency bounds and the sign average. These finite calculations do not verify the cohomological arguments.
