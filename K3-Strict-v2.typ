// Typst 0.15. Self-contained. Compile with typst compile K3-Strict-v2.typ
#set document(title:"Everywhere locally trivial classes on diagonal K3 surfaces",author:"Research note",keywords:("K3 surfaces","Galois cohomology","complex multiplication","Kummer theory"))
#let ink=rgb("#192B40")
#let teal=rgb("#266650")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces over number fields #h(1fr) Short note
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Localization of the transcendental representation #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.5pt,fill:ink)
#set par(leading:0.77em,spacing:0.98em,justify:true)
#show math.equation.where(block:true): set block(above:1.0em,below:1.0em)
#show math.equation: set text(font:"New Computer Modern Math",size:1em)
#show link: set text(fill:teal)
#let tag(t)=text(size:9.5pt,weight:"bold",fill:teal,tracking:0.07em,t)
#let head(num,title) = {
 tag(num)
 v(3pt)
 text(size:19.6pt,weight:"bold",fill:ink,title)
 v(6pt)
}
#let sub(t) = block(above:1.16em,below:0.72em,sticky:true)[#text(size:14pt,weight:"bold",fill:teal,t)]
#let note(body)=block(above:12pt,below:11pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#ECF6F5"),stroke:(left:2pt+teal),breakable:false)[#body]
#let small(body)=block(above:14pt,below:14pt)[#set text(size:11.5pt,fill:secondary);#set par(leading:0.63em);#body]
#let Q=math.bb("Q")
#let Z=math.bb("Z")
#let endproof=box[#text(fill:teal)[□]]


#let NS=math.op("NS")
#let im=math.op("im")
#let Et=math.upright("ét")
#let CC=math.bb("C")
#let PP=math.bb("P")
#let gm=math.bb("G")
#let Sha=math.upright("Ш")

#let gln="https://arxiv.org/pdf/1910.06257"
#let cor="https://arxiv.org/pdf/1710.11116"

#let Tr=math.op("Tr")
#let OO=math.cal("O")
#let Sel=math.op("Sel")
#let ord=math.op("ord")
#let Ind=math.op("Ind")
#let NN=math.op("N")
#let wp=math.op("℘")
#let hh="https://arxiv.org/pdf/math/9707236"
#let bg="https://perso.ens-lyon.fr/laurent.berger/autrestextes/tamagawa.pdf"
#let sc="https://arxiv.org/pdf/math/0511228"

#let tiny(body)=block(above:6pt,below:6pt)[#set text(size:11.3pt,fill:secondary);#set par(leading:0.56em);#body]
#let tb = (x,y)=>(bottom:if y==0 {0.8pt+teal} else {0.35pt+linecol})
#let lead(t) = text(size:14pt,fill:secondary,t)

#let fin="https://www.numdam.org/item/AST_1994__223__59_0.pdf"
#let brc="https://math.stanford.edu/~conrad/papers/notes.pdf"

#let vP=math.op("v")
#let lenp=math.op("length")
#let tor=math.op("tors")
#let Fil=math.op("Fil")
#let cris=math.op("cris")
#let dR=math.op("dR")
#let Cl=math.op("Cl")
#let inv=math.op("inv")
#let loc=math.op("loc")
#let ff=math.bb("F")
#let num=math.op("#")
#let jet=math.op("jet")
#let HL=math.op("H")
#let tf=math.op("tf")
#let PD=math.op("PD")
#let kerp=math.op("ker")
#let rad=math.op("rad")
#let Vp=math.op("V")

#let ddf=math.upright("d")

#let AS=math.op("AS")
#let bk="https://arxiv.org/pdf/1607.00523"
#let win="https://www.numdam.org/item/10.24033/asens.1440.pdf"
#let rec=math.op("rec")
#let Gal=math.op("Gal")
#let Hom=math.op("Hom")
#let Fr=math.op("Fr")
#let Ainf=$A_infinity$
#let red=math.op("red")
#let ai=math.op("A")

