// Typst 0.15. Self-contained. Compile with typst compile K3-BoundaryIndex.typ
#set document(title:"The integral boundary index of Kummer squares",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXV #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) The integral boundary index #h(1fr)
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
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#ECF6F4"),stroke:(left:2pt+teal),breakable:false)[#body]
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
#let rank=math.op("rank")
#let ZZ=math.bb("Z")
#let FF=math.bb("F")
#let Fr=math.op("Fr")
#let CH=math.op("CH")
#let Pic=math.op("Pic")
#let End=math.op("End")
#let Hdg=math.upright("Hdg")
#let tr=math.upright("tr")
#let old=math.upright("old")
#let Kvert="https://github.com/huiminZheng-collab/K3-BSD/blob/cfabbb2c7200cf341495a5cfb88a6eefbf7281ee/K3-Vertical.pdf"
#let dc="https://arxiv.org/pdf/1111.4117"
#let sch="https://www.dpmms.cam.ac.uk/~ajs1005/preprints/k1.pdf"
#let calX=math.cal("X")
#let calC=math.cal("C")
#let calO=math.cal("O")
#let calD=math.cal("D")
#let calL=math.cal("L")
#let cgl="https://arxiv.org/pdf/1907.01207"
#let bht="https://arxiv.org/pdf/0907.3527"
#let ll="https://arxiv.org/pdf/1012.3777"
#let at="https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf"
#let nod="https://github.com/huiminZheng-collab/K3-BSD/blob/ee280a59f59f53bf8cc4d716442c2d1ad15253b9/K3-Nodal.pdf"
#let ind=math.upright("ind")
#let mult=math.op("mult")
#let Sp=math.op("Spec")
#let deg=math.op("deg")
#let ord=math.op("ord")
#let RR=math.bb("R")


#let Sym=math.op("Sym")
#let ad=math.op("ad")
#let Km=math.op("Km")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let Len=math.op("length")
#let fin=math.upright("fin")
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let Frob=math.op("Frob")

#let ddt="https://www.math.mcgill.ca/darmon/pub/Articles/Expository/05.DDT/paper.pdf"
#let forms="https://github.com/huiminZheng-collab/K3-BSD/blob/5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let calS=math.cal("S")
#let RR=math.bb("R")
#let GL=math.op("GL")
#let ur=math.upright("ur")
#let loc=math.op("loc")

#let vf="https://github.com/huiminZheng-collab/K3-BSD/blob/47cdcd7701fd607955cfb84d821602d363c902e6/K3-VerticalFinite.pdf"
#let even="https://github.com/huiminZheng-collab/K3-BSD/blob/3a4f7ae7bc71164946701d1ee0d63b2cf17f432b/K3-Even.pdf"
#let sz="https://arxiv.org/pdf/0911.2261"
#let sz2="https://arxiv.org/pdf/1612.05993"
#let sch2="https://arxiv.org/pdf/0710.5453"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let nzi="https://webusers.imj-prg.fr/~wieslawa.niziol/imagereg.pdf"
#let nnz="https://arxiv.org/pdf/1309.7620"
#let tate="https://pazuki.perso.math.cnrs.fr/index_fichiers/Tate66.pdf"
#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let gon="https://arxiv.org/pdf/alg-geom/9609012"
#let bt="https://www.math.purdue.edu/~tongliu/pub/2BT.pdf"
#let calX=math.cal("X")
#let calC=math.cal("C")
#let calP=math.cal("P")
#let calH=math.cal("H")
#let calB=math.cal("B")
#let calL=math.cal("L")
#let calD=math.cal("D")
#let calO=math.cal("O")
#let calF=math.cal("F")
#let coker=math.op("coker")
#let Bl=math.op("Bl")
#let Sel=math.op("Sel")
#let Res=math.op("Res")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
The integral boundary index \ of Kummer squares]
#v(6pt)
#tops[An adjoint Selmer group in the leading coefficient]
#v(6pt)
#set text(size:12.1pt)
Let $E\/Q$ be a non-CM elliptic curve with $E[p]$ absolutely irreducible for every prime $p$. Put $A=E times E$ and $X=Km(A)$. At a finite set $S$ of primes require the transcendental projection of an integral higher cycle to be Scholl integral. Denote the resulting subgroup of $CH^2 (X,1)$ by $calC_S (X)$.

#note[*Theorem A.* For every sufficiently large finite $S$ there is an isomorphism of finite groups
$ H_S (X):=coker(calC_S (X) →^partial ⨁_(q ∉ S) Pic(X_q)) ≃ ⨁_p calD_p^*, $
$ calD_p=H_f^1 (Q,ad^0 (T_p E) ⊗ (Q_p \/ZZ_p)), $
where the star denotes Pontryagin duality. The isomorphisms are compatible with enlarging $S$.]

