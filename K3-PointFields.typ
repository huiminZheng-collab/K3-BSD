// Typst 0.15. Self-contained. Compile with typst compile K3-PointFields.typ
#set document(title:"Recovering a K3 Selmer group over torsion point fields",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#255678")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XVI #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Descent over torsion point fields #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.45pt,fill:ink)
#set par(leading:0.89em,spacing:1.47em,justify:true)
#show math.equation.where(block:true): set block(above:1.04em,below:1.04em)
#show math.equation: set text(font:"New Computer Modern Math",size:1em)
#show link: set text(fill:teal)
#let tag(t)=text(size:9.5pt,weight:"bold",fill:teal,tracking:0.07em,t)
#let head(num,title) = {
 tag(num)
 v(3pt)
 text(size:21pt,weight:"bold",fill:ink,title)
 v(6pt)
}
#let sub(t) = block(above:1.16em,below:0.72em,sticky:true)[#text(size:14pt,weight:"bold",fill:teal,t)]
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#EBF2F8"),stroke:(left:2pt+teal),breakable:false)[#body]
#let small(body)=block(above:7pt,below:5pt)[#set text(size:10.7pt,fill:secondary);#set par(leading:0.52em);#body]
#let ref(n)=text(fill:teal,size:9.6pt,weight:"bold")[#box[\[#n\]]]
#let thin = (x,y)=> if y==0 {(bottom:0.8pt+teal)} else {(bottom:0.35pt+linecol)}
#let th(body)=text(size:10.7pt,weight:"bold",fill:teal,body)
#let Q=math.bb("Q")
#let NS=math.op("NS")
#let Br=math.op("Br")
#let im=math.op("im")
#let Gal=math.op("Gal")
#let Xb=math.overline("X")
#let dual=math.op("Hom")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]
#let cc=math.bb("C")
#let an=math.upright("an")
#let SO=math.op("SO")
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let cmon="https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf"
#let Lie=math.op("Lie")
#let rank=math.op("rank")
#let Z=math.bb("Z")
#let End=math.op("End")
#let Tr=math.op("Tr")
#let FF=math.bb("F")
#let O=math.cal("O")
#let Hd=math.upright("Hdg")
#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let dualP=math.upright("D")
#let okref="https://github.com/huiminZheng-collab/K3-BSD/blob/76800801acb978177a61673fed40bea6dcc8f996/K3-OddKernel.pdf"
#let prim=math.upright("prim")
#let idn=math.op("id")
#let Hom=math.op("Hom")
#let spref="https://github.com/huiminZheng-collab/K3-BSD/blob/0667fe202eacd293b52cf4c6f5f2cac30b485949/K3-SpinResidues.pdf"
#let cris=math.upright("cris")
#let scref="https://github.com/huiminZheng-collab/K3-BSD/blob/a5819b986a4e0d059c5b09d66ebeb9f6008013bc/K3-SpinContent.pdf"
#let lift=math.upright("lift")
#let Sel=math.op("Sel")
#let sem="https://virtualmath1.stanford.edu/~conrad/mordellsem/Notes/L13.pdf"
#let obs="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf"
#let wang="https://arxiv.org/pdf/1401.0389"
#let gal="https://arxiv.org/pdf/1710.04577"
#let ds="https://github.com/huiminZheng-collab/K3-BSD/blob/a72be0bfd3fd80dcc092bb66a37f659f5733c8b9/K3-DivisionSelmer.pdf"
#let corank=math.op("corank")
#let fxref="https://github.com/huiminZheng-collab/K3-BSD/blob/a72be0bfd3fd80dcc092bb66a37f659f5733c8b9/K3-FixedPrime.pdf"
#let bzref="https://arxiv.org/pdf/0902.1548"
#let Liea=math.op("Lie")
#let bkl=math.cal("F")
#let Ev=math.op("Ev")
#let volu=math.upright("v")
#let cec="https://arxiv.org/pdf/1301.4724"
#let schcr="https://www.math.uni-bonn.de/people/scholze/CDM.pdf"
#let ray="https://math.stanford.edu/~conrad/papers/gpscheme.pdf"
#let refco="https://arxiv.org/pdf/1110.0228"
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:23pt,weight:"bold")[Recovering a K3 Selmer group over #linebreak()torsion point fields]
#v(6pt)
#tops[An ordinary local converse and a finite descent calculation]
#v(6pt)
Let $X\/K$ be a polarized K3 surface over a number field. Write
$ W=T_p Br(Xb), quad B=W ⊗ (Q_p\/Z_p), quad D_p (J)=H^1_f (J,B), $
where the local conditions are propagated from the rational representation. This is the discrete dual Selmer group associated with the transcendental part of $h^2 (X)(2)$. Take one fixed finite Galois extension $J\/K$ and a regular Kuga–Satake variety $A\/J$ as in §2. Put $W_a=W\/p^a W$, $U_a=A[p^a]$.

#note[*Theorem A.* For a set of rational primes $p$ of positive density specified in §§3 and 22, and every $a>=1$, there are a point $t in U_a$ and an injection
$ H^1 (G_(J,Sigma),W_a) arrow.r^(Ev) H^1 (J_a (t),U_a) $
identifying $D_p (J)[p^a]$ with
$ im Ev ∩ Sel_(p^a)(A\/J_a (t)). $
The point has order $p^a$.]

Here $Sigma$ consists of infinity, the places over $p$ and the bad places of $A$. The field $J_a\/J$ is cyclic of degree $p^a$ if $A$ has bad places, split at $p$ and unramified of full degree at every bad place. Otherwise take $J_a=J$. The field in the display adjoins one point. It can be the full division field over $J_a$. The prime set has relative density one among the primes splitting completely in a fixed number field.

Section 15 describes the image test using a finite extension cut out by the input Selmer classes. In particular it requires no K3 local finite subgroups. Theorem C removes transgression in a range including $End_Hd (T)=Q$ and geometric Picard number one. For CM or even relative dimension, Theorem D gives a direct extraction over a division field. Theorem E treats the remaining local tests in odd dimension. Stabilization and the leading term remain open here.

#pagebreak()

#head[02   /   SETUP][The representation and the map]
#set text(size:12.8pt)
Use the fixed enlargement of #link(fxref+"#page=2")[FixedPrime, §2], enlarging again so that $J$ is Galois over $Q$ and contains the normal closure of $E=End_Hd (T)$ and a field of #link(bzref)[Bogomolov–Zarhin, Theorem 0.1]. Good ordinary reduction persists under residue field extension. A density-zero exceptional set of places remains of density zero on passage to a finite extension, by bounded multiplicity and the norm inequality. We use natural density. We may take $J$ totally imaginary, with $A$ semistable and with trivial Galois action on geometric divisors.

Put $P=H^2 (X(cc),Q(1))_"prim"$ and $T=NS(Xb)_Q^perp subset P$. Put $r=dim T$. Since $dim P=21$, take $omega$ to be the product of a rational orthogonal basis of $P$. It is central and invertible in the Clifford algebra. As in #link(scref+"#page=2")[SpinContent, §2] and #link(spref+"#page=3")[SpinResidues, §3], first cohomology is a sum of regular left modules over $C=C^+(P)$. Galois acts through left multiplication by units lifting the orthogonal action on $P$. On $U=T_p A$ we use the transpose of left multiplication by $x omega$, denoted by
$ j:W ↪ End(U). $
Kummer theory identifies $W$ with the quotient by divisors, hence with the transcendental lattice off the divisor discriminant. Exclude finitely many primes so all rational decompositions, the regular model and its perfect trace dual, $omega^2$ and the forms are integral and unimodular where appropriate. The map $j$ stays injective modulo $p$ by the Clifford basis theorem.