#let bf="https://arxiv.org/pdf/2206.09874"
#let kat="https://www.numdam.org/article/AST_2004__295__117_0.pdf"
#let adt="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let ttate="https://math.stanford.edu/~conrad/BSDseminar/refs/TateICM.pdf"
#let SS=math.cal("S")
#let DD=math.cal("D")
#let LL=math.cal("L")
#let RR=math.bb("R")
#let VV=math.cal("V")
#let RG=math.op("RΓ")
#let fib=math.op("fib")
#let coker=math.op("coker")
#let dd=math.op("det")
#let ar=math.upright("ar")
#let length=math.op("length")
#let reci=math.op("rec")
#let Reg=math.op("Reg")
#let per=math.op("per")
#let rank=math.op("rank")
#let TNC=math.upright("TNC")
#let base=math.upright("B")
#let Lt=math.op("L")
#let AA=math.bb("A")
#let vol=math.op("vol")
#let Frob=math.op("Frob")
#let ordp=math.op("ord")
#let Art=math.op("Art")
#let Col=math.op("col")
#let src=math.upright("src")
#let ind=math.op("ind")

#let sgn=math.op("sgn")
#let nr=math.op("nr")
#let ex=math.op("exc")
#let hecke="https://math.berkeley.edu/~apaulin/NumberTheoryNotes.pdf"

#tag[01   /   RESEARCH NOTE   •   PROOF FOR REVIEW]
#v(8pt)
#text(size:20pt,weight:"bold")[Everywhere locally trivial classes \ on diagonal K3 surfaces]
#v(6pt)
#lead[An elementary descent at three for the transcendental plane]
#v(10pt)
Let $n$ be positive, squarefree and prime to six. Put $D=3n$ and work over $Q$. Let $X=X_D$ be the smooth double cover of the plane
$ w^2=D(x^6+y^6)-z^6 $
in weighted projective space of weights $(1,1,1,3)$. Take the orthogonal complement of all $c_1(L) in H^2_(Et)(overline(X),Z_3(1))$ under cup product,
$ U={u in H^2_(Et)(overline(X),Z_3(2)) : u ∪ c_1(L)=0 forall L in "Pic"(overline(X))}. $
Thus $U$ is the transcendental lattice $T$ of untwisted cohomology, twisted by two. Set $V=U ⊗_(Z_3) Q_3$, $W=V\/U$. Define
$ K_3(D)=ker(H^1(Q,W) -> product_v H^1(Q_v,W)). $
All places occur. This is the strict kernel for a torsion Galois representation. It lies in the Bloch–Kato Selmer group because zero satisfies every finite local condition.

#note[*Theorem.* Let $i$ count prime factors of $n$ congruent to two modulo three. Then
$ dim_(ff_3) K_3(D)[3] >= max(0,i-1). $
If all prime factors of $n$ are congruent to two modulo three, the dimension is exactly $i$ when all are $±1$ modulo nine, and $i-1$ otherwise. In particular the three-rank is unbounded. For the mixed example $D=4389$ one has $K_3(D)=0$.]

The proof uses the geometric lattice, Kummer theory and reciprocity. Pages 8–10 give rank bounds for mixed parameters and a self-pairing obstruction. For both $D=183$ and $D=903$ the linear constraints permit a nonzero character, yet the pairing gives $K_3(D)=0$.

#small[*Scope.* The module is the torsion quotient of the transcendental plane twisted by two. The theorem makes no assertion about the size of the Brauer group. This note is a standalone argument for review. No priority claim is made.]

#pagebreak()

#head[02   /   GEOMETRY][An isometry from two maps]
Let $F=Q(zeta_3)$ and $E=E_D$. For $E_c:Y^2=4X^3-c$ write $omega_c=ddf X\/Y$. Consider the smooth projective models $C$ of $D(x^6+y^6)=1$ and $A$ of $t^2=s^6-1$. The rational map
$ f:C times A ⇢ X, quad (x,y,s,t) mapsto (s x,s y,t) $
on the chart $z=1$ has degree six. There are six choices of $s$ generically. Put $a=x y$, $b=D(x^6-y^6)$ so $b^2=1-4D^2 a^6$. The two maps
$ (x,y) mapsto (a^(-2),2 b a^(-3)), quad (s,t) mapsto (s^2,2 t) $
give $h:C times A -> E_(16D^2) times E_4$ of degree $6 dot 2 dot 2=24$. The first step recovers $x^6$ and then $y=a\/x$. Differentiating on $C$ gives $ddf a\/b=x ddf y-y ddf x$. For $sigma=ddf x' ∧ ddf y'\/w$,
$ f^∗ sigma = (s\/t) ddf s ∧ (x ddf y-y ddf x)=h^∗(omega_(16D^2) ∧ omega_4). $

