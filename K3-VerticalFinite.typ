// Typst 0.15. Self-contained. Compile with typst compile K3-VerticalFinite.typ
#set document(title:"Vertical finiteness for K3 surfaces and elliptic self-products",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Vertical finiteness over the rationals #h(1fr)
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


#let sch1="https://www.dpmms.cam.ac.uk/~ajs1005/preprints/k1.pdf"
#let sch2="https://arxiv.org/pdf/0710.5453"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let nzi="https://webusers.imj-prg.fr/~wieslawa.niziol/imagereg.pdf"
#let nnz="https://arxiv.org/pdf/1309.7620"
#let ms="https://arxiv.org/pdf/math/0106124"
#let dpoz="https://www.math.mcgill.ca/darmon/pub/Articles/Research/84.DP-Flach/paper.pdf"
#let conj="https://math.stanford.edu/~conrad/papers/J5final.pdf"
#let kz="https://www.mathi.uni-heidelberg.de/~schmidt/papers/covdat-kkt.pdf"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let vold="https://github.com/huiminZheng-collab/K3-BSD/blob/cfabbb2c7200cf341495a5cfb88a6eefbf7281ee/K3-Vertical.pdf"
#let ov="https://github.com/huiminZheng-collab/K3-BSD/blob/6c8526fc345ff3047a9daaee5adeb2deda058d14/K3-Everywhere.pdf"
#let ad=math.op("Ad")
#let gl=math.op("GL")
#let kerN=math.op("ker")
#let et=math.upright("ét")
#let nm=math.op("Nm")
#let cris=math.upright("cris")
#let co=math.op("coker")
#let pr=math.op("pr")
#let Hom=math.op("Hom")
#let calA=math.cal("A")
#let calE=math.cal("E")
#let calV=math.cal("V")
#let calF=math.cal("F")
#let calP=math.cal("P")
#let Kmr=math.op("Km")
#let trace=math.op("Tr")
#let GalQ=math.op("Gal")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22.2pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Vertical finiteness for K3 surfaces \ and elliptic self-products]
#v(6pt)
#tops[Global cycles with prescribed support over the rationals]
#v(9pt)
Let $E\/Q$ be an elliptic curve without complex multiplication, of conductor $N$. Set $A=E times E$. Let $X\/Q$ be a K3 surface with an algebraic correspondence from $A$, over $Q$, inducing an isomorphism of the transcendental rational degree-two realizations as specified in §2. This includes $X=Kmr(A)$.

#note[*Theorem A.* After removing a sufficiently large finite set $S$ of primes, the integral divisor boundary
$ calC_S (X) arrow.r ⊕_(q ∉ S) Pic(X_q) $
has finite cokernel. The domain consists of integral higher Chow classes whose transcendental projections are Scholl integral at $S$. In particular one integer suffices to lift every tuple of divisors of finite support, with that multiplier.]

#note[*Theorem B.* Write $calE$ for the elliptic scheme over $U=Sp ZZ[1\/(6N)]$. Then
$ kerN( CH^2(calE times_U calE) arrow.r CH^2(A)) $
is finite.]

The proof uses Flach’s Frobenius classes. A reciprocity calculation controls the adjoint Selmer group. An argument with compatible lifts rules out divisible vertical torsion, including at 2 and 3. A separate calculation at the reduction prime removes all but finitely many primary groups. These results concern the integral localization problem.

#pagebreak()

#head[02   /   STATEMENTS][Correspondences and old divisors]
#set text(size:12pt)
For $Z=A,X$ write $B_Z=NS(overline(Z))$. On $H^2 (Z(cc),Q)$ use the complement of divisor classes for the intersection form. Fix a cycle $Gamma in CH^2(A times X)_Q$ defined over $Q$ inducing an isomorphism between these complements. The same holds on all rational étale realizations by comparison. A correspondence carries algebraic classes to algebraic classes, and its transpose does too, so it preserves the complements. The transpose gives an isomorphism in the opposite direction by adjunction.

Define $P_Z$ in rational correspondences by subtracting the divisor projector from the diagonal. Use divisors representing a basis of $B_Z$ and their inverse intersection matrix. For $A$ take the two axes and diagonal. For $X$ take a finite Galois field of definition and average the sum of external products over Galois. On $X$ the unaveraged sum is already invariant in the geometric Chow group since $Pic^0=0$. Thus on $X$, $P_X$ kills all products of divisors with constants, also after transfer. We use the projectors only on degree two and on function cycles.

