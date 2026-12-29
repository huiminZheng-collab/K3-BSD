// Typst 0.15. Self-contained. Compile with typst compile K3-Modular.typ
#set document(title:"Modular descent and higher Chow boundaries for K3 surfaces of Picard rank nineteen",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Modular descent in Picard rank nineteen #h(1fr)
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


#let RR=math.bb("R")
#let ad=math.op("ad")
#let Sym=math.op("Sym")
#let GL=math.op("GL")
#let SL=math.op("SL")
#let Km=math.op("Km")
#let fin=math.upright("fin")
#let et=math.upright("ét")
#let dR=math.upright("dR")
#let Fil=math.op("Fil")
#let calOZ=math.cal("O")
#let calS=math.cal("S")
#let calV=math.cal("V")
#let calJ=math.cal("J")
#let calM=math.cal("M")
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calE=math.cal("E")
#let calY=math.cal("Y")
#let calF=math.cal("F")
#let calH=math.cal("H")
#let Frob=math.op("Frob")
#let gg="https://github.com/huiminZheng-collab/K3-BSD/blob/"
#let forms=gg+"5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let dfg="https://www.numdam.org/article/ASENS_2004_4_37_5_663_0.pdf"
#let km="https://arxiv.org/pdf/math/0402006"
#let scholl="https://www.dpmms.cam.ac.uk/~ajs1005/preprints/k1.pdf"
#let fv="https://arxiv.org/pdf/1907.10868"
#let mor="https://web.math.ucsb.edu/~drm/papers/k3Picard.pdf"
#let pyl="https://math.berkeley.edu/~ribet/pyle_thesis.pdf"
#let gq="https://www.ub.edu/nt/guitart/index_files/MAVNF-CJM.pdf"
#let comm="https://arxiv.org/pdf/1601.00929"
#let vf=gg+"47cdcd7701fd607955cfb84d821602d363c902e6/K3-VerticalFinite.pdf"
#let ort=gg+"2e9fae67935349bdbdc4282cd88f8cc9dc29751c/K3-Orthogonal.pdf"
#let nzi="https://webusers.imj-prg.fr/~wieslawa.niziol/imagereg.pdf"
#let nnz="https://arxiv.org/pdf/1309.7620"
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Modular descent and higher Chow boundaries \ for K3 surfaces of Picard rank nineteen]
#v(6pt)
#tops[The determinant character and a fixed ground field]
#v(6pt)
#set text(size:11.8pt)
Let $Y\/Q$ be a projective K3 surface of geometric Picard rank nineteen. Write $T$ for the orthogonal complement of geometric divisors in rational degree two, without a twist. Let $delta=det(T_ell (1))$. The character is quadratic or trivial, independently of $ell$.

#note[*Theorem A.* There is a non-CM newform $f$ of weight two, with coefficient field $F$, and an isomorphism of realizations over $Q$ with coefficients in $F$,
$ (T(1) ⊗ delta) ⊗ F ≃ ad^0 M_f. $
It is induced by algebraic correspondences. Here $M_f$ is the rank-two realization from degree one of the modular curve.]

#note[*Theorem B.* Suppose $delta=1$. Fix a smooth projective model outside finitely many primes. After enlarging this finite set $S$ once, the rational boundary map over the ground field is onto,
$ CH^2 (Y,1)_Q arrow.twohead.r ⨁_(q ∉ S) Pic(Y_(FF_q))_Q. $
Thus each tuple of finite support lifts with zero boundary at every other prime outside $S$. The new directions can be lifted with Scholl integrality even at the excluded finite primes.]

Theorem A also gives a rational period comparison and an integral leading-term identity outside the explicit exceptional set of Diamond–Flach–Guo for the oriented realization. Section 10 gives the consequence for full cohomology when $delta=1$.

#small[This draft uses the building block theorem and the modular constructions of Mildenhall, Flach, Weston and Scholl. Sections 11–16 strengthen Theorem B to finiteness of the integral cokernel by a reciprocity argument. We do not claim a leading-term comparison at all coefficient primes, priority or external peer review.]

#pagebreak()

#head[02   /   THE GEOMETRIC INPUT][One surface and all its conjugates]
#set text(size:11.8pt)
The rational divisor projector is available over $Q$. Take divisor classes over a finite extension, use the inverse intersection matrix, and average. Degree zero and degree four projectors use a rational zero-cycle of degree one with rational coefficients. Throughout, an assertion of isomorphism by correspondences means inverse maps on realizations. We impose no identities modulo rational equivalence on composites.