Take on the target of $h$ the plane $P$ in the tensor component invariant under $([zeta_3],[zeta_3^(-1)])$. Its two Hodge types are $(2,0)$ and $(0,2)$. On resolving $f$ the added classes are algebraic. The rational image $f_* h^∗ P$ is a plane by the differential identity and conjugation. Its orthogonal complement is algebraic by the Lefschetz theorem, giving geometric Picard rank twenty. Hence $f^∗T=h^∗P$ and $I=h_* f^∗\/24$ on $T$ has inverse $f_*h^∗\/6$. The intersection forms satisfy $24 (I x,I y)=6(x,y)$.

#note[Take $lambda^6=16D$, $mu=2\/lambda$. Coordinate scaling on each elliptic factor gives $k:E^2 -> E_(16D^2) times E_4$. Galois conjugates differ by opposite sixth roots and agree on $P$. Thus $2 k^∗ I$ is an isometry taking $sigma$ to $omega ⊗ omega$. The two graph constructions and their inverses are integral away from six. Averaging over $F(lambda)$ costs only powers of two and three.]

#pagebreak()

#head[03   /   INTEGRAL COMPARISON][The geometric lattice inside the CM plane]
Put $F=Q(zeta_3)$, $OO=Z[zeta_3]$, $tau=sqrt(-3)$. Identify the period lattice of $E_D$ with $Omega OO$ where $Omega$ is the least positive real period. Indeed $g_2(OO)=0$ and $g_3(OO)>0$. The sum of inverse sixth powers over the nonzero elements is six times an absolutely convergent Euler product over ideals, positive by pairing conjugate ideals. Scaling to $g_3=D$ thus uses a positive real factor. On homology the equal-character plane is the first summand of
$ F ⊗_Q F -> F ⊕ F, quad a ⊗ b mapsto (a b,a overline(b)). $
The intersection with $OO ⊗ OO$ maps to $tau OO$. Indeed the kernel of the second projection on the tensor lattice is generated over the left copy of $OO$ by $1 ⊗ zeta_3-overline(zeta_3) ⊗ 1$. This vector has square two by the alternating product with the Künneth sign. Invariance under the left CM rotation gives the metric $Tr(x overline(y))\/3$ on the plane.

#sub[Transport from the surface]
Use the isometry on page 2. Both directions are integral after inverting six. The étale lattice in the convention of Gvirtz–Loughran–Nakahara already lies in degree two twisted by one, so our $U$ adds one twist to theirs. By Poincaré duality we can use the homology coordinates above for the twist by two.

By #link(gln+"#page=44")[Gvirtz–Loughran–Nakahara, Lemma 8.4 and the computation before Definition 8.5], the underlying geometric plane has Gram matrix $mat(24,12;12,24)$, hence metric $12 Tr(x overline(y))$ on $OO$. All twists here are isomorphic over $overline(Q)$. A rational similarity of imaginary quadratic norm planes is multiplication by a scalar, possibly after conjugation. This follows by dividing by the image of one and considering its perpendicular line. The scalar has norm 36. Its ideal away from six is trivial by integrality in both directions. Two is inert and three ramified, so the ideal must be $6 OO$. At three alone, norm valuation two already gives $tau^2 OO_3=6 OO_3$.

#note[*Conclusion.* The actual lattice is $6 OO ⊂ tau OO$ of index twelve. Conjugation acts by the ordinary involution. For the three-adic calculation, division by six carries $V\/U$ to $F_3\/OO_3$, where $F_3=F ⊗ Q_3$ and $OO_3=OO ⊗ Z_3$. The absolute Galois group of $F$ acts on the plane by the square of the character of the covariant elliptic Tate module, by the multiplication coordinate above.]

#pagebreak()

#head[04   /   THREE-TORSION][The connecting class and its local behavior]
Write $M=W[3]$. Via page 3, $M=OO_3\/3$ using multiplication by three on the representatives in $3^(-1) OO_3$. There is an exact sequence
$ 0 -> mu_3 -> M -> ff_3 -> 0. $
The subspace is $tau OO_3\/3$ and the quotient is reduction modulo $tau$. We check the extension class.

