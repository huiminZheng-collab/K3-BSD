# Full real regulator rank on quartic K3 surfaces over the rationals

[English research draft](K3-Eighteen.pdf) · [Typst source](K3-Eighteen.typ) · [Exact checks](check_eighteen.py)

This draft concerns a four-parameter family of quartics over the rationals.
Theorem §2 specifies a Zariski dense set of arithmetic members with geometric
Picard number one. Eighteen rational higher Chow cycles span the primitive
real regulator target. Section 20 treats reduction modulo any prescribed
finite list of primes, on the quotient lattice also at two.

At a distinguished prime q, the inertia image of the eighteen classes
has rank nine with rational p-adic coefficients for p different from q.
The other nine classes pass this local test. Further conditions at a
fixed finite set of primes remain open. The full real rank in this draft
concerns unrestricted cycles. This paper does not establish a fully finite
basis or a special-value formula. The existence proof gives no effective
threshold for the exponents.

## Reading guide

- Sections 3–6 construct the plane curves and the integral flow basis.
- Sections 7–12 treat the discriminant, support cohomology and monodromy.
- Sections 13–18 identify the real target and prove the real assertion.
- Sections 19–20 give the specialization argument using Siegel's theorem.
- Sections 21–24 establish the finite conditions away from a fixed set and
  compute the nine local obstructions.
- Sections 25–26 give the exact input and delimit the result.

## Reproduction

Use Python 3.9 or later with assertions enabled. No external package is
needed for the checker. To typeset the paper, use Typst with Libertinus
Serif and New Computer Modern Math.

```sh
python check_eighteen.py
typst compile K3-Eighteen.typ rebuilt.pdf
```

The program checks polynomial substitution, all marked preimages, tangent
directions, the two central Hessian minors, sign changes, the arithmetic of
the Euler count and a graph determinant of absolute value one. It does not
verify the comparison theorems, transcendental arguments, Galois images
or the local cohomology proof. The reference direction in §16 certifies
a real open set. No individual exponent is certified by the script.

This is a research draft for independent mathematical review. The
finite computations and internal checks do not constitute peer review.