#sub[An abelian surface over the algebraic closure]
By #link(mor+"#page=15")[Morrison, Corollary 6.4 and §7], the complex surface admits a Shioda–Inose structure. In particular there is an abelian surface $B$ and an algebraic correspondence inducing
$ T ≃ T_B ⊂ H^2 (B,Q). $
This uses the two degree-two maps to the Kummer surface. See also #link(fv+"#page=29")[Fu–Vial, the discussion before Proposition A.10]. The Picard number of $B$ is three.

We explain why $B$ and the correspondence can be taken over $overline(Q)$. Spread the polarized abelian surface, the correspondence and three independent divisors with nonsingular intersection matrix over a smooth connected base of finite type over $overline(Q)$, shrinking as needed. On the constant summand $T$ the correspondence has rank three and image perpendicular to the three divisors. These are identities or rank conditions on maps of cohomology local systems, so remain true at a closed point. There the image cannot contain a rational divisor class since $T$ has no rational Hodge classes of type $(1,1)$. All algebraic classes are perpendicular to the image by transposing the correspondence. Thus the three-dimensional image is exactly the new fibre’s transcendental part.

For $sigma in G_Q$, conjugating the data still gives $T ≃ T_(B^sigma)$. Indeed the projector on $Y$ is defined over $Q$, and rank and orthogonality survive conjugation on étale cohomology. Betti comparison gives the claimed Hodge isomorphism. This step uses the algebraicity of the correspondence.

#pagebreak()

#head[03   /   RECOVERING DEGREE ONE][Isogenies with the conjugates]
#set text(size:11.82pt)
The surface $B$ is isogenous either to a non-CM elliptic square or to a simple surface whose geometric endomorphism algebra is a quaternion division algebra with centre $Q$. Here and below these isogenies are geometric.

Indeed a product of nonisogenous elliptic curves has Picard number two, and a CM square has Picard number four. In the simple case the endomorphism division algebra has dimension dividing four since it acts on $H^1$. The Rosati fixed space has dimension three by the identification with rational divisor classes. A quartic field with involution cannot have this fixed dimension, leaving a quaternion division algebra with centre $Q$.

#sub[The joint Hodge group]
Over an algebraic closure of the coefficients the endomorphism algebra is $M_2$. Thus $H^1 (B)$ has the form $W ⊗ R$ for two planes, with the matrix algebra acting on $R$. The connected Hodge group acts through $W$. It is reductive, and acts irreducibly on $W$ since the Hodge commutant on degree one is precisely the endomorphism algebra by the isogeny theorem for complex tori. Its image is in $SL(W)$ since it preserves a polarization on $W ⊗ R$ and is connected. It therefore equals $SL(W)$.

Consequently the nonconstant part of degree two for this group is the adjoint representation. Indeed
$ ∧^2 (W ⊗ R)=(∧^2 W ⊗ Sym^2 R) ⊕ (Sym^2 W ⊗ ∧^2 R). $
The first part accounts for all three divisors, by Lefschetz.

Apply this also to $B^sigma$. The joint connected Hodge group projects onto both copies of $SL_2$. By §2 their adjoints agree, so its Lie algebra is a graph by simplicity. The standard planes are therefore isomorphic on the joint group. Descent of the space of invariants gives a nonzero rational Hodge map in degree one. Hence the unique geometric simple factors are isogenous. Such homomorphisms descend from $cc$ to $overline(Q)$ by rigidity.

#pagebreak()

#head[04   /   MODULARITY][Applying the building block theorem]
#set text(size:11.82pt)
Choose the absolutely simple factor $B_0$ of $B$ and put $D=End^0_(overline(Q)) (B_0)$. Then $D=Q$ or $D$ is quaternion division with centre $Q$, and
$ sqrt(dim_Q D)=dim B_0. $
For each $sigma$ choose an isogeny $u:B_0^sigma arrow.r B_0$. The automorphism $a ↦ u a^sigma u^(-1)$ of $D$ is inner by Skolem–Noether. Modify $u$ by the inverse of an implementing element and clear denominators. The resulting isogeny satisfies
$ u a^sigma=a u quad (a in D). $
This is precisely the compatibility required of a building block. We have not required a cocycle of isogenies.