Here $partial$ is the actual divisor boundary. To prove saturation at two we divide a product of the middle diagonal with the discriminant. A separate argument with the sixteen exceptional curves removes the degree of the Kummer cover. Frobenius graphs then detect all classes in the discrete dual problem.

Under the extra hypotheses of §2 the leading coefficient of full degree two contains $|H_S (X)|$ as an explicit factor. Sections 17–18 give growing lower bounds for ordinary vertical kernels on models with only bad primes removed.

#small[Theorem A uses the Frobenius construction of #link(vf)[Vertical finiteness, §§4–7]. We recall the required arguments. The numerical order in Theorem B uses #link("https://patrick-allen.github.io/research/watkins.pdf")[Allen’s deformation theorem] as specified in #link(even+"#page=3")[the even level note, §3]. This is a research draft. No priority or external peer review is claimed.]

#pagebreak()

#head[02   /   THE ORDER FORMULA][A pole of order eight]
#set text(size:12.05pt)
Suppose $E$ has even squarefree minimal discriminant $Delta$ in absolute value. Put $N=|Delta|$, $r$ equal to the number of prime factors of $N$, and $e=1$ if $Delta>0$, zero otherwise. Assume irreducibility of $E[p]$ for $p=2,3,5,7$.

These conditions imply those of Theorem A. Indeed the curve is semistable of conductor $N$ by minimality and the discriminant criterion. Bad reduction excludes CM here. For $p>7$ apply #link(ddt+"#page=56")[Mazur’s theorem as in DDT, Theorem 2.9(b)]. Complex conjugation gives absolute irreducibility at odd primes. At two the image is $S_3$ by the discriminant. The curve is optimal since a nontrivial rational cyclic isogeny is impossible.

Let $m$ be the modular degree. For the cubic field of a nonzero point of order two and the sextic splitting field write $R_3,R_6$ for the residues at one of their Dedekind zeta functions. Put
$ D_infinity=2 pi abs(integral_(E(cc)) omega ∧ overline(omega)) $
for a minimal differential $omega$.

#note[*Theorem B.* With the input specified on the first page, for $S$ as in Theorem A,
$ |H_S (X)|=m\/2^(r-1+e). $
In the full finite Euler product convention,
$ lim_(s→2) (s-2)^8 L_fin (H^2 (X),s)
= R_3^3 R_6 D_infinity frac(2^(r-2+e),N) |H_S (X)|. $]

This is an equality with a group of algebraic cycles. Strictness at the excluded places is part of the definition. We do not replace this group by the unrestricted kernel on an open model or by the Brauer group of $X$. Section 17 gives a family with growing order.

#pagebreak()

#head[03   /   THE LOCALIZATION PROBLEM][Old directions and strict support]
#set text(size:11.98pt)
Start with a finite $S_0$ containing $2,3$ and the primes of bad reduction. We may enlarge it finitely often. Use the product and Kummer models away from $S_0$. For $Z=A,X$ remove the old divisor projector rationally. It is given by external products of geometric divisor classes and the inverse intersection matrix, averaged over a field of definition. On $A$ use the two axes and the diagonal, and act first by the integral middle projector
$ P=pi_1 ⊠ pi_1, quad pi_1=[Delta_E]-[0 times E]-[E times 0]. $
Here $Delta_E$ denotes the diagonal and $0$ denotes the origin. On $X$ the geometric Picard variety is zero. Denote these transcendental projections by $P_"tr"$.

For $S ⊇ S_0$ use $calC_S (Z)$ as on the first page. This is a saturated subgroup by rational linearity. We use #link(sch+"#page=4")[Scholl’s integrality via regular alterations] and its functoriality for correspondences. At a good place it tests vanishing of the projected rational boundary by localization on the smooth model. On $A$ the connected Picard group of a finite fiber has finitely many rational points.

Write $L_q (Z)$ for the arithmetic Néron–Severi group at $q ∉ S_0$ modulo its intersection with the rational span of specialized geometric old divisors. Thus it is free. Use the special fiber over $FF_q$. On $A$ take the quotient in Néron–Severi, and on $X$ in Picard. The principal polarization gives
$ L_q (A) ≃ End_(FF_q) (E_q)\/ZZ I. $
Here and below $I$ denotes the identity. The integral middle projector acts as the identity on this quotient.

For finite $B$ disjoint from $S_0$ we study classes strict at every finite place outside $B$. This condition is equivalent to strictness at $S$ and projected boundary zero off $B$ outside $S$, for any $S$ disjoint from $B$ containing $S_0$.

#pagebreak()

#head[04   /   THE RATIONAL INPUT][An individual lift at every good prime]
#set text(size:11.9pt)
There is a nonzero integer $C$ independent of $q ∉ S_0$ and an integral class on $A$ strict away from $q$ with boundary $C [F_q]$ in $L_q (A)$, where $F_q$ is the $q$-power endomorphism. This group has rank one. Indeed the two Frobenius roots are distinct by the nonsquare discriminant $a_q^2-4q<0$, so #link(tate)[Tate’s theorem] gives a two-dimensional centralizer before quotienting.

