// Typst 0.15. Self-contained. Compile with typst compile K3-Unramified.typ
#set document(title:"Unramified cohomology and the integral cycle map for Kummer squares",author:"Research note",keywords:("K3 surfaces","unramified cohomology","Selmer groups","arithmetic models"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXIX #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Unramified cohomology and the cycle map #h(1fr)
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
#let CH=math.op("CH")
#let Pic=math.op("Pic")
#let End=math.op("End")
#let old=math.upright("old")
#let calX=math.cal("X")
#let calO=math.cal("O")
#let at="https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf"

#let calE=math.cal("E")
#let Sym=math.op("Sym")
#let ad=math.op("ad")
#let Km=math.op("Km")
#let et=math.upright("ét")
#let fin=math.upright("fin")
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"

#let ur=math.upright("ur")
#let loc=math.op("loc")

#let even="https://github.com/huiminZheng-collab/K3-BSD/blob/3a4f7ae7bc71164946701d1ee0d63b2cf17f432b/K3-Even.pdf"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let Res=math.op("Res")

#let sa="https://ems.press/content/serial-article-files/26173"
#let pt="https://www.math.uni-bonn.de/people/kestutis/poitou-tate.pdf"
#let Cl=math.op("Cl")
#let gp="https://pari.math.u-bordeaux.fr/dochtml/html/Modular_symbols.html"
#let tor=math.upright("tors")
#let calU=math.cal("U")
#let calW=math.cal("W")
#let bm="https://arxiv.org/pdf/1807.04725"
#let gzl="https://arxiv.org/pdf/2402.12588"
#let gz="https://arxiv.org/pdf/2004.05255"
#let murr="https://arxiv.org/pdf/0808.1129"
#let ct=math.op("Cotor")
#let calT=math.cal("T")
#let calR=math.cal("R")
#let calZ=math.cal("Z")
#let Div=math.upright("div")
#let Hom=math.op("Hom")
#let ch=math.op("cl")
#let ZC=[#emph[Torsion in zero-cycles on Kummer squares over the rationals]]
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:22pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Unramified cohomology and the \ integral cycle map for Kummer squares]
#v(6pt)
#tops[What changes when the places of multiplicative reduction are removed]
#v(5pt)
#set text(size:11.87pt)
Let $E\/Q$ have squarefree absolute minimal discriminant $N$, divisible by six. Assume $E[p]$ irreducible for $p=2,3,5,7$. Set $X=Km(E^2)$ and $S=brace.l q:q ∣ N brace.r$. Let $calX$ be the smooth Kummer model over $ZZ [1\/N]$, obtained by blowing up the two-torsion on the product before taking the quotient. Put $K=Q(X)$ and $A_0 (X)=ker(CH_0 (X)→ZZ)$.

For each prime $p$ put $D=Q_p \/ZZ_p$, $epsilon_p=1$ if $p ∣ N$ and zero otherwise. Define the finite group
$ B=ZZ\/2 ⊕ ⨁_(q ∣ N, q "odd") ZZ\/((q-1)\/2). $
Use the unramified group of #link(sst+"#page=30")[Saito–Sato, §4.3], with the codimension-one tests on $calX$, including those in residue characteristic $p$ when $p ∤ N$.

#note[*Theorem A.* There are isomorphisms of groups
$ H^3_ur (K,calX,D(2)) ≃ (A_0 (X)⊗D) ⊕ D^(epsilon_p) ⊕ B[p^infinity], $
$ H^3_ur (K,calX,ZZ\/p^a (2)) ≃ A_0 (X)\/p^a ⊕ (ZZ\/p^a)^(epsilon_p) ⊕ B[p^a]. $
Under the first decomposition the last two summands together are the image from degree three of the model.]

The term $A_0 (X)$ is retained. Neither its vanishing nor its divisibility is assumed. The proof uses results of the companion research draft #ZC, abbreviated ZC. Section 3 specifies the inputs. These drafts have not been externally refereed.

#pagebreak()

#head[02   /   THE CYCLE MAP][A kernel and a cokernel]
#set text(size:11.8pt)
Let $calT_a$ be the étale Tate twist of weight two modulo $p^a$ on $calX$. Where $p$ is invertible this means $mu_(p^a)^(⊗2)$. Write $H^i_p$ for the inverse limit of the model groups and use $calT_infinity$ for direct limits. Put $Sigma=CH^2 (calX)_tor$.

At $p ∣ N$ use the edge on $H^3_p$, localize at $p$ and apply the symmetric square of the Tate quotient to the projected class as in §5. By local reciprocity this gives a map
$ tau_p:H^3_p → Hom_"cont" (ZZ_p^times ,ZZ_p) $
by restriction to units. Write $c_p$ for the index of its image, and set $c_p=1$ at all other primes.

#note[*Theorem B.* These indices are finite. The integral cycle class on torsion fits into an exact sequence
$ 0 → ZZ\/c_p → Sigma[p^infinity] →^ch (H^4_p)_tor → B[p^infinity] → 0. $
The identification of the cyclic kernel uses a choice of generator. In particular
$ c_p abs((H^4_p)_tor)=abs(Sigma[p^infinity]) abs(B[p^infinity]). $]

The finite real contribution is the first factor of $B$. At an odd multiplicative prime the local factor has order $(q-1)\/2$. Keeping the full geometric lattice accounts for the division by two. At the coefficient prime of multiplicative reduction, a free local line instead contributes the index $c_p$.

#sub[Scope]
ZC gives primary finiteness of $Sigma$ independently of a numerical input. With its separate numerical inputs one obtains the leading coefficient application in §19. Sections 1–18 use no numerical adjoint formula. The calculation of the regulator image in §3 is specific to the indicated family. The last sections describe the obstruction for general K3 surfaces.

#pagebreak()