#sub[The evaluation]
For $t in U_a$ and a cocycle $c$ with values in $W_a$ set
$ Ev_t (c)(sigma)=j(c(sigma))t, quad sigma in G_(J_a (t)). $
This is a cocycle by equivariance, and changing $c$ by a coboundary changes the evaluation by a coboundary. We specify $t$ in §§10 and 24. Choosing a point by a local calculation means using a fixed embedding of the algebraic closure into a local algebraic closure and then regarding the point as a geometric torsion point.

#pagebreak()

#head[03   /   THE PRIMES][Ordinary reduction and the extra congruence]
#set text(size:12.8pt)
Take sufficiently large rational primes $p$ splitting completely in $J$ such that at every $v|p$ both varieties have good reduction, $X$ is ordinary and
$ a_v=Tr("geometric Frobenius" | H^2 (Xb,Q_l)) ≢ 1 mod p, quad l!=p. $
Here $l$ is an auxiliary prime. These primes have relative natural density one among split primes. The ordinary assertion follows from #link(bzref+"#page=6")[Bogomolov–Zarhin, §3] since places above split primes have norm $p$. For the congruence, the Weil bound $abs(a_v)<=22p$ leaves only the possibilities $a_v=1+c p$ for integers $abs(c)<=23$.

On the compact image on $T_l A$, a lift $g$ of arithmetic Frobenius has multiplier $chi_l (g)=p$. Write $b(g)$ for the trace on the full twisted second cohomology, including the trivial divisor action. Then $a_v=p b(g)$ by orthogonality. For each $c$ consider
$ chi_l (g)(b(g)-c)=1. $
By #link(gal+"#page=7")[the Bogomolov–Serre homothety theorem] this compact group contains an open subgroup of scalar units. Such a scalar $u$ fixes $b$ by the endomorphism realization and multiplies the left side by $u^2$. In each scalar coset the equation has at most two solutions. Haar integration gives measure zero. The sets are closed and conjugation invariant, so finite Chebotarev applied to shrinking congruence neighborhoods proves density zero. A union bound over places gives the assertion for rational split primes.

#sub[The unit root]
At any of these places, normalized valuations of the roots for $H^2$ are $0,1,2$ with multiplicities $1,20,1$. Write $alpha_v$ for the unique unit root. Thus $alpha_v in Z_p^times$ and $alpha_v equiv a_v mod p$. The congruence in this section will eliminate a possible positive-weight cohomology group in §8.

#pagebreak()

#head[04   /   THE ORDINARY FILTRATION][Two weights on the Tate module]
#set text(size:12.38pt)
Fix $v|p$, so $k=J_v=Q_p$. First $A$ has ordinary reduction. To see this take the semisimple part of an auxiliary geometric Frobenius on first cohomology. Its image on $P$ has one reciprocal pair of eigenvalues with valuations $-1,1$, all others being units, by §3 and the twist. Compute over an algebraic closure with these valuations. For a maximal torus of $SO(P)$ write its vector eigenvalues as $1,b_i,b_i^(-1)$ for $1<=i<=10$. On the regular Clifford module a lift has eigenvalues
$ c product_(i in I) b_i, quad I subset.eq {1,...,10}, $
with equal multiplicity. Indeed in the spin model on the exterior algebra of a maximal isotropic space, scaling the generators by $b_i$ scales the contraction operators inversely. This realizes the required conjugation and the lift is unique up to scalar. The even algebra is the endomorphism algebra of this model. Thus there are two slopes differing by one with equal multiplicity. They must be zero and one by the slope bounds for an abelian variety.

Write the connected–étale sequence on Tate modules as
$ 0 arrow.r R arrow.r U arrow.r F arrow.r 0. $
Here $F$ and $R(-1)$ are unramified and have equal rank, by ordinarity and Cartier duality. On inertia $I_k$ take $d$ whose cyclotomic value $lambda$ generates $Z_p^times$ topologically. Such a lift exists since $k=Q_p$. Then $U=R ⊕ F_0$, where $F_0=ker(d-1)$ maps isomorphically to $F$ because $lambda-1$ is a unit. Write $pi:U arrow.r F$.

#sub[Three weights on the endomorphism summand]
On $End U$ conjugation by $d$ has eigenvalues $lambda,1,lambda^(-1)$, distinct modulo $p$. Its projectors are integral and preserve $j(W)$. In particular the corresponding splitting of $W$ reduces to every level.

#pagebreak()

#head[05   /   THE ORDINARY FILTRATION][The positive line and its quotient]
#set text(size:12.8pt)
Write $W=W^+ ⊕ W^0 ⊕ W^-$ for the three eigenspaces in that order, and put $Q_0=W\/W^+$. Then
$ W^+=j^(-1) Hom(F,R), quad
 W^+ ⊕ W^0=j^(-1) {x in End U : x R subset.eq R}. $
These are Galois-stable steps. Their graded pieces are respectively cyclotomic times unramified, unramified, and inverse cyclotomic times unramified, as follows from the graded pieces of $End U$. They have ranks $1,r-2,1$ by the Hodge–Tate numbers of $H^2 (1)$ after removing divisors. We use the convention in which the cyclotomic weight is one. Write $P_+=W^+$ and $L=P_+(-1)$.

The representations are crystalline by good reduction and stability under subquotients. Crystalline comparison identifies the characteristic polynomial on $H^2 (1)$ with the geometric one after dividing its roots by $p$. Hence Frobenius on $D_cris (P_+[1\/p])$ has eigenvalue $alpha_v\/p$, by its slope. In particular arithmetic Frobenius on $L$ has eigenvalue $alpha_v^(-1)$. By local Tate duality,
#note[$ H^2 (k,P_+\/p^a)=0 quad "if" quad alpha_v ≢ 1 mod p. $]
Indeed the dual invariant group has coefficients $L^dualP\/p^a$ with $L^dualP=Hom(L,Z_p)$. Without this congruence hypothesis the length of the second group in cohomological degree two is $min(a,volu_p (alpha_v-1))$.

#sub[Inertia invariants on the quotient]
Put $Q_(0,a)=Q_0\/p^a$. Its inertial invariants are precisely $W^0\/p^a$, identified with the middle graded piece. Indeed $d$ excludes the negative weight and inertia is trivial on the middle piece after quotient by $P_+$. The same calculation works on lattices.

#pagebreak()

#head[06   /   THE CONVERSE][What two points must detect]
#set text(size:12.8pt)
For any $s in U_a$ write $k(s)$ for its local point field. An evaluation which is Kummer over $k(s)$ satisfies
$ pi j(c(g))s=0 quad (g in I_k, g s=s). $
Indeed a point extends to the local integers by properness. Its division torsor is finite flat. Pushing out to the étale quotient gives an unramified class, whose restriction to inertia vanishes as a cocycle since that quotient is unramified.

Assume we have this test on a set $S_0$ of points fixed by $d$ and a set $S_1$ of additional points, with the following two properties at level $a$.
+ If $x in W_a$ and $pi j(x)s=0$ for every $s in S_0 union S_1$, then $x in P_+\/p^a$.
+ If $x in W^0\/p^a$ and $pi j(x)s=0$ for every $s in S_0$, then $x=0$.

Let $bar(c)$ be the projected cocycle in $Q_(0,a)$. On the kernel of the inertial action on $U_a$ it vanishes by the first test. It therefore factors on inertia through its image $H$ on $U_a$. This image is generated by $d$ and the normal abelian subgroup $M$ of matrices of the form
$ n(b)=mat(1,b;0,1), quad b in Hom(F_0\/p^a,R\/p^a). $
Here $M$ means the matrices of this form occurring in $H$. We use the same letter for $d$ and its image. Conjugation by $d$ multiplies $b$ by $lambda$.