We recall #link(vf+"#page=4")[the modular argument, §§4–7]. Choose a modular parametrization of degree $d$ from $X_0 (N)$, now writing $N$ for the conductor. Map $X_0 (N q)$ to $A$ by its two degeneracy maps and this parametrization. Push forward the discriminant ratio for the universal $q$-isogeny, pulling back the target discriminant as a twelfth differential. A common annihilator $h$ of the cusp images under the normalized parametrization exists by Manin–Drinfeld. Raise the ratio to the power $h$ and cancel its horizontal divisor on translates of the axes by functions, transferring once per orbit. Apply $P$.

At the connected and étale ordinary generic points the orders are twelve and zero by the differential of the dual isogeny. The connected branch gives the Frobenius graph, with multiplicity $d$ after parametrization. Axis corrections vanish in the quotient. Thus one may take $C=12 h d$ up to sign. At other good levels the unit is invertible away from cusps and the boundary is old. At potentially good primes use the smooth model after extension as in #link(vf+"#page=6")[§6 there]. At potentially multiplicative places away from $q$, the rational transcendental local degree one at a different coefficient prime vanishes by the Tate representation and duality. Use #link(sch2)[Scholl II, Theorem 1.1 and its local proof] for this product of two curves in weight two.

Include the prime divisors of $C$ in $S_0$. We will use the uniform integer only in §11.

#pagebreak()

#head[05   /   THE INTEGRAL EDGE][The middle diagonal and the discriminant]
#set text(size:11.79pt)
Fix $p$, put $T=T_p E$, $W=ad^0 T$, $M=T ⊗ T$ and $U=Sym^2 T$. Write $L_n=L\/p^n$ for a lattice $L$, $D_L=L ⊗ (Q_p \/ZZ_p)$. There is an exact sequence
$ 0 → C'=ZZ_p (1) → M → U → 0 $
using alternating tensors. The perfect pairing of $U$ with $W$ to $C'$ is $(x y,Y) ↦ x ∧ Y y$. Equivalently $U(-1)=End(T)\/ZZ_p I$ with the trace pairing up to sign.

Let $calB=P CH^2 (A,1)$. By #link(sst+"#page=19")[Merkurjev–Suslin and coniveau, as in Saito–Sato, Lemma 3.2.2], over the generic field we have an injection
$ calB \/p^n ↪ P H^3_et (A,mu_(p^n)^(⊗2)) ≃ H^1 (Q,M_n). $
In the Hochschild–Serre sequence the projector leaves just geometric degree two, by integral Künneth. There is no cohomological dimension restriction at two. Projection to $U_n$ and passage to the inverse limit define the regulator $r$ in $H^1 (Q,U)$. Finite degree-zero terms suffice for the inverse limit identification.

