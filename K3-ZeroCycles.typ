// Typst 0.15. Self-contained. Compile with typst compile K3-ZeroCycles.typ
#set document(title:"Torsion in zero-cycles on Kummer squares over the rationals",author:"Research note",keywords:("K3 surfaces","zero-cycles","Selmer groups","arithmetic models"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXVIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Torsion in zero-cycles on Kummer squares #h(1fr)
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
#let im=math.op("im")
#let Xb=math.overline("X")
#let dual=math.op("Hom")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]
#let cc=math.bb("C")
#let an=math.upright("an")
#let rank=math.op("rank")
#let ZZ=math.bb("Z")
#let FF=math.bb("F")
#let Fr=math.op("Fr")
#let CH=math.op("CH")
#let Pic=math.op("Pic")
#let End=math.op("End")
#let old=math.upright("old")
#let calX=math.cal("X")
#let calO=math.cal("O")
#let at="https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf"
#let RR=math.bb("R")

#let Sym=math.op("Sym")
#let ad=math.op("ad")
#let Km=math.op("Km")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let Len=math.op("length")
#let fin=math.upright("fin")
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"

#let ddt="https://www.math.mcgill.ca/darmon/pub/Articles/Expository/05.DDT/paper.pdf"
#let forms="https://github.com/huiminZheng-collab/K3-BSD/blob/5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let GL=math.op("GL")

#let even="https://github.com/huiminZheng-collab/K3-BSD/blob/3a4f7ae7bc71164946701d1ee0d63b2cf17f432b/K3-Even.pdf"
#let sz="https://arxiv.org/pdf/0911.2261"
#let sz2="https://arxiv.org/pdf/1612.05993"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let tate="https://pazuki.perso.math.cnrs.fr/index_fichiers/Tate66.pdf"
#let coker=math.op("coker")
#let Res=math.op("Res")

#let bi="https://github.com/huiminZheng-collab/K3-BSD/blob/4ac83f2a1b44cf035f46ed9c464b2137a34b31a7/K3-BoundaryIndex.pdf"
#let sa="https://ems.press/content/serial-article-files/26173"
#let bek="https://www.math.uchicago.edu/~bloch/padic_cycle_final.pdf"
#let pt="https://www.math.uni-bonn.de/people/kestutis/poitou-tate.pdf"
#let SL=math.op("SL")
#let Cl=math.op("Cl")
#let disc=math.op("disc")
#let gp="https://pari.math.u-bordeaux.fr/dochtml/html/Modular_symbols.html"
#let dpoz="https://www.math.mcgill.ca/darmon/pub/Articles/Research/84.DP-Flach/paper.pdf"
#let tor=math.upright("tors")
#let calN=math.cal("N")
#let calG=math.cal("G")
#let calU=math.cal("U")
#let calW=math.cal("W")
#let Tr=math.op("Tr")
#let langref="https://ems.press/content/serial-article-files/25806"
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:22pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Torsion in zero-cycles on Kummer \ squares over the rationals]
#v(6pt)
#tops[Finite coefficients, Tate curves and a global regulator argument]
#v(5pt)
#set text(size:12pt)
Let $E\/Q$ be semistable of conductor $N$ with $6 ∣ N$. Write $Delta$ for its minimal discriminant, $B=E times E$ and $X=Km(B)$ for the smooth Kummer surface. All Chow groups below are over the indicated ground field.

#note[*Theorem A.* The group $CH_0 (X)_tor$ is finite. Suppose in addition that $abs(Delta)$ is squarefree and $E[p]$ is irreducible for $p=2,3,5,7$. Then
$ CH_0 (X)_tor = 0. $
In particular this vanishing holds for infinitely many geometrically distinct K3 surfaces.]

#note[*Theorem B.* Let $Z\/Q$ be a projective K3 surface. Suppose an algebraic correspondence over $Q$ induces an isomorphism between the rational transcendental degree-two cohomology of $X$ and $Z$. Then $CH_0 (Z)_tor$ is finite. Only the semistability and conductor assumptions on $E$ are required.]

The statements concern torsion in the Chow group of the generic surface. They do not imply that the degree map is injective. That implication would require additional control of the rational Chow group. Sections 20–22 treat the elliptic self-product and examples. Theorem C in §23 describes the entire codimension-two Chow torsion of the arithmetic model, giving the leading-term application in §26. Sections 27–29 give a direct dyadic calculation. Theorem D in §30 separates the divisor contribution for general K3 surfaces over number fields.

#small[This note is an argument for scrutiny. No claim of priority or independent peer review is made. Theorems A–D require no numerical special-value formula. Section 26 specifies the separate inputs for the numerical application.]

#pagebreak()

#head[02   /   STRATEGY][The two global inputs]
#set text(size:11.9pt)
For a fixed coefficient prime $p$, let $T=T_p E$, $U=Sym^2 T$ (symmetric quotient), $W=ad^0 T$. Write $V_L=L⊗Q_p$, $D_L=V_L\/L$ and $L_a=L\/p^a$ for any lattice $L$. There are perfect dualities
$ U(-1) ≃ End(T)\/ZZ_p I, quad W=U^∨(1), $
by the alternating pairing on $T$ and matrix trace. These conventions matter at two.

The coniveau exact sequence represents torsion zero-cycles by classes in degree three. A new divisor at a good prime can be removed from the residue of such a class by using a rational multiple of a modular cycle. After this adjustment the projected class satisfies local finite conditions, up to finite errors. At a multiplicative prime, evaluation on two independent Tate parameters detects the uppermost quotient of the symmetric square, even with wild coefficients.

#note[When $E[p]$ is absolutely irreducible, every discrete finite Selmer class for $U$ is the projected regulator of a higher cycle with $Q_p \/ZZ_p$ coefficients. We prove this by testing finite layers of the dual group against fractions of modular cycles.]

The proof uses neither integral generation of a boundary lattice nor a bound on its index. At the remaining primes a rational argument gives finiteness. For Theorem B, bounded exponent alone is insufficient. A separate ramification argument provides finite torsion of each fixed order.

#sub[Relation to earlier work]
See #link(langref+"#page=2")[Langer, Theorems A and B and the remarks following them] for primary finiteness results on the self-product, and #link(sst+"#page=20")[Saito–Sato, §3] for the coniveau approach. We work on the smooth quotient and retain the two-primary coefficients. Our modular cycles are the ones used in the Flach method. Section 6 records the precise support needed here.

#pagebreak()

#head[03   /   THE OLD LATTICE][A permutation basis for the full group]
#set text(size:11.85pt)
Set $A=NS(Xb)=Pic(Xb)$ and let $G=GL_2 (FF_2)≃S_3$ act on the two-torsion labels. Restrict permutation modules to the actual Galois image. Put $V=E[2]^2$. On the blowup use $b$ for the map to the product and $f$ for the map to $X$. Let $R=b_* f^*$ and $J=f_* b^*$. The #link(sz2+"#page=5")[Kummer lattice description] gives a split sequence
$ 0 → Pi → A →^R NS(overline(E^2)) → 0. $
The axes and diagonal on the quotient give a splitting since multiplicative reduction excludes complex multiplication. The kernel $Pi$ is generated by the exceptional classes indexed by $V$ and halves of lifts of affine binary functions on $V$.

#note[At every prime there is a $ZZ_p [G]$-isomorphism
$ A ⊗ ZZ_p ≃ ZZ_p^4 ⊕ ZZ_p [G\/C_2]^3 ⊕ ZZ_p [G]. $]
Indeed the permutation set $V$ has a singleton, three orbits of length three and one free orbit. At odd primes the exceptional basis works directly.

At two let $s$ be a transposition. If $a in Pi$ is anti-invariant, $2a mod 2$ is affine and vanishes on the fixed plane of $s$ on $V$. That plane is the image and kernel of $1+s$. Hence $2a mod 2$ is a difference of a linear function under $s$. Subtract the corresponding difference of half a lift from $a$. Integral anti-invariants on pairs are differences, proving $H^1 (⟨s⟩,Pi)=0$.