#sub[The rational modular variety]
By #link(pyl+"#page=30")[Pyle, Proposition 4.5] there is a simple variety of $GL_2$-type over $Q$ having $B_0$ as a geometric factor. It is geometrically isotypic since the isogeny class of this factor is Galois stable and the rational variety is simple. By modularity it is isogenous over $Q$ to the modular abelian variety of a weight-two newform $f$ on $Gamma_1 (N)$. See the #link(gq+"#page=5")[proof of Guitart–Quer, Proposition 2.3], applying Ribet, Khare–Wintenberger and Faltings. The form is non-CM because $B_0$ is not of CM type.

Call this modular abelian variety $P$. For the Hecke field $F$ and $d=[F:Q]=dim P$, the geometric endomorphism algebra of $P$ becomes $M_d$ over $overline(Q)$ by the description of $D$. The $d$ primitive idempotents of $F ⊗ overline(Q)$ have rank one there, since they are nonzero orthogonal idempotents with sum one. Thus over the algebraic closure each of the corresponding degree-one summands is one copy of the plane $W$ of §3. The matrix units and the isogenies inducing these identifications are algebraic with algebraic number coefficients.

#pagebreak()

#head[05   /   THE CHARACTER][Descent of the adjoint correspondence]
#set text(size:11.66pt)
Put $C=X_1 (N)$, $H=H^1 (C)$. In the middle Künneth term of $H^2 (C times C)(1)$ use cup product to identify $H ⊗ H(1)$ with $End(H)$. Let $e$ project to $M_f$, a single newform block after extending coefficients to $F$. One obtains it by the rational isogeny projector to $P$ followed by the identity-embedding idempotent of $F ⊗ F$. Project endomorphisms by
$ Z ↦ e Z e-1\/2 tr(e Z e) e. $
On tensors this uses the dual projector on the paired side. It works for nontrivial character. All these maps are algebraic over $Q$ with coefficients in $F$, using the diagonal for contraction and coevaluation.

Over $overline(Q)$, with algebraically closed coefficients, there is an algebraic isomorphism on realizations
$ j:ad^0 M_f arrow.r T(1). $
To see this, use the matrix units of §4 to realize two copies of $W$ in $H^1 (B)$. The plane has an algebraic perfect alternating pairing with values in the Tate line. Indeed restrict the polarization of $B$ to pairs of copies. By §3 the blocks are multiples of the invariant alternating form and some block is nonzero. Thus trace-free endomorphisms identify with $Sym^2 W(1)$. Cup product between the two copies and §3 give $T_B (1)$, and §2 gives the map to $T(1)$.

The Hodge Hom space is one-dimensional by §3. Therefore on cohomology classes of algebraic correspondences Galois acts on this line through a finite character $chi$, with coefficient scalars held fixed. This action is well defined by étale comparison and the algebraicity of the projectors. Pulling back intersection yields a nonzero scalar multiple of the trace form, so $chi^2=1$. Taking determinants gives $chi^3=delta$, since conjugation has determinant one on trace-free endomorphisms. Thus $chi=delta$ at every prime.

#pagebreak()

#head[06   /   THE SPECIAL VALUE][A comparison over the rational numbers]
#set text(size:11.57pt)
Incorporate the sign line for $delta$ and average over a finite Galois field of definition, using the sign projector on the quadratic field when necessary. This descends the map on realizations to $Q$. To return the coefficients to $F$, expand the resulting cycles in a basis of a finite coefficient extension over $F$, applying the projectors defined over $F$ on the two sides. Some component is nonzero in Betti cohomology. It is an isomorphism by absolute simplicity and dimension, hence so at every realization. Its adjoint rescaled by a scalar in $F$ provides the inverse. This proves Theorem A. #endproof

#sub[The oriented realization]
Put $V=T(2) ⊗ delta$ and
$ Delta=det^(-1) V_B^+ ⊗ det(V_dR \/Fil^0). $
The plus space and tangent quotient both have dimension two by Theorem A. Let $c^+(V)$ be the signed determinant element of the real comparison in $Delta ⊗ RR$. Write
$ l=L_fin (T ⊗ delta,2). $
For the adjoint twist $B_f=(ad^0 M_f)(1)$ use #link(dfg+"#page=41")[Diamond–Flach–Guo, Theorem 2.10]. Their weight-two realization is the newform in curve cohomology, up to conventions of duality or a scalar character, which have canonically isomorphic trace-free adjoints. Theorem A identifies the finite factors at all primes using auxiliary realizations in residue characteristic different from the coefficient prime. Therefore $l$ is regular and nonzero and there is a rational generator
#note[$ b(V)=c^+(V)\/l in Delta. $]
Indeed the theorem supplies this element over $F$ simultaneously for all complex embeddings. After transport by the correspondence all components are equal in any rational basis of $Delta$, since both the rational realization and the finite function are the same at every embedding. Thus the scalar belongs to $Q$. Taking just one absolute value at one embedding would not imply this descent.

