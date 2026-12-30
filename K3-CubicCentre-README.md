# A triple central zero on a Calabi–Yau threefold

[English draft](K3-CubicCentre.pdf) · [Source, checks and logs](K3-CubicCentre.zip)

The example is the resolution of the quotient of E³ by even sign changes for E given by y² = x³ + 2000. The threefold is smooth and projective over the rationals. Its middle cohomology is of abelian type. The construction follows Cynk and Hulek.

The draft gives an analytic order of three, the same rational Bloch–Kato rank at every prime, and three rational cycles mapping to a basis modulo torsion in each integral finite group. The central coefficient in the chosen bases is (8/3) times the absolute comparison determinant times the determinant of the correspondence heights. Section 7 defines the height convention and §8 fixes both comparison bases. The weight-four value is evaluated by a finite torsion sum in §§9–11.

This is a research draft. It does not identify every Tamagawa factor or compute the whole Chow group. No claim of priority or external peer review is made.

## Verification

Run the commands from the unpacked folder with PARI/GP 2.15 or later and Python 3.10 or later with python-flint 0.9.0. Keep assertions enabled. Both scripts should print PASS with no errors.

    gp -q -f cy_exact.gp
    python cy_height.py

The first checks the finite polynomial traces, local data and height matrix. The second encloses the analytic quantities and checks the final normalization. The scripts verify computations used in the arguments. They do not verify the mathematical proofs. The self-contained Typst source uses Typst 0.15 with Libertinus Serif and New Computer Modern Math.