Let $d(c)$ be the product of the middle diagonal with $c in Q^times$. Its middle class is the Kummer class on the alternating line up to a fixed sign. Thus
#note[$ ker(calB → H^1 (Q,U_n))=d(Q^times)+p^n calB. $]
Indeed any class in the kernel comes from $H^1 (Q,C'_n)$, so subtract a product and use the injection. The products are strict everywhere and have zero projected boundary. The same equality holds with the condition of §3 for any fixed support $B$, since this condition is saturated.

#pagebreak()

#head[06   /   A HALVING ARGUMENT][Realizing the two-torsion]
#set text(size:11.6pt)
By open image $U$ has no rational invariants. The subgroup of $H^1 (Q,U)$ killed by $p$ is therefore $U_1^(G_Q)$ by the coefficient sequence. At odd $p$, lift any element of this invariant group equivariantly into $M_1$ by symmetrization. In the projected Hochschild–Serre sequence this is a degree-two étale class on $A$ with twist two.

By the #link("https://arxiv.org/pdf/0805.4430#page=42")[Beilinson–Lichtenbaum comparison, Voevodsky, Theorem 6.17(1), in bidegree $(2,2)$] it lifts to degree-two motivic cohomology modulo $p$. Apply the integral connecting map into $CH^2 (A,1)[p]$ and then $P$. By naturality with coefficient triangles its regulator is the desired connecting class. Indeed reduction at level $n$ uses the boundary for coefficients $p^n,p^(n+1),p$ in that order, with the first arrow multiplication by $p$ on the reductions of $ZZ_p (2)$. These torsion cycles are strict everywhere.

At two the residual image is $S_3$ and $U_1^(G_Q)$ is generated by $h=x^2+x y+y^2$. Lift it to $x ⊗ x+x ⊗ y+y ⊗ y$ in $M_1$. Both the swap and the standard transvection change this lift by the alternating generator. The connecting character in $H^1 (Q,C'_1)$ is the sign of the action on the three nonzero points of order two, hence the class of $Delta$.

Consequently $d(Delta)$ maps to zero in $H^1 (Q,M_1)$. By §5 there is a class $gamma in calB$ such that
#note[$ 2 gamma = d(Delta), quad r(gamma)≠0 " in " H^1 (Q,U)[2]. $]
Indeed if $r(gamma)=0$, its integral middle class comes from $H^1 (Q,C')$. This maps injectively to $H^1 (Q,M)$ since $H^0 (Q,U)=0$. The Kummer class of $Delta$ would be divisible by two, impossible by its nonsquare reduction in Kummer theory. The class $gamma$ is strict everywhere and has zero projected boundary since twice it has these properties.

#small[The sign here is $[Delta]$. In #link(even+"#page=7")[the even level note, §7] the sign $[-Delta]$ comes from a different operation, the Bockstein for $U$ paired against scalars. We need only the order-two subgroup here.]

#pagebreak()

#head[07   /   LOCAL REALIZATIONS][The integral singular quotient]
#set text(size:11.83pt)
Use the Bloch–Kato condition on the rational representation, its preimage on a lattice and its image on a discrete quotient. At infinity take zero rationally. For $q ∉ S_0$, $q≠p$, there are integral isomorphisms
$ L_q (A) ⊗ ZZ_p ≃ U(-1)^(F_q) ≃ H^1 (Q_q,U)\/H_f^1 (Q_q,U). $
Indeed Tate’s integral homomorphism theorem gives the centralizer on $T$. If conjugation changes an endomorphism by a scalar $a I$, trace gives $2a=0$, hence $a=0$ in $ZZ_p$. One may thus divide out scalars before taking invariants, even at two. The second isomorphism follows from inertia restriction and residue cohomological dimension one. Integral unramified cohomology is saturated since inertia acts trivially.

Under these maps the singular regulator is the projected boundary up to the chosen common sign. This follows from #link(sch2+"#page=8")[Scholl II, Proposition 2.2] rationally, hence integrally by torsion freeness. We normalize by Kummer and Gysin on functions. At any other finite place away from $p$, Scholl integrality implies the unramified condition on the rational projection.

At $p$ with potentially good reduction pass to good reduction. Scholl integrality gives a class on the smooth model rationally. Apply #link(nzi+"#page=20")[Nizioł, Theorem 3.1] with $i=n=2$ and descend by transfer. At potentially multiplicative reduction apply #link(nnz+"#page=7")[Nekovář–Nizioł, Theorem B] to the middle summand. The resulting de Rham condition equals the finite one since $D_cris (W_(Q_p))^(phi=1)=0$. Over a Tate splitting field the monodromy kernel in trace-zero matrices is the nilpotent line on which Frobenius has the cyclotomic slope. This proves the required vanishing by restriction.

#pagebreak()

#head[08   /   THE GLOBAL DUALITY STEP][Changing the allowed support]
#set text(size:11.3pt)
Let $B$ be a finite set outside $S_0$ not containing $p$. Write $P^B$ for global degree-one cohomology on $U$ finite outside $B$, and $P^0$ for the group finite everywhere. One can work with restricted ramification at $S_0 ∪ B ∪ {p,infinity}$. By Poitou–Tate and §7,
#note[$ 0 → P^0 → P^B → ⨁_(q in B) L_q (A) ⊗ ZZ_p → (loc_B calD_p)^* → 0. $]
Here $loc_B$ records restrictions in discrete first cohomology. To verify this, use the propagated conditions on $U_n,W_n$ as in #link(even+"#page=2")[the even level note, §§2,6]. Lattice images equal inverse images from the discrete groups. The conditions are exact annihilators by rational duality and the Euler formula. At two the two possible real decompositions there apply, since they depend only on the sign of the discriminant. For odd $p$ positive real cohomology vanishes.

In the finite comparison sequence the last image is dual to the image of the finite dual Selmer group in the local dual groups at $B$. On passing to limits use
$ 0 → D_W^(G_Q) \/p^n → H_F^1 (Q,W_n) → calD_p [p^n] → 0. $
The first term disappears in the direct limit under multiplication by $p$. Inverse limits of finite groups are exact and the local lattice conditions are closed. Local integral duality uses that the annihilator of the integral finite group is the discrete finite condition. This gives the asserted sequence.

For clarity, the two rational finite Selmer groups vanish. For $W$ use the single-prime Frobenius classes of §4 and global reciprocity. The pairing with a rational finite class can be nonzero only at the chosen prime, so it vanishes there too. The trace argument of §9 kills the class. For $U$ use the rational Greenberg–Wiles formula. The excess two at $p$ cancels minus two at infinity and both invariant spaces vanish. Hence $P^0$ is finite. The displayed finite sequence gives a surjection from integral finite cohomology on $W$ to the Tate module of $calD_p$ by inverse limits. Thus that Tate module is zero. Since $calD_p [p]$ is finite, $calD_p$ is finite as well.

#pagebreak()

#head[09   /   DETECTION][A trace calculation with no half-integral projection]
#set text(size:11.84pt)
A class in $calD_p$ that vanishes locally at every prime outside any fixed finite set is zero. To see this, choose a finite representative $c$ in $W_n$ for the discrete cocycle, using compactness. At all good tested primes away from $p$ and the finite ramification of the lift, evaluate its pairing against the graph of Frobenius in §7. Under the local invariant this gives, up to sign,
$ p^(-n) tr(c(g) rho(g)) mod ZZ_p, quad g=Frob_q, $
where $rho$ acts on $T$. Indeed the unramified class evaluates on arithmetic Frobenius, the other class by its inertia residue and the graph gives the Frobenius endomorphism modulo scalars. Using the dual endomorphism changes only the sign. This calculation also applies to rational classes in §8 without the scaling or reduction.

Write $R=ZZ\/p^n$ in the discrete calculation and $R=Q_p$ in the rational one. The trace just computed vanishes in $R$ on every group element by Chebotarev, continuity and conjugacy invariance. The matrices $rho(g)$ span $M_2 (R)$ by absolute irreducibility and Nakayama in the finite case, and open image in the rational one.

Put $d(g)=c(g)rho(g)$. The product rule and $tr d(g h)=0$ show that a relation $sum a_i rho(g_i)=0$ implies
$ tr((sum a_i d(g_i))rho(h))=0 quad "for all " h. $
By perfectness of trace, $d$ defines a derivation on the matrix algebra. It is inner, as one checks with $B=sum_i d(E_(i 1)) E_(1 i)$ using the extended derivation. Thus $c$ is an endomorphism coboundary. Subtract half the trace rationally. For discrete coefficients first lift $B$ to an integral matrix and use the class of
$ p^(-n)(B-tr(B) I\/2) in D_W $
up to sign. This is valid at two even when this primitive needs one more layer. The discrete class vanishes. #endproof

#pagebreak()

#head[10   /   SATURATION][From rational lifts to the full integral image]
#set text(size:12pt)
Take $calB_B$ to be the classes of §5 strict away from $B$. Write $M_B$ for the $ZZ_p$-span of their regulators inside $P^B$, using §7. These are finitely generated modules since ramification is restricted. We claim
#note[$ M_B=P^B. $]
By §8 the kernel $P^0$ and final term are finite. Each summand in the middle target has rank one and §4 supplies a nonzero multiple in that summand alone. Hence $P^B \/M_B$ is finite.

Suppose $p x in M_B$. Choose $z in calB_B$ and $y in M_B$ with $p x=r(z)+p y$, by taking integer representatives for the coefficients modulo $p$. By §5 write $z=d(c)+p z'$ with $z' in calB_B$. Then
$ x-y-r(z') in P^B [p] ⊆ M_B $
by §6. This proves the claim, since the finite quotient is a $p$-group.

Let $R_B$ be the projected boundary image in $L_B=⊕_(q in B) L_q (A)$ of these cycles. Using all cycles on $A$ strict outside $B$ gives the same image by the projector of §3. Therefore
$ (L_B \/R_B) ⊗ ZZ_p ≃ (loc_B calD_p)^*. $
This is a statement about actual cycles. Exactness uses saturation of the regulator image, which cannot be inferred merely from the existence of one nonzero multiple in each coordinate.

#sub[Allowing all finite supports]
When $B$ increases the source quotients inject, since zero extra projected boundaries restore strictness. The target maps are dual to restriction of the localization images to the smaller set. The union detects the full group by §9, and a finite set already does so by finiteness. Thus for $S ⊇ S_0$ containing $p$ the projected cokernel on $A$ has $p$-primary group $calD_p^*$. Every element of the cokernel is torsion by §4.

#pagebreak()

#head[11   /   STABILITY][One excluded set for all coefficients]
#set text(size:11.85pt)
Write $G_S (A)$ for the cokernel with target $⊕_(q ∉ S) L_q (A)$ and domain $calC_S (A)$. For $p ∉ S$ we have an injection
$ G_(S ∪ {p}) (A) ↪ G_S (A). $
Indeed the support condition at the extra good place is equivalent to vanishing of the new boundary there. The quotient is generated by $L_p (A)$ with $C[F_p]$ killed, by §4.

The class $[F_p]$ is primitive over $ZZ_p$. Otherwise $F_p=a I+p b$ with $a$ integral and $b$ an endomorphism over $FF_p$. Taking discriminants gives
$ a_p^2-4p=p^2 (tr(b)^2-4 deg b), $
impossible since the left side has valuation at most one for odd $p$. Since $p ∤ C$, the injection is an isomorphism on $p$-primary groups. We can apply §10 with the enlarged set. This proves the asserted formula for every primary component of $G_S (A)$ without needing an integral singular comparison at the coefficient prime.

#sub[Finiteness of the sum]
If $p ∤ C$ then the pairings of any class of $calD_p$ with all good Frobenius graphs away from $p$ and $S_0$ vanish. Indeed pair with the global class of §4. Elsewhere its regulator lies in the integral finite condition, so all other local terms vanish. Reciprocity and invertibility of $C$ give the claim. Now §9 shows $calD_p=0$. Hence the direct sum is finite.

The identification for $p in S$ is defined by the sum of local pairings. For $p ∉ S$ use the inverse of the preceding natural injection on primary groups. Enlargements commute with each other, so the isomorphisms are compatible for all $S ⊇ S_0$. We next transfer the statement through the Kummer cover.

#pagebreak()

#head[12   /   THE EXCEPTIONAL CURVES][A permutation basis at two]
#set text(size:11.7pt)
Let $b:tilde(A)=Bl_(A[2]) A → A$, $f:tilde(A) → X$ be the blowup and quotient. Write $R=b_* f^*$ and $J=f_* b^*$. By #link(sz2+"#page=5")[Skorobogatov–Zarhin, pp. 5–6, (8)] there is an exact sequence
$ 0 → Pi → Pic(overline(X)) →^R NS(overline(A)) → 0. $
The strict transforms on the quotient of the axes and diagonal split this sequence. Indeed their preimages have multiplicity one at the generic points. The exceptional lattice $Pi$ consists of integral vectors indexed by $V=A[2]$ together with halves of lifts of affine functions $V → FF_2$. The entire Galois action thus factors through $S_3$.

Let $sigma$ generate a Sylow two-subgroup. The fixed plane of $sigma$ on $V$ is the image of $1+sigma$, since the action is the sum of two transvections. We claim
$ H^1 (⟨sigma⟩,Pi)=0. $
For an anti-invariant $u$ in $Pi$, the function $2u mod 2$ vanishes on the fixed plane, so is linear and factors through $1+sigma$. Thus it is $(sigma-1) l$ modulo two for some linear form $l$. Subtract $(sigma-1) tilde(l)\/2$ from $u$ using an integral lift. The result is integral anti-invariant, hence a difference on each two-element orbit. This proves the claim.

Choose a Jordan decomposition modulo two. On each length-two block lift a cyclic vector and take its orbit. Each singleton invariant lifts to an integral invariant by the claim. These vectors form a $ZZ_2$-basis by reduction. Thus over the cubic fixed field $K$ of the subgroup, $Pic(overline(X)) ⊗ ZZ_2$ is a permutation lattice.

#small[The exceptional curve above the origin gives a rational point on $X$. In particular invariant line bundles descend over every extension, including the fields of definition of the basis vectors modulo two via their invariant integral lifts.]

#pagebreak()

#head[13   /   THE COVER][Dividing the pushforward on the K3 surface]
#set text(size:11.3pt)
On $X$ let $r_1$ be the mod-two degree-three edge projected off the geometric Picard lattice. If $r_1 (x)=0$ for $x in CH^2 (X,1)$, then
#note[$ x=2 y+z, quad z " a sum of transfers of divisor products". $]
Indeed over $K$ of §12 the unprojected edge is then supplied by $H^1 (K,Pic(overline(X)) ⊗ mu_2)$. Here geometric odd cohomology vanishes and the geometric divisor sublattice is primitive. By the permutation basis, Shapiro and Kummer theory this group is supplied by transfers of products. Lift a basis vector modulo two with its stabilizer, as in §12, and use line-bundle descent. Subtract such products. The remaining degree-three class comes from $H^3 (K,mu_2^(⊗2))$ by Hochschild–Serre. Pullback at the rational point kills it since $CH^2 (K,1)=0$. Thus it vanishes. Apply the injection of §5 on $X_K$ before projection and transfer back. The extension degree is three, giving the claim.

On transcendental quotient lattices $R$ is an integral isomorphism by #link(sz+"#page=5")[Skorobogatov–Zarhin, Proposition 1.3] and the geometric Kummer sequence. Since $J R=2$ there, $J$ induces zero modulo two. Apply the preceding result to $J a$ for $a in calB_B$. Its finite class is in the middle edge by §5 and functoriality gives $r_1 (J a)=0$.

On new special divisor lattices $R$ is again an isomorphism. The axis and graph argument lifts every rational endomorphism graph integrally, and the kernel is old by the blowup formula and $f_* f^*=2$. Moreover $R J=2$ on these lattices since simultaneous negation fixes the graph classes. Strictness is preserved both ways by §14. Thus $J a=2y+z$ makes $y$ strict away from $B$ and its boundary corresponds exactly to that of $a$ after cancelling two in a free group. The reverse inclusion follows by $R$.

#pagebreak()

#head[14   /   RESTORING THE OLD LATTICE][All divisor directions on the K3 surface]
#set text(size:11.45pt)
We require strictness only for $P R$ and the restriction of $J$ to $calB$. Indeed for the direction to $A$ we may apply $P R$. On the other side apply $J$ to classes already in the middle. The part removed on $X$ is a sum of products over finite extensions with constants, rationally. Its image on $A$ has divisors symmetric under simultaneous negation, which differ from combinations of the symmetric old representatives only by torsion in the connected Picard variety. Conversely the removed middle diagonal part maps to products on $X$. Thus the transverse projections of the two maps on these cycles factor through the indicated projections on their sources. Now apply #link(sch+"#page=4")[Scholl functoriality]. This completes the comparison in §13.

It remains to realize the entire old subgroup on $X$. The old geometric lattice stays primitive on specialization here. Indeed in both fibers the exceptional kernel of $R$ is the lattice described in §12, by the same Kummer description in odd characteristic. Under specialization these lattices match, including the half sums. On the abelian side the old lattice has torsion-free quotient by integrality of endomorphisms modulo scalars.

Write $F=Q(E[2])$. For each cyclic subgroup $H$ of $Gal(F\/Q)$ enlarge $S_0$ to kill the ideal class group of $F^H$ after inverting primes above $S_0$. This needs only finitely many primes. For any remaining $q$ choose a prime of $F$ over it and take $H$ its decomposition group. In $F^H$ the prime below has residue degree one. Every arithmetic old divisor direction at $q$ lifts to an invariant class for $H$, hence a divisor over $F^H$ by the rational point. Multiply it by an element with valuation one there and zero elsewhere outside $S_0$, and transfer. This realizes that direction alone and is strict everywhere. Thus the full cokernel equals the projected one. For enlargements of $S$ use extension by zero from the smaller target. Any discrepancy at a newly excluded prime is old and is realized by these products. Together with §§10–13 this proves Theorem A. #endproof

#pagebreak()

#head[15   /   THE ODD ORDER][Comparing finite-flat extensions at every level]
#set text(size:11.54pt)
Under the hypotheses of Theorem B, #link(ddt+"#page=105")[Darmon–Diamond–Taylor (DDT), Theorem 3.53] gives length $v_p (m)$ for the minimal discrete adjoint group at every odd $p$. Indeed all $d_q=v_q (Delta)$ at bad primes are one and the period ratio in their formula equals $m$ in absolute value by #link(even+"#page=13")[the even level note, §13]. Away from $p$ and at multiplicative $p$, their conditions agree with ours by #link(even+"#page=15")[§15 there].

At good $p$ let $G_n$ denote the DDT good condition on $W_n$ at $p$, and put $h_n=Len H^0 (Q_p,W_n)$. The propagated condition has length $n+h_n$ by saturation and tangent dimension one. It is contained in $G_n$. Indeed an integral finite cocycle gives a crystalline extension of the Tate module by itself after rationalization, by the crystalline kernel definition. The lattice is the Tate module of a Barsotti–Tate group by #link(bt+"#page=5")[Liu, Theorem 2.2.1]. Its reductions are finite flat, as required on #link(ddt+"#page=66")[DDT, pp. 66–67].

For the reverse inequality, by #link(ddt+"#page=68")[DDT, Proposition 2.28] the good condition on full endomorphisms has length $2n+h_n$. It contains the unramified scalar group of length $n$, since on inertia the corresponding extension splits, and goodness only depends on inertia by DDT Lemma 2.22(d). This is the argument immediately following their Proposition 2.28.

Since $p$ is odd, trace splits off the scalar part and the unramified scalar group intersects the trace-zero group trivially. Hence $Len G_n ≤ n+h_n$, giving equality and the required match at all finite levels. Taking direct limits proves
#note[$ Len calD_p = v_p (m) quad (p " odd"). $]
The squarefree discriminant hypothesis matters here. Irreducibility alone would not ensure that every bad-place Tate parameter has valuation a $p$-adic unit.

#pagebreak()

#head[16   /   THE LEADING COEFFICIENT][The class number factors and three examples]
#set text(size:12pt)
By #link(even)[the even level note, Theorem A] the remaining length at two is $v_2 (m)-r+1-e$. Here only the group part of that theorem is needed. It uses Allen’s $R=T$ with fixed cyclotomic determinant and the modular degree comparison. Its syntomic volume calculation is unnecessary here. Multiplying the primary orders in Theorem A proves
$ |H_S (X)|=m\/2^(r-1+e). $

The divisor representation over $Q$ is the sum of three trivial lines and the permutation representation on $E[2]^2$. There is one fixed pair, three orbits of size three and one orbit of size six. The latter consists of ordered pairs of distinct nonzero points. Thus the arithmetic Picard rank is eight. The divisor Euler product has pole order eight at two with leading coefficient $R_3^3 R_6$, since the rational zeta residue at one is one.

The transcendental factor is $Sym^2 H^1 (E)$ by Künneth and the Kummer correspondence. Its value at two is $D_infinity m\/(2N)$ by the modular integral of #link(even+"#page=13")[the even level note, §13]. The rational correspondences give the factorization at all finite places. This proves Theorem B. #endproof

#sub[Examples with both discriminant signs]
For the three curves of #link(even+"#page=17")[that note, §17], specified there by integral coefficients and exact modular symbols, the results are
#table(columns:(1fr,1fr,1fr,1fr,1.45fr),align:center+horizon,inset:6pt,stroke:(x,y)=>(bottom: if y==0 {0.9pt+teal} else {0.4pt+linecol}),
 th[$Delta$],th[$m$],th[$r$],th[$|H_S|$],th[Normalized value],
 [$142$],[4],[2],[1],[$1\/71$],
 [$-334$],[8],[2],[4],[$2\/167$],
 [$934$],[32],[2],[8],[$8\/467$])
#small[The final column divides the leading coefficient by $R_3^3 R_6 D_infinity$. The table gives orders, without inferring elementary divisors from those orders.]

#pagebreak()

#head[17   /   A FAMILY][Unbounded integral boundary indices]
#set text(size:12pt)
For $t=139+1260 k$, $k≥1$, consider
$ E_t : y^2+x y=x^3+x^2-x+t, quad
Delta(t)=-432t^2-485t+89. $
There is a positive density of $k$ for which $Delta(t)$ is squarefree. Indeed the quadratic polynomial in $k$ has distinct roots over $overline(Q)$ and takes the squarefree value $-8413998=-2 · 3 · 19 · 23 · 3209$ at zero. Thus no prime square divides all its values. Outside finitely many primes there are at most two roots modulo a prime square, by Hensel’s lemma. The finite sieve densities therefore converge to a positive product. For $1≤k≤X$ the primes $l>Y$ with $l^2 ∣ Delta(t)$ have $l≤c X$ for a fixed $c$. For $Y$ sufficiently large the number of excluded parameters is at most
$ 2 sum_(Y<l≤c X) (X\/l^2+1) = O(X\/Y)+o(X), $
where the sum runs over primes. This proves the density claim.

The discriminant is $2$ modulo four and $3$ modulo nine. At seven the two-division cubic reduces up to scaling to $x^3+3x^2+6x+6$, which has no root. The traces at $5,7,5$ are respectively $-2,-1,-2$, as at $t=-1$. The three Frobenius discriminants are nonsquares modulo $3,5,7$ respectively. Thus every selected parameter satisfies Theorem B.

By #link(gon)[Abramovich, Theorem 0.1], the complex gonality of $X_0 (N)$ is at least $7N\/800$. Composing the modular parametrization with the degree-two map to a line gives $m≥7N\/1600$. Hence
#note[$ |H_S (Km(E_t^2))| ≥ frac(7 N,1600 · 2^(r-1+e)) = N^(1-o(1)) $]
in the sense of a lower bound, since $N≥r!$ and $N$ tends to infinity. Here $S$ may depend on the curve. In the next section we retain only the primes dividing the conductor in the definition of the model.

#pagebreak()

#head[18   /   ORDINARY MODELS][Only the bad primes removed]
#set text(size:11.52pt)
Assume Theorem B’s hypotheses and $6 ∣ N$. Over $ZZ [1\/N]$ take the smooth proper Kummer model $calX$ obtained by blowing up the finite étale two-torsion of the product and dividing by the lifted involution. Write
$ Sigma_X=ker(CH^2 (calX) → CH^2 (X)). $

#note[*Corollary.* This ordinary vertical kernel is finite. It has a subquotient isomorphic to $⊕_p calD_p^*$. Thus $m\/2^(r-1+e)$ divides its order and the family of §17 satisfies $|Sigma_X| ≥ 7N\/(1600 · 2^(r-1+e))$.]

By localization $Sigma_X$ is the full divisor cokernel outside $N$ with unrestricted generic classes. Let $G$ be its quotient by old directions. Choose $S ⊇ S_0$. Extending tuples by zero from outside $S$ gives an injection
$ G_S (A) ↪ G $
using the special divisor identifications of §13. Indeed §13 gives equality of the strict images, and zero new boundary at the extra good primes is precisely strictness there. For injectivity suppose the extended tuple is a projected boundary of an unrestricted $x$ on $X$. Then $P R x$ gives that relation on $A$ and is strict at the extra good primes. At every bad prime its transcendental projection is automatically integral by the multiplicative argument in §4, using #link(sch2+"#page=9")[Scholl II, Corollary 2.4 and Propositions 2.7–8]. Hence it is a relation in $G_S (A)$.

The finitely many additional coordinates in $G$ each have a nonzero multiple killed by §4 and $J$. Indeed the modular construction works at every $q ∤ 6N$, including divisors of $C$. Thus $G$ is finite. Finally the old subgroup of $Sigma_X$ is finite. Outside $S$ the products of §14 express old classes in terms of old classes at the finitely many extra primes. At each such prime a nonzero multiple of each basis vector is realized alone by using a principal power of the relevant ideal. This proves the assertion. #endproof

#small[The injection is into the projected quotient. We do not infer equality of orders for the ordinary kernel.]