#pagebreak()

#head[07   /   THE FINITE COMPARISON][Which coefficient primes are covered]
#set text(size:11.57pt)
Let $p$ be an odd rational prime. Suppose there is a place $lambda ∣ p$ of $F$ such that $p ∤ N$ and the residual representation of $f$ at $lambda$ remains absolutely irreducible over
$ Q(sqrt((-1)^((p-1)\/2) p)). $
These are the weight-two hypotheses of #link(dfg+"#page=33")[Diamond–Flach–Guo (DFG), (31)]. Only finitely many places fail their test, by Lemma 2.4.

Use the direct compact determinant for $V_p$ as in #link(forms+"#page=4")[the Kummer forms note, §§4–5]. Thus take the fibre of global to ordinary local cochains at a set containing $p$, infinity and all ramification. For the rational isomorphism from $Delta$ use the global finite triangle and identity cancellation in the rational finite local complexes, with the finite Euler factors retained. DFG Theorem 2.7 gives the required rational vanishings after coefficient extension, hence over $Q_p$.

#note[*Corollary.* The element $b(V)$ of §6 generates the integral compact determinant at $p$. This holds for the lattice of the transcendental quotient or its orthogonal counterpart.]

Indeed this is the Fontaine–Perrin-Riou lattice $delta_(f,lambda)$ of #link(dfg+"#page=46")[DFG, §2.4, (58)–(59)] after extension of coefficients. Its fundamental line is the inverse plus determinant times the tangent determinant. In particular the basis in Conjecture 2.14 is for the full finite function. For omission of a finite factor $L_q$ the basis is multiplied by $L_q$, precisely the change from identity cancellation to acyclic trivialization in the inverse finite determinant at $q$ away from $p$. At infinity the positive-degree integral real cohomology vanishes here.

Apply #link(dfg+"#page=47")[DFG, Theorem 2.15] to $B_f$. The lattice choice does not matter by DFG or the finite Euler argument of §4 in the linked note. Compact cochains and their determinants commute with flat extension to the local integers at $lambda$. Equality descends by faithful flatness. In particular no factor of the degree of the Hecke field enters. #endproof

#pagebreak()

#head[08   /   VERTICAL BOUNDARIES][Choosing the Frobenius branch]
#set text(size:11.54pt)
From now on $delta=1$. Recall the modular construction of Mildenhall and Flach, in the $X_1 (N)$ version of Weston. See #link(km+"#page=3")[Kimura, §2, (2)–(3)] and #link(scholl+"#page=15")[Scholl, Remark 2.3.9]. We describe the support carefully.

Fix a prime $r ≡ 1 mod N$ and take $q ∤ 6 N r$. On the curve of triples $(E,P,D)$ consisting of an elliptic curve, a point of order $N$ and a cyclic subgroup of order $q$, take the maps to $C$ remembering $(E,P)$ and its quotient $(E\/D,overline(P))$. With $phi$ the quotient isogeny form the modular unit
$ u=phi^* Delta_(E\/D) \/ Delta_E, $
where these discriminants are sections of the twelfth power of the line of invariant differentials. Push the function cycle along the two maps. Its horizontal divisor is supported on pairs of cusps. Apply the correspondence $T_r-(r+1)$ on the first curve to this chain.

This gives a closed class $alpha_q in CH^2 (C times C,1)_Q$. Indeed each $r$-Hecke branch fixes each cusp, with total multiplicity $r+1$. In the double coset of determinant $r$ the matrices reduce modulo $N$ into $Gamma_1 (N)$ since $r ≡1$. On a primitive column representing a cusp the only possible common factor introduced is $r$, so making the column primitive does not change its class modulo $N$. The cusp criterion follows by completing primitive columns to unimodular matrices. One may equivalently form the chain on the common modular cover, summing over the $r$-isogenies with their multiplicities.