Subtract a coboundary with value parameter in $W^-\/p^a$ to kill the negative component of $bar(c)(d)$. This is possible because $lambda^(-1)-1$ is a unit. The tests are unchanged, since a projected coboundary evaluated at a point fixed by an inertia element vanishes on that element. The second test now kills the middle component. Thus $bar(c)(d)=0$.

#pagebreak()

#head[07   /   THE CONVERSE][Why the remaining inertia disappears]
#set text(size:12.8pt)
The negative component of $bar(c)|_M$ is additive since $M$ acts trivially on that quotient. Evaluating at $d n(b) d^(-1)$ multiplies its value both by $lambda$ by additivity and by $lambda^(-1)$ by the cocycle identity. These differ by a unit. Thus this component is zero. The remaining middle component on $M$ is now additive, and the two multipliers are $lambda$ and $1$. It too vanishes. This proves that our class belongs to
$ O_a=ker(H^1 (k,W_a) arrow.r H^1 (I_k,Q_(0,a))). $

#sub[The forward implication at every point]
Write $V=W[1\/p]$. Put
$ bkl_a=ker(H^1 (k,W_a) arrow.r H^1 (k,B)\/H^1_f (k,B)), $
using division by $p^a$ in the coefficient map to $B$. This subgroup is the reduction of the lattice classes finite over $V$. In fact, take a rational finite cocycle whose reduction to $B$ represents the image. Correct by a rational coboundary lifting the difference in $B$. Multiplication by $p^a$ now gives a lattice cocycle reducing to the desired cocycle.

Applying $j$ to this lattice cocycle gives an extension of $U$ by $U$ which is crystalline over $Q_p$, because the finite condition splits the extension over $B_cris$. Its weights are zero and one. By #link(schcr+"#page=30")[Breuil–Kisin as in Scholze, Theorem 4.18] it comes from a $p$-divisible group. At level $a$ the two end terms are the finite flat groups $A[p^a]$ and exactness holds over the original integers by #link(ray+"#page=36")[Raynaud’s theorem], since $e(k)=1<p-1$.

Pull back by $s$ over the integers of $k(s)$. This is a flat torsor for $A[p^a]$, giving precisely the evaluation by the connecting map. It is Kummer by #link(cec+"#page=7")[Česnavičius, Proposition 2.5(d)]. No Raynaud bound on $k(s)$ is used.

#pagebreak()

#head[08   /   AN INTEGRAL COUNT][The exact local criterion]
#set text(size:12.8pt)
Write $h^i (D)=ell H^i (k,D)$ for finite modules, and $P_a=P_+\/p^a$. Since the unramified subgroup for $Q_(0,a)$ is the group of Frobenius coinvariants on its inertia invariants, it has length $h^0 (Q_(0,a))$. Thus the cohomology sequence and the local Euler characteristic give
$ ell O_a &<= h^1 (P_a)-h^0 (Q_(0,a))+h^0 (W_a)-h^0 (P_a)+h^0 (Q_(0,a)) \
 &= a+h^0 (W_a)+h^2 (P_a). $
Here $k=Q_p$ and $P_+$ has rank one.

On the other hand the lattice subgroup finite over $V$ has rank $1+dim H^0 (k,V)$ by the crystalline finite dimension formula, since the tangent quotient has dimension one. It is saturated in $H^1 (k,W)$ and contains all torsion. Its torsion is $H^0 (k,B)$ modulo the image of $H^0 (k,V)$. The image is divisible of corank $dim H^0 (k,V)$. This follows from the coefficient sequence and finite generation of local lattice cohomology. Its reduction therefore has length
$ ell bkl_a=a+h^0 (W_a), $
since $H^0 (k,B)[p^a]=H^0 (k,W_a)$ and reduction has kernel the $p^a$ multiples on the saturated subgroup.

#note[*Theorem B.* Given the two detection properties of §6, the Kummer tests over the individual point fields cut out precisely $bkl_a$ if $alpha_v ≢ 1 mod p$.]

Indeed by §§6–7 their solution group lies between $bkl_a$ and $O_a$. The lengths coincide by §5. Without the extra congruence, still assuming ordinary good reduction, the excess length is at most $min(a,volu_p (alpha_v-1))$. The result is an upper bound there. It does not assert this error is attained. #endproof

The local formulas used here are the finite dimension formula of #link(bk)[Bloch–Kato, Corollary 3.8.4] and the local duality and Euler formulas of #link(mil)[Milne, I.2].

#pagebreak()

#head[09   /   THE POINTS][Two idempotents in the regular module]
#set text(size:12.8pt)
The pairing on $W$ is unimodular and $d$ is orthogonal, so $W^-$ and $W^+$ have generators $u,v$ with $u^2=v^2=0$, $u v+v u=1$ in the Clifford algebra. Set $e=v u$, $e'=u v=1-e$. In each regular summand use the trace pairing to write a homology vector as $y$ representing $z mapsto Tr(y z)$. Thus $j(x)$ acts by right multiplication by $x omega$, and a Galois element acting by left multiplication by $b$ on first cohomology acts on homology by right multiplication by $b^(-1)$.

The kernel of $j(u)$ equals the sum of the left ideals $C e$, where $C$ here denotes the integral even algebra over $Z_p$. Indeed $y u=0$ if and only if $y e=y$. This kernel is $F_0$. The operator $j(u)$ has weight $lambda^(-1)$ and so kills $F_0$, and its kernel is a saturated half-rank summand. The rank follows by the ordered monomial basis or by exchanging $u$ and $v$. Similarly $ker j(v)=R$ is given by $C e'$. Hence $pi$ is projection by right multiplication by $e$ under $F≃F_0$.

#sub[Checking both tests]
Take $s_0=e$ in a single summand, zero in the others, and $s_1=e'$ there. For $x=x_0+b u+c v$ with $x_0 in W^0$ we have
$ e x omega e=e x_0 omega, quad e' x omega e=b u omega. $
Indeed $x_0$ commutes with $e$ and $e'$ as it is orthogonal to $u,v$. The first expression detects $x_0$ integrally. If $e x_0=0$, multiplication on the left by $u$ and on the right by $v$ gives $-e' x_0=0$. The second expression detects $b$ since $u$ is primitive. These arguments work modulo $p^a$. This gives the two properties with one point in each set.

#pagebreak()

#head[10   /   GLOBAL DETECTION][A single orbit in the totally real case]
#set text(size:12.38pt)
Without optimizing one may take the two points of §9 at each place above $p$. Suppose now $E$ is totally real. Since $p$ splits in $E$, we have
$ W=⨁_i W_i, quad rank W_i=m=dim_E T>=3, $
an orthogonal sum. The image on $W$ is $product_i SO(W_i)$ by #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6] as in #link(okref+"#page=2")[OddKernel, §2]. The local $W^-$ and $W^+$ are in the same factor by simplicity of their eigenvalues and their nonzero pairing.

In each factor choose $h=floor((m-1)\/2)$ mutually orthogonal hyperbolic pairs as in §9. This is possible by classification over the residue field and lifting. Use the single point
$ y=product_(i,j) e_(i j), quad e_(i j)=v_(i j) u_(i j) $
in one summand. The idempotents commute. Their product is primitive as a vector by the ordered Clifford basis. The group is transitive on such ordered systems by isometry of the complements, correcting determinants by unit reflections there. Thus at each place arrange that one pair is the local pair, and use all choices of order within each pair.