Let $S$ contain $2,3$, the prime factors of $N$, and enough primes to spread out smooth projective models, the correspondences, and a basis of old divisors after a fixed finite extension. Clear the fixed denominators for integral operations. For $q ∉ S$ put
$ D_q=Pic(X_q), quad O_q=D_q ∩ (B_X)_Q, quad L_q=D_q\/O_q. $
Use specialization into geometric Picard groups for the intersection. Each $D_q$ is free of finite rank and identifies with the Frobenius invariants by finite-field descent. The quotient $L_q$ is free. All direct sums below mean finite support.

#pagebreak()

#head[03   /   INTEGRALITY][The groups compared in the proof]
#set text(size:12.05pt)
On a smooth surface $Z$ over a field use the description of $CH^2(Z,1)$ by functions on curves with total divisor zero, modulo tame symbols. For a good prime the boundary $partial_q$ is the vertical divisor class after closure and pushforward. We choose the sign given by orders of functions. Rationally the group identifies with $K_1(Z)_Q^((2))$ via the weight-two part of the coniveau complex.

Write $calC_S (X)$ for the subgroup of $CH^2(X,1)$ on which the rational class $P_X zeta$ is Scholl integral at every prime of $S$. It is saturated, since the local test is rational linear. On a smooth projective model the test amounts to vanishing of the rational boundary. Indeed the localization target in weight one on the special surface is its rational Picard group by the determinant. We use functoriality for rational correspondences, including restriction and transfer, from #link(sch1+"#page=4")[Scholl I, Theorem 1.1.6]. The local definition allows regular proper models after alteration.

#note[Set
$ D=⊕_(q ∉ S) D_q, quad R=partial calC_S (X), quad H=D\/R. $
Theorem A concerns $H$. The analogous quotient using just the $L_q$ is a quotient of $H$.]

At a good prime the rational boundary of $P_X zeta$ is the orthogonal projection of $partial_q zeta$ off the old subspace. This follows by intersection and projection formula on the smooth models, or by #link(sch2+"#page=8")[Scholl II, Proposition 2.2] and injectivity of divisor classes on the K3 fiber. Similarly for $A$ use the Néron–Severi group, since the rational points of the connected Picard variety over a finite field form a finite group.

With no condition at $S$, the boundary cokernel identifies with the kernel of restriction in codimension two on the model. This is localization, or follows directly by taking the vertical parts of principal divisor relations.

#pagebreak()

#head[04   /   FROBENIUS CLASSES][The modular construction]
#set text(size:12.1pt)
Choose a modular parametrization $pi:X_0(N) arrow.r E$ of degree $d$ over $Q$, normalized by $pi(infinity)=0$. For a prime $q ∤ 6N$, take the two degeneracy maps from $X_0(N q)$ to $X_0(N)$, in the order of the source and quotient of the cyclic $q$-isogeny. Compose both maps with $pi$ to get a map $g$ to $A$.