For a three-cycle $t$ take the central idempotent $u=(1+t+t^2)\/3$. On $u Pi_2$, with subscript denoting scalar extension here, the action factors through $C_2$. Vanishing of first cohomology passes to this summand. Thus it is permutation. Indeed lift each size-two Jordan block modulo two by an orbit, and lift the singleton vectors to invariants using the vanishing. The rational character determines the orbit counts. On the other summand $(1-u) ZZ_2 [G] ≃ M_2 (ZZ_2)$ by the standard representation, since its reduction spans the matrix ring and both ranks are four. Lattices on this block are determined by rank using the matrix units. Thus $Pi_2 ≃ ZZ_2 [V]$. Only the kernel lattice requires the abstract $G$-action.

#pagebreak()

#head[04   /   THE EDGE][Removing the algebraic part]
#set text(size:11.8pt)
Let $M=H^2_et (Xb,ZZ_p (2))$. There is an integral exact sequence
$ 0 → A ⊗ ZZ_p (1) → M → U → 0. $
In fact $R$ of §3 induces an isomorphism on the geometric Brauer groups by #link(sz+"#page=5")[Skorobogatov–Zarhin, Proposition 1.3]. Take Tate modules in the Kummer sequence. On $B$ remove the axes and then the alternating line in $T⊗T$. We use $J=f_* b^*$ in the opposite direction, with $R J=2$ on product degree two.

Set $calN(X)=N^1 H^3 (X,Q_p \/ZZ_p (2))$, the kernel of restriction to the function field. By #link(sst+"#page=19")[Saito–Sato, Lemma 3.2.2 and (3.3.1)] we have
$ 0 → CH^2 (X,1) ⊗ (Q_p \/ZZ_p) → calN(X) → CH_0 (X)[p^infinity] → 0. $
The sequence follows at finite level by the coniveau spectral sequence and Merkurjev–Suslin, also for $p=2$ over characteristic zero. A class in the kernel at the limit can be represented in the kernel at some finite level by filtered colimits.

Let $r$ denote the degree-three Hochschild–Serre edge followed by projection to $H^1 (Q,D_U)$. Write $calG$ for the image under $r$ of the first term above. Then
#note[$ CH_0 (X)[p^infinity] ≃ r(calN(X)) \/calG. $]
Indeed a class in the kernel of $r$ has full edge coming from $H^1 (Q,A⊗(Q_p \/ZZ_p)(1))$. By §3, Shapiro and Kummer theory this group is supplied by transfers of products of divisors with field elements. Details follow on the next page.

#pagebreak()

#head[05   /   GOOD FIBERS][Products and the new divisor]
#set text(size:11.95pt)
Choose a representative of each orbit in the permutation basis over $ZZ_p$. It is a $ZZ_p$-linear combination of integral divisor classes invariant under its stabilizer, by flatness. These line bundles descend to the stabilizer field, since the exceptional curve over the origin supplies a rational point on $X$. At a given level reduce the coefficients to integers. Multiplication by a field element and transfer supply the Shapiro class by the projection formula.

After subtracting such products only the field term in degree three remains, since the odd geometric groups vanish. It injects into the cohomology of $Q(X)$. Indeed the completion at the smooth rational point embeds the function field into $Q((s))((t))$. Unramified inflation for each Laurent series field in characteristic zero is injective. This proves §4.

#sub[The model]
At $q ∤ N$ blow up the two-torsion and divide by negation over $ZZ_q$. The result is smooth and proper since $q≥5$. Write $Y=X_q$ and $O_q$ for the arithmetic old divisors, obtained by specialization of geometric divisor classes and taking Frobenius invariants. Then
$ O_q=A^(Fr_q), quad L_q=Pic(Y)\/O_q ≃ End_(FF_q)(E_q)\/ZZ I. $
Indeed the exceptional lattice of §3 specializes unchanged. Modulo axes the product divisor classes are endomorphisms, and the graph of each defined endomorphism lifts by strict transform and quotient. Scalars are primitive, and the Brauer group of the finite field vanishes. This proves the identifications. By #link(tate)[Tate’s theorem] $L_q$ is free of rank one, since the roots of the Frobenius polynomial are distinct over a prime field.

Products from finite extensions span the old parts of the boundary over the rationals with arbitrary finite support. On a splitting field take a power of an individual prime ideal which is principal, multiply its generator by a divisor and transfer. Orbit sums span the invariant space over $Q$.

#pagebreak()

#head[06   /   MODULAR CYCLES][Rational generation with prescribed support]
#set text(size:11.85pt)
For every $q ∤ N$ there exists $z_q in CH^2 (X,1)_Q$ with boundary nonzero in $L_q ⊗ Q$ and zero at every other good prime. Use the two degeneracy maps from $X_0 (N q)$ to $X_0 (N)$ and a modular parametrization to $E$ of degree $d$ taking infinity to zero. Push the modular unit of the universal $q$-isogeny to $B$. This unit is the ratio of the pullback of the discriminant on the target to the discriminant on the source, using invariant differentials to power twelve.

Its divisor is cuspidal. The two coordinates of every cusp image are torsion by Manin–Drinfeld. After a common multiple, correct each pair $(P,H)$ first to $(0,H)$ and then to the origin by functions on the two translated axes, transferring from the field of the pair. The total degree is zero. These corrections contribute only old classes.

At the two generic ordinary components of the Deligne–Rapoport fiber at $q$ the orders of the ratio are twelve and zero. On the connected component the dual isogeny is étale, and the two differential multipliers multiply to $q$. On the étale component the multiplier is a unit. The first component gives the Frobenius graph and pushforward multiplies it by $d$. Compare #link(dpoz+"#page=14")[Darmon–Pozzi, (21)–(22)], since $6(Gamma-Gamma^t)=12 Gamma$ modulo old divisors for the Frobenius graph $Gamma$. At other good primes the isogeny has invertible degree and the ratio is a unit at the generic point of the fiber.

Apply $J$, doubling the projected class under $R$, and remove all undesired old terms by §5. Thus
#note[$ CH^2 (X,1) ⊗ (Q_p \/ZZ_p) → ⨁_(q ∤ N) Pic(X_q) ⊗ (Q_p \/ZZ_p) $
is surjective, since the integral cokernel is torsion. No common denominator is needed.]

#pagebreak()

#head[07   /   CONIVEAU][Removing all good residues]
#set text(size:11.8pt)
Represent a class in $calN(X)$ at level $p^a$ by a class vanishing on a dense open. At a good $q$ let $Z$ denote the model over $ZZ_q$ and $Y$ its special fiber. Use $C_a=mu_(p^a)^(⊗2)$ if $q≠p$, and Sato’s twist $C_a=frak(T)_a (2)$ if $q=p$. Its boundary belongs to
$ N^2 H^4_Y (Z,C_a) ≃ Pic(Y)\/p^a. $
Indeed, remove the closure of the generic complement. It meets $Y$ in codimension at least two in $Z$, and off it the boundary vanishes. In the support spectral sequence the row ending at vertical curves is
$ FF_q (Y)^times \/p^a → ⨁_(C in Y^((1))) ZZ\/p^a. $
Its map is the divisor map. No higher differential enters the cokernel or leaves it, by purity and dimension. Use ordinary absolute purity away from $p$, and #link(sst+"#page=26")[Saito–Sato, (S3)–(S4) and Lemma 4.2.3] at $p$. For a higher cycle the boundary here is its vertical divisor class, by taking closure of the functions in this same row and summing their orders. The sign is fixed by a product with a uniformizer.

Only finitely many boundaries occur by spreading out. Coefficient inclusions multiply the residue coordinates by $p$. By §6 we can subtract a class from higher cycles and pass to one larger common level to make all these residues zero. For $q≠p$ the class then extends across $Y$, hence its projected edge is unramified by smooth proper base change and the Leray edge. The discrete unramified subgroup equals the propagated finite subgroup here, since the unramified quotient of a procyclic group is computed by Frobenius coinvariants.

It remains to justify propagation at a good coefficient prime. The possibility of a nonliftable finite class is important for this step.

#pagebreak()

