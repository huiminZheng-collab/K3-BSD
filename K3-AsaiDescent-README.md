# Odd descent for an Asai representation

English working paper accompanying [An Asai factor of a K3 surface](https://github.com/huiminZheng-collab/K3-BSD/blob/27504c9a532ba26e5e9917dc2a413cb1005ebcce/K3-Asai.pdf). These calculations concern the transcendental Bloch–Kato groups of the initial surface at five and seven. The construction uses two geometrically nonisogenous conjugate elliptic curves over the field of discriminant −23.

## Main statements

* Theorem A specifies a point-field character group at every finite level. Section 14 explains the extra lifting tests required for exact orders.
* Theorems B and C compute the joint adelic image and the two different local translation images. The invariant line at five does not lift to an invariant vector of order 25.
* Theorem D gives equations for the two first-level point fields. Their degrees are 144 and 384. Section 28 also gives an equation for a subfield of each affine line field. To obtain the affine line field itself one must adjoin the quadratic field.
* Corollary E and Theorem G give finite residual ray class tests. Section 30 specifies the direction of the maps on ideal classes.
* Theorem H gives an alternative in the point field alone. Homogeneous ray characters must vanish at all primes of residue degree p away from the stated exclusions. For a homogeneous character outside the Selmer group a positive density of rational primes detects this failure.

The two CSV files give 864 and 672 prime ideals. The first entry in each row is the rational prime. The other entries give the coefficients of a monic irreducible factor in order of increasing degree with the leading one omitted. These are inputs to a class group computation. No independence of their classes has been established.

## Verification

Run in a fresh copy, keeping assertions enabled. Tested with Typst 0.15, PARI/GP 2.15.4, and python-flint 0.9.0. The scripts regenerate the polynomial and CSV files in the current directory.

    typst compile K3-AsaiDescent.typ
    gp -fq asai_odd.gp
    python asai_points.py
    python asai_incidence.py
    python asai_ideals.py

The first Python program uses two precisions for every equation and separately tests splitting at rational primes. The second checks finite linear algebra and orbit counts. Its function kernel_dimension accepts the scalar action on ideal classes and a matrix of columns. A subset of columns supplies an upper bound when the target group and action are certified. The included rank examples have synthetic data. The third program verifies the degree-p prime ideals from factorizations, without any GRH assumption.

## Limits

There is no certified ray class presentation here for either point field. The finite prime lists do not certify spanning. The exact orders 25 and 7 remain predictions, as does the proposed special-value identity. This draft has had internal adversarial review. Independent specialist review and a literature assessment of priority remain outstanding.