On the open modular curve use the invertible function attached to the universal $q$-isogeny $phi:C arrow.r C'$,
$ u= (phi^* Delta_(C')) \/ Delta_C, $
where the discriminant is a section of the twelfth power of the line of invariant differentials. This ratio is independent of trivializations and descends from the moduli stack. It is a rational function over $Q$ whose divisor is supported at cusps.

The images under $pi$ of all cusps of the fixed level $N$ are torsion by Manin–Drinfeld. Choose a common positive annihilator $m$, independent of $q$. Write $g_* "div"(u)=sum n_(P,Q') [(P,Q')]$ geometrically. For each pair, functions on $E times brace.l Q' brace.r$ and $brace.l 0 brace.r times E$ have divisors
$ m[(P,Q')]-m[(0,Q')], quad m[(0,Q')]-m[(0,0)]. $
They exist over the field of the pair since the two degree-zero divisors are principal there. A zero difference needs no correction. Transfer once per Galois orbit with its multiplicity.

Subtracting these corrections from $g_* (X_0(N q),u^m)$ gives
$ eta_q in CH^2(A,1), $
since the degree of the original divisor is zero. This is the modular unit construction of Mildenhall and Flach with the cusp correction made explicit. We retain $m$ so the class is integral.

#pagebreak()

#head[05   /   THE CHOSEN PRIME][A fixed multiple of the Frobenius graph]
#set text(size:12pt)
At $q ∤ 6N$ the two main components of the reduction of $X_0(N q)$ over the ordinary locus correspond to the connected and étale subgroups. With the two degeneracy maps their image cycles are the graph of Frobenius and its transpose on $X_0(N)$, each with multiplicity one. This is the usual Deligne–Rapoport reduction of the Hecke correspondence. The maps extend on the compactified moduli model. Any exceptional curves of a resolution mapping to points on that model contribute zero under pushforward.

At the ordinary generic point of the connected component the dual isogeny is étale on reduction. The two pullbacks on invariant differentials compose to multiplication by $q$. Thus the original pullback has order one there, and on the étale component it has order zero. The discriminant sections are generators at both generic points, so the orders of $u$ are $12$ and zero. The calculation may be made with auxiliary prime-to-$q$ level to have a universal curve. This cover is unramified at the ordinary generic points. Divide the pushforward from the cover by its generic degree.

The map $pi$ extends to the good models by the Néron property, has special degree $d$ by constancy of degree of a pulled-back ample line bundle, and commutes with Frobenius. The corrections of §4 contribute only axis classes. Hence, modulo the two axes in the Néron–Severi group,
$ partial_q eta_q = 12 m d [Gamma_(F_q)], $
where $F_q$ is the $q$-power endomorphism of $E_q$. Compare #link(dpoz+"#page=14")[Darmon–Pozzi, §12, (21)–(22)]. Their formula gives $6d$ times the graph difference. This agrees with the boundary of $eta_q\/m$ modulo old classes since $F_q+F_q^∨$ is scalar.

We now check the support of this construction, including the places at which the chosen modular parametrization has bad reduction.

#pagebreak()

#head[06   /   OTHER PRIMES][Potentially good reduction]
#set text(size:11.95pt)
Let $s!=q$ be any prime where $E$ has potentially good reduction. Work over a finite extension of $Q_s$ giving good reduction and containing the required roots of unity. We may pull back the function cycle to full level $N q$ before pushing to $A$. Its generic pushforward is multiplied by the degree of that cover. This check concerns rational vanishing only.

Use the compact full-level model of fixed Weil pairing. Its map to the $j$-line is finite and the model is smooth near its cusps, including in residue characteristic dividing the level. See #link(conj+"#page=4")[Cais–Conrad, Theorems 2.2–2.3 and the intervening discussion]. These properties persist by base change. Use the normalization of the closure of the graph of the map to the good abelian scheme, taking the component of the chosen generic curve. At a cusp the map already extends on a smooth neighborhood by the Néron property. Thus no vertical curve mapping into $j=infinity$ can give a nonconstant image in the abelian scheme.

At any other vertical divisor the source elliptic curve has integral $j$. It acquires good reduction after a finite extension of the divisorial valuation. Indeed add full auxiliary level $a>=3$ prime to $s$ and use properness of $X(a)$. The finite $j$ point lies in the open fine moduli scheme. This argument also works with imperfect residue field. The $q$-subgroup extends as a finite étale subgroup, its quotient has good reduction, and the pullback on differentials is an isomorphism. The ratio $u$ has order zero, also before the valuation extension.

Consequently the first term of §4 has no vertical contribution on the good abelian scheme. This term can be computed separately before summing the functions with zero total horizontal divisor. The correcting terms contribute only old axis classes after splitting the points. Hence $P_A eta_q$ is integral there and by transfer also over $Q_s$. Compare #link(sch1+"#page=19")[Scholl I, Lemma 2.5.1].

#pagebreak()

#head[07   /   LOCAL CONDITIONS][Potentially multiplicative reduction]
#set text(size:12pt)
For a coefficient prime $ell$ write $W_ell=ad^0(V_ell E)$ for the trace-zero endomorphisms of the rational Tate module with conjugation action. Put $V_ell=W_ell (1)$, using the symbol $V_ell E$ only for the elliptic Tate module. The transcendental part of $H^2 (overline(A),Q_ell (1))$ identifies with $W_ell$ by the two axes, the diagonal and Künneth. Here we use the non-CM hypothesis. Via $Gamma$ the same identification holds for $X$.

Let $s$ be a place of potentially multiplicative reduction of $E$. For $ell!=s$, pass to a finite extension with split multiplicative reduction. The centralizer of inertia on the elliptic Tate module consists of scalars and the line of the nilpotent monodromy operator. On this latter line an arithmetic Frobenius acts by the residue cardinality. Thus $W_ell$ and $V_ell$ both have no local invariants there. The trace pairing identifies $V_ell^* (1)$ with $W_ell$. Local duality and the local Euler characteristic give
$ H^1 (Q_s,V_ell)=0, $
by restriction and transfer.

#note[By the local argument proving #link(sch2+"#page=5")[Scholl II, Theorem 1.1, pp. 5–10, Propositions 2.2, 2.7 and 2.8], for this product of curves in degree three and weight two the unramified condition detects integrality at the given place. Thus $P_A eta_q$ is integral also at every such $s!=q$. See also #link(sch1+"#page=17")[Scholl I, §2.3.13].]

Indeed $H^3 (overline(A),Q_ell (2))≃(V_ell E)^(⊕2)$ has no invariants. Over the split extension Frobenius acts on each inertia-fixed line by the residue cardinality. The part of degree two left by $P_A$ is exactly the transcendental one. Sections 5–7 give the required global support on $A$.

#pagebreak()

#head[08   /   TRANSFER][A global class for each prime]
#set text(size:11.98pt)
Fix a positive integer $b$ clearing denominators of $P_X Gamma P_A$. Define
$ zeta_q=b P_X Gamma P_A eta_q in CH^2(X,1). $
Choose an integral representative of the fixed correspondence. All statements concerning projection and integrality here are rational. They hold independently of the choice. By §§6–7 and functoriality, $zeta_q$ belongs to $calC_S (X)$ and its rational boundary is zero at every $s ∉ S$ distinct from $q$. Indeed $P_X$ removes the old component of the boundary and acts idempotently. On a K3 fiber rational vanishing gives integral vanishing.

At $q$ the boundary on the new quotient is the image under $b Gamma$ of $12 m d$ times the Frobenius graph. One may check this statement on cohomology at any coefficient prime different from $q$ by smooth proper base change and the divisor cycle class. The transpose composed with $Gamma$ acts on the transcendental space of $A$ by a nonzero rational scalar $c$. Indeed the open image theorem of Serre implies absolute irreducibility of $W_ell$. Comparison with rational Betti cohomology makes the scalar rational and independent of $ell$. Nondegeneracy gives $c!=0$.

#note[Take $t>0$ integral so that $t$ times the transpose is integral and $C=12m d b t c in ZZ$. This multiple of the transpose sends the boundary to $C[F_q]$ in $End_(FF_q) (E_q)\/ZZ$, with $C!=0$ independent of $q$.]

For clarity, the quotient of the special Néron–Severi group of the product by the axes is identified with the endomorphism group using the principal polarization. The graph gives the endomorphism or its dual according to convention. We choose the graph convention. The quotient by scalars is torsion free by integrality of endomorphisms. The specialized transpose multiple sends old classes into the rational span of the axes and diagonal, hence to zero in this torsion-free quotient. The map therefore factors integrally through $L_q$.

#pagebreak()

#head[09   /   TORSION][Two indices that require different arguments]
#set text(size:12pt)
At $q ∉ S$ the characteristic polynomial of $F_q$ is $t^2-a_q t+q$. Its roots are distinct since $q$ is prime and $a_q$ is an integer. Hence the centralizer on the rational Tate module has dimension two. The Frobenius-fixed transcendental cohomology of $X$ in twist one has dimension one. The Kummer sequence then bounds $rank L_q$ by one, since the old space splits off rationally and the divisor class map is injective rationally on a K3. Section 8 realizes a nonzero element, so this rank equals one.

There is a uniform bound for the image of the old part in $H$ in the sense of exponent. Choose a totally imaginary Galois extension $J\/Q$ defining a basis of the old Picard group by line bundles and spread them out, enlarging $S$ once. Write $j=[J:Q]$ and $h$ for the class number of $J$. Outside $S$ the old lattice is primitive in the geometric special lattice. Indeed the Kummer sequence and smooth proper base change prove primitivity away from $q$, and we exclude primes dividing its determinant.

For any $x in O_q$ choose a place $w$ of $J$ above $q$. Represent the corresponding old class over $J$. Multiply it by a generator of the principal ideal $w^h$ as a product in higher Chow theory, then take the norm. Its transcendental projection vanishes and its only boundary is $h[k(w):FF_q]x$, since $x$ is Frobenius fixed. Therefore
$ j h (⊕_(q ∉ S) O_q) subset R. $

It follows that $H$ is torsion. The argument does not bound the indices in the new directions. The endomorphism $F_q$ may generate a proper suborder of the full endomorphism ring over $FF_q$. The proof of finiteness must address these varying indices and the possibility of infinitely many classes of bounded order.

#pagebreak()

#head[10   /   THE CYCLE MAP][One lattice and the finite layers]
#set text(size:11.96pt)
For each $ell$, let
$ T= H^2_et (Xb,ZZ_ell (2)) \/ ((B_X ⊗ ZZ_ell)(1)), quad V=T ⊗ Q_ell. $
Here $Xb$ is the geometric generic surface. The old lattice is primitive by the Kummer sequence. Identify $V$ with $V_ell$ by §7. For all sufficiently large $ell$, $T$ identifies with $ad^0(T_ell E)(1)$, where $T_ell E$ is the integral Tate module. Indeed the rational comparison comes from a fixed correspondence and a rational Betti isomorphism of lattices up to finite index. The dual in twist one is then identified via trace with the trace-zero lattice, away from 2.

The finite cycle maps, Hochschild–Serre edge and projection define
$ r_a:CH^2(X,1) arrow.r H^1 (Q,T\/ell^a T). $
Use also the compatible integral map $r$ to $H^1 (Q,T)$. Finite degree-zero cohomology at each level ensures the inverse limit identification. The odd geometric groups vanish even at finite level, so the full degree-three edge before projection is defined and is injective over a totally imaginary number field, by cohomological dimension two.

#note[*Uniform kernel bound.* If $r_a (zeta)=0$, then
$ j zeta = ell^a beta + delta, $
where $beta in CH^2(X,1)$ and $delta$ is a sum of norms of products from $J$.]

Indeed over $J$ the full edge class comes from the old module by exactness. These old classes are supplied by products by Kummer theory. Subtract them and apply the injection of $CH^2(X_J,1)\/ell^a$ into degree-three étale cohomology. This follows from Merkurjev–Suslin and coniveau, as in #link(sst+"#page=19")[Saito–Sato, Lemma 3.2.2], passing to the generic fiber. Taking the norm proves the bound, even at 2.

#pagebreak()

#head[11   /   LOCAL SELMER CONDITIONS][Where the regulators land]
#set text(size:11.88pt)
Use the Bloch–Kato finite subspace for $V$ and its preimage for $T$. If $P_X zeta$ is Scholl integral at a finite place $s$, then $r(zeta)$ satisfies this condition at $s$.

For $s!=ell$ this follows from the unramified realization of Scholl’s integral part. At good $s$, the inertia residue of the regulator in $T(-1)$ is, up to a fixed sign, the projected divisor class. Rationally this is #link(sch2+"#page=8")[Scholl II, Proposition 2.2]. Integrally the two classes agree because the target is torsion free. Here the normalization is the weight-two Chern character agreeing on the coniveau row of functions with Kummer classes followed by Gysin. Equivalently one can compute the finite residues by the same coniveau complex as in §10.

At $s=ell$ with potentially good reduction of $E$, map the projected class back by the transpose to $A$ and take a finite extension giving good reduction. By Scholl functoriality the result comes rationally from the smooth model. Apply #link(nzi+"#page=20")[Nizioł, Theorem 3.1] with $i=n=2$, so $2i-n-1=1$. The regulator is finite. Restriction followed by corestriction gives the rational assertion over $Q_ell$, and the transpose is an isomorphism on the relevant representations.

At $s=ell$ with potentially multiplicative reduction, #link(nnz+"#page=7")[Nekovář–Nizioł, Theorem B] puts the regulator in $H^1_g$, since $H^3 (Xb,Q_ell (2))=0$. On a Tate extension the crystalline periods of $W_ell$ are the kernel of the commutator with monodromy in the trace-zero matrices. This is the line of $N$ with Frobenius multiplier $ell^(-1)$ by $N phi=ell phi N$. Thus $D_cris (W_ell)^(phi=1)=0$ even after this extension. Bloch–Kato duality gives $H^1_g=H^1_f$ for $V$. This works at every coefficient prime.

#pagebreak()

#head[12   /   GLOBAL DUALITY][The adjoint Selmer group]
#set text(size:12pt)
We first work over $Q_ell$, for arbitrary $ell$, and then over $FF_ell$ for all sufficiently large $ell$. In the latter case let $calF_s$ be the image of $H^1_f (Q_s,T)$ in $H^1 (Q_s,T\/ell T)$ at each finite place, and use the orthogonal conditions on the dual module. At good $s!=ell$ this is the unramified condition, by reduction of Frobenius coinvariants. Its orthogonal is again unramified. Use zero at infinity.

Let $c$ be a cocycle representing a dual Selmer class, valued in the trace-zero matrices for the elliptic representation $rho$, rational or residual as appropriate. Thus we impose $H^1_f$ on the rational dual, and $calF^perp$ on the residual dual. Pair with the global class of $zeta_q$ of §8 for $q ∉ S$, $q!=ell$. By §11 and local duality all local terms outside $q$ vanish. Reciprocity kills the remaining term.

At $q$ the unramified class $c$ pairs with the inertia residue by evaluation on arithmetic Frobenius and trace. Indeed the cup product factors through unramified degree one and inertia degree one, followed by the local invariant map. The projected Frobenius graph corresponds under Künneth to the trace-zero part of $rho("Frob"_q)$ up to sign, using the Tate module convention. A dual endomorphism gives the negative after removing the trace. In the identification via $Gamma$ the multiplier in §8 is fixed and nonzero, hence also a unit for large $ell$. We obtain
$ trace(c("Frob"_q) rho("Frob"_q))=0. $

The same identity holds on the whole absolute Galois group by Chebotarev and continuity. The expression is conjugacy invariant by the cocycle rule. The rational argument excludes no coefficient prime, since all nonzero scalars are then invertible.

#pagebreak()

#head[13   /   THE TRACE IDENTITY][An elementary infinitesimal argument]
#set text(size:12.2pt)
Let $k$ be the coefficient field being used. The matrices $rho(g)$ span $M_2(k)$ by absolute irreducibility. This follows for all $Q_ell$ and for sufficiently large residual primes from Serre’s open image theorem for the non-CM curve $E$. Set
$ d(g)=c(g)rho(g). $
Then $trace(d(g))=0$ and
$ d(g h)=d(g)rho(h)+rho(g)d(h). $

If $sum a_i rho(g_i)=0$, take the trace of $sum a_i d(g_i h)$ for any $h$. The second term of the product rule vanishes, giving
$ trace((sum a_i d(g_i))rho(h))=0. $
The trace pairing on the matrix algebra is nondegenerate. Thus $sum a_i d(g_i)=0$. The rule $rho(g) arrow.r d(g)$ extends to a well-defined linear derivation of the full matrix algebra.

Every such derivation $D$ is inner. For example with matrix units $e_(i j)$ one can take $B=sum_i D(e_(i 1))e_(1 i)$ and verify $D(x)=B x-x B$ on matrix units by the product rule. Subtract half the trace of $B$ times the identity, allowed in characteristic zero and in the residual range used here. Then $c(g)=B-rho(g)B rho(g)^(-1)$ is a coboundary in the trace-zero module.

#note[We have proved
$ H^1_f (Q,W_ell)=0 quad "for all " ell, $
and the dual of the residual Selmer problem of §12 has zero Selmer group for every sufficiently large $ell$.]

No residual assertion at 2 or 3 is required in this argument.

#pagebreak()

#head[14   /   THE DIMENSION FORMULA][The Selmer group in twist one]
#set text(size:12pt)
The Greenberg–Wiles dimension formula gives
$ H^1_f (Q,V)=0 $
for all $ell$. Indeed both rational global invariant spaces vanish by the open image theorem. At finite places away from $ell$ the unramified dimension equals the local invariant dimension. At $ell$ the difference between the finite dimension and the invariant dimension is
$ dim (D_"dR" (V)\/"Fil"^0)=2 $
by the Hodge numbers of the transcendental part in twist two. At infinity the invariant dimension is two, since complex conjugation acts on the elliptic module with eigenvalues $1,-1$ and the twist reverses signs. Thus the dimension difference is zero and §13 applies. This rational formula also holds at 2, where the finite real-place errors in duality have rank zero.

For large $ell$ the residual global invariants likewise vanish, by the full residual image and the determinant twist. At every finite place $s$ we have
$ dim calF_s - dim H^0 (Q_s,T\/ell) =
 dim H^1_f (Q_s,V)-dim H^0 (Q_s,V). $
Indeed the finite preimage is saturated, contains all torsion, and its reduction injects into local cohomology by the coefficient sequence. The extra dimension from its torsion agrees with the extra dimension of residual invariants by the same sequence. The real invariants have the rational dimension since $ell$ is odd.

#note[The finite Greenberg–Wiles formula and §13 now imply
$ H^1_calF (Q,T\/ell T)=0 $
for all sufficiently large $ell$.]