#head[08   /   THE GOOD COEFFICIENT PRIME][Lifting a class on the model]
#set text(size:11.76pt)
Suppose $q=p$, so $p≥5$. We claim that restriction is an isomorphism
$ H^4 (Z,C_a) → H^4 (X_(overline(Q)_p),mu_(p^a)^(⊗2)) ≃ ZZ\/p^a. $
By proper base change and the smooth syntomic comparison following #link(sst+"#page=27")[(S7)], at level one use the mapping fiber of
$ Omega_Y^(≥2) → Omega_Y^bullet $
with map inclusion minus divided Frobenius. This uses the unramified base and the smooth lift with trivial log structures. See #link(bek+"#page=7")[Bloch–Esnault–Kerz, (2.7)–(2.8) and §4]. Locally the smooth lifting chart embeds into itself, leaving the indicated truncation since its divided-power ideal is zero. The divided Frobenius is constructed using higher lifts.

Now $H^3_dR (Y)=0$. Indeed regular one-forms pull back injectively to the blowup and are invariant under negation, hence zero. Serre duality gives $H^2 (Y,Omega^1)=H^1 (Y,Omega^2)=0$. Thus at level one the group on the left injects into $H^2 (Y,Omega^2)=FF_p$. By (S6) its length is at most $a$. The square of the exceptional divisor above the origin restricts to degree $-2$, proving the claim by compatibility of cycle classes.

In particular coefficient inclusions are injective on degree four. The triangle $C_1 → C_(a+1) → C_a → C_1 [1]$ gives surjective transition maps on degree three. By localization the class of §7 extends to the model and thus lifts compatibly to every higher level. Its rational edge lies in $H_f^1$ by #link(sa+"#page=41")[Sato, Theorem 9.1], with $i=r=2$ and purity for smooth reduction. Reduction into $D_U$ therefore satisfies the propagated condition.

The same argument makes the rational projected regulator of §6 finite at a good $p≠q$, using a common integral multiple with zero boundary there.

#pagebreak()

#head[09   /   MULTIPLICATIVE REDUCTION][A test with two Tate parameters]
#set text(size:11.8pt)
Let $K=Q_q$ with $q ∣ N$. A simultaneous unramified quadratic twist of both factors leaves $X$ unchanged, since the twisting involution acts trivially on the quotient. It also leaves the mixed tensor and its projection unchanged. Use the split Tate curve $E'$ of parameter $w$ with $m_q=v_q(w)=v_q(Delta)$. Write $T'=T_p E'$, with toric submodule $ZZ_p (1)$ and quotient $ZZ_p$.

#note[*Local test.* For $n=p^a$, a class in $N^1 H^3 (X_K,mu_n^(⊗2))$ has zero image in $H^1 (K,ZZ\/n)$ under the edge, projected to $U_a$ and then to the symmetric square of the Tate quotient.]

Apply $R$ to get a class on $(E')^2$ still zero at its generic point, by restriction to the open where the blowup is an isomorphism. Use the three integral curve projectors given by the origin, its transpose and their complement in the diagonal. On the mixed projector $pi_1 ⊗ pi_1$, Hochschild–Serre gives precisely
$ c in H^1 (K,E'[n] ⊗ E'[n]), $
since only geometric degree two remains. The coefficient identification uses the Weil pairing on each factor.

For points $P,Q'$ over an extension, the value of this mixed class is, up to sign, the contraction of $c$ with $kappa(P) ∪ kappa(Q')$ by the two Weil pairings. Here $kappa$ is the Kummer map. Indeed the two universal multiplication-by-$n$ torsors have geometric classes equal to the identity on $E'[n]$ and vanish at the origin. They belong to $pi_1$ since the top projector vanishes in degree one. Cupping with their classes and contracting thus inverts the edge on the mixed part. There is no symmetrizing denominator.

#pagebreak()

#head[10   /   DETECTION][A residue argument valid at two]
#set text(size:11.73pt)
Complete $K(s,t)$ at the Gauss valuation extending $v_q$, with $s,t$ independent units. Denote the result by $F$, with residue field $k(s,t)$ for $k=FF_q$. Evaluate at the four Tate pairs with parameters $(s^i,t^j)$ for $i,j=1,2$. All four points are generic over $K$. Indeed the Tate $x$-coordinate reduces to $z\/(1-z)^2$ for these units, giving two algebraically independent residues. See #link("https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf#page=456")[Silverman, C.14.1] for the convergent series.

All four values are zero. In their alternating sum the terms from one factor cancel and terms supported on a coordinate origin vanish. The two Kummer differences come from the classes of $s,t$ in $mu_n$, by taking $n$-th roots of the parameters. Pairing with $mu_n$ reads off the Tate quotient up to a unit. Hence for the character $chi$ of §9,
$ chi ∪ (s) ∪ (t)=0 quad "in " H^3 (F,mu_n^(⊗2)). $

If $chi≠0$, choose $b in K^times$ with $chi ∪ (b)≠0$ by local duality. Write this Brauer class as $psi ∪ (q)$ for a nonzero unramified character $psi$ by the local invariant. Let $F'=F K^"nr"$ for the maximal unramified constant extension. Its group $Gamma$ over $F$ is the full procyclic residue group with residue field $overline(k)(s,t)$ upstairs.