#sub[The square of the elliptic character]
The nonzero three-torsion points on $E_1$ have abscissae $0,1,zeta_3,zeta_3^2$ by the division polynomial. Over $F$ every vector is therefore fixed up to sign. Linearity makes the sign common to all vectors. The square of the character is trivial modulo three.

An isomorphism from $E_1$ to $E_D$ scales the coordinates by $D^(1\/3)$ and $D^(1\/2)$. For $xi=g(D^(1\/6))\/D^(1\/6)$ the change of scaling $(xi^2,xi^3)$ acts on the differential by $xi^(-1)$, hence by that scalar on the complex uniformization. Squaring gives $xi^(-2)$ on the multiplication plane, up to conjugation. Since $zeta_3 equiv 1+tau\/2 mod tau^2$, the action of $g in G_F$ on $M$ is multiplication by $1+tau k_D(g)$ with $k_D$ the Kummer cocycle of $D$ up to sign. Complex conjugation fixes one and negates $tau$. Thus the submodule has the cyclotomic action, and the boundary of one in the quotient is the class of $D$ up to sign. Restriction to $F$ detects this class since two is invertible modulo three.

#note[The extension is nonsplit globally and at three by valuation. Neither globally nor at three does $mu_3$ have fixed vectors. Thus $W$ has zero invariants in both cases, since any nonzero invariant of finite three-power order would produce one of order three. Consequently
$ H^1(Q,M) ≃ H^1(Q,W)[3], quad H^1(Q_3,M) ≃ H^1(Q_3,W)[3]. $]

At each $l ∣ n$, a cubic inertia group acts through a primitive cube root of unity, by twisting the good tensor plane of $E_1$. Its invariants on $W$ are exactly $W[tau]$ in the multiplication coordinate. This line has action $mu_3$ by the exact sequence. It has local invariants precisely when $l equiv 1 mod 3$.

#pagebreak()

#head[05   /   KUMMER THEORY][Producing locally trivial classes]
By the sequence on page 4 the map from $Q^×\/(Q^×)^3$ to $H^1(Q,W)[3]$ has kernel the line of $D$. On the subspace spanned by primes dividing $n$ it is injective, because $D$ has valuation one at three.

#sub[Local equations]
Write $x=product_(l ∣ n) l^(e_l)$ with $e_l in {0,1,2}$. Require
$ x equiv ±1 mod 9, quad x D^(-e_l) in (Q_l^×)^3 quad (l ∣ n, l equiv 1 mod 3). $
At three the unit condition is equivalent to being a cube by the local logarithm. At every prime $l ∣ n$, the local Kummer class is a multiple of the class of $D$. For $l equiv 2 mod 3$ this holds automatically by Hensel since all units are cubes. In either case the boundary on page 4 kills the local class.

At $q ∤ 3 n$ the class of $x$ is unramified by Hensel over the unramified closure. The representation is unramified as well. For $q>3$ use good reduction. At two compare $E_D$ with $E_(-1)$ in the good model $y^2+y=X^3$. The quotient $-D$ is a unit cube, so the remaining quadratic twist disappears on the tensor square. Frobenius has no eigenvalue one on $V$ by purity. Hence Frobenius minus one is surjective on $W$, and unramified degree one for $W$ vanishes. The real place has no three-part.

#note[Each displayed test is one linear equation on the exponents over $ff_3$. At a split prime use the cubic residue of the unit $x D^(-e_l)$ modulo $l$. At three use the unit group modulo nine divided by its cubes. With $r$ split prime factors the dimension of the solution space is at least $(i+r)-(1+r)=i-1$. Every independent solution gives an independent element of $K_3(D)[3]$.]

There are infinitely many primes congruent to two modulo three. Otherwise three times the product of all such primes minus one has a new prime factor of this type. Omitting two still leaves infinitely many. Taking arbitrarily long squarefree products proves unboundedness.

#pagebreak()

#head[06   /   RESIDUAL DESCENT][When the local tests are exhaustive]
Put $M=W[3]$ and lift a class in $K_3(D)[3]$ uniquely to $H^1(Q,M)$. Denote its image under the projection $M -> ff_3$ by $chi$. This is an additive cubic character, allowing zero. At three it is zero, since $W^(G_3)=0$ by the valuation of $D$ and the nonsplit extension on page 4. At each inert prime $l$ dividing $n$ it also vanishes since $W^(G_l)=0$ there. Outside $3n$ the lift is unramified since both modules are inertia-trivial and the map on homomorphisms from inertia is injective.

