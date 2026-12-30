# Prescribed rational point images

An English working paper on finite-level isogenies and growth of discrete Selmer groups. The isogeny part builds on [Intermediate Tate–Shafarevich groups](https://github.com/huiminZheng-collab/K3-BSD/blob/36ad5a2bf799645bef01ed75523a3f6bbfd762e7/K3-IntermediateSha.pdf). The growth arguments are independent of the isogeny construction.

For a K3 surface X over a number field k, write D for the discrete module obtained from the p-adic Tate module of the geometric Brauer group by tensoring with Qp/Zp. Let d be its corank. S(L) denotes the discrete Selmer group over L with local conditions from the rational finite subspaces. The reduced group is S(L) modulo its maximal divisible subgroup.

## Main statements

* Theorem 1 (§§1–6) prescribes both the local Kummer images and any chosen subgroup of the resulting Selmer group as the image of rational points of an auxiliary abelian variety. The quotient occurs as the split kernel on Tate–Shafarevich groups. The method includes everywhere locally trivial classes.
* Theorem 2 (§§7–8) realizes the full subgroup S(k)[p^n] as the difference between two Tate–Shafarevich groups at every requested level. The intermediate kernels record its natural filtration. The varieties depend on n. See §§21–22 for the dimension estimate and the limitations of this construction.
* Theorem 3 (§§10–14) prescribes the growth of the Galois fixed subgroup. For any finite abelian p-group P of exponent p^n one can choose a cyclic extension F/k of degree p^n with fixed subgroup S(k) plus d copies of P.
* Theorem 4 (§§15–19) uses r+1 totally ramified primes and finite Cassels–Tate pairings. In specially chosen cyclic extensions of degree p^n, the full S(F) and its reduced quotient each have a Galois-equivariant direct summand (Z/p^n)^(dr) with trivial action. At each layer the retractions commute with restriction and corestriction. The remaining group's p-torsion dimension is bounded independently of r at fixed n. The claim on the full group requires the additional prime selections of §16.
* Section 20 applies the same results simultaneously to finitely many representations, including the middle cohomology H³(2) of smooth projective Calabi–Yau threefolds.

These results do not compute the full Selmer group over a fixed base field, establish its finiteness, or give an analytic leading coefficient for a K3 surface. The reduced Selmer group is not identified with the Brauer group of the surface. No claim of priority or external peer review is made.

## Reproducing the checks

The ZIP contains the Typst source, PDF, this guide, Python verification code and its log. Use Typst 0.15 with Libertinus Serif and New Computer Modern Math and Python 3.9 or newer with assertions enabled.

    typst compile K3-PrescribedImages.typ
    python check_prescribed_images.py

The checks cover the biquadratic example and the module identities in §9, and the Gaussian prime data and triangular Frobenius matrix for a rank-one representation in §23. They do not evaluate the global Selmer group of a specific K3 surface.