For the finite formula see #link("https://www.jstor.org/stable/2118559")[Wiles, Proposition 1.6]. The rational version follows by taking dimensions in the Poitou–Tate sequence and using local and global Euler characteristics. For the finite local conditions see #link(bk)[Bloch–Kato, §3].

#pagebreak()

#head[15   /   BOUNDED ORDER][Why the first layer is finite]
#set text(size:12.1pt)
Fix $ell$. Let $H'$ be the subgroup of $H$ generated by coordinates $q!=ell$. The quotient $H\/H'$ is finite by §9 since at most one finitely generated coordinate was omitted.

#note[*Lemma.* The group $H'[ell]$ is finite for every $ell$.]

Represent a class by $y in D$ supported away from $ell$, and choose $zeta in calC_S (X)$ with $partial zeta=ell y$. We use its *full* degree-three class modulo $ell$. At every $q ∉ S$ different from $ell$ the residue vanishes because the whole boundary divisor is divisible by $ell$ in $D_q$. Equivalently, in the coniveau row of §10 one may lift the functions by closure. At each special fiber add one vertical function to remove the principal part of the vertical divisor. The resulting orders vanish modulo $ell$. Only finitely many fibers require a correction.

Thus the mod $ell$ class comes from degree-three étale cohomology on the fixed smooth model over $ZZ[1\/S,1\/ell]$, where inverting $S$ means inverting its primes. This follows also by purity and localization. The latter group is finite by étale finiteness for finite coefficients over a ring of $S$-integers, or by smooth proper base change and finite Galois cohomology with bounded ramification.