By rational class field theory, $chi$ is therefore a sum of cubic characters modulo the split primes dividing $n$. Indeed at such a prime the principal units have no cubic quotient. There is no everywhere unramified character over $Q$. The sum has to vanish on 3 and on each inert prime dividing $n$.

#sub[If the projection vanishes]
In that case the lift comes from a Kummer class $x$ modulo the line of $D$. Outside $3n$ the valuations of $x$ are multiples of three, since the residual inclusion is injective on inertia cohomology there. Normalize to zero valuation at three using $D$, and remove cubes. Triviality at three now makes $x$ a local cube. At a split $l ∣ n$ a class in the kernel of $H^1(Q_l,M) -> H^1(Q_l,W)$ comes from $W^(G_l)\/3$. Write $rho$ for the local multiplier on $W$. Lifting the invariant $1\/tau$ to $1\/(3 tau)$ gives in $M$
$ b_l(g)=(rho(g)-1)\/tau mod 3. $
Modulo $tau$ this is a nonzero multiple of the ramified Kummer character of $D$. Therefore a class with zero projection must be zero already in $H^1(Q_l,M)$. These are exactly the tests on page 5.

#note[If all prime factors of $n$ are inert, $chi=0$ and $dim K_3(D)[3]$ is their number, reduced by one if some factor is not $±1$ modulo nine. Page 7 gives full details for the mixed example. $K_3(4389)=0$. Every class in this kernel is killed by a power of three, so vanishing on three-torsion suffices.]

#pagebreak()

#head[07   /   EXAMPLES][Three strict kernels by hand]
#sub[Two all-inert examples]
For $D=2703=3 dot 17 dot 53$, both primes of $n$ are $-1$ modulo nine. Thus $K_3(D)[3]$ has basis the images of 17 and 53. For $D=2805=3 dot 5 dot 11 dot 17$ the primes are again inert. The only condition is that the exponents of 5 and 11 coincide modulo three, since $5 dot 11 equiv 1 mod 9$ and 17 is $-1$ modulo nine. Here a basis is given by 17 and 55. The assertion in each case concerns the subgroup killed by three.

#sub[The mixed case with vanishing]
For $D=4389$ a possible character $chi$ on page 6 is a combination of characters of conductors 7 and 19. At 11 the tests are $11^2 equiv 2 mod 7$ and $11^6 equiv 1 mod 19$. Thus the conductor-seven coefficient is zero. At three the test $3^6 equiv 7 mod 19$ kills the remaining coefficient.

Write $x=7^a 11^b 19^c$. In the table below a row at $l=7,19$ contains the cubic tests on the three basis elements. For the element equal to $l$ first replace it by $l\/D$ as prescribed on page 5.
#v(3pt)
#table(columns:(1.55fr,0.8fr,0.8fr,0.8fr,1.75fr),stroke:tb,inset:5pt,
[*Test*],[*7*],[*11*],[*19*],[*Equation*],
[sixth power mod 19],[1],[1],[11],[$c=0$],
[unit mod 9 up to sign],[2],[2],[1],[$a+b=0$],
[square mod 7],[4],[2],[4],[$2a+b+2c=0$])
#v(6pt)
The equations have only the zero solution. This proves vanishing of the strict kernel. The same test would not force vanishing for a group allowing a nonzero localization at three.

#note[*Input for the geometry.* The calculation of the geometric lattice on page 3 uses #link(gln+"#page=44")[Gvirtz, Loughran and Nakahara, _Quantitative arithmetic of diagonal degree 2 K3 surfaces_, Lemma 8.4 and the following pairing computation]. All subsequent calculations use the explicit representation, the Kummer sequence and class field theory. The examples require no numerical approximation.]

#pagebreak()

#head[08   /   MIXED PARAMETERS][A second use of the cubic residue matrix]
Choose additive coordinates over $ff_3$ for the unit cube quotients at three and at each split $l ∣ n$. Use the same coordinates each time a place occurs. Write $B$ for the matrix of the tests on page 5, $B_s$ for its $r$ split rows and $h=dim ker B$. The columns are indexed by all primes dividing $n$. At $l$ write $u_l$ for the coordinate on units, so
$ (B_s)_(l,q)=cases(u_l(q) & q != l, u_l(l\/D) & q=l). $