#head[03   /   INPUTS][Exactly what is needed from ZC]
#set text(size:11.67pt)
Put $T=T_p E$, $U=Sym^2 T$ with the symmetric quotient, $W=ad^0 T=U^∨ (1)$ and $A=Pic(Xb)$. For a lattice $L$ write $V_L=L⊗Q_p$ and $D_L=V_L \/L$. Use the finite Bloch–Kato condition on rational representations, its preimage on integral lattices and its image on discrete groups. Real finite cohomology is zero on rational and discrete coefficients. Define
$ calU=H_f^1 (Q,D_U), quad calW=H_f^1 (Q,D_W). $
The companion file #raw("K3-ZeroCycles.pdf") in this package supplies the following results. We use them as mathematical inputs to this draft.

+ ZC §§3–5 give the permutation lattice $A_p=A⊗ZZ_p$ and the exact sequence
  $ 0 → A_p (1) → M=H^2_et (Xb,ZZ_p (2)) → U → 0. $
  The product maps $R=b_* f^*$ and $J=f_* b^*$ are adjoint, with $b$ the blowup and $f$ the quotient. On product degree two $R J=2$.
+ ZC §§13–17 give finiteness of $calU,calW$ and rational finite vanishing for $V_W$. They also give $CH_0 (X)_tor=0$. In particular $A_0 (X)$ is torsion free.
+ ZC §§23–25 identify $Sigma$ with the vertical kernel, finite at each prime. Classes in coniveau one with vanishing good residues project onto the *entire* $calU$. The kernel on these classes is the old product group. The exact use of this statement is detailed in §7.

#sub[The distinction at issue]
Vanishing of the good residues still allows ramification at the missing fibers in étale cohomology. In coniveau one the Tate parameter forces an additional local restriction at each of those places. We compute the difference integrally.

#pagebreak()

#head[04   /   THE MODEL EDGE][The group with relaxed conditions]
#set text(size:11.76pt)
Write $G=H^1_(f,S) (Q,D_M)$ for the group with unrestricted conditions at $S$ and infinity and finite conditions elsewhere. Define $G_L$ similarly with integral module $L$ in place of $D_M$. At good $q≠p$ the discrete condition is unramified by Frobenius coinvariants. At the lattice level the unramified group is saturated since inertia acts trivially and the lattice has no torsion.

Choose a rational point on the exceptional curve over zero and extend it over the base by properness. Then
#note[$ H^3 (calX,calT_infinity) ≃ H^3 (Q,D(2)) ⊕ G, quad H^3_p ≃ G_M. $]
First invert $p$ on the base. Smooth proper base change and Leray give the asserted description without a condition at $p$. Indeed geometric odd cohomology vanishes, and the section prevents differentials into the base row. First cohomology of the middle sheaf is computed by the Galois group unramified outside $S$, $p$ and infinity. Degree three on the base agrees at the discrete limit with the field term by localization, since $H^1 (FF_q,D(1))=0$ and finite fields have cohomological dimension one. It is $ZZ\/2$ at two and zero otherwise by #link(pt+"#page=21")[real-place comparison]. At the inverse limit this base term vanishes. At two the restriction to the real place in degree three at finite level identifies the groups with the elements killed by two, with zero reduction transitions.

For good $p$ we must put the fiber back. The local model has zero degree-three support at every level and its fourth cohomology maps isomorphically to geometric top degree, by ZC §§7–8 and #link(sst+"#page=29")[Saito–Sato, Lemma 4.2.3(2)]. By #link(sa+"#page=41")[Sato, Theorem 9.1] its degree-three rational image is the finite subspace, using both inclusions with $i=r=2$. Section 5 explains the integral and discrete comparisons.

#pagebreak()

#head[05   /   INTEGRAL LOCALIZATION][Putting the coefficient fiber back]
#set text(size:11.6pt)
Write $Y$ for the good coefficient fiber. To compare cohomology with support to the calculation over $ZZ_p$, consider corresponding geometric points of $Y$ and the two strict local rings. They have isomorphic reductions modulo every $p^a$ since strict henselization commutes with these quotients. Both form henselian pairs with the ideal $(p)$. Their completions for this ideal agree.

By #link(bm+"#page=50")[Fujiwara–Gabber, Bhatt–Mathew, Theorem 6.11], cohomology with finite coefficients after inverting $p$ agrees on the two strict local rings. This compares the stalks of $i^* R j_*$, for the special and open immersions $i,j$. The residue in the #link(sst+"#page=27")[(S5) triangle] is compatible under this flat base change. On symbols it is the same residue at the generic point of $Y$, since the uniformizer is unchanged. Thus both $i^*calT_a$ and the localization triangles on $Y$ agree. Equivalently the comparison on $i^*calT_a$ follows on cohomology sheaves from the residue kernel description and the natural pullback. This proves the support comparison without smooth base change for wild coefficients.

The groups in degree four with support have injective coefficient inclusions by (S6) and degree-three support vanishing. Their inverse limit is torsion free since inclusion after reduction is multiplication by the corresponding power of $p$. The integral local model image is therefore the full preimage of the rational finite condition. The degree-three model groups lift from each finite level by ZC §8. Their direct limit image is exactly the propagated discrete condition. Localization now proves §4 in both limits.

#sub[The Tate projection]
At $q ∣ N$ use a split Tate twist with parameter $w$ of valuation one. The simultaneous quadratic twist preserves $X$ and the mixed tensor. The map for §2 is induced by $M→U→ZZ_p$, the last arrow given by the square of the Tate quotient. The sign of the Tate uniformization cancels.

#pagebreak()