At $q$ the connected branch has order twelve and the étale branch order zero. At the ordinary generic point the pullbacks of dual isogenies on differentials compose to $q$ and one is invertible. The discriminants are generators there. Thus the first branch contributes the graph of Frobenius, with no diamond operator on this branch.

#pagebreak()

#head[09   /   SUPPORT][Integrality away from the chosen prime]
#set text(size:11.25pt)
The two ordinary generic points suffice in §8 by the Deligne–Rapoport model, or after auxiliary level prime to $q$. The relative Frobenius quotient carries $P$ to its Frobenius image. The connected component maps with degree one to the graph. Resolutions over the supersingular points contribute nothing to the pushed divisor since the degeneracy maps extend on the modular model. Thus
$ partial_q alpha_q=12 (T_r-(r+1))_1 [Gamma_(Frob_q)] $
up to the overall boundary sign. At every other prime of good level outside $6 N r$ the unit is invertible on the open integral modular curve and the cusp terms cancel, so the boundary is zero.

#sub[The excluded primes]
Here integrality means the rational motivic condition via regular alterations, as in #link(scholl)[Scholl, §1]. We use the proof of #link(scholl+"#page=19")[his Lemma 2.5.1] localized at any prime $s≠q$. We spell out how its hypotheses are met.

Pass to a common full level on the targets, over a splitting field for the components, and pull back the chain. The summands are pushforwards of units along pairs of modular maps. Indeed on the open curves the fibre products classify the extra bases and the cyclic subgroups. Full level divisible by $N q r$ dominates the source components, with the obvious degeneracy maps, taking the levels large enough to lift all bases. As in Scholl §2.1.2 take each level a product of two coprime integers both at least three. Divide pushforwards by the covering degrees. All source units extend on the open full-level models over $ZZ_((s))$, since $q$ is invertible and the $q$-isogeny induces an isomorphism on differentials. This includes $s=r$ since the extra maps act on the target of the chain.

In Scholl’s regular alteration the cuspidal pairs give disjoint sections after extension. Resolve the source maps as there. The inverse image of the complement of the cusp pairs lies over the open source since isogenous curves have simultaneously integral or nonintegral $j$ at every valuation. Hence the units push forward there to $K_1$. The obstruction on the sections lies in $K_0$ and restricts to zero generically by §8. Restriction is injective on these semilocal sections, so the sum extends. Restriction on generic weight-two $K_1$ to the complement is injective since the cusp support term is field $K_1^((0))=0$ rationally. Transfer and division by degree give the result for $alpha_q$.

#pagebreak()

#head[10   /   RETURN TO THE SURFACE][A fixed-field boundary and a leading term]
#set text(size:11.44pt)
Enlarge $S$ to contain $2,3,r$, the divisors of $N$, primes ramified in $F$ and those needed for good models and for spreading the fixed correspondences and geometric divisor basis. Project the class of §8 by §5, then map to $Y$ by Theorem A. The operation commutes with boundaries at every $q ∉ S$ by proper pushforward, pullback and intersection with spread correspondences. Scholl integrality at the other primes is functorial for correspondences.

On $M_f$ the first-factor operator acts on the corresponding side by $a_r (f)-(r+1)$, nonzero by the Weil bound, with the same eigenvalue on the dual side since $r ≡1 mod N$. The graph on the middle Künneth term acts by Frobenius or its adjoint according to convention. Its projection is nonzero since
$ a_q (f)^2 ≠ 4q epsilon_f (q) $
for the nebentypus $epsilon_f$. At any place over $q$ the right side has valuation one whereas a nonzero square has even valuation. Thus the fixed line on the adjoint is one-dimensional and is generated by the trace-free part of Frobenius. This proves both the upper bound one on the new divisor rank by the cycle class injection and attainment by the boundary. Extension to $F$ is harmless since taking rational components preserves support and Scholl integrality.

Old directions lift separately. For a geometric divisor defined over a number field use its product with an element generating a principal power of a prime above $q$, then transfer. Taking fields defining the individual divisors or invariant combinations under the decomposition group realizes every Frobenius-fixed old direction by residue trace. The resulting boundary is supported only at $q$ outside $S$. This proves Theorem B. #endproof

#note[For $delta=1$ put $A=NS(overline(Y))_Q$, $rho=dim A^(G_Q)$. The pole at two has order $rho$ and its coefficient is $C(A) l$ with the Artin factor of #link(forms+"#page=9")[the Kummer forms note, §9]. Adjoining that note’s unit and dual-invariant lines to §7 gives the comparison on the full degree-two lattice at every prime covered there by the DFG test.]