#note[*Proposition.* If $k=dim_(ff_3) K_3(D)[3]$, then
$ h <= k <= h + r - rank B_s. $
In particular full row rank of $B_s$ gives an exact computation, with no restriction on the number of inert primes.]

#sub[Proof by reciprocity]
For a projected character $chi$ as on page 6 write $chi_v$ also for the additive character of $Q_v^×$ given by local reciprocity. Its restriction to units at a split prime $l ∣ n$ is $a_l u_l$. The vector $a$ determines $chi$ because their common kernel consists of everywhere unramified characters of $Q$, hence is zero.

At $l$ the only possible residual localization of a strict class is a multiple of $b_l$. Its projection cuts out the local cubic extension generated by a cube root of $D$ if nonzero. The norm of this root is $D$, so $chi_l(D)=0$. For a prime $q ∣ n$, apply global reciprocity to $q$. At three, the real place and the inert divisors of $n$ the character is zero. Every other place outside the split divisors contributes zero on the unit $q$. In the term $l=q$ at a split divisor one may replace $q$ by $q\/D$. Thus
$ 0=sum_v chi_v(q)=sum_(l " split") a_l (B_s)_(l,q). $
This puts $a$ in the left kernel of $B_s$. The kernel of projection has dimension exactly $h$ by pages 5–6. This proves the bounds. #endproof

#small[There is also the equation $sum_l a_l u_l(3)=0$ by reciprocity on three. It follows by summing the columns of $B_s$, since the product of the modified entries in each row is $1\/3$. We do not assume that every vector in the left kernel lifts.]

#pagebreak()

#head[09   /   THE LOCAL PAIRING][Which connecting lines are isotropic?]
Fix an identification $⋀^2 M ≃ mu_3$ using page 4. Local cup product followed by this alternating determinant and the invariant gives a symmetric form on $H^1(Q_l,M)$ with values in $ff_3$. Use the same global identification at all places.

#note[*Lemma.* At a split $l ∣ n$, the line of $b_l$ is isotropic if and only if $l equiv 1 mod 9$.]