#head[06   /   CONIVEAU][Exact sequences on the open model]
#set text(size:11.78pt)
Put $P=H^3 (calX,calT_infinity)$ and $H=ker(P→H^3 (K,D(2)))$. Use #link(sst+"#page=29")[Saito–Sato, Lemma 4.2.3 and Proposition 4.3.2]. Their proof uses purity and the coniveau spectral sequence and works over the indicated open base. We obtain
$ 0 → CH^2 (calX,1)⊗D → H → Sigma[p^infinity] → 0, $
$ 0 → P\/H → H^3_ur (K,calX,D(2)) → CH^2 (calX)⊗D
 → H^4 (calX,calT_infinity). $
Here the unramified group is the kernel of all codimension-one support boundaries, using Sato’s complexes at residual characteristic $p$. The groups of the model at finite level are finite by localization, the proper local calculation and étale finiteness away from $p$.

The group $H$ identifies with the group in ZC §23. Indeed restriction to the generic surface is injective on $P$ by §4. In the coniveau row a representative is given by functions on horizontal divisors with total generic divisor zero modulo $p^a$. It extends in the row precisely if one can add vertical functions to make the total divisor zero modulo $p^a$, which is the vanishing of the tuple of residues in the special Picard groups modulo $p^a$. At the limit only finitely many places require adjustment. Compare ZC §31.

#note[For a discrete $p$-primary group $B'$ write $ct(B')=B'\/B'_Div$ for its quotient by the maximal divisible subgroup. Then
$ ct(H)=Sigma[p^infinity], quad ct(P)=(H^4_p)_tor. $]
The first identity uses primary finiteness in §3. The second follows from the coefficient triangle and finite generation of the inverse limit. By #link(sst+"#page=33")[Saito–Sato, Lemma 4.4.2] the map between them is the integral cycle map, up to sign.

#pagebreak()

#head[07   /   THE OLD PART][Locating the exact kernel]
#set text(size:11.9pt)
The section in §4 kills $H$ by evaluation. Indeed a coniveau class on the generic surface evaluates to zero at every field-valued point by the #link("https://webusers.imj-prg.fr/~bruno.kahn/preprints/bo.pdf#page=9")[Bloch–Ogus injection on local rings]. Hence view $H$ inside $G$.

#note[$ H=ker(G → ⨁_(q in S) H^1 (Q_q,D_U)\/H_f^1 (Q_q,D_U)). $]
The inclusion follows from the local Tate parameter test of ZC §§9–11. Conversely a class in this kernel projects to $calU$. The real projection vanishes by ZC §12, including at two.

By ZC §23 there is an element of $H$ with this projected class. Recall the reason. The single-prime modular cycles of ZC §6 are rescaled rationally to give the Frobenius vector in the projected divisor lattice at a good prime away from $p$. Adjusting by old products gives an integral graph lift there and zero full boundary elsewhere. Their discrete reductions are thus in $H$. The finite duality and trace argument of ZC §§13–16 shows that these projections contain all of $calU$.

Subtract such an element. The remaining edge is supplied by $H^1 (Q,A⊗D(1))$, hence by transferred products on the generic surface by the permutation basis and the rational point. The remaining class of $P$ and those products have the same generic edge. They have the same field component as well, since evaluation kills both. Consequently the remaining class restricts to zero on the function field, as required.

#sub[What still has to be computed]
At two the image in the displayed local quotients is sensitive to the embedding of the transcendental lattice. We retain the full dual lattice
$ M'=M^∨ (1) ≃ H^2_et (Xb,ZZ_p (1)). $
The last identification uses Poincaré duality.

#pagebreak()