#pagebreak()

#head[11   /   AN INTEGRAL STRENGTHENING][One multiplier for all finite supports]
#set text(size:11.68pt)
Continue to assume $delta=1$. Let $calC_S$ consist of the integral classes in $CH^2 (Y,1)$ whose rational transcendental projections are Scholl integral at the finite primes of $S$. Project by removing the divisor classes using the inverse intersection matrix as in #link(vf+"#page=2")[Vertical finiteness, §§2–3]. This is a saturated subgroup.

#note[*Theorem C.* The integral cokernel
$ H= (⨁_(q ∉ S) Pic(Y_(FF_q))) \/ partial calC_S $
is finite for sufficiently large fixed $S$. In particular a single positive integer clears all lifting denominators, independently of the support.]

We give the details needed to apply the proof of #link(vf)[Vertical finiteness, §§9–17] without an elliptic curve over $Q$. Sections 15–16 prove the required Selmer vanishings directly.

#sub[Old boundaries]
Take a totally imaginary Galois field $J$ of degree $j$ defining a geometric divisor basis by line bundles, with class number $h$. Enlarge $S$ for this field, these divisors and the discriminant of their intersection matrix. At each remaining prime the specialized old lattice is primitive. Away from the residue characteristic this follows from the Kummer sequence and smooth proper base change. In residue characteristic it follows from the unit discriminant.

Write $D_q=Pic(Y_(FF_q))$, $O_q$ for its intersection with the rational old space and $L_q=D_q \/O_q$. Then $j h$ kills the image of $O_q$ in $H$. Indeed use the norm construction of §10 over $J$ at one prime $w$ above $q$, with a generator of $w^h$. It gives $h[k(w):FF_q]$ times the required class. Such products have zero rational projection. The quotient $L_q$ is free of rank one. Thus $H$ is torsion by §§9–10, with the new classes there satisfying the conditions at $S$.

#pagebreak()

#head[12   /   THE LOCAL CONDITIONS][Regulators at the coefficient prime]
#set text(size:11.51pt)
Fix any rational prime $p$. Use the quotient lattice $U$ of $H^2_et (overline(Y),ZZ_p (2))$ by geometric divisors with the appropriate twist. Put $V_p=U[1\/p]$. The integral finite condition is the preimage of the rational one. Let $calF$ denote its image modulo $p$.

#note[We will use the following two vanishings
$ H_f^1 (Q,V_p)=0 quad ("all" p), quad H^1_calF (Q,U\/p)=0 quad ("all sufficiently large" p). $
See §§15–16 for the proof. The rational condition is Bloch–Kato finite at every finite place. At infinity use zero in rational cohomology.]

Write $R$ for the projected étale regulator to $H^1 (Q,U)$, and $R_a$ for reduction modulo $p^a$. At primes other than $p$ integrality implies the unramified rational condition. At good primes different from $p$ the inertia residue is the projected cycle class up to sign. See #link(vf+"#page=11")[Vertical finiteness, §11] for the normalization. At good primes, including $p$, zero boundary implies Scholl integrality by localization on the smooth model.

#sub[Why Scholl integrality suffices at $p$]
Over a finite extension use §2 to carry the projected class to $B$. The correspondence and its transpose have invertible maps on transcendental realizations. Scholl integrality passes to the new class. If $B$ has potentially good reduction, apply #link(nzi+"#page=20")[Nizioł, Theorem 3.1] on a good model with $i=n=2$. Corestriction after restriction multiplies by the extension degree. This covers the quaternion case. Indeed after acquiring semistable reduction and all endomorphisms, a nonzero toric part would give a nonzero module of dimension at most two over $Q$ for a quaternion division algebra, by its rational character group. This is impossible.

In the remaining case $B$ becomes isogenous to the square of a Tate curve. The regulator lies in $H_g^1$ by #link(nnz+"#page=7")[Nekovář–Nizioł, Theorem B]. On the untwisted adjoint of the elliptic representation the crystalline space is the trace-free centralizer of monodromy, spanned by monodromy with Frobenius multiplier $p^(-1)$. Thus $H_g^1=H_f^1$ on its Tate dual by Bloch–Kato duality. Rational restriction to a finite extension detects the finite condition.

#pagebreak()