If two choices for possibly different $y$ have the same full class, the injection of §10 before projection shows that their difference of function classes is $ell beta$ over $Q$. Saturation gives $beta in calC_S (X)$, and cancelling $ell$ in the free group $D$ proves that the two $y$ give the same element of $H'$. This proves the lemma. #endproof

This step cannot be replaced by a bound on the exponent of a projection kernel. An infinite direct sum of groups of order $ell$ has bounded exponent.

#pagebreak()

#head[16   /   DIVISIBLE TORSION][The compatible lifts argument]
#set text(size:12pt)
Suppose $H'[ell^infinity]$ is infinite. The lemma makes every $H'[ell^a]$ finite by induction. Hence orders are unbounded and there is a compatible sequence $x_a$ of exact orders $ell^a$ with $ell x_(a+1)=x_a$. Indeed take an infinite path in the finitely branching tree of such strings.

Choose representatives $y_a in D$ away from $ell$. We can choose classes $zeta_a in calC_S (X)$ with
$ partial zeta_a=ell^a y_a, quad zeta_(a+1)=zeta_a+ell^a beta_a. $
Start at $a=1$ and take $beta_a in calC_S (X)$ lifting $ell y_(a+1)-y_a$, which belongs to $R$. Thus $r_a (zeta_a)$ form a compatible system and give $c in H^1 (Q,T)$.

