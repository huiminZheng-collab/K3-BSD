# Vertical regulators on K3 double planes

[English research draft](K3-VerticalRegulators.pdf) · [Typst source, arithmetic checks and output](K3-VerticalRegulators.zip)

This paper studies the integral regulator at two for degree-two K3 surfaces over number fields.

- **A, pp. 2–6.** At an odd prime with good plane reduction before a ramified quadratic twist, the vertical boundary describes the torsion of degree-three étale cohomology modulo unramified classes. Every rational two-torsion point of the reduced branch Jacobian occurs locally.
- **B, pp. 7–10.** In the setting of [Twist vanishing](K3-TwistVanishing.pdf), two final ramified primes can be chosen to detect an integral basis. With a rational point, the two corresponding vertical cycles on the indicated open arithmetic model have trivial integral cycle class. The mod-two classes in degree three remain independent.
- **C, pp. 11–22.** A separate family has two conic symbols giving a rank-two direct summand of the compact Bloch–Kato Selmer group at two and independent real regulators. The norm constants are 17 and −13. The diagonal inertia calculation works at the explicit starting parameter. The geometric Picard number one assertion and the real independence use varying parameters.
- **D, pp. 23–24.** On a fixed surface, rational curves of bounded degree cannot supply the minus transcendental regulator for infinitely many quadratic twists.
- **E, pp. 25–28.** Under the starting hypotheses in B and the model hypotheses on p. 25, n selected factors give at least n−2 independent vertical classes of order two in the Chow group of the regular proper arithmetic model. Each dies on the generic fiber and over every completed local integer ring. Page 27 gives an exact relation with the missing primitive regulator directions modulo two.
- **F, pp. 29–31.** With a rational point and the integral comparison of [Integral local factors](K3-Coefficient.pdf) at two, their span in degree-four syntomic cohomology has dimension exactly n−2. Lifting both cohomological relations to rational equivalences modulo the old torsion cycles would give a basis at two.

B, E and F rely on the previous twist descent draft and its stated inputs. C does not assume that descent. Its twist by 221 is nonsplit at two. No equality of its compact rank with two is asserted. No absolute special-value formula is established.

## Reproduction

Compile `K3-VerticalRegulators.typ` with Typst 0.15 and Libertinus Serif. Run `python check_vertical_regulators.py` with Python 3 and SymPy 1.14, with assertions enabled. The program checks the equations, conic restrictions, normal derivatives, norm identities, root simplicity and geometric smoothness in the three specified characteristics. It does not check global cohomology, specialization or regulator independence. The paper is a working draft for independent verification.
