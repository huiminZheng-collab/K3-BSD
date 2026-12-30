# A rank-two Selmer group at five

[English draft](K3-FiveDescent.pdf) · [Source, companion paper and checks](K3-FiveDescent.zip)

For the Kummer surface of the Jacobian of y² = x⁵ − (2x² − 2x + 1)², the draft computes the Bloch–Kato group of the transcendental lattice twisted twice at five. The two projected higher Chow symbols form a basis over the 5-adic integers. The calculation uses a degree-24 point field, explicit local conditions and a class number bound independent of GRH.

The archive includes **Selmer pairs and a wild inertia obstruction** (K3-DoubleNodeLocal.pdf). Its first four sections give the lower bound needed here. FiveDescent gives the matching upper bound for case 2 at five. The companion also treats a separate criterion for constant Brauer classes. Neither paper establishes a full Tamagawa number formula. These are research drafts without a priority claim or external peer review.

## Earlier papers

* [Two Selmer classes without complex multiplication](https://github.com/huiminZheng-collab/K3-BSD/blob/ddc6e1bde46217b387cfce2c49c0d9854959ce6c/K3-TwoSelmer.pdf)
* [Brauer groups and special values on four Kummer surfaces](https://github.com/huiminZheng-collab/K3-BSD/blob/be7bbeb937d6af9b988076f07032e276d3420205/K3-FourContours.pdf)

## Verification

Use PARI/GP 2.15 or later and Python 3.10 or later with python-flint 0.9.0. Keep assertions enabled. Run from the unpacked folder, with both .in files present.

    gp -q -f -s 128M five_audit.gp
    python five_audit.py
    gp -q -f -s 128M five_verify.gp
    python ts_more_check.py

Each command should print PASS without errors. The first checks the field data and certifies the degree-12 units. The second checks saturation, the short vectors and the bound for the degree-24 class number. The default bound suffices. The third checks the ray and evaluation matrices, the valuation at five and the field data independently. The last command checks the companion tables and auxiliary reductions. To regenerate the 334 data records, compare the text output of `python ts_more.py` to more_rows.csv. The checks cover computations used in the proofs. They do not verify the full arguments. Timing fields in the GP output will vary.

Both self-contained Typst sources use Typst 0.15 with Libertinus Serif and New Computer Modern Math.