Cupping with $(b)$ now kills $psi ∪ (q) ∪ (s) ∪ (t)$. But the Hochschild–Serre injection
$ H^1 (Gamma,H^3 (F',mu_n^(⊗3))) ↪ H^4 (F,mu_n^(⊗3)) $
identifies this class with $psi$ times the symbol $brace.l q,s,t brace.r$. By #link("https://arxiv.org/pdf/0805.4430#page=42")[norm residue] in characteristic zero the symbol map from $ZZ\/n$ has an equivariant left inverse, the Milnor residues at $q,s,t$ in order. This contradiction proves §9. #endproof

#pagebreak()

#head[11   /   THE LOCAL FINITE CONDITION][The error from a Tate valuation]
#set text(size:11.77pt)
Use the rational Bloch–Kato finite subspace, its inverse image on lattices and its image on discrete coefficients. Put $P=T'(1)$ embedded in $U$ by multiplication by the toric line. Then
$ 0 → P → U → ZZ_p → 0. $
By §9 the discrete local image comes from $H^1 (K,D_P)$. Modulo the image from $V_P$ the latter group injects into $H^2 (K,P)_tor$. By local duality this error is finite, and zero if $p ∤ m_q$.

Indeed the dual of $H^2 (K,P)$ is the invariant group of $(T')^∨⊗(Q_p \/ZZ_p)$. In a Tate basis the matrices of $T'$ have top row $(chi_p(g),b(g))$ and bottom row $(0,1)$. The invariant rows $(u,v)$ satisfy $u b(g)=0$ and $u(chi_p(g)-1)=0$ for all $g$. The second coordinate is unrestricted, and the first is finite by the cyclotomic character. If $p ∤ m_q$, some $b(g)$ is a unit by Kummer theory and valuation. This proves the assertion, including $p=q=2$.

For $q≠p$, $H^1 (K,V_U)=0$ by the Euler characteristic and duality. The invariants of $V_U$ and $V_W$ vanish by the nonsplit Tate extension and its cyclotomic character. For $q=p$, both $V_P$ and $V_U$ have finite subspace of dimension two by the #link(bk)[Bloch–Kato dimension formula]. Moreover $dim H^1 (K,V_P)=3$ by local duality. The connecting class of $1$ projects in the quotient $Q_p (1)$ of $V_P$ to twice the class of $w$, which is nonfinite by valuation. Thus the image of $H^1 (K,V_P)$ equals $H_f^1 (K,V_U)$. This comparison uses rational coefficients even at two.

Applying §9 at all levels to an integral higher cycle also proves finiteness of its rational projected regulator at every bad place.

#pagebreak()

#head[12   /   THE REAL PLACE][The exceptional factor of two]
#set text(size:11.9pt)
At infinity take the zero finite subspace on rational and discrete coefficients. We show that the edge projected from $D_M$ has zero real restriction. Only $p=2$ needs attention.

Suppose $Delta<0$. Complex conjugation $c$ acts as a transposition modulo two. There is a basis $x,c x$ of $T$, so $T$ is regular for $⟨c⟩$. The mixed tensor is again free over the group ring and the corresponding discrete module is induced. The projected map factors through this tensor via $R$, proving vanishing.

Suppose $Delta>0$. All two-torsion points are real, so $c$ acts as minus one on $A⊗ZZ_2 (1)$. Every invariant of $M$ is therefore orthogonal to the algebraic lattice. Write $M_X^perp,M_B^perp$ for the integral orthogonal complements of divisors in the two twisted degree-two lattices. Then
#note[$ J:M_B^perp → M_X^perp " is an isomorphism, " quad R(M_X^perp)=2M_B^perp. $]
Indeed the first map is adjoint to the isomorphism of transcendental quotients in §4 under the perfect geometric pairings, with the common Tate twist understood. The second identity follows from $R J=2$. Consequently every invariant of $M$ maps into $2U^(c=1)$, a subgroup of the norms. This kills the map on $H^2 (RR,-)$, hence the map on $H^1$ with discrete coefficients.

#sub[Local conclusion]
Write $calU=H_f^1 (Q,D_U)$ and $calW=H_f^1 (Q,D_W)$. By §§7–12, modulo $calG$ each projected coniveau class has a representative in $calU$ when $p$ divides none of the $m_q$. In general its local images modulo the finite conditions lie in a fixed finite group supported at primes with $p ∣ m_q$. The next step realizes $calU$ inside $calG$ when $E[p]$ is absolutely irreducible.

#pagebreak()

#head[13   /   FINITE DUALITY][Balancing the two discrete groups]
#set text(size:11.68pt)
For $L=U,W$ let $F_v (L_a)$ be the image of the integral finite subgroup in local degree one at level $p^a$. Equivalently take the inverse image of the discrete condition. Indeed if the discrete image comes from a rational finite class, the latter multiplied by $p^a$ has an integral finite lift. Subtract its reduction. The remaining class comes from $D_L^(G_v)\/p^a$ and is the reduction of an integral torsion class.

At finite places
$ Len F_v (L_a) - Len H^0 (Q_v,L_a)=a dim t_v (V_L), $
with the de Rham tangent space at $p$ and zero elsewhere. The saturated integral group has rank $dim H^0 (Q_v,V_L)+dim t_v (V_L)$ and contains all torsion. Its torsion modulo $p^a$ has the same order as the torsion killed by $p^a$. Orthogonality follows from rational duality since $H^2 (Q_v,ZZ_p (1))$ is torsion free. The local Euler formula gives complementary orders, the tangent dimensions being one and two for $W,U$.

At infinity the excess for $W$ is $-a$. For odd $p$ this follows immediately from the eigenspaces. At two, for negative discriminant $W$ is regular plus sign and $U$ regular plus trivial in the basis of §12. Only the sign line propagates, giving full first cohomology on $W_a$ and zero on $U_a$. For positive discriminant the integral projectors $(1±c)\/2$ split $W$ into one trivial and two sign lines, $U$ into two trivial and one sign. Each sign line propagates its full first cohomology of order two, each trivial line zero. The pairings exchange the two signs of action, so the conditions are exact annihilators. Counting invariants gives the asserted excess.

Outside a finite set these conditions are unramified by the Frobenius description. The local excesses therefore cancel in the global formula.

#pagebreak()

#head[14   /   GLOBAL BALANCE][Cancellation of global invariants]
#set text(size:11.86pt)
Apply the #link(ddt+"#page=61")[Greenberg–Wiles formula, DDT, Theorem 2.18] to the Selmer groups $S_a (L)$ defined by §13. It gives
$ frac(abs(S_a (W)),abs(H^0 (Q,W_a))) = frac(abs(S_a (U)),abs(H^0 (Q,U_a))). $
By the coefficient sequence we have
$ 0 → D_L^(G_Q) \/p^a → S_a (L) → H_f^1 (Q,D_L)[p^a] → 0. $
Both discrete invariant groups are finite because the rational invariants vanish by the open image theorem. Their quotients modulo $p^a$ therefore have exactly the orders of their subgroups killed by $p^a$. This gives
#note[$ abs(calW[p^a]) = abs(calU[p^a]) quad "for every " a≥1. $]
No residual hypothesis is used here.

#sub[Classes for testing the dual group]
For $q ∤ N p$ let $lambda_q in H^1 (Q,V_U)$ be the rational projected regulator of §6, rescaled to have residue the Frobenius matrix modulo scalars. This normalization is possible since $R J=2$ and the projected graph class is Frobenius up to sign. At $q$, restriction to inertia identifies the rational singular quotient with
$ V_U (-1)^(Fr_q)=(End(V_T)\/Q_p I)^(Fr_q). $
The Frobenius vector belongs to the integral invariant lattice and lifts to integral cohomology by the inertia sequence, since the unramified quotient group has cohomological dimension one. It follows that the reduction $overline(lambda)_q$ in discrete cohomology satisfies the finite condition at $q$. It lies in $calU ∩ calG$ by §§6–11. In particular we used a cycle with full boundary zero at other good primes, including a good coefficient prime.

For $w in calW$, let $ell_q (w)$ be the local pairing with an integral lift of this residue. Integral finite classes annihilate the discrete finite condition, so this is well defined.

#pagebreak()

#head[15   /   DETECTION][Trace against the Frobenius matrix]
#set text(size:11.65pt)
For $w in calW$ choose a finite representative $c$ in $W_a$ of its cocycle and write $rho$ for the representation on $T$. Away from the ramification of the lift the local invariant gives, up to sign,
$ ell_q (w)=p^(-a) Tr(c(g) rho(g)) mod ZZ_p, quad g=Fr_q. $
Indeed the unramified class evaluates on arithmetic Frobenius, and inertia restriction on the other side gives its residue in $U(-1)$. The unramified cup product with a uniformizer fixes the normalization. The rational analogue uses the same trace without scaling.

#note[Suppose $E[p]$ is absolutely irreducible. The functionals $ell_q$ detect every nonzero element of $calW$, even after omitting a fixed finite set of primes. Rational detection holds without the residual hypothesis.]

In the discrete case take $R'=ZZ\/p^a$, and in the rational case $R'=Q_p$. Vanishing for all tested primes gives $Tr(c(g)rho(g))=0$ for all group elements by Chebotarev, continuity and conjugacy invariance. The matrices $rho(g)$ span $M_2 (R')$ by absolute irreducibility and Nakayama in the finite case, and open image in the rational case.

Set $d(g)=c(g)rho(g)$. The product rule and the zero trace on $g h$ imply that for any relation $sum_i b_i rho(g_i)=0$,
$ Tr((sum_i b_i d(g_i))rho(h))=0 quad "for all " h. $
By perfectness of trace this defines a derivation of the matrix algebra. It is inner, using $B'=sum_i d(E_(i 1)) E_(1 i)$ in matrix units. Hence $c$ is an endomorphism coboundary. Subtract half the trace rationally. In the discrete case lift $B'$ to an integral matrix $C$ and take the class of
$ p^(-a)(C-Tr(C)I\/2) in D_W $
up to sign. This gives a trace-zero primitive, also when $p=2$ and the primitive needs one further level. #endproof

#pagebreak()

#head[16   /   FRACTIONS OF CYCLES][Global realization at every finite level]
#set text(size:11.85pt)
Assume $E[p]$ absolutely irreducible. Fix $a$ and choose a finite set $B'$ of good primes away from $p$ detecting $calW[p^a]$ by §15. Consequently the corresponding functionals generate its entire Pontryagin dual. Let $H$ be the finite group generated by $overline(lambda)_q$ for these primes.

#note[There is a surjection
$ H → calW[p^a]^*, quad overline(lambda)_q ↦ ell_q |_(calW[p^a]). $]
To verify relations, suppose $sum b_q overline(lambda)_q=0$ with integer coefficients. Then $sum b_q lambda_q$ lifts to an integral global cohomology class by the coefficient sequence. This integral lift is finite outside $B'$ and at each $q in B'$ has singular residue exactly $b_q$ times the Frobenius vector. Indeed the singular lattice embeds in the rational singular quotient by the preimage convention. Pair with a discrete finite global class and sum the local invariants. Global reciprocity gives zero. At the real place the discrete class is zero. At the remaining places outside $B'$ orthogonality follows from rational finite duality. This proves the assertion.

As $H$ is finite, §14 now gives
$ abs(H[p^a]) = abs(H\/p^a H) ≥ abs(calW[p^a]) = abs(calU[p^a]). $
Since $H ⊆ calG ∩ calU$, equality holds and $calU[p^a] ⊆ calG$. Varying $a$ proves the desired inclusion.

#sub[What is used]
An integral lift was needed only for a relation which already vanishes in discrete cohomology. This is why no saturation assertion for integral regulators occurs. In particular the argument avoids dividing an integral trace projection by two. The group $H$ and the auxiliary primes may depend on $a$.

#pagebreak()

#head[17   /   ALL PRIMES][Completion of Theorem A]
#set text(size:11.9pt)
Even at a reducible residual prime $calW$ is finite. Indeed a rational finite class on $V_W$ pairs to zero with each $lambda_q$ at $q$ by global reciprocity and orthogonality at all other places. By §15 the class is zero. The inverse limit over $a$ of $S_a (W)$ is the integral finite group. This follows from the coefficient sequences and compactness, since the local integral conditions are closed and global ramification is confined to the fixed set consisting of $p$, infinity and the primes of $N$. The limit surjects onto the Tate module of $calW$ by §14 and finiteness at each level. Its source has rank zero by rational vanishing, hence its target vanishes. As $calW[p]$ is finite, $calW$ is finite. Section 14 gives the same for $calU$.

By §12 the adjusted projected classes lie in an extension of a finite local error group by $calU$. Its intersection with $r(calN(X))$ surjects onto the quotient in §4. Thus $CH_0 (X)[p^infinity]$ is finite for each $p$.

#note[For any $p$ with $E[p]$ absolutely irreducible and $p ∤ m_q$ at all $q ∣ N$, this primary group vanishes by §§12 and 16.]

For semistable $E$ all primes above seven give irreducible representations by #link(ddt+"#page=56")[Mazur’s theorem as stated in DDT, Theorem 2.9(b)]. At odd primes irreducibility implies absolute irreducibility since conjugation has two distinct rational eigenlines. This leaves only finitely many primes. Under the stronger assumptions in Theorem A all $m_q=1$. At two the irreducible image contains a transvection by Tate inertia at three and is therefore $S_3$, acting absolutely irreducibly. This proves the assertions about torsion. #endproof

#pagebreak()

#head[18   /   CORRESPONDENCES][A bound independent of the prime]
#set text(size:11.72pt)
Let $Z$ be as in Theorem B. Use the orthogonal complements of divisor classes in rational Betti degree two. Clear denominators in the correspondence and its transpose. Both preserve the complements by adjunction, and the reverse map is invertible on them. By Cayley–Hamilton applied to the composite on the complement for $Z$, we obtain integral correspondences
$ g:Z ⇝ X, quad h:X ⇝ Z $
such that $h g$ is multiplication by a fixed nonzero integer $d$ on this complement. This statement holds in every rational étale realization by comparison. On the full integral degree-two lattice for $Z$, $h g-d$ therefore has image in the twisted geometric divisor lattice by primitivity.

For either surface $Y$ put $M_Y=H^2_et (overline(Y),ZZ_p (2))$ and take the quotient of $calN(Y)$ by the higher-cycle image as in §4. Correspondences act on this quotient. Indeed the higher Chow regulator commutes with products, pullback and proper pushforward on smooth projective varieties. For preservation of coniveau one may restrict a correspondence to the generic point of its target. The result is a zero-cycle, and evaluation of a coniveau class at any field-valued point vanishes by the #link("https://webusers.imj-prg.fr/~bruno.kahn/preprints/bo.pdf#page=9")[Bloch–Ogus injection on local rings]. Alternatively use the finite-coefficient motivic cycle class map.

Let $e$ kill $CH_0 (X)_tor$ by Theorem A. For $u in calN(Z)$, the class $e h g u$ is supplied by higher cycles. The full edge of $e(h g-d)u$ comes from discrete divisor cohomology. Over one fixed finite extension splitting the divisor lattice and giving a point, all such classes are supplied by products. The remaining field term vanishes by the point argument of §5. Transfer back multiplies by the extension degree $b$. Hence $b e d$ kills $CH_0 (Z)_tor$ simultaneously for all primes.

#pagebreak()

#head[19   /   RAMIFICATION][Why bounded exponent gives finiteness here]
#set text(size:11.83pt)
Fix $p$. Enlarge a finite set $S$ containing the prime divisors of $6 p N$ to spread out the surfaces and the correspondences. We claim rational surjectivity of
$ CH^2 (Z,1)_Q → ⨁_(q ∉ S) Pic(Z_q)_Q. $
At each such $q$ the specializations of the two correspondences are inverse up to scalars on the quotients by the old geometric divisors. Indeed choose a fixed auxiliary cohomology prime in $S$, and use smooth proper base change on geometric degree two modulo the old subspaces. The two maps preserve special divisor classes. For an arithmetic divisor on $Z_q$ its image under $g$ is an arithmetic divisor class on $X_q$. Applying $h$ returns $d$ times the original class modulo old divisors by injectivity of the rational divisor class map. Old invariant classes are supplied by products over a splitting field as in §5. Rational combinations of the classes of §6 transfer by $h$ with the required support, by compatibility with localization. This proves the claim.

It follows that each element of $CH_0 (Z)[p^infinity]$ has a representative in $calN(Z)$ with zero residues outside $S$, as in §7. These representatives form a subgroup. Their full edge lies in
$ H^1 (G_(Q,S),D_(M_Z)), $
where we include the real place in $S$. Indeed inertia acts trivially outside $S$ and the edge is unramified there. This group has finite $p$-torsion by the coefficient sequence and finiteness of cohomology of finite modules with restricted ramification. The kernel of the edge is a quotient of a subgroup of $H^3 (Q,Q_p \/ZZ_p (2))$, finite by #link(pt+"#page=21")[real-place comparison].

Thus the subgroup of representatives is cofinitely generated over $ZZ_p$, as is its quotient. The uniform exponent of §18 makes this quotient finite. Only primes dividing $b e d$ can contribute. This proves Theorem B. #endproof

#pagebreak()

#head[20   /   THE PRODUCT][The Albanese kernel]
#set text(size:11.72pt)
Assume the stronger hypotheses of Theorem A. Put
$ T(B)=ker(CH_0 (B)^0 → B(Q)). $
Here the superscript denotes degree zero.

#note[*Corollary.* $T(B)_tor$ has order at most two. If $Delta<0$ it vanishes. In that case $CH_0 (B)_tor=0$ as well.]

Let $pi=pi_1 ⊗ pi_1$ as in §9. On zero-cycles its image is $T(B)$. Indeed it subtracts both projections placed on the axes and adds the degree at the origin. Use the exact sequence of §4 on $B$ and apply this integral projector. Compatibility follows from the cycle class map with finite motivic coefficients, or directly from the two projections and the origin sections in the coniveau sequence. The mixed cohomology is $H^1 (Q,D_(T⊗T))$ as in §9. The kernel of projection to $H^1 (Q,D_U)$ is supplied by products with the mixed diagonal, which generates the alternating line. Hence the analogue of the quotient of §4 holds for $T(B)$.

By Theorem A the image under $J$ of a mixed coniveau class is supplied by higher cycles on $X$. Applying $R$ and then $pi$ gives twice the original mixed class since $R J=2$ on mixed degree two and the edge here is an isomorphism. Thus $2 T(B)_tor=0$.

For $p=2$ every good prime differs from $p$. Use the classes $R z_q$ and products to cancel the good residues as in §7, projecting by $pi$. This is possible because $R J=2$ on geometric degree two gives rational generation and the mixed diagonal supplies the old part there. The finite group $Pic^0 (B_q)(FF_q)$ disappears on tensoring with $Q_2 \/ZZ_2$. These classes also supply the normalized $lambda_q$ of §14. At split multiplicative primes use §9 directly.

At a nonsplit prime apply §9 over the unramified quadratic extension. Thus the character $chi$ in §10 can only be unramified of order dividing two. The mixed module over $K$ is $T'⊗T'$ since the twists cancel. Project one factor to the Tate quotient, so $chi$ lifts to $H^1 (K,T'_a)$. Its obstruction $[w]∪chi$ is zero. Since $v_q(w)=1$, the unramified invariant formula forces $chi=0$. Thus §11 gives no error.

#pagebreak()

#head[21   /   A SHARP EXAMPLE][The surviving real component]
#set text(size:11.45pt)
By §16 the everywhere finite group is in the product regulator image. As in §17 the torsion order is bounded by the size of the real image of the adjusted classes. For $Delta<0$ this image is zero by §12. Also $B(Q)$ is torsion free by irreducibility.

For $Delta>0$ take generators $x,y$ of the positive and negative lines of $T_2 E$. The full group $H^1 (RR,D_U)$ has order four. The trivial lines $x^2,y^2$ each give order two, while the sign line gives zero.

Take $P$ on the nonidentity real component. For $n=2^a$ its Kummer class is represented at conjugation by an odd multiple of $y$. Indeed the classes are compatible in $a$, the transition on first cohomology of the trivial line is zero and $P$ is nonzero modulo two in $E(RR)$. Evaluation of a mixed coniveau class at $(P,P)$ is zero by §18. Section 9 therefore detects the $x⊗x$ coordinate. On three conjugations its value is that coefficient times a unit by perfectness of the Weil pairing. In $H^3 (RR,mu_n^(⊗2))$ this detects the coefficient exactly, since the action is trivial and the odd group is the subgroup killed by two by the cyclic resolution. Thus only the $y^2$ direction can remain, proving the bound. #endproof

#note[For $E:y^2+x y=x^3+x^2-4x-2$ we obtain
$ CH_0 (E^2)_tor ≃ ZZ\/2, quad CH_0 (Km(E^2))_tor=0. $]
Indeed $Delta=5898=2 dot 3 dot 983$. The two-division cubic has no root modulo seven. At 59 the trace is $-13$ with discriminant $-67$, a nonsquare modulo $3,5,7$. The point $P=(-1,2)$ lies on the bounded component since the completed square cubic is negative at zero.

Put $z(P)=[(P,P)]-[(P,0)]-[(0,P)]+[(0,0)]$. This is additive in $P$ by the diagonal and axis pushforwards of degree-zero classes. It is also the diagonal of a bilinear exterior product. Thus $2 z(P)=0$. Its four terms lie on four different real components, so it survives by componentwise parity. Indeed a real principal divisor on a normalized proper curve has even degree on each real circle by sign changes.

#pagebreak()

#head[22   /   AN INFINITE FAMILY][A quadratic discriminant]
#set text(size:11.95pt)
For $k≥0$ put $u=-1+4140 k$ and take
$ E_u : y^2+x y+y=x^3+x^2+x+u. $
Its discriminant is
$ Delta(u)=-432 u^2+199 u-83. $
This is negative and is congruent to $-714$ modulo $36$. At $k=0$ its absolute value is $714$ with prime factors $2,3,7,17$. Whenever the discriminant is squarefree, the equation is minimal and reduction at each bad prime is multiplicative.

Modulo five the two-division polynomial $4x^3+5x^2+6x+4u+1$ has no root. At 23 the curve has 26 points, hence trace $-2$. The Frobenius discriminant $-88$ is a nonsquare modulo each of $3,5,7$. These tests persist throughout the progression and give all four irreducibilities.

#note[There are infinitely many such $k$ with squarefree discriminant. In fact they have positive natural density.]
Here is the elementary sieve. Let $f(k)=-Delta(-1+4140 k)$ and let $r_l$ count its roots modulo $l^2$ for each prime $l$. No square divides all values since $f(0)=714$. Outside a fixed finite set $r_l≤2$ by the nonzero discriminant and Hensel lifting. Excluding the primes up to $Y$ gives density $product_(l≤Y)(1-r_l \/l^2)$ with positive limit. For $0≤k≤H$, a remaining square divisor has $l≤C H$ for an absolute constant $C$ and $H≥1$. Thus the number missed is at most
$ 2 H sum_(l>Y) l^(-2) + 2 pi(C H). $
Divide by $H$ and pass to the limits in order.

The distinct squarefree values give distinct sets of multiplicative primes. At any such prime the mixed symmetric quotient has nontrivial unipotent inertia after every finite extension, while a good fiber has trivial inertia away from the coefficient prime. Thus the surfaces remain distinct over $overline(Q)$. #endproof

#pagebreak()

#head[23   /   THE ARITHMETIC MODEL][Replacing the vertical kernel]
#set text(size:11.82pt)
Assume the stronger hypotheses of Theorem A again. Let $calX$ be the smooth Kummer model over $ZZ [1\/N]$ of §5. Let $K$ be the cubic field of a nonzero two-torsion point, $L$ its Galois closure, and $Cl_N (F)$ the ideal class group of $calO_F [1\/N]$. Restore the prime as a subscript on $calU$.

#note[*Theorem C.* There is an exact sequence
$ 0 → Cl_N (K)^3 ⊕ Cl_N (L) → CH^2 (calX)_tor → ⨁_p calU_p → 0. $
The left map uses choices in §3. No splitting is asserted. The proof of exactness is independent of numerical adjoint formulas.]

Put $C=⨁_(q ∤ N) Pic(X_q)$, $B'=CH^2 (X,1)$ and $Sigma=coker(partial\:B'→C)$. By §6 this group is torsion. By localization it is the kernel of restriction to $CH_0 (X)$. Theorem A therefore identifies it with the entire torsion group of $CH^2 (calX)$.

Fix $p$ and abbreviate $D=Q_p \/ZZ_p$. Set
$ H=ker(B'⊗D → C⊗D). $
There is a natural surjection $H → Sigma [p^infinity]$. Lift an element to $z in B'⊗Q_p$, take its boundary in $C⊗ZZ_p$ and reduce modulo integral boundaries. Surjectivity follows from §6 and flatness of $ZZ_p$. The kernel is the image of $(ker partial)⊗Q_p$, hence divisible. Indeed if the boundary is integral and supplied by $B'⊗ZZ_p$, subtract this integral lift.

The edge maps $H$ to $calU_p$ by §§7–12. Its image is the whole group. For each $lambda_q$ of §14, arrange the rational cycle to have full boundary an integral graph lift at $q$ and zero elsewhere, using §5 to adjust the old part. Its reduction belongs to $H$. Now use §16.

#pagebreak()

#head[24   /   OLD DIVISORS][The kernel of the projected edge]
#set text(size:11.8pt)
For $F=Q,K,L$ define
$ B_F=ker(F^times ⊗D → ⨁_(v ∤ N) D), $
using normalized valuations at finite places. Write $I_F$ for the image of $calO_F [1\/N]^times ⊗D$. The divisor sequence gives
$ 0 → I_F → B_F → Cl_N (F)[p^infinity] → 0 $
by the argument of §23. Put $B_*=B_Q^4 ⊕ B_K^3 ⊕ B_L$ and define $I_*$ similarly.

Products of §5 induce a map
$ theta: H^1 (Q,A⊗D(1)) → B'⊗D. $
Indeed take the Shapiro and Kummer coordinates of §3 and use integral invariant divisors with $ZZ_p$ coefficients. The full edge of this map is induced by the inclusion $A⊗D(1)→D_M$. By §4 and the injectivity of the full edge on coniveau, its kernel is precisely the image of the connecting map on $D_U^(G_Q)$.

Under $theta$ the boundary is the tuple of valuations in the old summands. Over an unramified splitting field each coset occurs once and gives the valuation at the corresponding place, constant on each Frobenius orbit. Thus there is no residue-degree multiplier. These old lattices inject after tensoring with $D$ since the $L_q$ in §5 are free. Consequently
#note[$ ker(H → calU_p) = theta(B_*). $]
Also $theta(I_*)$ lies in the divisible kernel from §23, since actual products with localized units have zero full boundary. We prove below that $ker theta ⊆ I_*$. It follows that $H\/theta(I_*)$ is finite by §17 and the class group sequence. Hence $theta(I_*)$ is the entire kernel of $H → Sigma[p^infinity]$, giving Theorem C prime by prime.

The remaining issue is whether an invariant in the symmetric quotient gives an extra ideal class relation at two.

#pagebreak()

#head[25   /   THE FOUR-DIVISION FIELD][Why the exceptional class comes from units]
#set text(size:11.6pt)
For odd $p$ the image contains $SL_2 (FF_p)$ by the transvection at two and its conjugates. Two conjugate transvections with different fixed lines generate the two root groups. Thus $U_1$ has no invariants. At two the invariant line is generated modulo two by $x^2+x y+y^2$ in any basis. It cannot lift modulo four since under a Tate transvection at three sending $y$ to $y+x$, the change of the mixed coefficient is twice the odd coefficient of $y^2$. Hence $D_U^(G_Q)$ has order two there.

Its connecting image is obtained by applying the level-one connecting map and passing to discrete coefficients. It splits over $J_4=Q(E[4])$. Indeed $G_(J_4)$ acts trivially on $M\/2$. For $m in M$, $2m-J R m$ lies in the twisted exceptional lattice by the blowup formula and primitivity of divisors. Both the product and this lattice have trivial action modulo four over $J_4$, giving the assertion.

Complete the square and let $alpha_i$ be the roots of the resulting monic cubic of discriminant $Delta\/16$. Put $d_(i j)=alpha_i-alpha_j$. By #link("https://arxiv.org/pdf/1704.06190#page=1")[Yelton, Theorem 1(a)] the extension $J_4 \/L$ is obtained by adjoining square roots of
$ -1, quad d_(12), quad d_(13), quad d_(23). $
These are units away from $N$. At a place above three inertia is a transposition, so the discriminant has valuation two there and precisely one difference has valuation one. Conjugate the place to cover all three. Also $Q(sqrt(Delta))$ is the only quadratic subfield of $L$ and differs from $Q(sqrt(-1))$. Thus the four classes are independent.

Over $K=Q(alpha_1)$ the transposition swaps the first two differences and negates the last. The invariant square classes in this span have basis $[-1],[d_(12)d_(13)]$. Both descend as localized units. The kernel of restriction to $L$ is generated by $[Delta]$, also a unit.

#pagebreak()

#head[26   /   LEADING TERM][A consequence for the finite Euler product]
#set text(size:11.74pt)
Over $Q$ all quadratic classes split by $J_4$ have localized unit representatives by good reduction away from $N$, since two is inverted. Hence every Shapiro coordinate of the connecting image in §25 is supplied by a localized unit. This proves $ker theta ⊆ I_*$ and completes Theorem C. #endproof

#sub[Separating the numerical input]
Write $m$ for the modular degree, $r$ for the number of prime divisors of $N$, $e$ for the indicator of $Delta>0$ and set
$ R_F=Res_(s=1) zeta_F (s), quad h_F=abs(Cl_N (F)), $
$ D_infinity=2 pi abs(integral_(E(cc)) omega ∧ overline(omega)) $
for a minimal differential $omega$. The following application takes two identities as inputs from the #link(bi+"#page=2")[boundary index draft, Theorem B and §§15–16], with the fixed cyclotomic determinant reading of Allen specified in the #link(even+"#page=3")[even level draft, §3]. These are
$ product_p abs(calW_p)=m\/2^(r-1+e), $
$ lim_(s→2) (s-2)^8 L_fin (H^2 (X),s) = R_K^3 R_L D_infinity m\/(2N). $
Using §14 and Theorem C gives, under those inputs,
#note[$ abs(CH^2 (calX)_tor)=h_K^3 h_L m\/2^(r-1+e), $
$ lim_(s→2) (s-2)^8 L_fin (H^2 (X),s) =
D_infinity frac(2^(r-2+e),N) (frac(R_K,h_K))^3 frac(R_L,h_L) abs(CH^2 (calX)_tor). $]

The arithmetic divisor rank is eight by §3. The finite Euler product has a pole at two. Its completed functional equation is centered at $3\/2$. The class groups use localized rings, while the residues use full zeta functions. The previous numerical inputs are not re-proved here. Theorem C identifies the group in this formula independently of those inputs.

#pagebreak()

#head[27   /   DIRECT DYADIC TEST][A cubic square-class description]
#set text(size:11.74pt)
Keep the stronger hypotheses of Theorem A. For each $q ∣ N$ write $K⊗Q_q=Q_q times K_(v_q)$, where $v_q$ is the ramified quadratic place. This splitting follows from the Tate transvection and the fact that the mod two local action fixes the toric point. Define $C(K)$ in $K^times \/K^(times 2)$ by three conditions.
+ Valuations outside $N$ are even.
+ At every $v_q$ the class is locally a square.
+ For $Delta>0$ the sign at the embedding corresponding to the middle root of the two-division cubic is positive.

#note[*Proposition.* The discrete group for $W$ satisfies
$ abs(calW_2 [2]) = abs(C(K))\/2. $
The same order holds for $calU_2[2]$. This test uses no deformation ring.]