#sub[An auxiliary unramified twist]
Write $epsilon$ for the three-adic cyclotomic character. On $G_l$ it takes values in $1+3 Z_3$. The multiplier $rho$ has determinant $epsilon^2$ on $OO_3$, since the elliptic Tate module has determinant $epsilon$ and its CM multiplier is squared. Put
$ rho'=epsilon^(-1\/2) rho, quad b'_l(g)=(rho'(g)-1)\/tau mod 3 $
using the unique square root in $1+3 Z_3$. This gives the same $M$ after reduction. The lattice $U'=OO_3$ with this auxiliary action has determinant $Z_3(1)$. Choose its determinant pairing lifting our chosen residual one, possible since the space of alternating pairings has rank one.

The integral cocycle $g mapsto (rho'(g)-1)\/tau$ is a coboundary over $F_3=F ⊗ Q_3$, the rational plane. Its self-cup therefore vanishes in $H^2(Q_l,Q_3(1))$. The map from $H^2(Q_l,Z_3(1))$ is injective by local duality, or by the local invariant maps. Reduction proves that $b'_l$ is isotropic.

#sub[The discrepancy]
The difference $b_l-b'_l$ lies in $tau OO_3\/3=mu_3$. It is unramified since $rho' equiv 1 mod tau$ and $(epsilon^(1\/2)-1)\/tau$ is divisible by $tau$. At arithmetic Frobenius its value is $(sqrt(l)-1)\/tau mod 3$, nonzero exactly when $l ≢ 1 mod 9$. The difference pairs with $b'_l$ through its ramified projection to $ff_3$. This pairing is nonzero whenever the difference is nonzero, by local reciprocity since $D$ has valuation one. The difference has zero self-pairing, so expanding the square of $b_l$ proves the lemma. #endproof

#pagebreak()

#head[10   /   GLOBAL OBSTRUCTION][The quadratic equation on characters]
Write $m$ for the number of split divisors of $n$ that are nontrivial modulo nine, meaning $l ≢ 1 mod 9$. With $a$ as on page 8, we have
$ sum_(l " split") (l-1)/3 a_l^2=0 quad "in" ff_3, quad k <= h + min(r-rank B_s, r-m+floor(m\/2)). $
Indeed the vector $a$ on page 8 records the local coefficient of $b_l$ at each split prime up to a nonzero scalar, since the projection of $b_l$ is ramified. By global reciprocity for the cup product of two residual lifts, these vectors form a totally isotropic subspace for a diagonal form. Each diagonal coefficient is the local self-pairing up to a nonzero square. At three and the inert divisors the residual lifts vanish. Elsewhere outside the split divisors both classes are unramified, so the cup vanishes by cohomological dimension one or by the order of the real Galois group.

#sub[Keeping track of the square classes]
Identify $1 ∧ tau$ with $zeta_3$ and take $tau=1+2 zeta_3$. If $g(D^(1\/3))\/D^(1\/3)=zeta_3^kappa$, then $rho' equiv zeta_3^(-kappa) mod 3$ on each split decomposition group in the convention of page 4. Hence $b'_l$ projects to $kappa$ since $-1\/2=1$ in $ff_3$. Conjugating the CM convention only changes a common sign.

The coefficient of $tau$ in the difference on page 9 has Frobenius value
$ t_l=-(sqrt(l)-1)\/3 equiv (l-1)\/3 mod 3. $
Thus the cross term is the pairing of the Kummer class of $D$ with the unramified character of value $t_l$. Its invariant in $ff_3$ is $t_l v_l(D)=t_l$ up to the common reciprocity sign. The factor two in the square is common as well. Rescaling any coefficient $a_l$ by a nonzero element of $ff_3$ does not change its square. This proves the equation.

By page 9 the radical has dimension $r-m$. In the nondegenerate quotient a totally isotropic subspace lies in its orthogonal complement, giving the stated bound. When $m=1$ that coefficient must vanish. When $m=2$ and the two primes agree modulo nine, both coefficients must vanish since $x^2+y^2$ is anisotropic over $ff_3$.

#note[*Example.* Take $D=183=3 dot 61$. Here $3^5 equiv -1 mod 61$, so three is a cube modulo 61. Thus $B_s=0$ and the linear constraints alone allow a nonzero character. Yet $61 equiv 7 mod 9$ gives $m=r=1$ and $h=0$. Hence $K_3(183)=0$.]



#pagebreak()

#head[11   /   APPLICATIONS][A two-prime obstruction and earlier descent]
#sub[Two nonzero diagonal coefficients]
Take $D=903=3 dot 7 dot 43$. At the two split primes the tests on the ordered basis $(7,43)$, before taking additive coordinates, are
#table(columns:(1.7fr,0.75fr,0.75fr,1.4fr),stroke:tb,inset:6pt,
[*Test*],[*7*],[*43*],[*Condition*],
[square mod 7],[4],[1],[$e_7=0$],
[14th power mod 43],[6],[1],[$e_7=0$],
[unit mod 9 up to sign],[2],[2],[$e_7+e_(43)=0$])
So $rank B_s=1$ and $h=0$. Both the linear test and the general dimension bound leave room for one projected character. The two split primes are both seven modulo nine.

#note[The actual equation on the projected character is $2a_7^2 + 2a_(43)^2 =0$ over $ff_3$. Therefore both coordinates vanish. This proves $K_3(903)=0$.]

#sub[Relation to elliptic descent]
The residual extension is familiar. For the Fermat cubic $x^3+y^3=D$ in the model $y^2=x^3-432D^2$, use #link("https://arxiv.org/pdf/2405.09311#page=29")[Koymans–Smith, §4.1, (4.2)–(4.3)] for the second family $E_(-27d,t)$ with $d=1$ and $t=4D$. The extension class is $-27D^2$, giving $M$ after rescaling the submodule. This identification alone does not determine the connecting lines for $W$.

#small[For earlier three-isogeny bounds see #link("https://doi.org/10.1016/0022-314X(86)90075-2")[Satgé, Proposition 2.8] and #link("https://www.numdam.org/item/JTNB_2021__33_3.2_945_0.pdf#page=17")[Kezuka, Theorem 3.1 and its proof]. The focus here is the geometric K3 lattice, the local conditions it induces and their effect on strict classes. No priority is claimed for unboundedness in elliptic descent.]

#small[*Reproduction.* The accompanying #raw("verify_strict.py") enumerates the residue tests and projected character constraints for all examples, including the empty case $D=3$. The pairing argument and identification of the lattice are mathematical inputs.]