The Galois translates of $y$ are the required new products up to left units, since $y b^(-1)=b^(-1)(b y b^(-1))$. All translates using the local $e$ lie in $C e$, hence are fixed by $d$. In the vanishing tests of §6 remove the left units, then sum over the other orientations. The result is the test on $e$, since each other pair contributes $e_(i j)+(1-e_(i j))=1$. The orientations with the local $e'$ give its test as well. The CM construction, transport and the field degree bound are given in §§22–27.

#pagebreak()

#head[11   /   BAD PLACES][Why the auxiliary field suffices]
#set text(size:12.38pt)
At a fixed bad place of $A$ of residue size $q$ away from $p$, we claim that $H^2 (k,W_a)=0$ for all sufficiently large $p$, now writing $k$ for that completion. It suffices by duality to exclude invariants of $W_1^dualP (1)$, a submodule of $U_1 ⊗ U_1$ using the form, $j$ and a polarization prime to $p$. Here and below duals of finite free modules are over the coefficient ring.

For semistable $A$, the filtration of $U$ has successive terms given by torus, good abelian part and period lattice. Arithmetic Frobenius has weights $2,1,0$ on them, respectively. The action of a generator of tame $p$-inertia is $1+N$, where $N$ maps the last piece isomorphically to the first modulo $p$ for large $p$ and is zero on the first two. Indeed the monodromy pairing has finite cokernel of fixed order. See SGA 7 I, Exposé IX, Theorem 11.5 and Remark 11.5.2(b), and #link(sem+"#page=20")[Conrad, §5].

On the tensor square an inertial fixed vector has zero weight-zero projection. Projecting the difference under inertia to the first piece tensored with the last, by first taking the last quotient on the second factor, gives this by injectivity of $N$ on the last piece. All positive weight terms have Frobenius minus identity invertible modulo large $p$, since their characteristic polynomials are fixed integral polynomials with no root one. This proves the claim.

Consequently $H^1 (k,W_a)$ lifts to integral cohomology by the vanishing of $H^2 (k,W)$, obtained also by duality. Every rational class is unramified by the local Euler formula and the same weight argument. Thus every class at this place satisfies the propagated condition. Moreover it has an unramified representative. The finite Euler formula gives $ell H^1 (k,W_a)=ell H^0 (k,W_a)$. This last length is that of unramified first cohomology by the kernel and cokernel formula for Frobenius minus one on inertia invariants.

#pagebreak()

#head[12   /   GLOBAL DESCENT][Completing the equivalence]
#set text(size:12.8pt)
Every unramified class here vanishes on restriction to the unramified extension of degree $p^a$. Indeed it lies in Frobenius coinvariants on $W_a^(I_k)$. Split this finite module by the Fitting decomposition for Frobenius minus one. Only the nilpotent part contributes. On it the sum of the first $p^a$ Frobenius powers vanishes. For a direct verification augment the module by one cyclic summand of order $p^a$ with Frobenius adding the cocycle value to its generator. The augmented operator is unipotent modulo $p$, in dimension at most $r+1<p$. Its $p$th power is identity modulo $p$, so its $p^a$th power is identity. This gives the assertion and hence zero evaluation after $J_a$.

At every other finite place away from $p$, the coefficients and the input classes are unramified by the definition of $G_(J,Sigma)$. Here $G_(J,Sigma)$ is the Galois group of the maximal extension unramified outside $Sigma$. Unramified evaluation is Kummer by good reduction and Lang’s theorem, even after additional base change. Conversely the inputs at those places already satisfy the propagated condition by lifting Frobenius coinvariants. The restriction on the source matters because $J_a$ may introduce new ramification.
#sub[Transport of the tests]
Choose $J_a$ as on page 1 by #link(wang+"#page=7")[Grunwald–Wang, Theorem 2.3], with trivial local character at $p$. It is Galois over $J$. Conjugation transports $Ev_t$ of a global class to $Ev_(g t)$ of the same class, by the cocycle rule. The local Kummer conditions are preserved. At each embedding above $v|p$, the completion of $J_a (t)$ there is $k(t)$ by complete splitting. Thus one global Selmer test gives all the local tests of §10 in the totally real case.

#pagebreak()

#head[13   /   GLOBAL DESCENT][Injectivity without any loss in the exponent]
#set text(size:12.8pt)
Put $L_a=J_a (A[p^a])$, $Delta_a=Gal(L_a\/J)$, and $Gamma_a$ equal to the image on $W_a$. Write $N_a=G_(L_a)$ in the absolute group of $J$. In particular we do not require $L_a$ to be unramified off $Sigma$.

#sub[Two elementary vanishings]
For all sufficiently large $p$,
$ W_a^(Delta_a)=0, quad H^1 (Delta_a,W_a)=0. $
Indeed for the full image on $W$ these follow by #link(ds+"#page=22")[DivisionSelmer, §22] and filtration, using integral Mumford–Tate openness. Inflation gives the same vanishings for $Gamma_a$. The kernel of $Delta_a arrow.r Gamma_a$ is central. Trivial action on $W_a$ means trivial action on the full primitive lattice modulo $p^a$ since divisors are fixed. The acting Clifford unit therefore centralizes every $x omega$ modulo $p^a$, hence all of the even algebra as their products generate it. Its center consists of scalars. The other field $J_a$ is abelian. Inflation–restriction now gives the asserted vanishing since equivariant homomorphisms out of the central kernel have invariant values.

#sub[The evaluation kernel]
If the evaluated class vanishes, then for every $n in N_a$ and every $t$ in the orbit of the selected point,
$ j(c(n))t=0. $
Indeed both modules are trivial on this group. By §§9–10 in the totally real case one recovers the two idempotent tests in a single summand, after removing left units and summing over orientations. Adding gives $c(n) omega=0$. This implies $c(n)=0$. In the CM case the same conclusion follows from the point $1$ of §24. Inflation and the vanishing just proved give injectivity. The same argument proves injectivity for the evaluations on unrestricted global cohomology.

#pagebreak()

#head[14   /   GLOBAL DESCENT][The selected subgroup and the ground field]
#set text(size:12.8pt)
As $B^(G_J)=0$ by §13, the map $W_a ↪ B$ given by division by $p^a$ identifies $H^1 (J,W_a)$ with $H^1 (J,B)[p^a]$. The subgroup corresponding to $D_p (J)[p^a]$ is unramified away from $Sigma$. Indeed at such places the map $W_a ↪ B$ is injective on inertia cohomology since the action is trivial. Consequently this subgroup lies in the source in Theorem A. The local requirements there are exactly those of §7 at $v|p$. At bad places every class qualifies by §11. The archimedean places are complex.

The forward implication of Theorem A follows from §7 and §12. The reverse implication follows from §§8, 10 and 22–24 together with the restricted source. Section 13 proves the identification without any quotient by evaluation kernels. This proves Theorem A. #endproof

#sub[The field in the original problem]
On the subgroup in Theorem A, transport the action of $Gal(J\/K)$ from $H^1 (J,W_a)$ using injectivity. This makes sense even if the chosen fields of points or the abelian variety do not descend to $K$. For $p$ prime to $[J:K]$,
#note[$ D_p (K)[p^a] ≃ (im Ev ∩ Sel_(p^a)(A\/J_a (t)))^(Gal(J\/K)). $]
Indeed restriction and corestriction preserve the discrete finite subgroups by functoriality on rational cohomology, including at ramified places. Their composites are multiplication by the degree on the base and the sum of conjugates upstairs. The assertion follows by averaging.

The image test is part of this formula. Dropping it could introduce abelian Selmer classes not arising from the K3 representation. We next explain how to perform the test on given classes using finite groups.

#pagebreak()