#head[13   /   CONTROL AT A FIXED PRIME][Bounding divisible classes]
#set text(size:11.46pt)
We recall the argument to specify precisely which inputs are needed. For $R_a (z)=0$ we have
$ j z=p^a gamma + beta, $
with $beta$ a sum of norms of products from $J$. Indeed over $J$ the old part of degree one is supplied by products by Kummer theory. Subtract these and use injectivity of the full finite cycle map on $CH^2 (Y_J,1)\/p^a$. The Hochschild–Serre edge is injective there by cohomological dimension two and vanishing of odd geometric cohomology. Take norms. See #link(vf+"#page=10")[Vertical finiteness, §10] for the finite cycle map.

Let $H'$ be generated by coordinates away from $p$. Its index is finite since $H$ is torsion and at most one finitely generated coordinate was dropped. The group $H'[p]$ is finite. For $x$ represented by $y$ away from $p$ choose $z in calC_S$ with $partial z=p y$. Its full finite class extends over the model with $S$ and $p$ inverted by localization, since the residues vanish modulo $p$. There are only finitely many such cohomology classes. Equality of two classes gives divisibility of the difference of the cycles by $p$ by the full cycle injection over $Q$. Saturation and torsion-freeness of the divisor groups then give equality in $H'$. See #link(vf+"#page=15")[the same draft, §15].

Infinite $p$-primary torsion in $H'$ would now give $x_a$ of exact order $p^a$ with $p x_(a+1)=x_a$ by finite branching. Represent them by $y_a$ away from $p$. Choose $z_a in calC_S$ with $partial z_a=p^a y_a$ compatibly by adding to $z_a$ a multiple $p^a$ of a lift of $p y_(a+1)-y_a$. Then $R_a (z_a)$ give an integral class finite rationally by §12, since the residues away from $S,p$ tend to zero. The local finite preimages are closed, and the boundary at $p$ is zero when $p ∉ S$. Thus some $p^e$ kills the limit.

Apply the first paragraph to $p^e z_a$. Saturation gives $gamma in calC_S$. The difference $j p^e y_a-partial gamma$ is old by torsion-freeness of $L_q$. Hence $j^2 h p^e x_a=0$, a contradiction. Each primary group is finite.

#pagebreak()

#head[14   /   THE MOVING PRIME][The square of the Frobenius direction]
#set text(size:11.56pt)
For all sufficiently large $p$, $H'[p]=0$. Indeed for the cycle with boundary $p y$ in §13 the residual regulator satisfies $calF$ at $S$ and $p$ by §12. At other primes it is unramified by the residue computation and this is the propagated condition, since unramified cohomology of an unramified lattice reduces onto unramified cohomology of its reduction. The second vanishing stated in §12 gives $R_1 (z)=0$. Thus $j^2 h x=0$ as before, which gives the assertion.

#sub[The omitted coordinate]
Use the fixed algebraic correspondence from the modular square to $Y$ with coefficients in $F$ in §§5–10. Expand it in an integral basis of $F$ and clear the finitely many correspondence denominators. The chains of §8 are integral by construction, using ordinary pushforward on the curves with the extra subgroups. Hence the resulting rational components, after a fixed multiplication, are in $calC_S$. On their $p$-boundaries take the orthogonal projection off the old subspace. Its denominators divide the fixed old discriminant.

The intersection square of the combined new class over $F$, at $q=p$, is
$ c u_p (a_p (f)^2 - 4 p epsilon_f (p)), $
for a fixed $c in F^times$ and a root of unity $u_p$. Indeed §5 identifies intersection with a scalar multiple of the trace pairing. For a two by two matrix $A$, put $A_0=A-tr(A) I\/2$. Then $tr(A_0^2)=((tr A)^2-4 det A)\/2$. The fixed factors include the nonzero Hecke multiplier. Replacing Frobenius by $p A^(-1)$ changes the discriminant by $epsilon_f (p)^(-2)$. The calculation can be made with an auxiliary coefficient prime and then read in $F$ by compatibility of cycle classes with intersection.

At any place over sufficiently large $p$, the valuation is zero or one by unramifiedness. If every integral component vanished modulo $p L_p$, the projected square would have valuation at least two. Thus the new coordinate is generated over $ZZ_p$. The old part is killed by $j h$, so $H\/H'$ has order prime to $p$. Together with §13 this reduces Theorem C to the two vanishings in §12.