For each nonzero $v in E[2]$ let $N_v$ be the rank-one nilpotent sending $t$ to the alternating pairing of $t$ with $v$, times $v$, identifying $mu_2$ with $FF_2$. The three $N_v$ form a permutation basis of $W_1$. In a symplectic basis two are the elementary off-diagonal matrices and their sum with the third is the identity. Shapiro thus identifies $H^1 (Q,W_1)$ with the cubic square classes. Away from $N$ the unramified condition gives the valuation rule.

At infinity for negative discriminant the condition is full by §13. For positive discriminant it is the span of the two off-diagonal matrices in an eigenbasis of conjugation. In the rectangular period lattice the real and purely imaginary half periods give the largest and smallest roots respectively, as is seen by following the Weierstrass function from its pole on each axis to the first branch value. Their sum gives the middle root. Thus the component required to vanish is the middle one.

It remains to verify the finite local assertion at every bad prime, including two.

#pagebreak()

#head[28   /   DYADIC LOCAL CONDITIONS][The ramified quadratic factor]
#set text(size:11.85pt)
At $q ∣ N$ work in the split Tate basis of §9. Inside the trace-zero lattice $W$ put $P=ZZ_2 E_(12)≃ZZ_2 (1)$. The quotient has basis $H="diag"(1,-1)$ and $Y=E_(21)$, acted on by
$ H ↦ H, quad Y ↦ chi_2^(-1) (Y+b H). $
There is an inertia element with odd $b$ since $m_q=1$. In the discrete quotient this forces the lower coordinate of any invariant to vanish, by the coefficient of $H$. Thus all discrete invariants lift rationally. In particular $H^1 (Q_q,W\/P)$ is torsion free, so the integral image from $P$ is saturated.