#head[15   /   A FINITE IMAGE TEST][Reconstruction on one finite Galois group]
#set text(size:12.38pt)
Given an abelian Selmer class $y_t$, restrict it to $N_a$. This gives a homomorphism $h_t:N_a arrow.r U_a$. Take the joint kernel of this map and of its conjugates by coset representatives for $Delta_a$. Its fixed field $M$ is finite Galois over $J$. Set
$ G=Gal(M\/J), quad N=Gal(M\/L_a), quad G_t=Gal(M\/J_a (t)). $
The class $y_t$ descends uniquely in cohomology to $G_t$ by inflation–restriction.

*Step 1.* Seek a $Delta_a$-equivariant homomorphism $f:N arrow.r W_a$ satisfying $j(f(n)) t=h_t (n)$ for all $n$ at the chosen $t$. These are finite linear equations. There is at most one solution, by the conjugate idempotent calculation of §13. If a global class gives the input, its restriction to $N_a$ factors through $N$ by that same calculation applied to the joint kernel.

*Step 2.* Lift $f$ to a crossed homomorphism $c:G arrow.r W_a$. The obstruction lies in $H^2 (Delta_a,W_a)$. If a lift exists its cohomology class is unique by §13. This step can be done by finite linear equations even when the target group is unknown. In the range of Theorem C existence is automatic.

*Step 3.* Check that $c$ vanishes on the images of inertia outside $Sigma$, needing only the ramified places of $M\/J$. These are tests on cocycles, independent of the representative by triviality of the action there. Compare $g mapsto j(c(g)) t$ on $G_t$ with $y_t$ modulo coboundaries. The difference class after Step 1 is inflated from $H^1 (G_t\/N,U_a)$. This last comparison cannot be discarded from our argument.

Success is necessary and sufficient. For necessity a global lift vanishes on $G_M$ by Step 1 and so factors through $G$. For sufficiency inflate the computed cocycle. No global K3 Selmer group enters the tests on the supplied class.

#pagebreak()

#head[16   /   THE OBSTRUCTION GROUP][A range where every equivariant map lifts]
#set text(size:12.8pt)
#note[*Theorem C.* For all sufficiently large $p$, independently of $a$, $H^2 (Delta_a,W_a)=0$ in any of the following cases.
+ $E=End_Hd (T)$ is CM.
+ $E$ is totally real with $dim_E T$ even.
+ $E$ is totally real with $dim_E T>=11$ odd.]

Only the image and centrality assumptions of §§2 and 13 are needed here. The group argument even works over unramified coefficient rings of higher residue degree. For geometric Picard number one, $r=21$ does not force $E=Q$. In that example the third case applies when $E=Q$. We impose the displayed relative dimension conditions throughout.

By the integral image statement in #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6] as used in #link(okref+"#page=2")[OddKernel, §2], after the fixed enlargement the action in the last case is the product of full special orthogonal groups on unimodular forms over unramified local rings, reduced modulo $p^a$. The forms, one for each place of $E$ over $p$, have rank $m=dim_E T$. Smoothness gives surjectivity of reduction. In the first two cases $Gamma_a$ contains the central scalar $-1$ on $W_a$, by the unitary or even orthogonal description. Thus $H^i (Gamma_a,W_a)=0$ in all degrees by inner invariance and invertibility of two.

For the last case we prove a finite group lemma. The proof uses that relations on at most two elementary generators can be checked on small orthogonal summands. For comparison, #link(refco)[*Second cohomology for finite groups of Lie type*] treats finite fields and gives results for low dominant weights. Here we include all congruence levels. We make no priority claim for this lemma.

#pagebreak()

#head[17   /   THE GROUP LEMMA][Compatible splittings on small blocks]
#set text(size:12.8pt)
Let $m=2n+1>=11$, $p>m$, and let $R'$ be the integers of a finite unramified extension of $Q_p$ modulo $p^a$, with residue field $k_0$ of order $q_0$. Let $D$ be free of rank $m$ over $R'$ with unimodular symmetric form. Set $G'=SO(D)$. We prove
#note[$ H^2 (G',D)=0. $]
Consider any extension $1 arrow.r D arrow.r tilde(G) arrow.r G' arrow.r 1$ inducing the given action. Over $R'$ choose a Witt basis consisting of $n$ hyperbolic pairs and an orthogonal line. Existence follows by reduction over the odd finite field and lifting an isometry. Fix also the orthogonal basis obtained by taking sums and differences within each pair.

Let $S$ consist of a union of whole pairs and optionally the line, with at least two orthogonal axes outside $S$. The group on $S$ acts trivially on the complement. In the orthogonal basis let $D_S$ be the determinant-one diagonal signs constant on $S$. This group centralizes the group supported on $S$, and $D^(D_S)=0$. Indeed each outside axis can be negated together with another, and the whole block can be negated with one more axis if needed.

Split the extension over the group of all even signs by coprimality. Each element supported on $S$ has a unique lift fixed by conjugation by the chosen lifts of $D_S$. Its fiber is a torsor under $D$, and averaging gives a fixed point with uniqueness by the vanishing of invariants. Uniqueness also shows these lifts multiply on the block. If $S subset.eq S'$ are allowed blocks, $D_(S') subset.eq D_S$, so the two splittings agree on the smaller group.

We will split over a Sylow $p$-subgroup using just blocks on at most four pairs and the line. Each such block has at least two outside axes by the rank bound.

#pagebreak()

#head[18   /   A SYLOW SUBGROUP][Generators and collection modulo the prime]
#set text(size:12.8pt)
Order the Witt basis as $e_1,...,e_n,h,f_n,...,f_1$, with $e_i,f_i$ paired. On reduction over $k_0$ take the upper unitriangular subgroup $U_0$ of $SO(D\/p)$. This has order $q_0^(n^2)$, the full $p$-part of the order $q_0^(n^2) product_(i=1)^n (q_0^(2i)-1)$ of the odd special orthogonal group. We use the preimage $P'$ of $U_0$ over $R'$, since the congruence kernel is a $p$-group.

For clarity, identify matrices skew-adjoint for the anti-diagonal form by pairing positions across the anti-diagonal. The coefficients at paired positions determine each other by unit factors, and a fixed position has zero coefficient. Elementary skew matrices use just one such pair of positions, hence are supported on at most two hyperbolic pairs, possibly with the line. In the strictly upper triangle this gives $n^2$ free entries. Exponential and logarithm identify this strictly upper skew space with $U_0$, since $p>m$. Indeed transpose-adjoint carries the logarithm of an isometry to its negative. The same formulas hold over $R'$ for strictly upper matrices.

#sub[Relations over the residue field]
Filter $U_0$ by the least superdiagonal distance of a nonzero entry above identity. At distance $i$ the graded quotient is additive, with coordinates from the elementary skew matrices there. Use the individual one-parameter exponentials as generators. Decompose any element by successively clearing each distance in a fixed order. A matrix supported on a block uses just entries in that block.

The relations needed are addition in one parameter and expressions for each pairwise commutator as a word in strictly higher distances, inside the union of the two supports. Indeed the commutator of distances $i,j$ starts at distance at least $i+j$ by matrix multiplication. These relations present $U_0$ by the order bound on the next page.

#pagebreak()

#head[19   /   ALL CONGRUENCE LEVELS][The same support bound at every level]
#set text(size:12.8pt)
In the abstract group on the residue generators with those relations, take the subgroups generated by distances at least $i$. They are normal by the commutator relations, including inverses by the addition relations. Each successive quotient is abelian of size at most the size of its stated graded space. The product bound and the surjection onto $U_0$ prove the presentation. In particular a system of lifts which multiplies correctly inside each allowed block gives a section over $U_0$ when $a=1$.

