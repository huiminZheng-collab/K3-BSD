# Descent on the isotropic cone

English research draft on the transcendental Bloch–Kato Selmer group of a K3 surface over a number field. This text is independent of the companion example in [Odd descent for an Asai representation](K3-AsaiDescent.pdf). The example has transcendental dimension four and is outside the dimension range here.

## Scope

Theorem A assumes rational Hodge endomorphism field, transcendental dimension from 10 through 21 and a sufficiently large coefficient prime p. The last qualification is uniform in n and depends on the surface. The result includes geometric Picard rank one under the stated endomorphism condition. No product presentation or conjectural leading coefficient is used.

* Sections 1–9 give a character description at level p^n. The labels are primitive isotropic vectors. A single relation on a pair of labels recovers global linearity.
* Sections 11–13 use the even Clifford algebra and K. Ito's torsion weight-monodromy theorem to remove bad primes away from p from the ray modulus.
* Sections 14–19 give three tests directly on characters at good ordinary unramified places above p. At other places over p the general statement retains the propagated Bloch–Kato condition on the reconstructed class.
* Theorems B and C give a first-level test in the point field alone when all places over p are good ordinary and unramified. The test uses homogeneity and primes of relative degree p.
* Theorem D replaces the addition relation at any level by tests on triples of degree-one prime ideals. Their common labeling must be retained.
* Corollary E describes both finite-level group orders from the same sequence of counts, including the archimedean correction. Stabilization proves finiteness on one side and determines the finite quotient on the other.

## Limits

This is a reduction to arithmetic input. There is no claim that a particular finite list of prime ideals suffices. Already in transcendental dimension 21 the first point field has degree p^20 − 1. This note does not prove general finiteness, finite support, a motivic regulator identity or an analytic leading-term formula. The draft underwent internal adversarial review. Independent specialist review and priority assessment remain open.

## Source

The archive contains the English PDF, this guide and a self-contained Typst source. The references in the PDF are hyperlinks. Build with Typst 0.15 and Libertinus Serif and New Computer Modern Math.

    typst compile K3-ConeDescent.typ