Rationally the connecting class of $H$ in the cohomology of $P$ is twice the Tate class up to sign. For odd $q$ this spans the entire rational Kummer space, so the image from $P$ is zero, the finite subspace on $W$ by vanishing of the rational invariants. For $q=2$ the image comes from units by the valuation of the parameter. Units give finite classes and their image has dimension one, exhausting the finite subspace by §13. Thus the integral finite subgroup on $W$ is precisely the image from $P$.

Since $H^2 (Q_q,P)=ZZ_2$, reduction of $H^1 (Q_q,P)$ is onto $H^1 (Q_q,P_1)$. The line $P_1$ is the basis element $N_v$ of the unique invariant toric point. Its local Shapiro component is the rational factor. Consequently all classes on that factor are allowed, and the component on the ramified quadratic factor must vanish.

This identifies $S_1 (W)=C(K)$. The discrete global invariants on $W$ have order two. Modulo two only the identity line is fixed, and commuting with the transvection at three modulo four forces the lower entry and twice the diagonal to vanish. Now §§13–14 prove the proposition. #endproof

#pagebreak()

#head[29   /   TWO COMPUTATIONS][Testing the primary group independently]
#set text(size:11.72pt)
Use the cubic with variable equal to four times the original abscissa. The curves of §§21–22 at $Delta=5898,-714$ give respectively
$ x^3+5x^2-64x-128, quad x^3+5x^2+24x-48. $
The class numbers of the cubic fields are one and seven. Since these are odd, square classes with even valuation outside the rational degree-one places over $N$ are supplied by units localized at just those places. Indeed the half divisor away from these places represents a class killed by two, hence is principal there. In both examples the resulting space has dimension six by the unit theorem.