#sub[The last congruence kernel]
For $a>=2$ write $K'$ for the kernel on reducing $P'$ by one level. Its elements are
$ 1+p^(a-1) X, quad X in Liea SO(D\/p), $
with the additive group law. Both upper and lower positions and diagonal pairs are now permitted. The elementary skew generators have commuting distinguished lifts of correct additive orders. Each pair of generators is contained in one allowed block. Thus the distinguished lifts define a section on $K'$, respecting the block splittings on their intersections with $K'$.

Take the subgroup $H$ of $tilde(G)$ generated by the distinguished lifts of all elements of $P'$ supported on at most two pairs and the optional line. These elements project onto generators of $P'$. Indeed lift the residue exponentials, then clear the successive congruence kernels by elementary skew entries. For each entry in depth $i>=1$ the Cayley transform
$ (1+p^i X\/2)(1-p^i X\/2)^(-1) $
of a skew lift realizes that entry modulo depth $i+1$. This procedure respects support throughout.

The lifted copy of $K'$ is normal in $H$. Conjugation of one elementary kernel lift by a generator is computed on their union, an allowed block. The result is the section of the conjugated kernel element since its elementary decomposition stays in that union.

#pagebreak()

#head[20   /   PASSAGE TO THE DIVISION GROUP][Removing transgression]
#set text(size:12.38pt)
Modulo the section of $K'$, the generators of $H$ are now well-defined lifts of the generators one level lower, respecting multiplication on allowed blocks. To justify this last statement, every element on such a block at the lower level lifts on that block by the clearing procedure in §19. Its distinguished lift lies in $H$ by decomposition inside the block. Changes of lift use just the section of $K'$, and compatibility under block inclusion persists.

By induction $H$ modulo the section of $K'$ maps isomorphically to the lower Sylow group. Here the inductive assertion is that in any group over the given Sylow group, the subgroup generated by compatible block lifts projects isomorphically if these lifts give sections on the allowed blocks. Its base is §18 and the first paragraph of §19. Hence $H arrow.r P'$ itself is an isomorphism. This proves splitting over $P'$. Restriction to $P'$ is injective in second cohomology by corestriction and the prime-to-$p$ index. This proves the group lemma. #endproof

#sub[The central kernel]
For the product $Gamma_a$ in Theorem C, the lemma gives degree-two vanishing on each individual standard factor for the group acting on that factor. Degrees zero and one vanish there by the sign and triple argument of #link(okref+"#page=6")[OddKernel, §6]. Applying Hochschild–Serre with this acting factor as normal subgroup gives vanishing through degree two for the product on its full module.

Finally let $Z_0=ker(Delta_a arrow.r Gamma_a)$, central by §13. It is a subgroup of a product of two finite cyclic groups, from the scalars and the auxiliary extension. For the cyclic factors in a decomposition of $Z_0$, the usual cyclic resolutions and their tensor product compute its cohomology with trivial $Z_0$-action on $W_a$. In degree one this gives sums of $W_a [d]$ and in degree two sums of $W_a\/d W_a$ and $W_a [d]$ for suitable integers $d$ (the mixed term uses the common divisor). These descriptions are $Gamma_a$-equivariant.

#pagebreak()

#head[21   /   CONSEQUENCES][What is determined at the selected primes]
#set text(size:12.8pt)
The modules in the final paragraph of §20 have zero $Gamma_a$-invariants and vanishing first cohomology, by filtration using the residual case. For the first cohomology on the residual module one may also inflate to the full integral image as in §13. The spectral sequence for $Z_0$ therefore has zero entries of total degree two on its second page. Together with §16 this proves Theorem C. #endproof

#sub[Reading the arithmetic output]
Call the subgroup in §14, including descent to $K$, $Y_a$ and put $d_a=ell Y_a$, $d_0=0$. This is a finite group specified inside abelian Selmer groups, with tests on the cocycles and the finite extensions they define. If two successive lengths agree at $a$ and $a+1$, then
$ abs(D_p (K))=p^(d_a). $
Indeed a larger order element would produce an element of exact order $p^(a+1)$, contradicting equality. There is no assertion that such a stopping point exists. Theorem C simplifies Step 2 of §15 only. In particular neither the ramification check nor comparison on the point stabilizers is removed.

#sub[Relation to the leading term]
The formula of #link(obs)[OpenAI, Theorem 1.1] for abelian varieties involves the rank and the order of the Tate–Shafarevich group. Numerical values of those invariants alone do not supply the restricted cocycles and descent data used here. Theorems A–E use no synthetic arithmetic comparison. They give one way to recognize the dual Selmer factor at the selected primes with its full finite exponent.

A leading coefficient theorem at $s=2$ for $H^2 (X)$ would also need control outside the selected prime set, finite support, an integral regulator comparison, the other local terms and a common analytic normalization. The divisor contribution predicts a pole at $2$ of order $rank NS(Xb)^(G_K)$ in the denominator convention for Euler factors. The functional equation has center $3\/2$.

#pagebreak()

#head[22   /   WHEN NO FIXED LINE IS FORCED][Excluding an eigenvalue at ordinary places]
#set text(size:12.38pt)
From here through §26 assume $E$ is CM or totally real with $m=dim_E T$ even. In addition to §3, require that at every $v|p$ geometric Frobenius on the transcendental part of $H^2 (1)$ have no eigenvalue one. For other $E,m$ impose no extra condition on the primes.

This costs relative density zero among split primes. Indeed take a fixed auxiliary prime $l$ with integral image as in §16. The Zariski closure of the image on the twisted transcendental part is connected, and $det(1-g)$ does not vanish identically since $-1$ belongs to the image. It cannot vanish on any open coset in the compact image, since any finite-index subgroup is Zariski dense in the connected closure. In local analytic coordinates on this compact $l$-adic Lie group its zero set thus has measure zero. This follows on coordinate balls by the one-variable power series zero bound and induction by Fubini, using a nonzero coefficient function. Apply finite Chebotarev as in §3. The orthogonal action makes the condition independent of the Frobenius convention.

#sub[The middle graded piece]
At $v|p$ let $F_m$ denote arithmetic Frobenius on the unramified middle graded lattice $W^0$, viewed as a quotient as in §5. Its form is perfect and $F_m$ is orthogonal, since the positive and negative lines pair perfectly. Crystalline comparison and the graded pieces give the multiset of roots of the geometric polynomial on untwisted transcendental cohomology as
$ alpha_v, quad p^2\/alpha_v, quad p beta_i^(-1), $
where $beta_i$ range over the eigenvalues of $F_m$. In particular all $beta_i$ are units and none equals one. Each of the untwisted roots has complex absolute value $p$. The untwisted characteristic polynomial is integral because we divide the integral polynomial on full second cohomology by the monic divisor polynomial $(Z-p)^(22-r)$.

#pagebreak()

#head[23   /   A PARITY ARGUMENT][Excluding the residual eigenvalue as well]
#set text(size:12.8pt)
#note[*Lemma.* Under §22, for every sufficiently large prime in the selected set, $1-F_m$ is an isomorphism over $Z_p$ at every $v|p$.]

Let $b=volu_p det(1-F_m)$. Split the middle lattice by Hensel factorization into the generalized residual one-part and its complement. This splitting is orthogonal. Indeed the minimal polynomial factors of the action on the first part and the inverse action on the second are relatively prime modulo $p$, so the invariant pairing across them vanishes. Thus the form on each part is unimodular.

On the first part $1+F_m$ is invertible. The Cayley transform
$ (1-F_m)(1+F_m)^(-1) $
is skew-adjoint. Multiplication by the Gram matrix makes it alternating. Its determinant is nonzero, hence is a Pfaffian square, while the other determinants introduced are units. The complement contributes zero valuation. Consequently $b$ is even.