#head[08   /   LOCAL DUALITY][The lattice tested by a bad place]
#set text(size:11.85pt)
Fix $q in S$, put $k=Q_q$ and let $C_q$ denote the local compact group
$ C_q=im(H_f^1 (k,W) → H^1 (k,M')). $
The image of local first cohomology on $D_M$ in the quotient for $D_U$ of §7 is its Pontryagin dual $C_q^*$. Indeed the annihilator of the propagated discrete finite subgroup is the integral finite subgroup on $W$ by rational #link(bk)[Bloch–Kato duality] and local Tate duality. The projection to $D_U$ is dual to inclusion of $W$ into $M'$.

#note[With the convention of $p$-adic completion on the multiplicative group and closed spans in angle brackets,
$ C_q ≃ (k^times)^(∧ p) \/ ⟨w,-1⟩ ≃ (ZZ_q^times)^(∧ p) \/⟨-1⟩. $
The second identification uses $v_q(w)=1$.]

First calculate in the split Tate basis. Write the Tate matrices as upper triangular with diagonal $(chi,1)$ and upper entry $b$. The unramified twist acts trivially on $W$. Put $P'=ZZ_p E_(12)$ with character $chi$, $H'="diag"(1,-1)$, $Y=E_(21)$. Modulo $P'$ the action fixes $H'$ and sends $Y$ to $chi^(-1)(Y+b H')$. Some $b(g)$ is a unit, by the valuation of the parameter. All discrete invariants of this quotient therefore lift rationally on the diagonal line, so the image from $H^1 (k,P')$ in $H^1 (k,W)$ is saturated.

The connecting image of $H'$ is twice the parameter, up to sign. As in ZC §28, the rational upper image is zero if $q≠p$ and generated by units if $q=p$. These are the finite spaces by the dimension formula, since $V_W$ has no invariants. Thus
$ H_f^1 (k,W) ≃ (k^times)^(∧ p) \/⟨w^2⟩. $

#pagebreak()

#head[09   /   THE FULL LATTICE][The two order-two directions]
#set text(size:11.72pt)
We have exact sequences
$ 0 → W → M' → A_p^∨ → 0, quad 0 → A_p → M' → U(-1) → 0. $
In $U(-1)=End(T)\/ZZ_p I$ the composite from $W$ is twice the natural projection, up to sign. Indeed the adjoint of $R$ is $J$ on the orthogonal complement of the algebraic part, and $R J=2$. The trace pairing on the product identifies the dual of the mixed quotient with the primitive trace-zero sublattice.

The kernel on $H^1 (k,W)$ of the first map is torsion since it splits rationally. We have $H^1 (k,W)_tor ≃ D_W^(G_k)$. For an invariant
$ x H'+ y E_(12) + z E_(21) $
in $D_W$, the lower and diagonal equations give $z=0$ since $b$ takes a unit value. The remaining equation is
$ (chi(g)-1)y=2 x b(g). $
It implies $2 x [w]=0$ in $H^1 (k,D(1))$. Valuation gives $2x=0$, so $y$ belongs to $mu_(p^infinity)(k)$. This calculation works even if no element with unit upper entry fixes every cyclotomic level.

A discrete invariant maps to zero in $H^1 (k,M')$ exactly when it goes to zero in $D_(U(-1))$. Indeed $V_(U(-1))$ has no invariants, and every invariant of $D_(A_p)$ lifts rationally because $H^1 (k,A_p)$ is torsion free by Shapiro and the inverse image obstruction is torsion. Thus for odd $p$ the kernel vanishes. For $p=2$ it is generated by $H'\/2$ and $E_(12)\/2$. By connecting these classes in the lattice we obtain the Kummer classes of $w$ up to sign and of $-1$, respectively. This proves §8.

#note[$ ⨁_(q in S) C_q^* ≃ D^(epsilon_p) ⊕ ⨁_(q ∣ N,q "odd") (ZZ\/((q-1)\/2))[p^infinity]. $]
Indeed at two the principal units modulo the sign have a single free dyadic direction.

#pagebreak()

#head[10   /   GLOBAL DUALITY][Every local tuple occurs]
#set text(size:11.55pt)
We claim there is an exact sequence
$ 0 → H → G → ⨁_(q in S) C_q^* → 0. $
Only surjectivity needs proof by §7. Apply #link(pt+"#page=24")[Poitou–Tate comparison] to the integral dual lattice $M'$. Use at $q in S$ the two conditions zero and $C_q$. At other places take the annihilators of the discrete conditions defining $G$, so the dual condition at infinity is zero.

The annihilator of the global image in the local sum is the image of integral dual classes satisfying the larger compact condition. To see this even for groups with torsion, reduce each compact condition to its image in cohomology modulo $p^a$. The finite orthogonals are the inverse images of the discrete conditions. Inverse limits of the finite compact groups are exact, and the original closed local conditions are recovered by compactness. The direct limit on the other side gives the discrete Selmer groups by restriction to fixed ramification and the finite set of local tests. At infinity use positive-degree Tate cohomology.

#note[Every such global dual class is zero.]
Its projection to $H^1 (Q,A_p^∨)$ vanishes at $S$ and is unramified at the other finite places. At a good $p$ use the unramified finite condition for the rational unramified permutation representation and saturation on inertia. By Shapiro the projection consists of everywhere unramified additive characters into $ZZ_p$. These vanish by class field theory. Thus the class lifts to $H^1 (Q,W)$. Rationally $W$ splits off by the intersection pairing. The lift is therefore finite outside $S$, and finite at $S$ since each local kernel in §9 is torsion. At infinity the integral finite condition is automatic.

By §3 the lift is torsion. For odd $p$ this torsion vanishes by the residual centralizer. At two it is generated by the class of $H'\/2$ in $D_W$ in any basis by ZC §28. Its composite into $D_(U(-1))$ vanishes by the doubled projection. Thus its class in $H^1 (Q,M')$ vanishes by the permutation argument of §9, since $H^1 (Q,A_p)$ is torsion free. This proves surjectivity. #endproof

#pagebreak()

#head[11   /   THE LOCAL RETRACTION][Zero-cycles at multiplicative primes]
#set text(size:11.8pt)
For every $q in S$ put $k=Q_q$. We prove
$ A_0 (X_k) ⊗ D=0 $
including at two. One can also deduce this from #link(gzl+"#page=10")[Gazaki–Love, Theorem 2.8 and Corollary 2.10] after simultaneous twisting. For the symbol method compare #link(gz+"#page=31")[Gazaki–Hiranouchi] and #link(murr+"#page=29")[Murre–Ramakrishnan, §7].

Write $E'$ for the split Tate twist. For any fixed finite extension $F\/k$, consider the symbol of parameters $a,b in F^times$ given by the external product of the two point differences from zero on $E'$. It belongs to the Albanese kernel of the product. It is bilinear because degree-zero point differences identify the curve with its Jacobian.

For $n=p^j$ this symbol modulo $n$ satisfies the Steinberg relation. Indeed $1-a$ is the norm of $1-z$ over the finite étale algebra $F[z]\/(z^n-a)$ when $a≠1$. On each factor the first point is divisible by $n$. Tate uniformization identifies norms with traces of points, so the projection formula proves the assertion. Thus it factors through $K_2^M (F)\/n$.

On passage to direct limits this source vanishes, since
$ K_2^M (F) ⊗ D ≃ H^2 (F,D(2))=0 $
by Merkurjev–Suslin and local duality with $H^0 (F,ZZ_p (-1))$. The transition on symbols is multiplication by $p$. Transfers of external products generate the Albanese kernel by subtracting the axes and degree from each closed point. Hence the kernel tensored with $D$ is zero.

The pullback $R$ of degree-zero classes has Albanese image killed by two by invariance under negation. On zero-cycles $J R=2$ by the blowup formula. Thus four times $A_0 (X_k)$ comes from the Albanese kernel. Tensoring with $D$ proves the claim by divisibility. #endproof

#pagebreak()

#head[12   /   RETRACTION][Splitting off the image from the model]
#set text(size:11.8pt)
By §§4, 7 and 10 the model image $P\/H$ is identified with
$ H^3 (Q,D(2)) ⊕ ⨁_(q in S) C_q^*. $
We give a retraction onto this sum from the unramified group of §6.

At $q in S$ restrict to $k(X)$ for $k=Q_q$. The result is unramified on the generic surface $X_k$. Indeed each codimension-one point contracts to a point of codimension at most one by flatness. At height one the original class extends to the local ring by the vanishing boundary. At the generic point the pullback already extends.

The coniveau sequence on $X_k$ shows that such an unramified class comes from $H^3 (X_k,D(2))$. In fact the only obstruction lies in the kernel of the cycle map on $CH_0 (X_k)⊗D$. This kernel vanishes by §11 and the geometric degree map. Take the edge of any lift, project it to the local quotient in §7 and view its image in $C_q^*$ by §8.

#note[The answer is independent of the lift.]
The difference is a coniveau class on the generic surface. By ZC §§9–11 its Tate quotient character vanishes, and valuation one puts the projected edge in the propagated finite condition. This holds for all local coniveau classes, with no assumption that they arise by global restriction.

For the field component use the exceptional point of §4. Restriction to the surface over $Q$ gives a class unramified there. Its specialization at the point is defined by the Bloch–Ogus theorem on the regular local ring of the smooth surface, then passage to direct limits. On model classes it is the section map. Together the local projections and this specialization restrict to the identity on the displayed sum. This proves the required splitting.

It remains to compute the quotient in the coniveau sequence. This uses rational degree four, where vanishing on zero-cycles will suffice.

#pagebreak()

#head[13   /   RATIONAL DEGREE FOUR][Restriction past the coefficient fiber]
#set text(size:11.82pt)
Put $Z=calX[1\/p]$, and let $S'$ consist of $S$, $p$ and infinity. We first show that
$ H^4_p ⊗ Q_p → H^4 (Z,Q_p (2)) $
is injective. Only $p ∤ N$ requires proof. By §5 and local degree-four injectivity the rational degree-four support at $p$ identifies with
$ H^1 (Q_p,V_M)\/H_f^1 (Q_p,V_M). $
Indeed the local generic degree-three edge is an isomorphism and the local model has precisely the finite image. To apply localization we need surjectivity onto this singular quotient from the global degree-three group of $Z$.

Rationally $V_M$ splits as the old part $V_(A_p)(1)$ and $V_U$. For the old part use Shapiro and valuations of global elements with no support outside $S'$. A power of each prime over $p$ is principal in the corresponding field, which gives all directions over $Q_p$.

For $V_U$ the obstruction is dual to the image of classes on $V_W$ finite at $p$, unramified outside $S'$ and zero at $S$. This is rational Poitou–Tate comparison of the finite and unrestricted conditions at $p$ with unrestricted conditions at $S$. All such dual classes are finite everywhere and hence zero by §3. Thus the global singular projection is onto on both summands. Localization proves the injection.

#sub[An observation for later use]
The same argument when $p ∣ N$, restricting only at the selected place $p$ and allowing all other primes of $S$, gives a surjection from $G_M ⊗ Q_p$ onto the rational singular line for $V_U$ at $p$. Here the local dual finite space on $V_W$ is one-dimensional and the rational old lattice splits off. The Tate character identifies the singular line with the functionals on units by §§8–9 and local duality.

#pagebreak()

#head[14   /   DEGREE ZERO][Vanishing of the rational cycle class]
#set text(size:11.85pt)
By Leray on $Z$, the kernel of geometric degree in $H^4 (Z,Q_p (2))$ identifies with $H^2 (G_(Q,S'),V_M)$. Here we use cohomological dimension two with rational coefficients, vanishing of geometric odd groups and the rational section. Use comparison with the étale fundamental group over the base with the coefficient prime inverted. See #link(pt+"#page=26")[Česnavičius, Appendix A, (1)].

The restriction of this group to the sum at $S'$ is injective by Poitou–Tate. Its kernel is dual to the classes on the dual rational module that vanish at $S'$ and are unramified elsewhere. On $V_W$ these lie in the finite subgroup and vanish by §3. On the permutation part, after restriction to the splitting field the classes are additive characters unramified everywhere and hence zero by class field theory. Restriction is injective rationally.

A codimension-two cycle of generic degree zero restricts to zero at the places of $S'$. At a good $p$ use geometric degree on the local model. At each bad prime §11 gives zero after tensoring the local degree-zero group with $D$. For clarity, it also forces the rational cycle image to vanish. The integral $p$-adic target is finitely generated. Any nonzero free coordinate in the image would give a nonzero map into $D$ after tensoring the source with $D$, using an element with sufficiently large denominator. At infinity the rational group in degree two vanishes.

Thus by §13 every degree-zero cycle on the model has zero rational class. Tensoring its integral class with $D$ gives zero as well by coefficient compatibility. The degree-one section splits degree, which is detected on a geometric fiber. Finally the vertical kernel is torsion by §3, so
$ ker(CH^2 (calX)⊗D → H^4 (calX,calT_infinity)) ≃ A_0 (X)⊗D. $
With §§6 and 12 this proves Theorem A at the discrete limit. #endproof

#pagebreak()

#head[15   /   FINITE COEFFICIENTS][Recovering the precise torsion layers]
#set text(size:11.88pt)
We verify
$ H^3_ur (K,calX,ZZ\/p^a (2)) ≃ H^3_ur (K,calX,D(2))[p^a]. $
First, $H^3 (K,mu_(p^a)^(⊗2))$ maps isomorphically to the elements killed by $p^a$ in the discrete group. In the coefficient sequence the preceding group $H^2 (K,D(2))$ is divisible by Merkurjev–Suslin, being $K_2^M (K)⊗D$.

At each codimension-one point $x$ the support groups in degree four have injective coefficient inclusions. Indeed in the coefficient triangle the preceding degree-three support groups have surjective reductions, since
$ H^3_x (calX,calT_b) ≃ kappa(x)^times \/p^b $
compatibly with reduction, by purity and Hilbert 90. At residue characteristic $p$ see the proof of #link(sst+"#page=33")[Saito–Sato, Lemma 4.4.2, p. 557]. This step uses purity in degree three only, and makes no purity assertion in degree four at a wild point. Consequently vanishing of any boundary can be checked after inclusion into the limit. This proves the comparison.

Since $A_0 (X)$ is torsion free by ZC, the map
$ A_0 (X)\/p^a → (A_0 (X)⊗D)[p^a], quad z ↦ z ⊗ p^(-a) $
is an isomorphism, by tensoring the coefficient sequence with this flat abelian group. Apply §14 and the splitting of §12 to obtain the finite formula. #endproof

#small[At finite level the summand obtained by taking torsion in the model image need not a priori be the image of model cohomology at that same level. The statement about the image in Theorem A is made at the direct limit only.]

#pagebreak()

#head[16   /   THE BOCKSTEIN][What the integral cycle map misses]
#set text(size:11.84pt)
The preceding calculation gives
$ 0 → H → P → D^(epsilon_p) ⊕ B[p^infinity] → 0. $
Both $H$ and $P$ are cofinitely generated over $ZZ_p$. The divisible subgroup of $P$ is the image of $H^3_p ⊗ Q_p$ by the coefficient sequence. Its projection to the last term is precisely the maximal divisible subgroup there. This follows since the remaining quotient of $P$ is finite and a divisible group has no proper subgroup of finite index.

Define the lattice $Lambda$ to be $H^3_p$ modulo torsion. Then $P_Div=(Lambda⊗Q_p)\/Lambda$. If $p ∤ N$ we have $P_Div=H_Div$ and §6 immediately gives Theorem B at $p$.

Assume $p ∣ N$ and write $L_p=Hom_"cont"(ZZ_p^times,ZZ_p)$. The free part of $C_p$ identifies with the free part of the pro-$p$ unit group. Local Tate duality on the toric line pairs the Tate projection with Kummer classes by evaluating a character on a unit. Thus the projection $P_Div→D$ to the divisible summand of §10 identifies with
$ (Lambda⊗Q_p)\/Lambda → (L_p⊗Q_p)\/L_p $
induced by $tau_p$. In particular there is no extra factor two in this map. The upper elementary matrix in §8 pairs primitively with the lower off-diagonal class in $End(T)\/ZZ_p I$, and passing to units modulo $-1$ changes no free generator. By §13 the map has full rational rank.

#note[The kernel modulo its divisible subgroup is $L_p \/tau_p (Lambda)$.]
Indeed lift an element to $Lambda⊗Q_p$ and take its integral value modulo the image lattice. This is onto and its kernel is the image of the rational kernel, hence divisible. The entire kernel before this last quotient is $H ∩ P_Div$, with divisible subgroup $H_Div$.

#pagebreak()

#head[17   /   THE INTEGRAL INDEX][A cohomological expression for the order]
#set text(size:11.88pt)
Pass to the quotients by divisible subgroups in §16. The calculation of the kernel gives
$ 0 → L_p \/tau_p (Lambda) → ct(H) → ct(P) → B[p^infinity] → 0 $
when $p ∣ N$. In the other case discard the first term. With §6 this proves Theorem B. #endproof

#sub[An alternative calculation of the index]
For $p ∣ N$ there is also a description by discrete dual cohomology. Use the following integral conditions on $M$.
+ At $p$ impose $ker(tau_"loc")$ on local cohomology, where $tau_"loc"$ is the Tate character restricted to units.
+ At the other places of $S$ and at infinity allow all classes.
+ Away from $S$ impose the integral finite condition.

Let $J_p$ be the Selmer group on $D_(M')$ defined by their exact annihilators. Then
#note[$ c_p=abs(loc_p J_p). $]
To see this, the local integral map to $L_p$ is onto. The key point is primitivity of the test on units.

On the full local lattice the image in $L_p$ pairs against the primitive unit direction in $H^1 (Q_p,M')$ modulo torsion by integral local duality. The finite lattice on $W$ is saturated there after removing torsion at odd $p$, since the decomposition of $M'$ splits integrally. At two the quotient $H^1 (Q_2,M')\/im(H^1 (Q_2,W))$ injects into the torsion-free $H^1 (Q_2,A_2^∨)$ by exactness and Shapiro. The image of the saturated finite subspace remains saturated because the kernel is torsion. This proves surjectivity. Poitou–Tate comparison with unrestricted condition at $p$ gives the assertion, with all other conditions fixed.

#pagebreak()

#head[18   /   CONSEQUENCES][Good coefficients and missing fibers]
#set text(size:11.86pt)
At an odd $p ∣ N$ the decomposition of $M$ into old and transcendental lattices is integral and the old summand is irrelevant to the test at $p$. Its dual condition there is zero. On the transcendental part the new condition at $p$ is precisely the preimage of the rational finite condition. Indeed its rational kernel is the finite subspace by §8. At $q in S$ different from $p$, $H^1 (Q_q,V_U)=0$, so the entire lattice group is already finite in the Bloch–Kato sense. Thus
$ c_p=abs(loc_p calW) quad (p " odd", p ∣ N). $
The full lattice formula in §17 applies without a splitting at two.

#sub[The consequence for almost all coefficients]
If $p ∤ N$ and $p ∤ abs(B)$, then all discrete model classes in degree three have coniveau one and the cycle class on torsion is an isomorphism. At all such primes,
$ H^3_ur (K,calX,ZZ\/p^a (2)) ≃ A_0 (X)\/p^a. $
The unramified group vanishes for every $a$ at a given such $p$ if and only if $A_0 (X)$ is $p$-divisible.

By contrast, at each $p ∣ N$ the unramified group with discrete coefficients contains $D$, already in the image from the model. Thus finiteness of the vertical group alone would not imply finiteness of this unramified group over the open base.

#sub[The local correction]
If $r$ is the number of prime divisors of $N$, then
$ abs(B)=2 product_(q ∣ N,q "odd") frac(q-1,2) = frac(phi(N),2^(r-2)), $
where $phi$ is Euler’s totient. The extra factor of two before the product is the field contribution from the real place. It is independent of the sign of the discriminant.

#pagebreak()

#head[19   /   THE SPECIAL VALUE][Replacing the cycle group by integral cohomology]
#set text(size:11.74pt)
Write $K_3,K_6$ for the field of a nonzero two-torsion point and its Galois closure. Put $R_i=Res_(s=1) zeta_(K_i)(s)$ and $h_i=abs(Cl(calO_(K_i)[1\/N]))$. Let $e$ be the indicator of positive discriminant and
$ D_infinity=2 pi abs(integral_(E(cc)) omega ∧ overline(omega)) $
for a minimal differential. Use the full finite Euler product.

#note[*Conditional application.* Under the numerical inputs of ZC §26 the product
$ C=product_p abs((H^4_p)_tor) product_(p ∣ N) c_p $
is finite and the leading coefficient at the pole is
$ lim_(s→2)(s-2)^8 L_fin (H^2 (X),s) =
D_infinity frac(2^(2 r-4+e),N phi(N)) (frac(R_3,h_3))^3 frac(R_6,h_6) C. $]
Indeed Theorem B gives $C=abs(B) abs(Sigma)$ when the latter is finite. Substitute §18 and apply ZC §26. The numerical inputs there are the adjoint order product and the modular integral for the transcendental factor. In particular the general numerical assertion inherits the fixed determinant reading in the #link(even+"#page=3")[even level draft, §3]. Our use of the two numerical inputs is confined to this section and the orders in the next one.

#sub[An independent check of the two-primary normalization]
The auxiliary examples in ZC §29 have trivial dyadic discrete adjoint group by the cubic square-class test of ZC §§27–28. This agrees with the predicted dyadic part of the first numerical input without using the deformation calculation. The odd-primary orders still use the input from that draft.

#small[The correction $c_p$ measures the index of an integral localization of degree three. Keeping only the orders in degree four omits this possible kernel. The eight in the limit counts arithmetic divisor classes. The center of the functional equation is $3\/2$.]

#pagebreak()

#head[20   /   EXAMPLES][Two different sources of torsion]
#set text(size:11.85pt)
Use the models attached to the following two coefficient lists in Weierstrass order
$ [1,1,1,1,-1], quad [1,1,0,-4,-2]. $
Their minimal discriminants are $-714$ and $5898$. The integer inputs are checked by the companion #raw("check_zero_cycles.gp"). The entries for $B$ follow from §§9–12. The script #raw("check_unramified.py") checks the group arithmetic and the doubled projection on sample finite layers away from the residue characteristic. The last two use the numerical order input as in §19. Write $C_j=ZZ\/j$ in this table only.

#table(columns:(1fr,1.3fr,1.38fr,0.8fr,1.41fr),stroke:thin,align:center+horizon,inset:5pt,
 th[$N$],th[Bad primes],th[$B$],th[$abs(Sigma)$],th[$⨁_p (H^4_p)_tor$],
 [714],[$2,3,7,17$],[$C_2 ⊕ C_(24)$],[5],[$C_2 ⊕ C_(120)$],
 [5898],[$2,3,983$],[$C_(982)$],[115],[$C_(112930)$])

For the first row the odd bad primes contribute groups of orders $1,3,8$. For the second they contribute orders $1,491$. The field term adds order two in each row. The predicted orders of $Sigma$ are squarefree and coprime to the respective conductors. Thus no $c_p$ can be nontrivial by Theorem B. They are also coprime to $abs(B)$, so there is no extension ambiguity in these rows.

#sub[Examples independent of the order input]
At $N=714$ and $p=3$ the finite-level unramified group has a direct summand
$ ZZ\/3^a ⊕ ZZ\/3 $
for every $a≥1$, from the missing coefficient fiber and from seven. At $N=5898$ and $p=491$ it has a summand $ZZ\/491$ from the missing fiber at 983 even though the coefficient fiber itself is present. These statements leave $A_0 (X)\/p^a$ undetermined.

#pagebreak()

#head[21   /   GENERAL K3 SURFACES][An exact obstruction over a number field]
#set text(size:11.78pt)
Let $Z$ be any projective K3 surface over a number field $F$, with smooth projective K3 model $calZ$ over the $S$-integers for a finite set $S$ as in ZC §30. Write $A=Pic(overline(Z))$ and
$ U=H^2_et (overline(Z),ZZ_p (2))\/(A⊗ZZ_p (1)). $
Use the definitions of $P,H$ in §6 with $calZ$ in place of $calX$, $K=F(Z)$, and put
$ calE=im(P→H^3 (K,D(2))). $
Let $r$ denote the degree-three edge projected to $H^1 (F,D_U)$, and let $I$ be the image of $CH^2 (calZ,1)⊗D$ in $H$. This agrees with the group $I$ of ZC §30 by localization. Write $calR=H^1_(f,S) (F,D_U)$ with no restrictions at the omitted places.

#note[*Theorem C.* For every sufficiently large prime $p$ there is an exact sequence
$ 0 → r(H) → calR → calE → 0. $
In particular the equality $r(H)=calR$ holds exactly when the restriction from the model to its function field in degree three is zero.]

Take the hypotheses on $p$ in ZC §§30–33. The argument of §§4–5 gives the full model edge isomorphism with the relaxed group for $D_M$, using $M=H^2_et (overline(Z),ZZ_p (2))$. There is no field term since $p$ is odd. At each place over $p$ the proof of ZC §33 lifts all model classes. Sato’s equality gives the converse rationally and torsion freeness of the integral support group gives the integral preimage. The completion comparison in §5 applies verbatim.

As $p$ avoids the divisor discriminant, the full lattice is the direct sum of the old lattice and $U$. Hence the projection to $calR$ is onto. Every element of its kernel vanishes on the function field, as we verify next.

#pagebreak()

#head[22   /   THE GLOBAL TEST][What the missing quotient measures]
#set text(size:11.78pt)
Pass to a fixed splitting extension $L\/F$ as in ZC §30, with group $G'$ of order prime to $p$. On the generic surface over $L$ the old part of the edge is supplied by products of divisors and field elements by Kummer theory. Such products vanish on the function field and the edge has no field kernel. Transfer back proves vanishing over $F$ since the extension degree is a unit. This proves Theorem C. #endproof

Combining the theorem with ZC §30 gives a direct sum
$ CH^2 (calZ)[p^infinity] ≃ (A⊗Cl_S (L)[p^infinity])^(G') ⊕ T', $
and an exact sequence
#note[$ 0 → T' → calR\/r(I) → calE → 0. $]
In particular, the remaining obstruction to surjectivity for the model coniveau subgroup is the *image* $calE$. The full unramified group has a further quotient given by the kernel of the discrete cycle map in §6.

#sub[Checking at finite level]
The group $calE$ is cofinitely generated. To see whether it is zero it suffices to test the following two groups of classes in $P$. First take the reductions into discrete coefficients of an integral basis modulo torsion in degree three, divided by all powers of $p$. These generate $P_Div$. Next lift generators of $(H^4_p)_tor$ by the coefficient Bockstein. Their images generate $ct(P)$. The condition is that all these classes restrict to zero in the field. By §15 this can be checked one class at a time at any finite level representing that class.

This description still involves all powers on the free directions. The next two sections isolate the integral defect of these directions and give an exact index formula. In particular, a numerical equality of the two finite group orders need not show that the cycle map is an isomorphism.

#pagebreak()

#head[23   /   THE SATURATION INDEX][A sequence without a finiteness hypothesis]
#set text(size:11.7pt)
Continue with the model of §21 but now allow every prime $p$. Put
$ L_K=lim_(arrow.l a) H^3 (K,mu_(p^a)^(⊗2)), quad
 R=im(H^3_p → L_K), $
$ R^"sat"=brace.l x in L_K: p^a x in R " for some " a≥0 brace.r. $
Here $R$ stands for a lattice, unrelated to the earlier product map. For a discrete $p$-primary group $J$ write $T_p J$ for its Tate module.

#note[*Theorem D.* The quotient $R^"sat"\/R$ is finite. There is an exact sequence
$ 0 → R^"sat"\/R → ct(CH^2 (calZ)[p^infinity]) →^ch
 (H^4_p)_tor → ct(calE) → 0. $
Moreover $R^"sat"=T_p calE$ inside $L_K$. No finiteness of $CH^2 (calZ)[p^infinity]$ or of unramified cohomology is assumed.]

By §15, $L_K$ is the Tate module of $H^3 (K,D(2))$. By the coefficient sequence $H^3_p$ modulo torsion equals $T_p P$. Indeed the lattice modulo torsion tensored with $D$ maps isomorphically to $P_Div$, with finite cokernel in $P$ by §6. The map on Tate modules is given by reduction to level $p^a$ followed by inclusion into discrete cohomology.

The quotient map $P→calE$ carries $P_Div$ onto $calE_Div$. On Tate modules its image $R$ therefore has finite index in $T_p calE$, as follows by identifying divisible groups of finite corank with sums of $D$. The inclusion of $T_p calE$ into $L_K$ is saturated, since its cokernel embeds into the torsion-free Tate module of the discrete quotient by $calE$. Thus $R^"sat"=T_p calE$ as claimed.

#pagebreak()

#head[24   /   THE TWO DEFECTS][Proof and implications for descent]
#set text(size:11.82pt)
For a cofinitely generated discrete group $J$, evaluation induces an isomorphism $(T_p J)⊗D ≃ J_Div$. Apply this to $P$ and $calE$. For the map on the two Tate lattices the kernel is $T_p H$, and the cokernel is $R^"sat"\/R$. Tensoring with $D$, or taking elementary divisors, gives
$ 0 → H_Div → H ∩ P_Div → R^"sat"\/R → 0. $
Taking quotients by divisible subgroups in the sequence $0 → H → P → calE → 0$ now gives Theorem D, by Bockstein compatibility. Indeed the first term of §6 is divisible and therefore injective as an abelian group. Hence $ct(H) ≃ ct(CH^2 (calZ)[p^infinity])$ even when this Chow torsion is infinite. #endproof

#sub[What the index detects]
The map on the finite quotients is injective exactly when restriction of the integral degree-three lattice has saturated image in $L_K$. It is onto exactly when the image of discrete degree three on the function field is divisible. In particular
$ abs(ct(CH^2 (calZ)[p^infinity])) =
frac(abs((H^4_p)_tor) abs(R^"sat"\/R),abs(ct(calE))). $
In the family of §1 the two corrections are $c_p$ and $abs(B[p^infinity])$ respectively. The latter comes from both the multiplicative places and the field term.

#sub[Remaining questions]
In general, even when the two finite corrections are known, $T_p calE$ can have positive rank. One must still determine the image of the integral higher regulator inside the relaxed Selmer group, the local conditions at $S$, and the comparison with the analytic leading coefficient. The index formula itself gives no analytic continuation. Theorem C identifies an exact obstruction, without postulating that this group vanishes for arbitrary K3 surfaces.

#small[For the underlying coniveau and Bockstein comparisons see #link(sst+"#page=30")[Saito–Sato, §§4.2–4.4], in particular Proposition 4.3.5 under a finiteness assumption. The argument here keeps the divisible subgroups and the saturation index explicitly.]