The accompanying #raw("check_zero_cycles.gp") uses #link("https://pari.math.u-bordeaux.fr/dochtml/html/General_number_fields.html")[PARI/GP] to certify both cubic computations and test the 64 classes in each case. Precisely two pass all tests in each field. Thus $calW_2=calU_2=0$.

#table(columns:(1fr,0.88fr,1.4fr,0.9fr,0.9fr,1.12fr),stroke:thin,align:center+horizon,inset:5pt,
 th[$Delta$],th[$m$],th[Hecke primes],th[$h_K$],th[$h_L$],th[Order in §26],
 [$-714$],[40],[11],[1],[1],[5],
 [$5898$],[920],[13, 11],[1],[1],[115])

For modular degrees use the integral intersection pairing on the saturated rank-two eigenspace, as in the #link(even+"#page=17")[even level draft, §17]. The two operators in the second row are needed here since the first alone has kernel dimension six after subtracting its eigenvalue. For the real sextic field the script checks 951 principal ideal identities up to a Minkowski bound of 56000, one prime per Galois orbit outside $N$, allowing a factor above two.

In particular the two-primary assertion of the first numerical input of §26 holds in both rows independently of the convention on Allen’s theorem. The final column uses the odd-primary numerical input. The computation tests the arithmetic inputs to the Chow group formula.