On the other hand let $D_v$ be the value at $p$ of the integral polynomial in §22. The extreme roots contribute valuations zero and one. The middle roots give the other $r-2+b$ units of valuation. Therefore
$ volu_p (D_v)=r-1+b, quad 0<abs(D_v)<=(2p)^r. $
If $b>=2$ the nonzero integer on the right is divisible by $p^(r+1)$, impossible for $p>2^r$. This proves the lemma. #endproof

#sub[Why the exclusion matters]
An exact eigenvalue one makes $D_v=0$ and destroys the size bound. In the totally real odd-dimensional factors there is always a one-eigenvalue for a special orthogonal transformation. In those cases the point of §10 retains inertia information that can be lost on passing to the full division field.

#pagebreak()

#head[24   /   THE INERTIA TEST][Testing over the full division field]
#set text(size:12.8pt)
Under §22 we claim it suffices for $bar(c)$ of §6 to vanish on the kernel of the inertial action on $U_a$. This makes it a cocycle of $H$. As in §6 eliminate the negative component at $d$ by a coboundary, leaving $y=bar(c)(d)$ in the middle piece modulo $p^a$.

The proof of §7 on $M$ is unchanged. Indeed
$ bar(c)(d n d^(-1))=d bar(c)(n)+(1-d n d^(-1))y=d bar(c)(n) $
since $M$ fixes the middle piece. Both multipliers thus work as before, giving $bar(c)(M)=0$. Let $g$ lift arithmetic Frobenius. The image of $g d g^(-1)$ in $H$ differs from $d$ by an element of $M$, since the cyclotomic character is abelian. Hence
$ y=(1-g d g^(-1))bar(c)(g)+g y. $
The negative projection first gives $bar(c)(g)^-=0$ because $1-lambda^(-1)$ is a unit. The middle projection then gives $y=F_m y$. The lemma forces $y=0$. This proves membership in $O_a$, hence in $bkl_a$ by §8.

#sub[One point for the CM case of Theorem A]
Take $t=1$ in one regular summand. Its stabilizer is the kernel on $U_a$ by the right multiplication model, so $J(t)=J(A[p^a])$. At $v|p$ the Kummer test over $J_a (t)$ kills $pi j(c(n))t$ on that inertial kernel by §6 and complete splitting of $J_a$. For $x=c(n)$ this is $x omega e=0$ in the summand. Multiplying on the left by $e$ and $e'$ and using §9 puts $x$ in $P_a$. This gives exactly the hypothesis just used. Finally $j(x)t=0$ forces $x=0$, as needed in §13. This completes the CM case.

#pagebreak()

#head[25   /   A DIVISION FIELD FORMULA][Extracting the subgroup from Selmer classes]
#set text(size:12.8pt)
Still under §22, take $kappa=max_(v " bad") volu_p (q_v^(p-1)-1)$ with zero for the empty maximum. Define
$ L=J(A[p^a],mu_(p^(a+kappa))), quad Delta=Gal(L\/J), $
where $q_v$ is the bad residue size. Both coefficients are trivial on $G_L$. Thus $Sel_(p^a)(A\/L)$ is a subgroup of $Hom_"cts"(G_L,U_a)$ on which $Delta$ acts. For each equivariant homomorphism
$ z:U_a arrow.r Sel_(p^a)(A\/L) $
of $Z\/p^a$-modules put $z_n (t)=z(t)(n)$.

#note[*Theorem D.* Evaluation induces a canonical isomorphism for the fixed realization
$ D_p (J)[p^a] ≃ {z in Hom_Delta (U_a,Sel_(p^a)(A\/L)) : z_n in j(W_a) " for all " n in G_L}. $]

The operator condition is on homomorphisms, without a choice of cocycle representatives on $G_L$. It requires only finitely many tests on a given $z$, since evaluation on a basis cuts out a finite quotient. No transgression or further local condition is imposed. In particular, this uses the Galois realization of Selmer classes in addition to the abstract Selmer group.

#sub[The forward map]
The field $L$ is unramified away from $Sigma$. At a bad place its residue degree $f$ satisfies $q_v^f equiv 1 mod p^(a+kappa)$ and hence $p^a$ divides $f$ by raising to $p-1$ and the binomial valuation formula. Thus §12 applies there. At $v|p$ use §7 and base change. At other places use good reduction. Sending a class $c$ as in §14 to $z_n=j(c(n))$ now gives the asserted map. Equivariance follows from the cocycle identity.

#pagebreak()

#head[26   /   THE REVERSE MAP][The extra cyclotomic layer]
#set text(size:12.8pt)
By §13 and Theorem C we have $H^i (Delta,W_a)=0$ for $i=1,2$. Indeed the replacement of $J_a$ by the cyclotomic field over $J$ leaves the proof unchanged, since this auxiliary extension is cyclic and the joint kernel on $W_a$ is central. This proves injectivity and gives a unique class $c in H^1 (J,W_a)$ extending the equivariant homomorphism
$ n mapsto j^(-1)(z_n). $
At good places outside $Sigma$ inertia lies in $G_L$. All evaluations vanish there on inertia by the unramified Kummer description, so $c$ itself vanishes there on inertia. Section 11 covers the bad places.

At $v|p$ the Selmer classes give
$ pi j(c(n))t=0 quad (n in I_k ∩ G_L, t in U_a). $
Testing the two idempotents of §9 shows $bar(c)(n)=0$. We must keep the extra roots of unity in this test. Accordingly in §24 take for $H$ the joint image of inertia on $U_a$ and on $mu_(p^(a+kappa))$. Take $M$ to be the kernel of the second projection on this image. Then $M$ still embeds into the same additive upper block on $U_a$ and conjugation by $d$ acts there by $lambda$. The image is generated by $M$ and $d$ since $lambda$ generates the higher cyclotomic quotient. Conjugation by Frobenius still fixes that quotient. Thus all calculations of §24 hold on this joint image. In particular they give the required local finite condition.

This proves surjectivity by §14 and establishes Theorem D. #endproof

#sub[Scope]
The cyclotomic enlargement at bad primes avoids introducing ramification away from $Sigma$. In this argument we never infer vanishing on the smaller level’s inertia kernel merely from vanishing on the kernel at the higher level. Descent to $K$ uses the transported action as in §14.

#pagebreak()

#head[27   /   DEGREE OF THE POINT FIELD][An odd orthogonal example]
#set text(size:12.8pt)
Suppose $E=Q$ and $r=2n+1$. For the point $t$ in §10,
#note[$ [J(t):J] <= phi(p^a) p^((a-1)n(n+1)\/2) product_(i=1)^n (p^i+1). $]
Here $phi$ is Euler’s totient. The extra cyclic extension in Theorem A multiplies this bound by at most $p^a$.

Indeed $t=y$ in the selected summand. Its right annihilator among vectors of $W_a$ is the maximal isotropic summand $Z$ spanned by the $u_i$. The inclusion is clear from the product. Conversely if $y x=0$ then $x$ is orthogonal to all $u_i$ by the anticommutators and primitivity of $y$. Subtracting their span leaves just the last orthogonal axis, a generator of which is invertible in the Clifford algebra.

The acting units $b$ lie in $C^+(W)$ at our primes. A rotation on $W$ is a product of an even number of reflections in vectors of unit norm, by aligning orthogonal bases one vector at a time using sums or differences. The corresponding Clifford product gives the same action on the entire primitive lattice, so differs by a scalar unit by §13. Whenever $y b^(-1)$ has the same annihilator, it equals $y b^(-1)y$, since right multiplication by each $v_i u_i$ fixes vectors killed on the right by $u_i$. The corner $y C^+(W_a)y$ consists of scalars times $y$. In the ordered monomials with the $u_i$ first, then the extra axis and finally the $v_i$, every nonconstant even monomial is killed between the idempotents. Hence at most $phi(p^a)$ translates have a given annihilator, by transporting the claim back to $Z$.