#pagebreak()

#head[15   /   PROOF OF THE SELMER INPUT][Reciprocity for the modular correspondence]
#set text(size:11.32pt)
We prove both vanishings in §12. Fix $lambda ∣ p$. Work over $k=F_lambda$ for arbitrary $p$ or over its residue field for all sufficiently large $p$. Use $rho$ for the representation of $M_f$ in the respective case. It is absolutely irreducible in characteristic zero by the usual irreducibility theorem for modular forms, and residually in our range by #link(dfg+"#page=37")[DFG, Lemma 2.4].

In the residual case exclude the discriminant of $F$, the denominators of the fixed projectors, the old intersection discriminant and the indices of the comparison on Betti lattices in both directions. Then étale comparison identifies the reduction of $U$ after extending coefficients with $ad^0 (rho)(1)$. The dual in both cases is $ad^0 (rho)$ via trace. Take local conditions and dual conditions before scalar extension, using the rational finite groups or $calF$ and its exact annihilators. At infinity the degree-one conditions are zero in these ranges.

Let $c$ represent a dual Selmer class with these coefficients. For every $q ∉ S$, $q≠p$, pair it against the global regulator of the combined modular cycle in §14. All terms outside $q$ vanish by §9 and the local arguments of §12 alone. The construction of the cycle uses only §§5–11 and the fixed denominator clearing in §14. Apply global reciprocity linearly in the coefficients.

At $q$ the dual class is unramified. In the residual case the two unramified groups annihilate one another and their dimensions add to the local dimension by local duality and Euler characteristic. The local invariant of the cup product pairs the unramified Frobenius value against the inertia residue. This follows from the unramified quotient and the tame character, up to the choice of sign. By §10 this residue is the trace-free Frobenius times a nonzero scalar, a unit in the residual range by excluding the fixed factors. This matrix identity comes directly from the correspondence. If Frobenius reduces to a scalar, the trace identity below holds automatically. With geometric Frobenius $g$ we obtain
#note[$ tr(c(g) rho(g))=0. $]
The transpose convention replaces a matrix $A$ by $q A^(-1)$, a nonzero scalar multiple after projection to trace zero. Switching the Frobenius generator in the local cup product only changes the evaluation sign in coinvariants.

#pagebreak()

#head[16   /   THE TWO VANISHINGS][An infinitesimal trace calculation]
#set text(size:11.55pt)
The function of §15 is conjugacy invariant by the cocycle rule and cyclicity of trace. By continuity and Chebotarev it is identically zero on $G_Q$. Set $d(g)=c(g)rho(g)$. Then
$ tr(d(g))=0, quad d(g h)=d(g)rho(h)+rho(g)d(h). $
If $sum_i a_i rho(g_i)=0$, evaluate the trace of $sum_i a_i d(g_i h)$ to obtain $tr((sum_i a_i d(g_i))rho(h))=0$ for every $h$. Since the image spans the matrix algebra and the trace pairing is perfect, $sum_i a_i d(g_i)=0$. Thus $rho(g) ↦ d(g)$ defines a linear derivation.

Every derivation of a full matrix algebra is inner. Subtracting half the trace from an implementing matrix, as a scalar, gives a trace-free implementer in both ranges. Therefore $c$ is a coboundary and the dual Selmer group vanishes. This is the argument of #link(vf+"#page=13")[Vertical finiteness, §13].

#sub[Passing to the other side]
Global invariants vanish on both sides by absolute irreducibility. An invariant on the twisted side would identify the plane with its cyclotomic twist, impossible by determinants in the indicated ranges. The Greenberg–Wiles dimension formula has zero difference. At finite places away from $p$ the finite dimension equals the invariant dimension. At $p$ the excess is two by the tangent dimension. At infinity the invariant dimension is two since complex conjugation on the modular plane has opposite signs. The rational formula at two follows by taking ranks.

In the residual range the local excesses are unchanged. The integral finite preimage is saturated and contains all torsion. The extra dimension from torsion on reduction equals the increase in invariants by the coefficient sequence. Real invariants reduce unchanged. See #link(vf+"#page=14")[the same draft, §14]. Thus the original Selmer groups vanish after extension to $k$, hence before it. This proves §12 and completes Theorem C. #endproof

#small[No conclusion about the integral leading term at the omitted DFG places follows from finiteness of the vertical cokernel. When the determinant character is nontrivial the descent in §6 retains a twist.]