#pagebreak()

#head[30   /   NUMBER FIELDS][The two groups left by descent]
#set text(size:11.7pt)
We finish with an application of the method to any projective K3 surface $Z$ over a number field $F$. Fix a smooth projective K3 model $calX$ over the ring of $S$-integers. Choose a finite Galois extension $L\/F$ of group $G$ over which a basis of $A=Pic(overline(Z))$ is represented by divisors, and include its ramified primes in $S$. Write $C=⨁_(v ∉ S) Pic(Z_v)$ for the finite-fiber sum and $D=Q_p \/ZZ_p$.

The coniveau residue $delta:calN(Z)→C⊗D$ is described in §31. Put
$ H=ker delta, quad I=im((ker partial) ⊗ D → calN(Z)), $
where $partial:CH^2 (Z,1)→ C$ is integral localization. Let $U$ now denote the quotient of geometric degree two with $ZZ_p (2)$ coefficients by $A⊗ZZ_p (1)$. Write $r$ for the edge projected to $H^1 (F,D_U)$, and $Cl_S (L)$ for the ideal class group after inverting all primes over $S$.

#note[*Theorem D.* For $p ∤ 2 abs(G) disc(A)$ there is a decomposition
$ CH^2 (calX)[p^infinity] ≃ (A⊗Cl_S (L)[p^infinity])^G ⊕ (r(H)\/r(I)). $
Both groups in the quotient are defined by classes on the generic surface.]

In this generality the quotient has yet to be computed. For all sufficiently large $p$ we show that $r(H)$ lies in the discrete finite Selmer group with conditions relaxed at $S$. The outstanding problems include identifying this coniveau image and determining the index of the integral regulator. Theorem D has no Kummer hypothesis and does not assume that all special divisor classes can be lifted by rational higher cycles.

#pagebreak()

#head[31   /   THE MODEL][An exact sequence at the coefficient prime]
#set text(size:11.82pt)
For every $p$ there is an exact sequence
$ 0 → I → H → CH^2 (calX)[p^infinity] → 0. $
We give a cycle argument which allows residue characteristic $p$ on the model. Use the #link(sst+"#page=19")[coniveau row] on the generic surface with $n=p^a$. Its degree-one cohomology is $N^1 H^3 (Z,mu_n^(⊗2))$. Representatives are tuples of functions on curves with total generic divisor zero modulo $n$, modulo $n$-th powers and tame symbols. This uses Merkurjev–Suslin in degree two.

Take closures and read the vertical divisor modulo $n$ in each $Pic(Z_v)$. This is well defined. A tame symbol tuple on horizontal divisors is completed by its vertical symbols to a tuple with zero total divisor on the regular model by the first differential squared in the Quillen localization spectral sequence, using Matsumoto’s theorem at the generic point. See also #link(sst+"#page=6")[Saito–Sato, §1.7]. Thus the change on each fiber is principal. Powers contribute multiples of $n$. Passing to the limit defines $delta$. For an integral higher cycle the resulting map is localization tensored with $D$.

If the residue tuple vanishes, add one function on each necessary vertical surface so that the total divisor is $n z$ as a cycle. Send the class to $[z]$. The choice of vertical adjustments makes no difference since each special Picard group is torsion free. Changing representatives by powers changes $z$ by a rational equivalence, and completing a symbol tuple as above gives no change. Raising the functions to the $p$-th power gives compatibility with the transition to $p n$.

Conversely, any relation $n z="div"(f)$ on the model gives such a representative by discarding the vertical functions. If $[z]=0$, divide the tuple by an $n$-th power of functions giving this equivalence. Its total divisor is then zero, so its horizontal part belongs to $ker partial$. These arguments prove the sequence after taking the direct limit. In particular they avoid a comparison theorem for the model at small residue characteristics.

#pagebreak()

#head[32   /   THE SPLITTING][Separating the ideal class group]
#set text(size:11.72pt)
Now suppose $p ∤ 2 abs(G) disc(A)$. On the model over $L$ take products of extensions of divisors with ideal classes pulled up from the base. This operation is independent of extensions since the fibers are integral and two divisor classes from the base have zero product. Intersecting with extended divisors and pushing down to the base recovers the intersection matrix times the ideal classes. Hence the product map on $p$-primary classes is injective. To obtain a well-defined retraction on torsion one may choose a basis of extensions and average the retraction over $G$. The identification of the invariant Chow group with the group over $F$ at $p$ follows by pullback and transfer since the extension of bases is finite étale of degree prime to $p$.

It remains to identify the kernel of the surjection
$ H\/I → r(H)\/r(I). $
Subtracting an element of $I$, use a representative with zero projected edge. Its full edge comes from $H^1 (F,A⊗D(1))$. Over $L$ this is supplied by products with field elements. The field term in degree three vanishes for odd $p$ by cohomological dimension. Thus the entire class over $L$ comes from a tuple in $A⊗L^times ⊗D$.

The valuations of the tuple outside $S$ are zero in $A⊗D$ because they specialize to the zero residues of the class. Specialization on this lattice is split at $p$ using intersections and $p ∤ disc(A)$. Lift the tuple to $A⊗L^times ⊗ZZ[1\/p]$ with common denominator $p^a$. Its valuations belong to $ZZ[1\/p]∩ZZ_p=ZZ$ and give a tuple of ordinary ideal classes on the open base. Under §31 the image is the product of the extended divisors with precisely these ideal classes, by taking a common denominator and dividing the vertical divisor by it.

Conversely all such products are obtained from valuation tuples by taking a principal power and dividing by that power, so have zero projected edge. Taking invariants, or averaging representatives, proves the assertion. The retraction above gives the splitting. #endproof

#pagebreak()

#head[33   /   THE REMAINING CONDITION][An upper bound from the local theory]
#set text(size:11.84pt)
Let $H_(f,S)^1 (F,D_U)$ impose the propagated finite condition outside $S$, with no condition at $S$. For sufficiently large $p$ we have
#note[$ r(I) ⊆ r(H) ⊆ H_(f,S)^1 (F,D_U). $]

Indeed the functions adjusted in §31 have total divisor zero modulo $p^a$. At $v ∉ S$ they give an extending degree-three class by the model coniveau row. Away from $p$ this gives the unramified assertion. At $v ∣ p$ use #link(sst+"#page=29")[Saito–Sato, Lemma 4.2.3(1) and (4.2.5)] with the twist of §7. The tuple defines a class at $(1,2)$ on the second page. There is no higher incoming differential and the only possible outgoing target $(3,1)$ vanishes by purity. Its generic restriction is the given class since the coniveau filtration in degree three on the generic surface has zero second step.

Take $p≥5$ unramified in $F$, away from $S$ and the discriminant of $A$. We may exclude finitely many more primes to ensure that all special fibers at $p$ have no regular one-forms, by semicontinuity. Repeat §8 over the unramified integer ring with residue field $k$. The degree-four group at level one now embeds into the kernel of inclusion minus divided Frobenius on $H^2 (Y,Omega^2)=k$. This kernel has dimension at most one over $FF_p$, since the first map identifies this line with top de Rham cohomology and the second is Frobenius semilinear.

After excluding finitely many primes, the square of a fixed ample divisor defined over $F$ has degree prime to $p$. Thus the degree-four restriction is again an isomorphism. The lifting and Sato comparison in §8 give the finite condition.

#small[The inclusion supplies no reverse implication. Extending the leading-term calculation to arbitrary K3 surfaces still requires control of this image, its integral regulator, the excluded places and the analytic value.]