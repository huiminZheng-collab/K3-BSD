# Mixed ramification for arbitrary K3 surfaces

[English draft](K3-WeakInertia.pdf) · [Source and finite checks](K3-WeakInertia.zip)

## What is proved subject to the earlier inputs

Fix a projective K3 surface over a number field. For sufficiently large p, start from the extensions of [Cyclic descent with endomorphisms](https://github.com/huiminZheng-collab/K3-BSD/blob/0815a1de11917bdcda6fd6b0b17ec0e711c4039e/K3-EndomorphismDescent.pdf). Prescribe all elementary divisors of a faithful character in the range on p. 2 and compute the discrete and compact modules over the field. This keeps any divisible corank already present on the base field. It does not prove that the original group is finite.

- Pages 2–12 give the statement, proof and relative length identity.
- Pages 13–16 give a uniform bound for the additional primes, the Galois action and the norm on compact classes.
- Pages 17–18 keep the lower field, ramified primes and conductors fixed while changing the primitive dual group.
- Pages 19–21 apply the result to [Cofactors and higher regulators](https://github.com/huiminZheng-collab/K3-BSD/blob/0815a1de11917bdcda6fd6b0b17ec0e711c4039e/K3-Cofactor.pdf). For one Kummer surface at 23 the two existence families have field Selmer lengths 1465 and 1466. The faithful class index lengths are 1480 and 1481. The minimum index length for a single rational orbit with integral étale image in the indicated space is 23 in both cases. There is no computation of a specific conductor.

The comparison with analytic values is confined to the particular surface and prime on pp. 19–21. The general case still needs a motivic basis and an analytic comparison. The prior drafts are research inputs whose hypotheses and proofs remain subject to independent verification.

## Reproduction

Compile `K3-WeakInertia.typ` in Typst 0.15 with Libertinus Serif. Run `python check_weak_inertia.py` with Python 3.10 or later, with assertions enabled. The script tests finite algebra and numerical identities. It does not compute global Selmer groups independently. The source bundle includes its output.