At each fixed $q ∉ S$ away from $ell$, the inertia residue of $r(zeta_a)$ is divisible by $ell^a$ by §11. At the places of $S$ the integral finite condition holds. It holds also at $ell$ when outside $S$, since the full boundary there is zero. The finite preimage in integral local cohomology is closed, and the compatible reductions converge locally to the class of $c$. Thus its rationalization lies in $H^1_f (Q,V)$, zero by §14. Some fixed $ell^e$ kills $c$ by the coefficient exact sequence.

Apply §10 to $ell^e zeta_a$. We get
$ j ell^e zeta_a=ell^a gamma_a+delta_a, $
where $delta_a$ is a norm of products or a sum of these. It belongs to $calC_S (X)$ and has old boundary. Saturation gives $gamma_a in calC_S (X)$. Taking boundaries, the difference $j ell^e y_a-partial gamma_a$ is old since $D_q\/O_q$ is torsion free. By §9, $j^2 h ell^e x_a=0$, contradicting the exact orders. This proves finiteness of every primary subgroup of $H$.

#pagebreak()

#head[17   /   VARYING THE PRIME][Removing all large primary groups]
#set text(size:12.1pt)
We now take $ell$ sufficiently large, outside $S$ and prime to $j h C$ of §§8–9. Keep the notation of §15. For $x in H'[ell]$ choose $partial zeta=ell y$ with $y$ supported away from $ell$. Then $r_1(zeta)$ belongs to the residual Selmer problem of §12. Indeed at $S$ use §11. At $ell$ use the zero boundary and §11. At a good prime away from $ell$ its inertia restriction is zero by divisibility of the residue, which is exactly the required unramified condition.