We count the possible summands next. This estimate is for a specific regular representation and requires no choice of a minimal spin abelian variety.

#pagebreak()

#head[28   /   DEGREE OF THE POINT FIELD][Counting maximal isotropic summands]
#set text(size:12.8pt)
Over $FF_p$ a split odd space of rank $2n+1$ has $(p^(2n)-1)\/(p-1)$ isotropic lines. Write the equation in hyperbolic coordinates as $x dot y+c z^2=0$ with $c!=0$. Each nonzero $x$ permits $p^n$ choices of $(y,z)$, and $x=0$ permits $p^n$ as well, before removing the zero vector. The quotient of a line’s orthogonal by that line is split of rank $2n-1$.

Double count a maximal isotropic space and a line in it. If $a_n$ is the number of maximal isotropic spaces, this gives
$ a_n (p^n-1)\/(p-1)=a_(n-1)(p^(2n)-1)\/(p-1), quad a_0=1. $
Thus $a_n=product_(i=1)^n (p^i+1)$.

For a fixed isotropic summand modulo $p^j$ the next lifts as summands form an affine space over the residue field of dimension $n(n+1)$, using graphs in a complement. The linear part of the isotropy equations maps these graphs onto the symmetric matrices of size $n$. Indeed the pairing identifies the ambient quotient by the orthogonal complement with the dual, and symmetrization is onto for odd $p$. This leaves $n(n+1)\/2$ parameters per layer. This proves the bound. #endproof

#sub[Geometric Picard number one with $E=Q$]
Here $n=10$. At $a=1$ the point degree is at most
$ (p-1) product_(i=1)^10 (p^i+1)=O(p^56). $
In comparison the extension trivializing $W_1$ alone has degree $abs(SO_21 (FF_p))$ of order $p^210$ by §18. The saving comes from keeping the stabilizer of a point. The input in §15 can still require computations over a larger field.

#pagebreak()

#head[29   /   THE FORCED EIGENVALUES][What the full field forgets in odd dimension]
#set text(size:12.8pt)
Return to the totally real case with $m=dim_E T$ odd. Put $d_E=[E:Q]$. Keep the primes of §3 and further require that at every $v|p$ the algebraic multiplicity of one on the twisted transcendental part be exactly $d_E$. This extra restriction applies only to §§29–31.

Each geometric orthogonal factor forces one eigenvalue one. Some elements have just this multiplicity, as seen by choosing diagonal tori over an algebraic closure. Vanishing of the coefficient of $(Z-1)^(d_E)$ in the characteristic polynomial expanded at one cuts out the excess locus. By the connected image argument of §22 this costs relative density zero. No condition on Jordan blocks is imposed here.

#note[*Lemma.* The integral kernel of $1-F_m$ on the middle graded lattice is a direct summand of rank $d_E$. It reduces onto the kernel modulo every $p^a$.]

First, each orthogonal factor has exactly one eigenvalue one counted with multiplicity on its middle part. Indeed the decomposition over $E$ splits over $Q_p$ and is respected by the local Galois action. In each factor the middle quotient has odd dimension, since the active factor loses two dimensions. The determinant there is one. The extreme characters in the active factor cancel by orthogonality, and all other factors are unchanged. Thus each contributes at least one. Crystalline comparison as in §22 shows that their sum is exactly $d_E$.

In particular the characteristic-zero nullity of $1-F_m$ is $d_E$. To control the residual nullity we must allow the forced eigenvalues to collide with others modulo $p$. A bound on a nonzero coefficient of the characteristic polynomial will suffice even though the determinant used in §23 vanishes here.

#pagebreak()

#head[30   /   INTEGRAL RANK][The first nonzero coefficient at one]
#set text(size:12.8pt)
Let $M_0=r-2$ be the middle rank. The two ranks of $1-F_m$ over $Q_p$ and $FF_p$ have the same parity. Indeed use the orthogonal Hensel splitting of §23. On the complementary part both maps are invertible. On the generalized residual one-part their ranks equal those of alternating matrices by the same Cayley transform. These ranks are even over both fields.

If the rank drops on reduction, it thus drops by at least two. Every minor of order $M_0-d_E$ of $1-F_m$ then has valuation at least two by the elementary divisors theorem. In particular the coefficient of $Z^(d_E)$ in
$ det(Z idn+1-F_m) $
is divisible by $p^2$, since it is a sum of such principal minors. Equivalently the product of $1-beta_i$ over the middle eigenvalues different from one has valuation at least two. Inverting the eigenvalues does not affect this valuation.

Now divide the untwisted integral transcendental polynomial of §22 by $(Z-p)^(d_E)$ and take its value at $p$. This again gives a nonzero integer, of absolute value at most $(2p)^(r-d_E)$. Its valuation in case of a rank drop is at least
$ 1+(r-2-d_E)+2=r-d_E+1, $
using the two extreme slopes as in §23. This is impossible for $p>2^r$. Thus the nonzero elementary divisors of $1-F_m$ are all units. The assertion of §29 follows, including the case of no remaining middle eigenvalues. #endproof

#sub[What the rank calculation does not say]
The integral fixed module is saturated and its reduction gives the fixed module at every level. These statements do not require an invariant complementary summand to the fixed lattice. They allow collisions between eigenvalues on the reduction of the characteristic polynomial.

#pagebreak()

#head[31   /   THE EXACT DEFECT][One middle projection per place]
#set text(size:12.38pt)
Use $L,Delta$ and the operator group on the right of Theorem D, now in the situation of §29. Let $Y'_a$ be the subgroup on which the transgression of $f(n)=j^(-1)(z_n)$ for $G_L subset G_J$ vanishes. If $m>=11$ no transgression test is needed by Theorem C, whose proof applies to this cyclic auxiliary extension as in §26. In all cases §13 gives a unique class $c$ on $J$ lifting $f$.

Fix at every $v|p$ a lift $d_v$ of a cyclotomic generator as in §4. Define $eta_v (z)$ to be the middle component of $c(d_v)$ in the corresponding three-term splitting of $W_a$. This is independent of the representing cocycle, since $d_v-1$ has zero middle projection.

#note[*Theorem E.* In the odd relative dimension case of §29 there is an exact sequence
$ 0 arrow.r D_p (J)[p^a] arrow.r Y'_a arrow.r^((eta_v)_v) ⨁_(v|p) (W_v^0\/p^a)^(F_(m,v)=1). $
The last displayed group has length $a [J:Q] d_E$. No surjectivity at the right is asserted.]

The forward construction in §25 works without an eigenvalue exclusion. For the inverse the good and bad places away from $p$ are settled as in §26. At $v|p$ repeat the joint image calculation of §26 and §24 up to the equality $F_m y=y$. This $y$ is exactly $eta_v (z)$. The projected inertia cocycle vanishes in cohomology precisely when $y=0$, since the adjusted cocycle already vanishes on $M$ and its value on $d_v$ is $y$. By §8 this is precisely the finite condition. This proves exactness. The length is given by §§29–30. #endproof

Thus in the generic case $r=21$ and $E=Q$, the field $L$ of §25 with its cyclotomic layer leaves at most one scalar test modulo $p^a$ per place over $p$. Theorem A instead uses the Kummer condition over a point field of smaller degree, with no inclusion between the auxiliary extensions assumed.