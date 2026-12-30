# Selmer groups and leading terms of K3 surfaces

Two English research drafts for independent review, December 2026. This bundle separates a local calculation for general K3 surfaces from a global special-value argument for a restricted family.

* [An adjoint formula for Kummer K3 surfaces over totally real fields](K3-Hilbert.pdf) proposes an integral comparison at specified primes for squares of semistable elliptic curves. Page 1 states the local and residual hypotheses. Theorem B treats new character spaces in an auxiliary tower. Pages 14–15 use the OpenAI BSD preprint at two consecutive levels. Theorem E removes the ground-field modularity assumption, retaining the hypotheses on the coefficient prime. Pages 24–25 cover certain twists and compatible correspondences. The supersingular example at eleven gives order eleven over the rationals and a lower bound over the stated cubic field.
* [Residual Selmer groups of K3 surfaces](K3-Residual.pdf) treats the first layer for arbitrary K3 surfaces at unramified good primes of residue characteristic at least five. It gives a ray class description with the transgression and invariant terms retained. The higher-level calculation requires an additional local test. Pages 10–16 give a separate special-value calculation in a CM family, including the prime three under the stated hypotheses.

Both papers concern Selmer groups defined using the **geometric Brauer module**. They make no finiteness assertion for the full arithmetic Brauer group. For a general K3 surface, the exact leading coefficient, the necessary regulator classes and the comparison at all primes remain outside these arguments.

## Reproduction

The [source archive](K3-Selmer-Comparison.zip) includes standalone Typst sources, PDFs, verification scripts, logs, individual reading guides and SHA-256 manifests. Verify each directory using its own manifest. The scripts check finite calculations and examples. They do not verify the proofs of the external inputs, which include recent preprints. The drafts have undergone internal adversarial checks. No external peer review or priority claim is intended.


## File checksums

```
c90db3fea9711c96e546dd797d5ce58a6cef2229f5f7df80df5594ba28cbacc6  K3-Hilbert.pdf
8c2200a6cfeb05cc94b5e7a7d0197df0a361d8a97384b346a83ec4068dc4f17c  K3-Residual.pdf
1443e798cd840ea1142fd55030a28d9b9bdffa9bcddb458102b0d056ea86f3ae  K3-Selmer-Comparison.zip
```