Section 14 shows that $r_1(zeta)=0$. As in §16 we find $j^2 h x=0$, so $x=0$. Thus $H'$ has no $ell$-primary part.

#sub[The omitted coordinate]
The old part of $D_ell$ maps to a group killed by $j h$. Its new quotient is free of rank one. We claim that $partial_ell zeta_ell$ generates this quotient over $ZZ_ell$. Otherwise applying the integral multiple of the transpose in §8 shows that $C[F_ell]$ is divisible by $ell$ modulo scalars in $End_(FF_ell)(E_ell)$. Since $ell ∤ C$, this would give
$ F_ell=a+ell beta quad (a in ZZ, quad beta in End_(FF_ell)(E_ell)). $
Taking the discriminant of the degree-two characteristic polynomial yields
$ a_ell^2-4ell = ell^2 (trace(beta)^2-4deg beta). $
The left side has $ell$-valuation zero or one for $ell>2$, a contradiction. Thus $H\/H'$ has order prime to $ell$.

#note[The calculation at $q=ell$ uses the integral divisor boundary and a fixed correspondence. It needs no integral comparison at the coefficient prime.]

Together with §16 this proves Theorem A. #endproof

#pagebreak()

#head[18   /   THE KUMMER SURFACE][Returning to the abelian surface]
#set text(size:12pt)
The Kummer surface $X=Kmr(A)$ satisfies §2. Blow up the 16 points of order dividing two via $b:tilde(A) arrow.r A$ and take the quotient $r:tilde(A) arrow.r X$ by the lifted involution. The correspondence $r_* b^*$ is an isomorphism rationally on the transcendental realizations. Indeed the exceptional classes are algebraic, the involution acts trivially on degree two of $A$, and pullback followed by trace on $X$ multiplies by two. Equivalently the blowup has second Betti number $6+16=22$, the same as $X$, and the quotient pullback is injective.

Over $U=Sp ZZ[1\/(6N)]$ these maps extend on the indicated models by the same construction with the finite étale two-torsion subscheme. The quotient is smooth and the covering finite flat of degree two, as is seen in blowup coordinates with involution $(x,t) arrow.r (-x,t)$. First shrink to an open $U'$ where Theorem A applies. Write
$ Sigma(calV)=kerN(CH^2(calV) arrow.r CH^2(V)) $
for a model with generic fiber $V$. Then $Sigma(calX_(U'))$ is finite by §3 and Theorem A.

For $y in Sigma(calA_(U'))$ the image $r_* b^* y$ belongs to this finite group. Applying $b_* r^*$ gives
$ y+[-1]^* y. $
Indeed $r^* r_*$ is the sum over the involution, including the multiplicity on the ramification divisor, and $b_* b^*$ is the identity. Pullbacks between the smooth models can be defined by the graph or the blowup formula. These operations commute with passage to the generic fiber.

As $[-1]^*$ acts trivially on Néron–Severi groups, the only difference between this sum and $2 y$ comes from connected Picard groups of the special fibers.

#pagebreak()

#head[19   /   THE FULL KERNEL][Connected Picard groups and the prime two]
#set text(size:12.04pt)
By localization, $y$ of §18 is represented by a finite sum of special fiber divisors. Over each finite residue field
$ Pic^0(A_q)(FF_q)=Pic^0(E_q)(FF_q) times Pic^0(E_q)(FF_q), $
by pullback via the two projections. Thus all differences $[-1]^* y-y$ belong to the sum of two pullbacks of $CH_0(calE_(U'))$. This latter group is finite by #link(kz+"#page=27")[Kerz–Schmidt, Theorem 9.1], since the elliptic model is connected, flat and of finite type over $ZZ$. Consequently the image of multiplication by two on $Sigma(calA_(U'))$ is finite.

The subgroup killed by two is finite as well. Indeed $CH^2(calA_(U'))[2]$ is a subquotient of the finite $H^3_et (calA_(U'),mu_2^(⊗2))$ by #link(sst+"#page=19")[Saito–Sato, Lemma 3.2.2]. Its coniveau proof applies with two invertible on $U'$, using purity, Kummer theory and Merkurjev–Suslin. This proves finiteness over $U'$.

#sub[Restoring the finitely many removed primes]
The kernel of restriction from $U$ to $U'$ is generated by the Picard groups of the finitely many missing fibers. Each is finitely generated. Its connected part gives finite image and the axes and diagonal are boundaries of products with rational primes. Modulo these directions the rational space has dimension one by the centralizer calculation of §9. The construction of §§4–6 applies at every $q ∤ 6N$ and gives a nonzero multiple of this direction there with zero rational new boundary at every other place of $U$. All residual old classes outside this prime are rationally removed by products. Thus the restriction kernel is torsion and finitely generated, hence finite.

This proves Theorem B. #endproof

#pagebreak()

#head[20   /   INTERPRETATION][Scope of the descent result]
#set text(size:12.03pt)
For the K3 surface of §2 one may prescribe any tuple of divisors in the good fibers outside $S$. Multiplication by the exponent of $H$ gives an integral lift, with zero boundary on every other fiber outside $S$ and Scholl integral transcendental part at $S$. In particular the group of new vertical directions in #link(vold)[Vertical relations and the dual Selmer group of a K3 surface, §2] is finite in this case. The proof gives no numerical value for that exponent.

#note[The modular classes are defined over the ground field. This is the step that circumvents possible cancellation between different prolongations of a place in the construction of #link(ov)[Higher Chow groups of K3 surfaces over algebraic number fields, §20]. A general K3 has no given correspondence of the kind required in §2.]

#sub[Relation to prior work]
The rational boundary construction and the use of the adjoint Selmer group originate in the work of Mildenhall and Flach. See #link(ms+"#page=2")[M. Saito, On Mildenhall’s theorem, Theorem 0.2], #link(dpoz+"#page=14")[Darmon–Pozzi, §12], and #link(sch1+"#page=15")[Scholl I, §§2.3.7–13]. For the difference between rational surjectivity and finiteness of the global integral kernel, including the CM case, see #link("https://arxiv.org/pdf/1102.1701#page=2")[Sreekantan, introduction]. We make no claim to priority.

The proof uses the integral boundary at the reduction prime, the full cycle map for the first torsion layer, and the projected regulators for compatible higher layers. These roles are distinct. The kernel in Theorem B concerns a model over the indicated open subscheme. The torsion subgroup of the Chow group of the generic fiber is a separate problem. Neither theorem establishes a leading coefficient formula for an $L$-function.