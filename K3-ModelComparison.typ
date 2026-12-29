// Typst 0.15. Self-contained. Compile with typst compile K3-ModelComparison.typ
#set document(title:"K3 surfaces, arithmetic models and compact determinants",author:"Research note",keywords:("K3 surfaces","syntomic cohomology","Selmer groups","arithmetic models"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XLI · rev. 3 #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Arithmetic models and compact determinants #h(1fr)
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
#let Br=math.op("Br")
#let im=math.op("im")
#let Xb=math.overline("X")
#let dual=math.op("Hom")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]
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
#let Sp=math.op("Spec")
#let deg=math.op("deg")
#let RR=math.bb("R")

#let calE=math.cal("E")
#let Km=math.op("Km")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let Len=math.op("length")
#let fin=math.upright("fin")
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let Frob=math.op("Frob")

#let forms="https://github.com/huiminZheng-collab/K3-BSD/blob/5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let calS=math.cal("S")

#let even="https://github.com/huiminZheng-collab/K3-BSD/blob/3a4f7ae7bc71164946701d1ee0d63b2cf17f432b/K3-Even.pdf"
#let sz="https://arxiv.org/pdf/0911.2261"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let nnz="https://arxiv.org/pdf/1309.7620"
#let calP=math.cal("P")
#let calF=math.cal("F")
#let coker=math.op("coker")

#let pt="https://www.math.uni-bonn.de/people/kestutis/poitou-tate.pdf"
#let tor=math.upright("tors")
#let calA=math.cal("A")
#let calG=math.cal("G")
#let calU=math.cal("U")
#let Tr=math.op("Tr")
#let bm="https://arxiv.org/pdf/1807.04725"
#let ct=math.op("Cotor")
#let calT=math.cal("T")
#let Div=math.upright("div")
#let Hom=math.op("Hom")
#let ch=math.op("cl")

#let urlzc="https://github.com/huiminZheng-collab/K3-BSD/blob/a314c92cc03992c556b49260ed62064cf1a7253a/K3-ZeroCycles.pdf"
#let urlur="https://github.com/huiminZheng-collab/K3-BSD/blob/a314c92cc03992c556b49260ed62064cf1a7253a/K3-Unramified.pdf"
#let diag=math.op("diag")
#let Nm=math.op("Nm")
#let sato="https://arxiv.org/pdf/math/0610426"
#let bhm="https://arxiv.org/pdf/2202.04818"
#let fkm="https://arxiv.org/pdf/2603.21471"
#let bhl="https://arxiv.org/pdf/2201.06120"
#let li="https://arxiv.org/pdf/1403.2538"
#let pag="https://arxiv.org/pdf/2102.08022"
#let bk86="https://www.numdam.org/article/PMIHES_1986__63__107_0.pdf"
#let cp="https://arxiv.org/pdf/1301.6326"
#let och="https://www.ochiai.math.sci.titech.ac.jp/lind.pdf"
#let ci="https://www.math.u-bordeaux.fr/~obrinon/publications/pst.pdf"
#let syn=math.upright("syn")
#let fib=math.upright("fib")
#let gr=math.upright("gr")
#let rel=math.upright("rel")
#let Fil=math.upright("Fil")
#let fr=math.upright("fr")
#let corank=math.upright("corank")
#let vee=math.op("∨")
#let katz="https://static1.squarespace.com/static/60d92f4398f4bb6a7b5a99c6/t/67a98f65b067ca1169a4750d/1739165541844/Katz%2B-%2BSerre-Tate%2Blocal%2Bmoduli.pdf"
#let ort="https://github.com/huiminZheng-collab/K3-BSD/blob/a314c92cc03992c556b49260ed62064cf1a7253a/K3-Orthogonal.pdf"
#let fm="https://arxiv.org/pdf/1605.01277"
#let bw="https://www.math.ens.psl.eu/~benoist/articles/hodgereel1.pdf"
#let sat=math.upright("sat")
#let dsh=math.op("♯")
#let per=math.upright("per")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:23pt,weight:"bold",hyphenate:false)[#set par(justify:false)
K3 surfaces, arithmetic models \ and compact determinants]
#v(6pt)
#tops[Local volumes, coniveau and an integral descent formula]
#v(7pt)
#set text(size:12.24pt)
Let $k$ be a finite extension of $Q_p$, with integer ring $R$, residue field $kappa$ of degree $f$ over $FF_p$ and $delta=Len_(ZZ_p) Omega^1_(R\/ZZ_p)$. Suppose that $X\/k$ admits a smooth projective K3 model $calX\/R$. Set
$ M=H^2_et (Xb,ZZ_p (2)), quad M'=H^2_et (Xb,ZZ_p (1))=M^* (1). $

#note[*Theorem A.* In the exponential coordinates of §2, write $m$ for the determinant valuation of the finite lattice, corrected for torsion, and $P$ for the crystalline Euler determinant. For every $p$,
$ m+v_p (P)=delta-a, quad a=Len_(ZZ_p) H^4_syn (calX,ZZ_p (2))_tor. $
The finite group measured by $a$ is dual to the index group of integral model classes inside $H^1_f (k,M')$.]

The index has two parts. One comes from Brauer classes modulo constants and classes extending to the model. The other measures a failure of saturation after quotienting by torsion. Over $Q_2$ we give an example with the first part of order two. Over $Q_5 (mu_5)$ we give an example with the second part of order five. In each case the other part vanishes. Sections 13–14 produce unbounded indices on the free quotients at completions of varying number fields.

#sub[Scope]
The result concerns full degree two. Passing to a transcendental lattice can require further indices. We use the comparison and volume theorems of #link(fkm)[Flach, Krause and Morin] (FKM) as preprint inputs.

Sections 15–24 treat coniveau and global ranks. Sections 25–42 compare the model with the compact determinant. Sections 43–51 construct vertical torsion of unbounded order on arithmetic Kummer models. Sections 52–65 give a deletion formula and an arbitrary-rank comparison. Theorem H expresses the exponent using relative cohomology of units and gives a finite-level test. The analytic equality remains conjectural. No priority claim is made.

#pagebreak()

#head[02   /   NORMALIZATION][The two integral lattices]
#set text(size:12.61pt)
For a lattice $T$ put $V_T=T[1\/p]$, $D_T=V_T\/T$ and $D=Q_p\/ZZ_p$. Take the preimage of the rational #link(bk)[Bloch–Kato] condition for compact coefficients and its image for discrete coefficients. Use the image of the compact condition at finite levels. Let
$ P=det_(Q_p) (1-phi ∣ D_cris (V_M)), quad
 t=H^2_dR (calX\/R)\/Fil^2. $
We use the underlying $Q_p$-linear Frobenius, with the twist included. It is $p^(-2) F$ on the rational crystalline cohomology of the special fiber $Y$. We use the usual Tate basis in de Rham coordinates. The Weil bounds give $P≠0$, and the exponential identifies $t[1\/p]$ with $H_f^1 (k,V_M)$. Set
$ L=H_f^1 (k,M), quad L'=H_f^1 (k,M'), $
$ det_(ZZ_p) (exp^(-1)L_fr)=p^b det_(ZZ_p) t, quad m=b-Len_(ZZ_p)L_tor. $
A subscript $fr$ means quotient by torsion. With the inverse determinant convention the corresponding local exponent is $u=-m-v_p (P)=a-delta$.

#sub[The comparison on the model]
Let $calT_r (j)$ denote Sato’s twist modulo $p^r$ and $C_j^i$ the inverse limit of its cohomology on $calX$. Write $C_(j,r)^i$ at finite level. These are the cohomology groups of absolute syntomic complexes on the completion. Indeed #link(bhm+"#page=25")[Bhatt–Mathew, Theorem 5.8] identifies the twists by the same truncation inside nearby cycles. Use proper base change and their Example 1.4. The comparison to the generic fiber is the étale period map by #link(bhl+"#page=199")[Bhatt–Lurie, §8.4] and #link(fkm+"#page=75")[FKM, §7.1]. The model has finite cohomology at each finite level.

By #link(fkm+"#page=67")[FKM, Theorem 6.0.1], after inverting $p$ the restriction is the sum over geometric degrees $i$ of the maps from the finite complexes for $H^i_et (Xb,Q_p (j))$ to Galois cohomology, shifted by $-i$. The decomposition in their (57) exists here since odd geometric degrees vanish and $k$ has cohomological dimension two. Degree three has just the middle edge.

#pagebreak()

#head[03   /   INTEGRAL COMPARISON][The model in degree three]
#set text(size:12.05pt)
Write $A=(C_2^4)_tor$. In degrees three and four the two twists behave differently. We first prove
#note[$ C_2^3 ≃ L, quad C_1^3 ↪ L', quad (L'\/C_1^3) ≃ A^vee, $ 
where $vee$ denotes Pontryagin duality.]

In degree three the generic groups at level $r$ are $H^1 (k,M\/p^r)$ and $H^1 (k,M'\/p^r)$, by Hochschild–Serre. At twist two the support group in degree three vanishes by #link(sato+"#page=5")[Sato, T3]. It is $H^0 (Y,W_r Omega^1_"log")=0$ since $kappa^times$ is $p$-divisible and $Pic(Y)$ has no $p$-torsion. Here the logarithmic sheaf is the étale quotient of units by their $p^r$-th powers. Hence restriction in degree three is injective at every level. The integral map is injective. In degree two restriction is an isomorphism at every level by the same purity. Thus the degree-three map is onto on $p$-torsion by naturality of the Bockstein. Its reduction modulo $p$ injects by the coefficient sequence. The multiplication-by-$p$ snake lemma now gives saturation. Its rational image is the finite space by §2.

At twist one, #link(sato+"#page=52")[Sato, Theorem 10.1.1] gives $C_(1,r)^4=0$ by duality with the same support group. Thus every degree-three class at this twist lifts integrally. For degree two, #link(sato+"#page=25")[Sato, Proposition 4.5.1] and Kummer theory give injectivity of
$ C_(1,r)^2 ↪ H^2 (X,mu_(p^r)) → (M'\/p^r)^(G_k) $
including the composite. In fact $Pic(calX)→Pic(X)$ is bijective by regularity and the single principal fiber, and the model Brauer group embeds in the generic one. The kernel of the second arrow is $Br(k)[p^r]$, which meets the model image trivially. A closed point on $Y$ of degree prime to $p$ exists by the Weil bounds. Lift it over the unramified extension and evaluate. The Brauer group of that integer ring is zero, and restriction on constant $p$-primary torsion is injective.

Consequently $C_1^2→(M')^(G_k)$ is saturated and is an isomorphism by §2. Taking the coefficient sequences in degree two shows that $C_1^3 [p^r]→H^1 (k,M')[p^r]$ is injective. Rational injectivity in degree three completes the integral injection.

#pagebreak()

#head[04   /   THE FINITE CORRECTION][Two sources of the index]
#set text(size:12.41pt)
Put $n=p^r$. The two images of $C_(j,r)^3$ in generic cohomology are exact orthogonal complements. Indeed the boundary in localization is adjoint to restriction by the cup product with supports and #link(sato+"#page=52")[Sato’s duality]. The top boundary
$ H^6 (X,mu_n^(⊗3)) → H_Y^7 (calX,calT_r (3)) $
is an isomorphism. Both groups are cyclic of order $n$ and the next term is dual to degree zero with support, hence zero. Thus the orthogonality agrees with that of local Tate duality under the two edges, up to a unit.

The reductions $L_r,L'_r$ of the finite conditions are also exact orthogonal complements. The integral pairing vanishes by rational orthogonality and torsion freeness of its target. For the orders use
$ abs(L_r)=n^(dim H^1_f (k,V_M)-dim H^0 (k,V_M)) abs(H^0 (k,M\/n)), $
from the coefficient sequence, and likewise for $M'$. Their product is the ambient order by the local Euler characteristic. The image at twist one is the reduction of $C_1^3$. At twist two, quotienting the image by $L_r$ gives $A[n]$ by §3. In forming the quotient use $L' ∩ n H^1 (k,M')=n L'$ by saturation. Thus
$ A[n]^vee ≃ L'\/(C_1^3+n L'). $
Take $r$ sufficiently large to obtain §3. An isomorphism of finite groups suffices here.

#sub[An exact sequence]
Write $B=Br(X)[p^infinity]\/(Br(k)[p^infinity]+Br(calX)[p^infinity])$. Then
#note[$ 0 → B → L'\/C_1^3 → I → 0, quad I=L'_fr\/(C_1^3)_fr. $]
Indeed $H^2 (X,mu_n)→(M'\/n)^(G_k)$ is onto. By §3 its quotient by the model and constant images is $H^1 (k,M')[n]\/C_1^3 [n]$. Kummer theory identifies the same quotient with $Br(X)[n]$ modulo the two $n$-torsion images. The coefficient maps on the right of the Bockstein sequences are inclusions when passing to larger levels. This proves the assertion since $L'$ contains all torsion.

#pagebreak()

#head[05   /   REDUCING THE SPECIAL FIBER][From reduction modulo p to the residue field]
#set text(size:12.26pt)
For a formal scheme $Z$ put $S(Z)=R Gamma_syn (Z,ZZ_p (2))$ and $D(Z)=R Gamma(Z,L Omega_(Z\/ZZ_p)^(<2))$, where the superscript denotes derived de Rham cohomology modulo $Fil^2$, with completion understood. In this section we write $D(Z)$ only for this complex. For the model use its formal completion throughout.

Filter $calX$ by powers of the uniformizer $pi$ and $calX\/p$ by the induced filtration. The base $ZZ_p$ has the trivial filtration. By #link(fkm+"#page=28")[FKM, Proposition 2.4.2, Corollary 2.4.1] and #link(fkm+"#page=33")[Lemma 2.5.3], for either filtered object $Z$,
$ gr^0 S(Z) ≃ S(Y), quad gr^i S(Z) ≃ gr^i D(Z)[-1] quad (i>0). $
Indeed on each positive graded piece the Frobenius term raises the filtration, so syntomic and additive cohomology agree there. The additive comparison is integral because $2<p+1$ even at two.

Here are the convergence details. Put $e=v_pi (p)$ and let $E$ be an Eisenstein polynomial for $pi$ over $W(kappa)$. The extended Rees rings for the two bases, with $u=pi\/t$, are given up to completion by
$ W(kappa)[t,u]\/(E(t u)), quad kappa[t,u]\/(u^e). $
They give bounded filtered cotangent amplitude over $ZZ_p [t]$. The relation in the first has weight zero. In the second the relations $p,u^e$ have weights $0,e$. Smooth base change on the model adds differentials of weight zero. This can be checked in étale coordinates by flat base change of the powers of $pi$. In particular the cotangent complexes have cohomological amplitude in $[-1,0]$.

Apply #link(fkm+"#page=33")[FKM, Proposition 2.5.1] on affine formal opens, using their observation on p. 32 about completeness. The resulting complete filtrations glue by descent since limits commute. For $calX\/p$ the filtration is bounded. Consequently the two fibers of restriction from $calX\/p$ to $Y$ for $S$ and for $D[-1]$ have equal determinant valuations. Their graded pieces are perfect torsion complexes.

#pagebreak()

#head[06   /   THE TOP DEGREES][No index in degrees four and five]
#set text(size:12.51pt)
Use the same filtration for the full formal model. Each positive graded piece of $D[-1]$ has cohomology only through degree four. Indeed the two Hodge pieces are the structure sheaf shifted by $-1$ and the cotangent complex shifted by $-2$. Their graded pieces are coherent complexes on $Y$ with the upper bounds of §5. The coherent dimension is two. These positive graded groups are finite.

It follows successively on the filtration quotients that
$ H^4 S(calX) ↠ H^4 S(Y), quad H^5 S(calX) ≃ H^5 S(Y). $
Here the same assertions hold between successive quotients. In passing to the limit, all groups are finitely generated $ZZ_p$-modules since the degree-zero graded complex is perfect, as also follows below. Towers of such compact groups have vanishing first derived inverse limit. Indeed the simultaneous difference equations for a prescribed right hand side have solutions on every finite interval and hence on the product by compactness.

#sub[Computation in characteristic p]
By #link(bhm+"#page=1")[Bhatt–Mathew, Example 1.3] and #link(sato+"#page=12")[finite-field duality, Sato, Theorem 2.2.4],
$ H^i S(Y) ≃ H^(5-i)_et (Y,D)^vee. $
In particular degrees four and five are both $ZZ_p$. Use geometric simple connectivity for degree one with constant coefficients. For the rest use the weight-zero formula
$ R Gamma_et (Y,ZZ_p) ≃ fib (1-F:R Gamma_cris (Y\/W(kappa)) → R Gamma_cris (Y\/W(kappa))). $
See #link(bhl+"#page=191")[Bhatt–Lurie, Theorem 8.1.9] with their §§4.6 and 7.4. In weight zero this is the Frobenius fixed point description with no Nygaard cutoff.

The crystalline groups are free and concentrated in degrees zero, two and four. See #link(li+"#page=17")[Liedtke, §2] for the K3 cohomology and Hodge numbers in arbitrary characteristic. On the top group $1-F$ is invertible and on the middle one it is rationally invertible by the Weil bounds.

#pagebreak()

#head[07   /   DETERMINANTS][The crystalline and de Rham terms]
#set text(size:12.61pt)
By §6 the only other nonzero cohomology possible in $S(Y)$ is in degree three. Its dual is $H^2_et (Y,D)$, which identifies with the torsion in $H^3_et (Y,ZZ_p)$ by the weight-zero computation. Thus
$ Len H^3 S(Y)=v_p det_(Q_p) (1-F ∣ H^2_cris [1\/p])=22 f+v_p (P). $
For the last equality, take the trace of the crystalline intersection pairing down to $ZZ_p$. The adjoint of $F$ is $p^2 F^(-1)$, so $v_p det F=22 f$ and $P=det(1-F^(-1))$. All lengths in this argument are over $ZZ_p$.

#sub[Removing the base]
Use a tilde for the cofiber of pullback from the corresponding base, both in $S$ and in $D$. The base for $Y$ is $kappa$, and $S(kappa)=0$ by logarithmic Hodge–Witt theory. For twist two on $R$ the complex is generic cohomology. Indeed the residue sheaf in the defining triangle vanishes, and the strict local generic field has $p$-cohomological dimension one. Thus its cohomology vanishes above degree two. For $calX$, restriction is an isomorphism through degree two by §3 and purity. The geometric invariants $M^(G_k)$ vanish by weights. It follows that
$ H^i tilde(S)(calX)=0 quad (i≤2), quad H^3 tilde(S)(calX)=L. $

The determinant of $tilde(D)(calX)$ inside its rational line is $p^delta det t$. To see this, first compute relative to $R$. By the K3 Hodge numbers and cohomology and base change, the two reduced Hodge pieces contribute $H^2 (calO)$ and $H^1 (Omega^1)$ in total degree two, giving $det t$. Returning to the absolute cotangent complex adds
$ (H^2 (calX,calO)⊗_R Omega^1_(R\/ZZ_p))[-3] $
in the determinant by transitivity. This contributes $p^delta$. We use the determinant triangle, so no integral splitting of the cotangent sequence is required.

#pagebreak()

#head[08   /   THE VOLUME][Proof of the local formula]
#set text(size:12.61pt)
For $Y$ the same transitivity triangle gives the reduced Euler length of $tilde(D)(Y)$. Over $kappa$ the two reduced terms have dimensions $1$ and $20$ in total degree two. The base cotangent complex $L_(kappa\/ZZ_p)=kappa[1]$ contributes one more in that degree. Thus the length is $22 f$.

Write $S_(Y,rel)$ for the fiber of $tilde(S)(calX)→S(Y)$. Its determinant is evaluated in the rational coordinates of the inverse exponential in degree three. By #link(fkm+"#page=4")[FKM, Theorem 1.2.1(a),(c),(d)], the exponent for the fiber relative to reduction modulo $p$ is given by the determinant of the corresponding reduced de Rham fiber shifted by $-1$. Apply the theorem to the model and to the base and divide the determinants. The factorial factor is one at weight two. The comparison with the middle edge is the Bloch–Kato exponential by (d). The base occupies geometric degree zero, so division leaves exactly the middle tangent space.

Replace reduction modulo $p$ by $Y$. The extra fibers have equal determinant valuations by §5, also for the base. The rational coordinate map is unchanged because the extra fibers are torsion. Hence
$ det S_(Y,rel)= p^(-delta-22 f) det^(-1) t. $
Here a finite group of length $h$ in even degree contributes $p^(-h)$, and in odd degree it contributes $p^h$.

#sub[Putting back the special fiber]
The free terms of degrees four and five cancel integrally by §6 and the ranks in §2. In the triangle, the torsion in degree four of the model contributes exponent $-a$. The full degree-three lattice contributes $-m$, whereas degree three of the special fiber contributes $22 f+v_p (P)$ to its own determinant. More explicitly, the finite group in special degree three enters with a minus sign in the relative exponent, giving
#note[$ -m-a-(22 f+v_p (P))=-delta-22 f. $]
This proves Theorem A. #endproof

#small[The factor $delta$ uses the absolute de Rham complex over $ZZ_p$. The logarithm comparison and the integral index are separate inputs. Replacing a finite-level model image by the reduction of its rational finite lattice would lose the term $a$.]

#pagebreak()

#head[09   /   FIRST RAMIFICATION THRESHOLD][A sharp bound including the prime two]
#set text(size:12.31pt)
Suppose $k$ is unramified over $Q_p (mu_p)$, including $p=2$. We prove
#note[$ A=0 quad "or" quad A ≃ ZZ\/p. $]
Let $i,j$ denote the special and generic immersions. Put $D_r=H^3_Y (calX,calT_r (1))$, dual to $C_(2,r)^4$. By purity through degree two, truncation in degree one and the localization triangle,
$ 0 → H^1 (Y,ZZ\/p^r) → D_r → H^0 (Y,i^* R^2 j_* mu_(p^r)). $
The left group is cyclic of order $p^r$. We need no surjectivity on the right.

Twist by a chosen primitive $p$-th root at level one. By #link(bk86+"#page=7")[Bloch–Kato, Corollary 1.4.1], the positive unit filtration has graded pieces $Omega^1_Y$ for $1≤m<p$ and then vanishes, since $e=p-1$. These sheaves have no global sections. The degree-zero quotient has components $Omega^2_"log"$ and $Omega^1_"log"$ after choosing a uniformizer. Only the first can contribute. Its space of sections has dimension at most one over $FF_p$, by the Cartier fixed point description on the one-dimensional $kappa$-space of two-forms. Thus $dim D_1≤2$.

No nonzero section on the right at level one lifts to level two. Pull a putative lift to $k(mu_(p^2))$, twist by a compatible primitive $p^2$-th root and take its image in $W_2 Omega^2_"log"$ by #link(sato+"#page=15")[Sato, Theorem 3.3.7(2)]. This projection kills symbols involving the chosen uniformizer. Upon reduction it agrees with the old projection. Indeed a base uniformizer becomes a power of the new one times a base unit, whose residual logarithmic differential is zero. The symbol description also gives equivariance, since inertia changes a uniformizer by a base unit.

The extension is totally ramified. An element with cyclotomic character $1+p$ modulo $p^2$ acts trivially on the residue sheaf, so multiplication by $p$ kills the projected section. On logarithmic Witt sheaves multiplication by $p$ factors as reduction followed by an injection by the coefficient triangle and #link(bhm+"#page=1")[Bhatt–Mathew, Example 1.3]. Thus the reduction vanishes. The level-one injection proves the claim.

#pagebreak()

#head[10   /   TWO EXAMPLES][The different sources both occur]
#set text(size:12.36pt)
Multiplication by $p$ at level two factors through reduction. Thus $p D_2$ lies in the subgroup of order $p$ on the left in §9. Since $C_2^4\/p^r$ embeds in $C_(2,r)^4$ and $C_2^4$ has rank one, the bounds for $D_1$ and $p D_2$ prove the assertion of §9. For an unramified field other than the two-adic case one moreover has $a=0$. Indeed after adjoining $mu_p$, the level-one detector is in $Omega^2_"log"$ with cyclotomic twist $-1$. Restriction on the nearby-cycle sections is injective by the prime-to-$p$ trace on strict local generic fibers. Inertia acts nontrivially on the twist, so the original sections are zero.

#sub[The Brauer contribution]
Consider #link(pag)[Pagano’s quartic] over $Q_2$,
$ x^3 y+y^3 z+z^3 w+w^3 x+x y z w=0. $
It has good reduction. By her Theorem 1 and §3 a quaternion class evaluates nonconstantly on $X(Q_2)$. Every model class evaluates to zero by properness and $Br(ZZ_2)=0$. Therefore $B≠0$ and §§4 and 9 give
$ abs(B)=2, quad I=0, quad u=1. $

#sub[The contribution on free quotients]
Let $k=Q_5 (zeta_5)$, $lambda=zeta_5-1$, and $E_0:y^2=x^3+3x+2$ over $FF_5$. It has five points and is ordinary. Take the canonical lift $E_1$ and
$ E_2:y^2=x^3+3x+b, quad b=2+lambda^5. $
Use their smooth elliptic models and form the Kummer model of $E_1 times E_2$ by blowing up the two-torsion and dividing by simultaneous negation. Both operations give the usual smooth resolution fiberwise since two is invertible. We prove
#note[$ B=0, quad abs(I)=5, quad u=1-3=-2. $]
The different exponent is three, by differentiation of the cyclotomic polynomial. We first verify the extension class that enters this calculation.

#pagebreak()

#head[11   /   THE FIVE-ADIC INPUT][An unramified extension of order five]
#set text(size:12.56pt)
On $E_2$ choose $P_0=(1,sqrt(4+b))$ with ordinate congruent to one. The fifth division polynomial evaluated at $x=1$ is
$ g(b)=32(b+4)^2 (-56+8b-8b^2)-1728(1+b)^3. $
This follows from $psi_5=psi_4 psi_2^3-psi_3^3$. Now $g(2)=-129600$ has five-adic valuation two and $g'(2)=-101952$ is a unit. So $v_lambda (g(b))=5$. The fourth and sixth division polynomials are units since the reduction has exact order five. The multiplication formula gives
$ v_lambda (x([5]P_0))=-10, quad v_lambda (t([5]P_0))=5, $
where $t=-x\/y$ is the formal parameter.

From $1\/x=t^2 (1+3\/x^2+b\/x^3)$ we get
$ d x\/(2y)=(1+6 t^4+O(t^6))d t. $
Integrate and invert the formal logarithm through degree five. The coefficient of $t^5$ in $[5](t)$ is $6(1-5^4)$, with no terms in degrees two to four. All higher coefficients are integral. Since $5\/lambda^4≡-1$ modulo $lambda$,
$ lambda^(-5) [5](lambda z)≡z^5-z. $
Thus all five formal torsion points are rational by Hensel’s lemma. Solving $[5]Q=[5]P_0$ in the formal group instead gives the separable equation $z^5-z=c$ with $c in FF_5^times$. Its roots form one Frobenius orbit of length five. There is no such $Q$ over $k$, and one exists over the unramified extension of degree five. Subtracting $Q$ from $P_0$ proves that $E_2 [5]$ is a nonsplit unramified extension of trivial lines. The accompanying #raw("check_coniveau.py") computes $c=1$ independently by the group law modulo $5^8$.

#sub[The common connected group]
The two lifts have canonically identified étale quotients of their divisible groups by henselian invariance, and hence identified connected subgroups by Cartier duality. The first lift splits by #link(katz)[Serre–Tate theory]. Write $e_r:E_1 [5^r]→E_2 [5^r]$ for projection onto the connected factor followed by this identification and inclusion.

#pagebreak()

#head[12   /   THE KUMMER SURFACE][A primitive model class divisible generically]
#set text(size:11.91pt)
On the product take the two multiplication torsors $xi_i$ at level $5^r$. Pair $e_r xi_1$ and $xi_2$ by the Weil pairing in flat cohomology. This gives compatible degree-two classes with coefficients $mu_(5^r)$, or $calT_r (1)$ by #link(bhm+"#page=2")[Kummer comparison]. Compatibility follows by pushing each torsor down by five and using compatibility of Weil pairings. Cup with the unramified $ZZ_5$-character taking arithmetic Frobenius to one. Pull the resulting degree-three class to the blowup and descend to $x in C_1^3$ on the Kummer model.

For descent, simultaneous negation fixes the cup product. For the finite quotient map $q$, the invariants in $q_* bb(G)_m$ are the units of the quotient. Finite pushforward is exact on étale sheaves, and the averaging projector exists after localization at five. Apply this to the étale Kummer complex of units. Thus pullback identifies twist-one cohomology with invariants.

#sub[Generic restriction]
Modulo five the geometric class on the product is, up to sign, $e_1$ in $Hom(E_1 [5],E_2 [5])$, since the geometric multiplication torsors give identity maps. Choose an isomorphism from the first connected line to the second étale quotient and extend by zero on the other factor. Any linear lift to $E_2 [5]$ has coboundary a nonzero scalar times the unramified character times $e_1$. Hence the degree-three edge vanishes. The remaining filtration term has geometric degree one and is killed by taking simultaneous invariants. Consequently $x$ restricts to zero modulo five, and belongs to $5L'$ by saturation of the finite condition.

#sub[Special restriction]
Pull back to the strict transform of the special diagonal, isomorphic to $E_0$, since its centers are Cartier on the curve. The degree-two cup there has degree $±1$. Indeed replace both lifts by $E_1$ without changing this special cup. On its generic diagonal the degree is the trace of the rank-one projector up to sign, by the symplectic pairing. The class is that multiple of the origin class. Negation eliminates the geometric degree-one term and the origin eliminates constants. This equality extends over the ring by the Kummer injection as in §3.

Cupping with Frobenius now gives a generator of $H^3_syn (E_0,ZZ_5 (1))=ZZ_5$ by finite-field duality. Thus $x$ is primitive modulo torsion on the model. Its divisibility in $L'$ implies $I≠0$. Section 9 proves all the claims in §10. #endproof

#pagebreak()

#head[13   /   VARYING THE BASE][Larger indices from ordinary deformations]
#set text(size:12.34pt)
We give a further construction for verification. For each $h≥1$ it produces a field and a Kummer model with $I$ containing an element of order at least $5^h$. The field varies with $h$.

Start with $E_0$ and its canonical lift. Adjoin $mu_(5^h)$ and take a finite unramified extension so that the étale character $alpha$ of the lift is trivial modulo $5^h$. Write $C_r=mu_(5^r) alpha^(-1)$ and $D_r=(ZZ\/5^r) alpha$ for the connected and étale factors. Here $D_r$ is unrelated to the support group in §9. Let $J_r$ be the flat sheaf of homomorphisms $D_r→C_r$. It is the unramified twist of $mu_(5^r)$ by $alpha^(-2)$.

Normalize the unramified additive character anew, sending arithmetic Frobenius of the enlarged field to one. At level $h$, send this character to $H^1_"flat" (R,J_h)$ using a primitive $5^h$-th root. On the generic fiber this is the same unramified class in the chosen basis. Lift it successively to compatible classes for $J_r$. The restriction $J_(r+1)→J_r$ is flat-locally surjective with kernel $J_1=mu_5$, and $H^2_"flat" (R,mu_5)=0$. Below $h$ take the restrictions.

Twist $C_r ⊕ D_r$ by the resulting torsors under upper triangular shears. The groups obtained are finite locally free by descent. Their subgroups killed by $5^r$ at level $r+1$ are the prescribed twists at level $r$, by restriction of the shear. Choose identifications inducing the chosen identities on the connected subgroup and étale quotient at successive levels. This defines a divisible group, since the required multiplication sequences are exact flat-locally at every finite level. The special fiber is split with its given factors. Indeed over the algebraic closure the twists split uniquely, as the connected factor has no nonidentity points, and the splittings descend.

By #link(katz)[Serre–Tate theory] this gives a lift $E_2$ of $E_0$ over the complete ring. One may work over the Artinian quotients and algebraize using the origin divisor. Apply §12 at level $5^h$. The same coboundary is now a unit multiple of the unramified class times $e_h$. The class is primitive on the model and divisible by $5^h$ in $L'$. If $x=5^h y$ in the free lattice, the class of $y$ in $I$ has order exactly $5^h$ by primitivity.

#pagebreak()

#head[14   /   INTERPRETATION][Restriction of third cohomology of units]
#set text(size:12.41pt)
There is a geometric description of the group $I$ of §4. For the smooth projective model of Theorem A,
#note[$ I ≃ ker (H^3_et (calX,bb(G)_m)[p^infinity] → H^3_et (X,bb(G)_m)[p^infinity]). $]
Indeed for either scheme $Z$, inverse limits in the Kummer sequences give
$ 0 → Br(Z)^hat_p → H^3 (Z,ZZ_p (1)) → T_p H^3_et (Z,bb(G)_m) → 0, $
using the model twist on the model. The first term is finite. These Brauer groups are torsion, and their $p$-torsion is finite by Kummer and finite-level finiteness. Thus their $p$-primary groups have finite corank and finite quotient by their divisible parts. The first term is therefore exactly the torsion in the middle group.

On the model the third cohomology of units is $p$-divisible because $C_(1,r)^4=0$. Its $p$-primary subgroup is thus recovered from its Tate module by tensoring with $D$. On the generic fiber the same construction embeds into the group, by evaluation. The saturation of the resulting map of Tate modules is $L'_fr$ by §2. Elementary divisors now give the formula.

#sub[Realization over number fields]
The growth in §13 also occurs at completions of number fields. To see this, put both elliptic models in short equations with coefficient of $x$ equal to three. This uses a fourth root congruent to one. The canonical lift has algebraic $j$ since it lifts the endomorphisms of $E_0$. In fact one plus Frobenius lifts to an endomorphism of degree seven, so the diagonal modular polynomial of level seven vanishes at $j$. Thus its constant coefficient is algebraic as well.

Take a number field inside $k$ containing this coefficient, the $5^h$-th roots of unity and roots of unity generating the unramified part. Its completion is $k$. Approximate the second constant coefficient in this field with the same reduction. For fixed $h$ the generic $5^h$-torsion, with its specialization map, is unchanged up to isomorphism for sufficiently close approximation. Over a finite Galois splitting field each of the finitely many torsion points continues uniquely in a small disjoint neighborhood by étaleness. Shrink so that addition, Galois action and reduction are preserved. The connected kernel and étale quotient are thereby identified, up to changes of basis by units. This suffices for the coboundary of §12.

#pagebreak()

#head[15   /   BEYOND GOOD REDUCTION][A single lattice for all curves]
#set text(size:12.53pt)
Return to an arbitrary finite extension $k\/Q_p$ and a projective K3 surface $X\/k$. There is no longer a reduction hypothesis. Write
$ P_e=brace.l x in H^1 (k,M') : x_Q in H^1_e (k,V_(M')) brace.r. $
Let $N_r$ be the kernel of restriction from $H^3 (X,mu_(p^r)^(⊗2))$ to $k(X)$, and $N$ its direct limit inside $H^1 (k,D_M)$ by Hochschild–Serre.

#note[*Theorem B.* There is a finite-index submodule $B_0 subset P_e$ whose reductions restrict to zero on every proper closed reduced subscheme of $X$ at every level. Moreover,
$ N\/(N ∩ H_g^1 (k,D_M)) ↪ (P_e\/B_0)^vee. $
In particular the maximal divisible subgroup of $N$ lies in the propagated geometric condition.]

Rational vanishing on each curve separately would not give the assertion. We construct the same integral map for the model and every closed subscheme. The comparison input is #link(nnz)[Nekovář–Nizioł] (NN).

#sub[An integral boundary before taking periods]
On arithmetic pairs $(U,calU)$ in #link(nnz+"#page=11")[NN, §2.3] take the presheaf of complexes
$ calF_"pre" (U,calU)=R lim_(arrow.l r) R Gamma(calU\/p^r,calO). $
Here $calU$ is proper flat and reduced, with dense open $U$ on the generic fiber. Let $calF$ be its derived $h$-sheafification. Arithmetic pairs and semistable pairs are bases for the same site. On the semistable basis let $J→A_0$ denote the map of completed absolute log crystalline complexes from the first divided power ideal to the full complex. Its cofiber is the displayed presheaf on that basis. At each level this is the crystalline quotient by the defining ideal, giving the structure sheaf of the reduction. See also #link(nnz+"#page=10")[NN, (13)] at filtration one. Use each semistable pair over its own constant field. Take the derived inverse limit on pairs first.

#pagebreak()

#head[16   /   PERIODS][An integral map with controlled normalization]
#set text(size:12.19pt)
Use the same symbols for the sheafified crystalline complexes. By #link(nnz+"#page=25")[NN, (32)] and #link(nnz+"#page=32")[§3.3, Remark 3.13], the undivided sheaf is
$ calS(1)=fib(J →^(p-phi) A_0). $
This arrow factors as the inclusion followed by $p-phi$ on $A_0$. The triangle of fibers of a composite gives $calF[-1]→calS(1)$. After inverting $p$, the normalized presentation uses $1-phi\/p$. The comparison divides the target crystalline component by $p$ and leaves the quotient component unchanged. Thus this is precisely the de Rham boundary up to sign.

To identify its source, generic restriction on pairs maps the completed coherent complex after inverting $p$ to coherent cohomology of the generic compactification by formal functions. On the semistable basis this is the filtration-one quotient comparison in #link(nnz+"#page=26")[NN, §3.2]. The resulting map to the sheaf of de Rham complexes modulo $Fil^1$ can also be formed on all pairs using the generic compactification, followed by sheafification. Indeed the presheaf of coherent complexes on geometric pairs restricts on normal crossing pairs to that quotient. Consequently the map from the model of smooth proper $X$ identifies rationally with the canonical map from $H^2 (X,calO_X)$ by #link(nnz+"#page=32")[NN, Proposition 3.14].

#sub[The finite period maps]
Reduce the completed sheaf to the finite undivided sheaves. Follow the arrows of #link(nnz+"#page=49")[NN, §4.2] before rationalization. Pull back to derived continuous Galois invariants of geometric sections, apply the compatible geometric maps $beta_r$ of #link(nnz+"#page=45")[NN, Corollary 4.5 and the following construction], and use étale Hochschild–Serre. The first arrow is the natural descent map at finite level, formed by base change over finite extensions and passage to geometric sections with discrete Galois action. Only a map is needed.

The target lattice is $d^(-1) ZZ_p (1)$ with $d=2$ for $p=2$ and $d=1$ otherwise. Multiply by $d$. After passage to the limit this integral map rationalizes to $d p$ times the NN period map by its definition. Neither a finite-level comparison isomorphism for the undivided cone nor interchange of sheafification and completion is used.

#pagebreak()

#head[17   /   CONIVEAU][Why one index suffices at every level]
#set text(size:12.41pt)
Take any proper flat integral model, for example the projective closure. By §§15–16 we have a natural composite
$ H^2 (calX,calO) → H^3 (X_h,calS(1)) → H^3_et (X,ZZ_p (1)) ≃ H^1 (k,M'). $
Take $B_0$ to be its image. Formal functions supplies the first source and coherent base change identifies its rationalization with $H^2 (X,calO_X)$. By #link(nnz+"#page=53")[NN, Proposition 4.13] and Hodge degeneration, the rational image is the image of the Bloch–Kato exponential, hence exactly $H^1_e (k,V_(M'))$. This proves the finite index.

For a reduced closed subscheme $Z⊊X$, take its reduced closure. It is flat with fibers of dimension at most one. Its degree-two coherent cohomology vanishes by formal functions and cohomological dimension on all the thickenings. The finite groups in degree one have vanishing derived inverse limit. By functoriality on arithmetic pairs the map to every finite étale level on $Z$ is zero.

Every member of $N_r$ comes by localization from a class supported on some such $Z$, by continuity at the generic point. The cup product with support factors through restriction of the other factor to $Z$ by the projection formula. This works for singular supports as well. Therefore $B_0$ kills $N_r$ at every level under the local Tate pairing. Indeed the geometric trace of the product in degree six is precisely that pairing on the degree-three edges by multiplicativity of Hochschild–Serre.

Finally $P_e$ is the exact annihilator of the discrete geometric condition. This follows from rational $e,g$ orthogonality by testing all $p$-power denominators, followed by local duality for compact and discrete coefficients. Restricting the pairing to $P_e$ proves Theorem B. #endproof

#sub[Relation to the regulator criterion]
For K3 surfaces this supplies the inclusion of #link(sst+"#page=23")[Saito–Sato, Lemma 3.5.2] also at two and three. For a number field use their localization argument. Away from $p$ the quotient by the rational image at any finite place is finite. The criterion for finiteness of $CH^2 (X)[p^infinity]$ in their Theorem 3.1.1 still requires their regulator hypothesis $"H1"^*$. Their H0 is automatic by vanishing of geometric degree three.

#pagebreak()

#head[18   /   THE GLOBAL QUESTION][A rank identity on a fixed model]
#set text(size:12.34pt)
Now let $K$ be a number field, $S$ a finite set of finite places and $calX$ a smooth projective K3 model over $calO_(K,S)$ with generic fiber $X$. Let $F=K(X)$, and write $M,M'$ for the corresponding global lattices. Put
$ Delta=Pic(Xb), quad W=(Delta⊗Q_p)^perp subset V_(M'), quad U=W^* (1). $
Use the rational orthogonal splitting $V_M=(Delta⊗Q_p (1))⊕U$. Write $S_p$ for the places of $S$ dividing $p$. Define $calG$ on $U$ and $calE$ on $W$ by the following dual conditions, with the usual rational convention at infinity.
#table(columns:(2fr,1.1fr,1.1fr),stroke:thin,align:(left,center,center),inset:5pt,
 th[Finite places],th[$calG$],th[$calE$],
 [Outside $S$],[finite],[finite],
 [In $S_p$],[$g$],[$e$],
 [In $S$ away from $p$],[all],[zero])
#v(4pt)
Put $J=lim_(arrow.l r) CH^2 (calX,1)\/p^r$, $C=CH^2 (calX)[p^infinity]$ and $L_3=lim_(arrow.l r) H^3 (calX,calT_r (2))$. Let $R_3$ be its restriction image in
$ L_F=lim_(arrow.l r) H^3 (F,mu_(p^r)^(⊗2)). $
Let $j$ be the dimension of the projection of $J[1\/p]$ to the $U$ component of the global edge. Write $R_g$ for the image of $calG$ in $L_F [1\/p]$ using §19, and put
$ s_0=[K:Q](dim U-1)-sum_(v|infinity) h^0 (K_v,U). $
Here $h^0$ means invariant dimension. For $v|p$ put $d_v=dim_(Q_p) D_cris (W_v)^(phi=1)$.

#note[*Theorem C.* At every prime, including two,
$ j+corank C+dim R_g=dim calG $
$ = s_0+dim calE + sum_(v in S∖S_p) h^0 (K_v,W) + sum_(v in S_p) d_v. $]

#pagebreak()

#head[19   /   COMPARISON WITH SELMER GROUPS][Which conditions come from the model]
#set text(size:12.46pt)
Write $H^1_(f,S)$ for the finite group condition relaxed at all places of $S$. Rationally the edge identifies
$ L_3 [1\/p] ≃ H^1_(f,S) (K,V_M). $
Indeed first invert every prime above $p$. Smooth proper base change and Leray give the global first cohomology unramified outside the enlarged set and infinity. The geometric odd groups vanish. The base terms in degrees three and four vanish rationally by the cohomological dimension bound with real-place corrections. At two the latter groups have bounded exponent. The same argument on the field gives compatibility of the edges. No rational point is required.

For each removed good place over $p$, degree-three support vanishes by §3. The local integral image on the completed base is the preimage of the finite condition. Support cohomology agrees with that calculation by excision and completion. For clarity, on the strict local rings along the fiber the reductions modulo $p^a$ agree for every $a$. The generic nearby complexes agree by the henselian completion theorem of #link(bm+"#page=50")[Bhatt–Mathew, Theorem 6.11]. The residue arrows agree on symbols with unchanged uniformizer and special fiber. This compares the defining triangles and the support complexes, as in #link(urlur+"#page=5")[UR, §5]. Localization proves the assertion.

#sub[The old component]
The full summand $H^1_(f,S) (K,Delta⊗Q_p (1))$ is supplied by $J[1\/p]$. Pass to a finite Galois field trivializing $Delta$. There, the old classes are products of divisors and $S$-units by Kummer theory and finiteness of the ideal class group. The local finite condition on the Tate line is given by units, also over $p$. At places outside $S$ the extension can be taken unramified because inertia acts trivially on the Picard lattice. Over the splitting field a fixed multiple of every basis element is represented by a divisor by Brauer descent. Take closures on the smooth model and multiply by units. Transfer and division by the extension degree prove the claim over $K$. The edge of a product is the Kummer class times the geometric divisor class by multiplicativity.

#pagebreak()

#head[20   /   SEPARATING THE TWO IMAGES][The proof of Theorem C]
#set text(size:12.31pt)
The model coniveau sequence gives
$ 0 → J → ker(L_3→L_F) → T_p C → 0. $
Indeed at level $n=p^r$ the outside terms are $CH^2 (calX,1)\/n$ and $C[n]$, by #link(sst+"#page=29")[Saito–Sato, Lemma 4.2.3] and the Gersten row. Use their degree-one convention for the higher Chow group. All terms are finite by finiteness of model cohomology, cf. #link(urlur+"#page=6")[UR, §6]. Reduction acts by multiplication by $p$ on the last term. In particular $C$ is cofinitely generated.

Every compatible element of this kernel has localization at each $v in S_p$ inside the rational $g$ condition after inverting $p$. At every level its generic restriction is supported on a proper closed set, also after local base change. Pair it with the fixed $B_0$ of Theorem B. Vanishing at all levels forces zero integral pairing, so rational $e,g$ duality applies. Thus the whole rational kernel lies in the sum of the old part and $calG$. The old part belongs to $J[1\/p]$ by §19. Taking dimensions proves the first equality.

#sub[The Euler characteristic]
Both global invariant spaces vanish by the divisor Tate theorem for K3 surfaces and weights. By the rational Greenberg–Wiles formula the baseline difference for finite conditions is $s_0$. At $p$ the tangent dimension of $U$ is $[K_v:Q_p](dim U-1)$ by the K3 Hodge numbers. At other finite places the unramified dimension equals the invariant dimension. Relaxing away from $p$ costs $h^0 (K_v,W)$ per place by local duality. Replacing $f$ by $g$ at $v in S_p$ costs $dim H_f^1 (K_v,W)\/H_e^1 (K_v,W)=d_v$ by #link(bk)[Bloch–Kato, §3]. Real-place torsion has rank zero. This proves the second equality. #endproof

In particular
$ R_3 [1\/p]\/R_g ≃ im(H^1_(f,S) (K,U) → ⨁_(v in S_p) H^1 (K_v,U)\/H_g^1 (K_v,U)). $
The quotient is forced by the local conditions. The part $R_g$ still requires a global argument.

#pagebreak()

#head[21   /   AN INTEGRAL CONSEQUENCE][Bounding a saturation index]
#set text(size:12.51pt)
The local lattices also bound an integral error in the cycle map. Put
$ T=⨁_(v in S_p) Hom_(ZZ_p) (B_(0,v),ZZ_p), $
where each $B_(0,v)$ is constructed on the full local cohomology in §17. Let $lambda:L_3→T$ evaluate the local edges against these modules by Tate duality. Put $Lambda=im lambda$. Saturations are taken inside $L_F$ and $T$, respectively. The module $L_F$ is torsion free. Indeed Merkurjev–Suslin in degree two identifies it with the Tate module of the discrete degree-three field group, as in #link(urlur+"#page=15")[UR, §15].

#note[*Proposition.* Writing $R_g^0=R_3 ∩ R_g$ inside $L_F [1\/p]$, there is an exact sequence
$ 0→(R_3^"sat" ∩ R_g)\/R_g^0 → R_3^"sat"\/R_3 → Lambda^"sat"\/Lambda . $
In particular if $calG=0$, the kernel of the cycle class map on $C$ embeds into $Lambda^"sat"\/Lambda$. It vanishes when $S_p$ is empty in this case.]

Indeed $lambda$ factors through $R_3$ by §20. If $x in R_3^"sat"$ and $p^r x$ comes from $y in L_3$, then $y$ restricts to zero over the function field at level $p^r$. Theorem B gives $lambda(y) in p^r T$. Thus evaluation extends integrally to $R_3^"sat"$ by division. Its rational kernel on $R_3 [1\/p]$ is $R_g$, by the spanning statement of Theorem B and the fact that the old summand lies in the kernel of field restriction. Subtraction of integral representatives in $R_3$ gives exactness.

When $calG=0$, Theorem C gives finiteness of $C$. By #link(urlur+"#page=23")[UR, Theorem D], the kernel of the cycle map to integral degree four is then $R_3^"sat"\/R_3$. This gives the assertion. #endproof

#small[The right hand arrow need not be surjective by this argument. Enlarging the model lattice used in §17 can improve the bound only if the all-level annihilation property is retained.]

#pagebreak()

#head[22   /   AN APPLICATION IN RANK NINETEEN][A fixed set of omitted fibers]
#set text(size:12.44pt)
Assume $K$ totally real, $rank Delta=19$ and the determinant of the transcendental representation totally even. Index the representations by their coefficient prime $ell$. For each $v in S$ of residue characteristic $q$, suppose
$ H^0 (K_v,W_ell)=0 quad "for some" quad ell≠q. $
Take as additional inputs the two Selmer vanishings of the research draft #link(ort)[Orthogonal, §§17–18],
$ H_f^1 (K,W_ell)=0 quad "for all" ell, quad H_f^1 (K,D_(U_ell))=0 quad "for all large" ell. $
Here the discrete representation uses the quotient lattice in degree two, and only large primes matter for its definition. We separate these inputs to make the dependence on that draft explicit.

#note[*Corollary under these inputs.* The entire torsion subgroup of $CH^2 (calX)$ is finite. At each $p$ with $S_p$ empty its $p$-primary cycle map to integral degree four is injective. At every prime the projection of completed higher cycles to $U_p$ has rank zero.]

We justify the local uniformity needed here. Fix $v$. Over a finite Galois extension of $K_v$, fix the Picard group, the spin lift and a semistable Kuga–Satake variety. Use the full regular Clifford module of the primitive lattice, as in #link(cp+"#page=13")[Madapusi Pera, §3 and Proposition 4.6] and #link(ort+"#page=8")[Orthogonal, §§8–9]. The right action and grading are preserved. Conjugation on left multiplication by primitive vectors gives their cohomological action. This description works rationally and integrally away from a fixed finite set.

#sub[Potentially good Kuga–Satake reduction]
If the abelian variety has good reduction over the extension, the Weil–Deligne inertia actions factor through one finite quotient, with zero monodromy. This includes the coefficient $q$ by crystalline comparison. By #link(och)[Ochiai, Theorems 2.4 and 3.1], traces of inertia elements times nonnegative Frobenius powers on $W_ell$ are independent of $ell$. Indeed remove degrees zero and four from the alternating trace, twist, and subtract the Picard representation.

#pagebreak()

#head[23   /   THE LOCAL CHECK][Inertia and the final descent]
#set text(size:12.19pt)
Averaging over that quotient and using Newton identities gives one Frobenius polynomial on inertia invariants. Its value at one is nonzero by hypothesis. This excludes invariants at every $ell≠q$ and also gives $d_v=0$ at $q$ since crystalline fixed vectors give Weil fixed vectors. For large $ell$ averaging is integral, so the residual invariants also vanish.

#sub[Positive toric rank]
Over the chosen extension, monodromy on abelian degree one is nonzero by the good reduction criteria of Néron–Ogg–Shafarevich and #link(ci+"#page=4")[Coleman–Iovita]. If monodromy vanished on primitive vectors, the abelian operator would commute with the generating left multiplications and with the right action. It would be an even central multiplier, hence scalar and therefore zero. The same argument applies after semistable comparison using its tensor structure, or after scalar extension to the period ring. Thus monodromy is nonzero on $W$, since the divisor part is fixed.

For large $ell≠q$ inertia also acts nontrivially modulo $ell$. If the toric rank is $t>0$ and the abelian dimension is $g$, integral points fixed by inertia on $ell$-torsion inject by reduction into a group of dimension $2g-t$ after excluding component primes. The formal kernel has no such torsion. A unipotent even central multiplier is trivial, so the residual action on $W$ is nontrivial as well.

In dimension three a nonzero orthogonal nilpotent has one block. This applies also to the logarithm of residual tame inertia for large $ell$. Frobenius conjugates the operator by $Q^(±1)$, where $Q$ is the enlarged residue cardinality. The middle graded line is self-dual, so the eigenvalue on the kernel line is $±Q^(±1)$. This excludes fixed vectors over the extension, including in the residual case after finitely many exclusions. At $q$ we exclude Weil fixed vectors killed by monodromy, which suffices for $d_v=0$.

#sub[Conclusion]
At a real place $U$ has two invariants, so $s_0=0$. Theorem C and §21 give the primewise claims. For large $ell$ the compact dual finite condition at each omitted place is zero by residual vanishing and the unramified dimension formula. Thus relaxing the discrete condition adds nothing. Apply #link(urlzc+"#page=30")[ZC, §§30–33] with the Picard splitting field of §19, excluding multiples used there. Its ideal class term vanishes for large $ell$, as does its remaining term by the discrete Selmer input. #endproof

#pagebreak()

#head[24   /   THE GOOD FACTORS][What enters a leading term comparison]
#set text(size:12.35pt)
For a number field $K$ and the fixed model of §18 write $p_v$ for the rational prime under a finite place $v$, and $delta_v$ for the $ZZ_(p_v)$-length of the local differentials. At every $v ∉ S$ compute $u_v$ for the full middle lattice at coefficient prime $p_v$ as in §2. Use $B_v$ and $I_v$ as in §§4 and 14. Let $d_K$ denote the absolute discriminant of $K$.

#note[*Corollary.* The following products have finite support.
$ product_(v ∉ S) p_v^(u_v)
= frac(product_(v in S) p_v^(delta_v), abs(d_K))
  product_(v ∉ S) abs(B_v) abs(I_v). $]

Indeed §10 gives $a_v=0$ at every odd unramified place of good reduction. Apply Theorem A at the remaining good places and use the discriminant formula $abs(d_K)=product_(v " finite") p_v^(delta_v)$. The residue degree is already included in $delta_v$. This argument requires none of the rank-nineteen hypotheses.

For example, for Pagano’s surface over $Q$ with $S$ the set of bad primes the product is exactly two. In the family of §14 the product after removal of the different contribution is divisible by arbitrarily large powers of five when the distinguished place is retained. To choose such a model, spread the two smooth elliptic equations out, retaining that place, and invert two before forming the Kummer resolution.

#sub[What is still missing]
This computes one specified collection of local factors in inverse exponential coordinates. It does not include the missing fibers, the archimedean comparison or a global regulator. Even the rational equality in Theorem C does not determine the field image $R_g$ or an integral regulator index. For a transcendental quotient the étale and de Rham lattices must also be compared with the full ones. The occurrence of the kernel in §14 rules out replacing the good-place correction in this convention by the order of $B_v$ alone.

#small[References are linked at the steps where they are used. The file #raw("check_coniveau.py") independently tests the explicit five-adic computation. It does not verify the comparison theorems.]

#pagebreak()

#head[25   /   INTEGRAL DESCENT][From the model to the compact determinant]
#set text(size:12.38pt)
Let $calX$ be the smooth projective K3 model of §18 over $calO_(K,S)$. We now keep the full lattice $M$, including divisors. We give a formula for the arithmetic side of a leading term comparison in terms of the model and the places omitted from it. The formula allows a nonsplit Picard lattice and includes the real places at two.

#note[*Main identity, preview.* Subject to the rational spanning conditions made precise in §§31–32, the exponent of the compact determinant is
$ E_p=b_4+theta-alpha-h+epsilon_infinity
       -sum_(v in T) delta_v + sum_(v in S) (u_v-tau'_v). $
Here $T$ consists of the places above $p$ retained on the model, and the de Rham basis is locally integral at the places of $T$.]

The terms $b_4$ and $alpha$ are a torsion length in degree four and a basis index in degree three on $calX$. The determinant $theta$ measures the localizations of auxiliary classes at the omitted places. The term $h$ is a subgroup length in the arithmetic Brauer group modulo constants. The remaining terms are local. The numbers $a_v$ of Theorem A can be nonzero and unbounded as the field varies. They cancel against the change from the discrete finite condition to the model condition.

#sub[Three forms of the answer]
The comparison of finite groups in §§26–30 has no Selmer rank assumption. The integer $E_p$ is defined after choosing bases in §31. Section 34 gives a finite-level test for the required ranks. Sections 35–37 give the alternative using higher cycles and the restriction to the function field. Sections 38–42 explain the relation with a real regulator.

We use $ell(A)$ for length over $ZZ_p$, $A_fr$ for the quotient of a finite type compact module by its torsion, and $ct(B)=B\/B_Div$ for a cofinitely generated discrete group. Here $ell$ always denotes length. Every determinant of a lattice inclusion is valued positively for a proper sublattice.

#pagebreak()

#head[26   /   COMPACT AND DISCRETE CONDITIONS][Two local conditions on the same surface]
#set text(size:12.22pt)
Fix $p$. Use the Galois group $G$ unramified outside $S ∪ T$ and infinity. Put $D=Q_p\/ZZ_p$. Write
$ P=H_f^1 (K,M), quad P'=H_f^1 (K,M'), quad
 P^dsh=H^1_(f,S) (K,M). $
At finite places use the integral preimages $L_v,L'_v$ of the rational finite conditions. At infinity the compact groups allow all of $H^1$. The superscript opens every place in $S$. Denote the discrete finite Selmer group on $D_M$ by $E$, with the rational images at finite places and zero at infinity. Outside our fixed set the discrete condition is unramified. Indeed on unramified cohomology the rational Frobenius coinvariants surject onto the discrete coinvariants.

Define $E^dsh$ on $D_M$ allowing all classes at $S$ and infinity. At $v in T$ impose the image of discrete model cohomology in degree three with twist two. Set
$ A_v=(C_(2,v)^4)_tor, quad B_v'=C_(1,v)^3 subset L'_v $
in the notation of §§2–4. Then the local condition at $v in T$ is the exact annihilator of $B_v'$ in $H^1 (K_v,D_M)$. This follows from finite-level orthogonality in §4 by taking the direct limit. Indeed annihilation by $B_v'$ tests any representative at a finite level since all twist-one classes lift. Its quotient by the propagated finite condition is dual to $L'_v\/B_v'$, of length $a_v$.

#sub[The global change of conditions]
Let $Q$ be the sum of the local quotients for $E⊂E^dsh$. Local duality gives
$ Q^vee=⨁_(v in S) L'_v ⊕ ⨁_(v in T) L'_v\/B_v' ⊕ ⨁_(v " real") H^1 (K_v,M'). $
Let $rho:P'→Q^vee$ be localization followed by these projections. With $N=(coker rho)^vee$, Poitou–Tate gives
#note[$ 0 → E → E^dsh → N → 0. $]
The archimedean groups here are ordinary degree-one groups, which agree with the positive-degree Tate groups.

#pagebreak()

#head[27   /   LOCALIZATION][The index on the free quotient]
#set text(size:12.12pt)
For the comparison in §26, at level $n=p^r$ take the preimages of the discrete conditions in local $H^1 (M\/n)$. Their orthogonal complements are reductions of the compact annihilators. Indeed the transpose of the coefficient map to discrete cohomology is reduction on compact cohomology. A character of a subgroup of a discrete group extends to the group because $D$ is divisible. This also applies to the possibly nonsaturated $B_v'$. Apply #link(pt+"#page=23")[Česnavičius, Theorem 6.2] at finite levels and pass to the limit. The inverse limit of the compact finite conditions recovers the closed local subgroups. For $E$ these annihilators give $P'$ globally.

Put
$ H=⨁_(v in S) H^1 (K_v,M)\/L_v, quad lambda:P^dsh→H, $
$ i=ell((im lambda)^sat \/ im lambda). $
Here $H$ is free. There are canonical identifications
$ T_p E=P_fr, quad T_p E^dsh=(P^dsh)_fr, quad T_p Q=H. $
To see these, first work without the local conditions. The coefficient sequence for $G$ identifies $T_p H^1 (G,D_M)$ with $H^1 (G,M)_fr$, since $H^2 (G,M)$ has finite torsion. The local analogues hold as well. The Tate modules of rational images are the saturated lattices in the corresponding rational subspaces. The additional finite quotients at good places in $T$ and at infinity do not change Tate modules. Taking kernels proves the assertions.

#note[*Comparison.* There is a natural exact sequence
$ 0→(im lambda)^sat \/im lambda → ct(E) → ct(E^dsh) → ct(N) → 0. $]
Indeed $T_p N$ is saturated in $H$ since the quotient embeds into $T_p (Q\/N)$. The divisible subgroup of $E^dsh$ surjects onto that of $N$ by finite corank. Thus $T_p N$ is precisely the saturation of $im lambda$. Tensoring the Tate modules with $D$ shows that the kernel on divisible parts, modulo $E_Div$, is the displayed saturation quotient. Taking quotients in §26 proves the sequence.

#pagebreak()

#head[28   /   THE REAL PLACES][Recovering the model edge]
#set text(size:12.03pt)
Write $L_3$ as in §18 and set
$ Z=H^3 (calX,calT_infinity (2)), quad
 B_4=(lim_(arrow.l r) H^4 (calX,calT_r (2)))_tor, quad b_4=ell(B_4). $
The coefficient sequence gives $ct(Z)=B_4$. Define
$ R_infinity=⨁_(v " real") H^4 (K_v,ZZ_p (2)), quad r_infinity=ell(R_infinity). $
This length counts real places at two and is zero otherwise. Let $d:P^dsh→R_infinity$ be the restriction of the Leray differential $d_3^(1,2)$ on the open model over $U=Sp calO_(K,S∪T)$.

#note[*Model comparison.* The integral edge identifies $L_3=ker d$ and there is an exact sequence
$ 0 → coker d → B_4 → ct(E^dsh) → 0. $]

First invert all places above $p$. On $U$, cohomology in degree three of $ZZ_p (2)$ is zero and in degree four it equals $R_infinity$. Indeed for finite coefficients localization at infinity is injective in degree three and bijective in higher degrees by #link(pt+"#page=18")[Česnavičius, Lemma 4.4 and its proof]. At two the real degree-three groups have zero reduction maps and degree four has isomorphic transitions. The Bockstein identifies $H^3 (U,D(2))$ with $R_infinity$ and $H^4 (U,D(2))=0$.

The Leray rows of the smooth proper open model therefore give the integral kernel assertion before the conditions at $T$ and a surjection in discrete degree three to $H^1 (G,D_M)$. Its kernel is the base term modulo the discrete differential from $H^0 (G,D_M)$. To restore $T$ use localization and support comparison as in §19. Degree-three support vanishes at every level by §3. A class extends precisely if each local class extends, since its boundary lies in the direct sum of the local support groups. The discrete base term restricts to zero at these local fields. This gives $L_3=ker d$ and the surjection $Z→E^dsh$.

#pagebreak()

#head[29   /   THE TRANSGRESSION][Removing the divisible image]
#set text(size:12.1pt)
Here is the compatibility needed to identify the kernel after passage to finite quotients. For the open family $pi$ the truncation triangle has terms
$ ZZ_p (2) → tau_(≤2) R pi_* ZZ_p (2) → M[-2] →^kappa ZZ_p (2)[1]. $
It computes degree three on taking global sections, since the next geometric row is degree four. The geometric groups are free, so derived change of coefficients commutes with this truncation. The connecting map is the stated transgression. Bockstein compatibility gives
$ beta d_3^D=±d_3 beta_M. $
Since $V_M^G=0$, the coefficient boundary $beta_M$ takes global degree-zero discrete classes onto $H^1 (G,M)_tor$, contained in $P^dsh$. Thus the edge kernel in $Z$ is
$ R_infinity\/d((P^dsh)_tor). $

Its intersection with $Z_Div$ is the subgroup $d(P^dsh)\/d((P^dsh)_tor)$. Indeed rational model degree three identifies with $P^dsh [1\/p]$. Its image in discrete cohomology has zero edge precisely when that rational edge comes from an integral class $x in P^dsh$. This last assertion uses saturation of the defining local conditions. In the cone computing the triangle a rational lift is represented by $(b,x)$ with $partial b=±kappa(x)$, using integral representatives for $x$. Reduction modulo integral cochains leaves the base class of $b$, whose Bockstein is $±d(x)$. This computation can equally be made after replacing all complexes by torsion-free resolutions. Dividing out proves the model comparison of §28. #endproof

#sub[The local real differential]
At a real point the section makes the differential zero. At a real place without a point it is locally onto at two. Indeed the compact complex surface modulo conjugation is then an oriented closed four-manifold, with torsion-free top integral cohomology. Use #link(bw+"#page=24")[Benoist–Wittenberg, Proposition 1.10 and Remarks 1.11]. Thus the finite last filtration piece in degree four is zero. The only possible incoming map to $(4,0)$ is $d_3^(1,2)$. Local surjectivity need not be used to infer any global surjectivity.

#pagebreak()

#head[30   /   THE FINITE GROUP IDENTITY][An arithmetic Brauer subgroup]
#set text(size:12.08pt)
Put $w=ell(coker d)$. Combining §§27–29 gives, without a rank assumption,
$ ell ct(E)=b_4-w+i-ell((coker rho)_tor). $
For the rest of the determinant calculation suppose $P'$ is finite. Write $beta=ell(P')$, $h=ell(ker rho)$, $tau'_v=ell((L'_v)_tor)$ and $e'_infinity=sum_(v " real") ell H^1 (K_v,M')$. The image of $rho$ then lies in the torsion of $Q^vee$, so
#note[$ ell ct(E)-beta=b_4-w+i-h-e'_infinity-sum_(v in S) tau'_v-sum_(v in T) a_v. $]
The last sum includes the index on free quotients found in §§12–14.

#sub[Meaning of the term h]
Put $overline(B)(X)=Br(X)\/im Br(K)$ and use the analogous convention locally. Then $P'≃overline(B)(X)[p^infinity]$. In this group $ker rho$ is characterized by three tests.
+ At each $v in S$ the image belongs to the divisible part of $overline(B)(X_v)[p^infinity]$.
+ At each $v in T$ the image extends to the local model modulo constants.
+ At each real place its image in $ct(overline(B)(X_v)[p^infinity])$ vanishes.

Indeed Hochschild–Serre for $D(1)$ maps degree two onto the invariants of $D_(M')$ with kernel the image of field degree two. Geometric degree one vanishes and field degree three is zero, including the sign module at real places. After quotient by constants, Kummer further divides by the image of $Pic(X)⊗D$. This is the full divisible subgroup of the invariant group by the divisor Tate theorem and finite-index descent of invariant divisor classes. The result is $H^1 (K,M')_tor$ by Bockstein. These torsion classes are unramified outside the fixed set by torsion freeness on inertia.

Locally the same comparison divides by a possibly smaller image of divisors. Removing the entire divisible subgroup gives $H^1 (K_v,M')_tor$. At $v in T$ the quotient by the model and constant images is exactly the image of this torsion in $L'_v\/B_v'$ by §4. These descriptions give the three tests.

#pagebreak()

#head[31   /   THE DETERMINANT LINE][The full middle cohomology]
#set text(size:11.9pt)
Keep $P'$ finite. Put $C_0=H^0 (K,M')$, and take top wedges $c,b$ of bases of $C_0$ and the integral Betti invariants $B^+$ after restriction of scalars. Choose a de Rham wedge $t_0$ in the tangent quotient $t=⨁_(v|p)t_v$ over $Q_p$ and a tuple $z$ in $P$ giving a rational basis. Use ordinary cochains at infinity and the direct compact determinant, as in the comparison of #link(fm+"#page=56")[Flach–Morin, §§5.22–5.25]. Define $E_p$ to be the valuation relative to $det R Gamma_c (G,M)$ of the image of
$ (⋀ z)^(-1) ⊗ c ⊗ b^(-1) ⊗ t_0 $
in $det^(-1) P_Q ⊗ det C_(0,Q) ⊗ det^(-1) B_Q^+ ⊗ det t$. A subscript $Q$ here denotes extension to $Q_p$.

For precision, take the local complex $F_v$ through degree one retaining exactly $L_v$ in degree one. Use all of degree one at infinity. Let $R_f$ be the fiber of global cochains plus these local complexes mapping by differences to local cochains, over $S,T$ and infinity. It fits in
$ R Gamma_c (G,M) → R_f → ⨁_v F_v → R Gamma_c (G,M)[1]. $
Rationally use the two-term finite complexes. At a finite place away from $p$ these use $1-Frob$ on inertia invariants. At $p$ use $(1-phi,"can")$ from the crystalline module to itself plus the tangent space. Cancel paired vector spaces by the identity, retaining the Euler factors. Write $u_v$ for the valuation of the image of the local tangent wedge in $det^(-1) F_v$. Take wedge one away from $p$. At infinity use the integral Betti comparison.

The cohomology of $R_f$ is in degrees one through three. Write it $P,Y,J_c$. The assertion follows from the triangle, the invariant terms and #link(pt+"#page=22")[Poitou–Tate]. For degrees two and three ordinary compact cohomology agrees with its version using complete Tate cochains since the real comparison is surjective in degree zero and bijective in positive degrees.

#pagebreak()

#head[32   /   THE CANCELLATION][Computing the compact exponent]
#set text(size:11.62pt)
Duality gives $Y^vee=H_f^1 (K,D_(M'))$ by taking the annihilators of the $L_v$, and $J_c^vee=(D_(M'))^G$. The first group is finite since its Tate module is $P'_fr=0$. The coefficient sequence gives
$ 0→(P')^vee→J_c→C_0^*→0. $
This explains the positive wedge of $C_0$. In addition $ell(Y)=ell ct(E)$. To check this last step, use the finite Selmer group $S_n$ on $M\/n$ with the reductions of $L_v$ for $n=p^r$. Then
$ 0→P\/n→S_n→Y[n]→0, quad
 0→H^0 (G,D_M)\/n→S_n→E[n]→0. $
For the first sequence take derived reduction of $R_f$. The local complexes retain all degree-zero invariants after reduction since the degree-one conditions contain torsion. The second sequence uses that the finite local conditions are also the preimages of the discrete conditions. If a discrete image lifts to a rational finite class $y$, then $n y$ lifts integrally to $L_v$ by saturation. Subtract its reduction. The remaining coefficient kernel is the image of integral torsion. At infinity the discrete condition is zero and all compact classes are torsion. As $H^0 (G,D_M)≃P_tor$ and $T_p E=P_fr$, comparison for large $r$ gives the claim.

#sub[An integral marking]
Assume now $z$ lies in $L_3 ∩ P$. Add a tuple $gamma$ in $L_3$ whose images under $lambda$ are a rational basis of $H$. This is possible by rational Poitou–Tate since $P'$ is finite. Define
$ theta=ell(H\/⟨ lambda(gamma) ⟩), quad
 alpha=ell(L_3\/⟨ z,gamma ⟩). $
The finite exponent from §31 is
$ E_p=sum_(v in S∪T) u_v+e_infinity+ell ct(E)-beta-ell(P\/⟨ z ⟩), $
where $e_infinity=sum_(v " real") ell H^1 (K_v,M)$. Torsion of length $a$ in degree $j$ contributes $(-1)^(j+1) a$ to the lattice exponent and $(-1)^j a$ to the valuation of a rational basis relative to it. The inverse wedge of $z$ further subtracts its free index. With the torsion of $P$ this gives the last term. The inverse local determinants at infinity add $e_infinity$.

#pagebreak()

#head[33   /   THE MODEL FORMULA][Only the omitted local factors remain]
#set text(size:12.05pt)
The exact sequence for $lambda$ and the integral edge give
$ alpha+r_infinity-w=ell(P\/⟨ z ⟩)+theta-i. $
Indeed both sides measure the index of the augmented tuple in $P^dsh$. The real term on the left comes from $P^dsh\/L_3$. This term is essential when the integral transgression is nonzero.

#note[*Theorem D.* With the hypotheses of §§31–32 and the integral tangent bases at $T$,
$ E_p=b_4+theta-alpha-h+epsilon_infinity
       -sum_(v in T) delta_v + sum_(v in S) (u_v-tau'_v), $
where $epsilon_infinity=e_infinity-e'_infinity-r_infinity$.]
Substitute §30 into §32 and apply the index equality. At $T$ the term $u_v-a_v$ is $-delta_v$ by Theorem A. This proves the formula. #endproof

At a real place over two, the difference of degree-one lengths is the negative eigenspace rank of $M$ minus its positive rank. In fact the two periodic cohomology formulas subtract the same index of the sum of the integral eigensublattices. Subtract one more for $r_infinity$. At odd primes $epsilon_infinity=0$. The formula has no real solvability assumption.

#sub[Choice of bases]
If the prescribed $z$ is rational, choose an invertible matrix $A$ such that $z A$ has integral model lifts and add $v_p det A$ to the exponent computed with these lifts. If $c,b,t_0$ are changed by matrices, add their determinant valuations with signs $+,-,+$, respectively. These rules apply to a single rational de Rham basis used over all primes even if its local lattices differ from the model ones. At the omitted places above $p$, the chosen tangent bases already enter $u_v$.

#small[The term $b_4$ is the torsion length on the whole arithmetic model. Cancellation removes the separate local terms $a_v$. It does not permit replacing $b_4$ by a torsion length computed after deleting the coefficient fibers.]

#pagebreak()

#head[34   /   A FINITE CERTIFICATE][Testing the rational spanning hypotheses]
#set text(size:12.1pt)
Return to arbitrary $P'$. Put
$ r_0=dim_(Q_p) t-rank B^+ -rank C_0, quad s=rank H. $
The global Euler characteristic and rational Poitou–Tate give
$ rank P=r_0+rank P', quad
 rank P^dsh=rank P+rank(im lambda). $
The negative term in $r_0$ is the dual invariant rank. Equivalently the Euler equality reads $rank P-rank P' +rank C_0=dim t-rank B^+$. On the Tate line this gives the unit rank.

#sub[Input and test]
Take $r_0$ specified elements $z$ of $L_3$ in the kernel of $lambda$, and $s$ elements $gamma$ whose localizations have nonzero determinant in $H$. Write $D_0$ for their joint span. At level $n=p^a$ put
$ V_a=H^3 (calX,calT_a (2))\/im D_0, quad g_a=ell(V_a), quad
 j_a=ell im(V_(2a)→V_a). $
Then
#note[*Certificate.* If $g_(a+1)=g_a$, the assumptions of Theorem D hold and $b_4-alpha=g_a-2 j_a$. Conversely these lengths stabilize when the assumptions hold.]

Indeed the coefficient sequence gives
$ 0→(L_3\/D_0)\/n→V_a→B_4 [n]→0. $
The right transition from $2a$ to $a$ is multiplication by $p^a$. Thus $g_a$ is the sum of $a$ times the free rank of $L_3\/D_0$ and the truncated elementary divisor lengths of that quotient and $B_4$. A zero increment implies finite index, with both exponents bounded by $p^a$. Since $rank L_3=rank P^dsh$ and $lambda$ has full rank, finite index forces $rank P'=0$. The given tuple is then a basis rationally. The transition recovers precisely the left term, so $j_a=alpha$. #endproof

#small[Membership of the proposed classes in the required rational local conditions is part of the input. A determinant nonzero modulo some power can certify independence. Finite precision alone cannot certify that a rational localization vanishes.]

#pagebreak()

#head[35   /   REMOVING AUXILIARY CHOICES][Higher cycles and the field image]
#set text(size:12.07pt)
Keep $P'$ finite, and now use $C,J,R_3,L_F$ as in §18. Take the integral saturated submodule $H_g⊂H$ given rationally by all local singular classes at places of $S$ away from $p$, and by $H^1_g\/H^1_f$ at places of $S$ over $p$. Set
$ H_o=H\/H_g, quad P_g=ker(L_3→H_o). $
Then $J⊂P_g$ by §20. The map $L_3→H$ is rationally onto. It follows that
$ rank P_g=r_0+rank H_g. $
Suppose there are $r_0$ classes $z$ in $J$ with zero singular localization forming a basis of $P_Q$, and classes $y$ in $J$ mapping to a rational basis of $H_g$. These assumptions amount to rational generation of $P_g$ by $J$ with a specified finite basis.

#note[*Saturation.* Under these assumptions
$ J=P_g, quad abs(C)<infinity, quad R_3 [1\/p] ≃ H_o [1\/p]. $]
Indeed the kernel of field restriction lies in $P_g$. Its quotient by $J$ is $T_p C$ by §20. Moreover $L_3$ modulo this kernel is torsion free by §21. Consequently $L_3\/J$ is torsion free, proving the integral equality and the remaining assertions.

Let $calE$ be the discrete image in $H^3 (F,D(2))$ from the model group $Z$ of §28. Use the preceding rational identification to regard $T_p calE=R_3^sat$ as a lattice in $H_o [1\/p]$. Write $nu$ for its determinant valuation relative to $H_o$. This is a signed integer. Integrality of its pairing against the smaller lattices of Theorem B follows from §21. We do not assume containment in $H_o$.

#small[One may instead take $J$ as a completed group and choose $p$-adic combinations in it. This suffices for the local determinant. For a real regulator the finite columns must come from a common rational space.]

#pagebreak()

#head[36   /   A CYCLE FORMULA][The two finite corrections in degree four]
#set text(size:12.22pt)
Define $theta_g=ell(H_g\/⟨lambda(y)⟩)$ and $alpha_g=ell(J\/⟨z,y⟩)$. The full index in Theorem D can now be replaced by
#note[$ b_4+theta-alpha
=ell(C)+ell ct(calE)+nu+theta_g-alpha_g. $]
In particular the right hand side retains a contribution from the image on the function field. Using only the order of the model Chow torsion would in general give a different expression.

To prove the assertion choose the remaining auxiliary columns in $L_3$ to lift a basis of $R_3$. This gives $alpha=alpha_g$. Taking determinants first in $H_g$ and then in the quotient gives
$ theta=theta_g+nu+ell(R_3^sat \/R_3). $
The assertion follows from the exact sequence of #link(urlur+"#page=23")[UR, Theorem D],
$ 0 → R_3^sat \/R_3 → C → B_4 → ct(calE) → 0. $

#sub[Why this is the saturation]
For clarity, put $Z_0=ker(Z→calE)$. The coniveau and coefficient sequences give
$ 0 → CH^2 (calX,1)⊗D → Z_0 → C → 0, quad ct(Z)=B_4. $
The first subgroup is divisible and $C$ is now finite. The image of $T_p Z$ in $T_p calE$ is $R_3$ since the integral degree-three lattice modulo torsion is $T_p Z$. It has finite index by surjectivity on divisible parts. Since $T_p calE$ is saturated in $L_F$, this proves $T_p calE=R_3^sat$.

The excess of the kernel on divisible parts over $(Z_0)_Div$ is exactly $R_3^sat \/R_3$ by elementary divisors. Passing to quotients by divisible parts proves the displayed exact sequence. The middle arrow agrees up to sign with the cycle class by #link(sst+"#page=32")[Saito–Sato, Lemma 4.4.2]. The proof uses no finiteness of the full unramified cohomology group.

#pagebreak()

#head[37   /   OMITTED PLACES][Using inertia invariants away from p]
#set text(size:11.81pt)
Suppose $v in S$ and $v∤p$. Write $I$ for inertia and $F$ for Frobenius, using geometric Frobenius for Euler polynomials. Put
$ D_v=(M'^I)_F, quad d_v^0=ell((D_v)_tor), quad
 j_v=ell((L'_v)_fr\/(D_v)_fr). $
The subscript denotes coinvariants. Here $D_v$ injects into $L'_v$ by inflation and they agree rationally. We have
#note[$ u_v-tau'_v=j_v-d_v^0. $]

In fact $H^0 (K_v,V_M)=0$ by the weight bound, or by §40 on rational Tate modules. There the component group disappears and the two eigenvalue separations hold at every coefficient prime different from the residue characteristic. Thus $L_v$ is torsion and the cancellation convention in §31 gives
$ u_v=ell(L_v)-v_p det(1-F ∣ V_M^I). $
The second term is the length of $(M^I)_F$. By inflation and restriction the difference is the length of the Frobenius invariants of $H^1 (I,M)_tor$. The analogous formula for $M'$ reads
$ ell(H^1 (I,M')_tor^F)=tau'_v-d_v^0+j_v. $
In both cases the image of the integral finite condition is exactly the torsion in the invariant inertia cohomology since the condition is the preimage of the rational unramified subgroup.

These two finite lengths agree. Indeed
$ H^1 (I,M)_tor=ct(D_M^I), quad (D_M^I)^vee=M'(-1)_I ≃ H^1 (I,M'). $
For the last equality first take invariants under the kernel of the tame pro-$p$ quotient. This group has pro-order prime to $p$, so averaging is integral. The remaining group is $ZZ_p (1)$, whose first cohomology is coinvariants with the indicated twist. A finite group and its dual have equally many Frobenius invariants. This proves the identity.

By local duality the corresponding summand of $H$ is the linear dual of $(L'_v)_fr$. Use instead the larger dual of $(D_v)_fr$ to compute $theta$. This increases $theta$ by $j_v$, leaving just $-d_v^0$ as the separate term at $v$. The same replacement works for $theta_g$ in §36.

#pagebreak()

#head[38   /   A RANGE WITH NO MISSING COLUMNS][When divisor products suffice]
#set text(size:12.03pt)
Use the notation of §18 for $U,W,s_0$. Suppose at the chosen coefficient prime that
$ s_0=0, quad H_f^1 (K,W)=0, $
$ H^0 (K_v,W)=0 quad (v in S, v∤p), quad
 D_cris (W_v)^(phi=1)=0 quad (v in S_p). $
Then the assumptions of §35 hold, with $z,y$ obtained from divisor products after clearing denominators. In particular §36 applies without assuming generation by indecomposable higher cycles.

Indeed $P'$ is finite. Its rational Artin part vanishes by restriction to a splitting field since an everywhere unramified additive character of a number field vanishes by finiteness of its ideal class group. Here the finite local condition for the trivial representation at $p$ consists of the unramified classes. The other part vanishes by hypothesis. Theorem C gives $calG=0$ on $U$. It follows that $P_g [1\/p]$ is entirely the old summand, supplied by the $S$-unit products of §19.

Choose $z$ using the ordinary units in a Picard splitting field with divisor coefficients and transfer. These span $P_Q$ by the same Kummer argument. The quotient of $S$-units by units spans all omitted divisor valuations over $Q$ by finiteness of the ideal class group. Taking invariants preserves rational surjectivity. Choose $y$ by lifting a basis in that quotient. The argument does not assert that these integral products are saturated.

#sub[Almost every coefficient prime]
If the hypotheses hold for all primes, the combined tuple can be chosen once over $Q$. At primes outside a fixed finite set, $S_p$ is empty, $H_o=0$, and $J=L_3$. The projection to $U$ vanishes also integrally in the split lattice for large $p$. Indeed its image is torsion by rational vanishing, and the residual global invariants vanish for large $p$ by testing at one fixed good Frobenius with no eigenvalue one on the twisted middle cohomology. On the old part exclude the Picard splitting degree, divisor denominators and unit indices. Then $alpha_g=0$ by Kummer theory and $theta_g=0$ by the valuation calculation. The next section records the other terms needed for finite support.

#pagebreak()

#head[39   /   FINITE SUPPORT][Separating a uniform global input]
#set text(size:11.8pt)
Assume $s_0=0$ and $H_f^1 (K,W)=0$ at every prime. Suppose that for all large $p$ the discrete finite Selmer group on the transcendental quotient $D_U$ vanishes. Use the quotient lattice after splitting away from the Picard discriminant. Then $E_p=0$ for almost all $p$ using fixed rational bases and the ordinary divisor-unit columns for $z$. This assertion allows arbitrary omitted local invariants.

Use the Selmer form of the determinant in §32. On the divisor summand the group $ct(E)$ vanishes for large $p$. After restriction to the fixed Picard splitting field its finite condition gives the unit group tensored with $D$, up to the $p$-part of the ideal class group. More precisely the Kummer subgroup with all valuations zero in $D$ is an extension of this ideal class group part by the units tensored with $D$. Outside primes dividing the extension degree the finite conditions descend by taking invariants, using restriction followed by corestriction and the finite conditions on the Tate line. The invariant subgroup of the divisible part is then divisible. On $U$ apply the assumed vanishing.

The term $beta$ vanishes for large $p$ by §30 and #link("https://arxiv.org/pdf/math/0605351#page=2")[Skorobogatov–Zarhin finiteness] for K3 surfaces. The index of the ordinary unit products in $P$ vanishes just as in §38. The archimedean corrections are zero and the good places over $p$ contribute zero by §10. It remains to control $u_v$ for fixed $v in S$.

#sub[An application of Kuga–Satake]
For each fixed finite place $v$, we claim
#note[$ H^0 (K_v,M\/p)=0 quad "for all sufficiently large" p. $]
This is a statement at a fixed place with varying coefficient prime. It implies $L_v=0$ for large $p$ away from the residue characteristic, since the finite condition is torsion. The determinant of $1-F$ on $M^I$ is a unit because $M^I$ is saturated and an invariant modulo $p$ there would be an invariant on $M\/p$. Thus $u_v=0$ by §37.

We may prove the claim after a fixed finite local extension. Choose the spin cover and the Kuga–Satake variety $A$ there as in §22 and pass to semistable reduction. The polarization line in $M$ has twist one, giving no invariant for large $p$. Away from the polarization degree and a fixed finite set, the complementary primitive lattice modulo $p$ embeds into $End(A[p])(1)$. Indeed the full Clifford module realizes vectors by left multiplication, which remains injective by evaluation on the unit in a Clifford trivialization. The passage from degree-one cohomology to the Tate module uses duality of the endomorphism representations.

#pagebreak()

#head[40   /   A LOCAL VANISHING ARGUMENT][Frobenius on the inertia filtration]
#set text(size:12.32pt)
Work over the extension in §39, with residue cardinality $q$. Use arithmetic Frobenius in this argument. Put $V=A[p]$ and $B=V^I$. After excluding primes dividing the degree of a fixed polarization the pairing into $FF_p (1)$ is perfect.

By Grothendieck’s semistable criterion (SGA 7 I, IX.3.5–6, also recalled #link("https://arxiv.org/pdf/1109.6676#page=5")[here]), inertia acts with square-zero differences. The image on $V$ is a $p$-group, so it factors through procyclic tame pro-$p$ inertia. For a generator $sigma$ we have
$ B=ker(sigma-1), quad B^perp=im(sigma-1) ⊂ B. $
This includes trivial inertia. Consequently $V\/B$ embeds by the pairing into $B^*(1)$.

#sub[Two finite lists]
Exclude primes dividing the geometric component group. Reduction embeds $B$ into the $p$-torsion of the connected special fiber of the Néron model. Indeed an inertia-fixed torsion point is defined over the maximal unramified extension, and the formal kernel has no prime-to-residue-characteristic torsion. The special fiber is an extension of an abelian variety by a torus. Its Frobenius eigenvalues on $p$-torsion are reductions of a fixed finite list with complex absolute values $sqrt(q)$ and $q$. This follows from the Weil polynomial and the finite action on the torus character lattice.

Thus the eigenvalues on $V\/B$ are drawn from reductions of a list of sizes $1$ and $sqrt(q)$. The lists for $B$ and $B(1)$ have disjoint sizes. So do those for $V\/B$ and $V(1)$. These separations remain valid modulo every sufficiently large $p$ because only finitely many nonzero algebraic differences occur.

An equivariant map $V→V(1)$ must send $B$ to $B(1)$ and hence annihilate $B$ by the first separation. The induced map on $V\/B$ is zero by the second. This proves the claim and finishes §39. #endproof

#small[This argument uses the integral representation in the Kuga–Satake construction. It requires no special-value theorem for the abelian variety.]

#pagebreak()

#head[41   /   TWO NORMALIZATION CHECKS][Real and finite places]
#set text(size:12.18pt)
#sub[The Tate line]
Replace middle degree two by that of $bb(P)^2$ over $Q$ and take the projective model over $ZZ$. The geometric middle modules are $ZZ_p (1)$ and $ZZ_p$. Formula §32 gives exponent zero. Indeed $P'=0$, $P$ is the $p$-part of $mu(Q)$ and $ct(E)=0$ by the ideal class computation. The integral Betti correction is one at two and zero otherwise. It cancels the index of the empty tuple. On the Tate line the logarithm of units has lattice $p ZZ_p$ at odd primes and $4 ZZ_2$ at two. Subtracting torsion length gives $m=1$ in either case, while $v_p (1-p^(-1))=-1$.

The corresponding finite group arithmetic in the model formula has $b_4=r_infinity$ from the real base term. One can also check §28 directly by the projective bundle splitting. In degree three with discrete coefficients the middle contribution from units and the ideal class group is zero, leaving exactly the base contribution. The example checks the signs of both the real correction and the marking index. The K3-specific de Rham length computation in §7 is not needed on this line.

#sub[The two K3 examples]
In §10 the two-adic surface has $a_v=1$ from the Brauer quotient and $delta_v=0$. Its inverse determinant gives $u_v=1$. If this fiber is retained in a number field model, the contribution of that place to $ell ct(Q)$ is also one. The difference vanishes even though the separate index is nontrivial.

The five-adic example has $a_v=1$ from the restriction kernel of §14, $delta_v=3$ and $u_v=-2$. The same subtraction leaves $-3$. In the varying family of §13 the two local quantities differ by the negative different exponent regardless of the size of the kernel. These checks use the same local basis convention throughout. They give no information by themselves about $b_4$ or $alpha$ for any global model.

#pagebreak()

#head[42   /   THE LEADING TERM][The comparison still required]
#set text(size:11.93pt)
Let $C_B=Pic(Xb)^(G_K)$, so $C_0=C_B⊗ZZ_p$ by the divisor Tate theorem and primitivity. Fix the integral Betti and divisor bases of §31 and a rational tangent basis. Assume there is a single rational space of finite motivic classes with a basis $z$ whose realizations are bases of $P_Q$ at every prime, with $P'$ finite there. Assume the dual motivic degree-one group vanishes and the real comparison in #link(fm+"#page=56")[Flach–Morin, Conjecture 5.22] is exact. In the present weight this means that
$ 0 → ⟨z⟩_RR → t_RR \/ alpha_B (B^+_RR) → C_B^* ⊗ RR → 0 $
is exact, where $alpha_B$ is Betti comparison. It is injective on $B^+_RR$ by the Hodge types. Use the comparison maps with their Tate normalizations throughout.

Complete the Betti columns by lifts of the regulator columns and then by lifts of the basis dual to the chosen divisor basis. Let $D_infinity$ be the absolute determinant in the tangent basis. It is independent of all the lifts by triangularity. In particular one must include the last columns even when there are no transcendental regulator classes.

#note[Assume also meromorphic continuation near two with pole order $rank C_B$. Under these hypotheses the scalar Tamagawa number assertion for the full lattice takes the form
$ abs(lim_(s→2) (s-2)^(rank C_B) L_fin (H^2 (X),s))
= D_infinity product_p p^(E_p), $
with finite support, where $E_p$ is given by Theorem D with the adjustments of §33.]
Indeed the real trivialization sends one to the determinant $D_infinity$ times the basis of §31 up to sign. The rational coordinate after dividing by the leading coefficient must generate the prescribed lattices at all primes. Its valuations are $-E_p$, which is equivalent to the displayed equality with finite support. This uses the pole convention at two. The center of the weight-two functional equation is $3\/2$.

#small[Theorems A–D compute or compare arithmetic terms. Neither the existence of the common motivic basis in general nor the final equality of the analytic coefficient with the arithmetic product follows from them. No claim of independent verification of the cited preprints is made.]

#pagebreak()

#let mild="https://arxiv.org/pdf/math/0106124"
#let sts="https://maths-people.anu.edu.au/borger/papers/_all/CanonicalLiftsAndDeltaStructures.pdf"
#let Gys=math.op("Gys")
#head[43   /   AN APPLICATION TO THE MODEL TERM][Vertical torsion visible over a local ring]
#set text(size:12.27pt)
The length $b_4$ in Theorem D can be large even on the image of vertical cycles. The following result is independent of the rational spanning assumptions of that theorem.

Fix a non-CM elliptic curve $E\/Q$ of discriminant $Delta_E$ for an integral equation. Let $calP$ be a nonempty finite set of primes $p∤6 Delta_E$ of ordinary reduction. Choose positive integers $h_p$. Write $R_K=calO_K [1\/(6 Delta_E)]$.

#note[*Theorem E.* There are a number field $K$, an elliptic curve $E_1$ isogenous to $E_K$ and a smooth projective Kummer model $calX$ of $Km(E_1 times E_K)$ over $R_K$ with the following property.

For every $p in calP$ there exists $z_p in CH^2 (calX)[p^infinity]$ supported above $p$ whose integral cycle class has order at least $p^(h_p)$ even after restriction to the model over $calO_(K_v)$ for a selected $v|p$. In particular
$ b_4 (calX,p) ≥ h_p. $]

All the classes vanish on deleting the fibers over the corresponding primes. Their detection over a complete local ring also survives quotienting by products of base ideal classes with divisors, since any such base class restricts to zero.

The K3 surfaces have geometric Picard rank nineteen. For each constructed $K$ their rational degree-two Galois representations are isomorphic to those of the single surface $Km(E times E)$ base changed to $K$. Indeed the isogeny will have odd degree, giving the same permutation action on the sixteen points of order dividing two. On the product use rational isogeny invariance and on the blowup add the exceptional classes. Negation acts trivially in degree two. For the rank use the two axes and the rank-one group of homomorphisms, then add sixteen. See also #link(sz+"#page=2")[Skorobogatov–Zarhin, §§1–2].

#small[Both the field and the integral model may vary. This assertion gives no growth estimate for the full determinant or for the Chow group of the generic fiber.]

#pagebreak()

#head[44   /   A LOCAL TEST][Pairing vertical cycles with line bundles]
#set text(size:12pt)
Let $calX$ be a smooth projective K3 model over the integers of a finite extension of $Q_p$ with residue field $kappa$. Write $i:Y↪calX$ for the special fiber, $n=p^m$, and let $a$ be the unramified character modulo $n$ sending arithmetic Frobenius of $kappa$ to one. For a line bundle $L$ on the model and an integer $c$, suppose
$ x=c a ∪ c_1 (L) in H^3 (calX,calT_m (1)) $
restricts to zero on the local generic fiber.

#note[*Test.* For a divisor $Z$ on $Y$, the order of $ch_m (i_* Z)$ in $H^4 (calX,calT_m (2))$ is at least the additive order of
$ c (L|_Y dot Z) in ZZ\/n. $]

Indeed let $z_Y$ be the class with support of the vertical cycle and lift $x$ to $tilde(x)$ with support in $Y$ by localization. Denote forgetting supports by $j$. Then
$ Tr_(calX,Y) (tilde(x)∪j z_Y)=Tr_(calX,Y) (x∪z_Y)
=±c (L|_Y dot Z). $
For the first equality the two products have the same composite after forgetting target support. This suffices by adjunction because their source, the tensor product of two supported complexes, is supported on $Y$. The left side is consequently a homomorphism of the ordinary degree-four class.

For the second equality write $z_Y$ as the Gysin image of the logarithmic divisor class in $H^1 (Y,W_m Omega^1_"log")$. This follows from the construction by residues in #link(sato+"#page=23")[Sato, §§2.2, 4.4 and 5.1]. By #link(sato+"#page=25")[Propositions 4.4.10 and 4.5.1] multiplication by $c_1 (L)$ takes the logarithmic class to its product with $c_1^"log" (L|_Y)$, since the pullback on transition functions is restriction followed by $d log$. By weak approximation represent $L|_Y$ by a divisor avoiding all generic points of $Z$. Now #link("https://www.numdam.org/item/10.24033/msmf.322.pdf#page=53")[Gros, II, Proposition 4.2.12] identifies the product with the class of the intersection, also for singular components. The trace in #link(sato+"#page=52")[§10.2] is the special-fiber trace after inverse Gysin. Its value on a closed point times $a$ is its degree by #link(sato+"#page=12")[Theorem 2.2.4 and Remark 2.2.6]. This proves the test. #endproof

#pagebreak()

#head[45   /   ORDINARY REDUCTION][Producing an unramified extension class]
#set text(size:12.24pt)
Fix $p in calP$ and put $h=h_p$. In a basis of $T_p E$ adapted to the connected subgroup the representation is upper triangular. Its diagonal characters are the cyclotomic character divided by an unramified character, and that unramified character.

#sub[The inertia image]
Some pure shear $U(p^r)=mat(1,p^r;0,1)$ belongs to the image of inertia, for an integer $r≥0$. Otherwise inertia has trivial commutator, since commutators are pure shears and a nonzero closed subgroup of the additive group $ZZ_p$ contains some $p^r$. An inertia element whose cyclotomic value differs from one modulo $p$ has two integral eigensummands. Commutativity makes the second summand inertia-fixed because the quotient character is unramified. The invariant line is stable under the full decomposition group. This splits the integral representation.

Such a splitting would split the connected–étale sequence of divisible groups over $ZZ_p$. The sections on the generic fiber at each level are defined on a finite étale source. Properness extends the points over unramified rings, and their identities extend by separatedness. On the split group the special Frobenius lifts on the étale factor by henselian invariance and on the connected factor by duality. By #link(sts+"#page=29")[Serre–Tate deformation theory (Borger–Gurney, Theorem 5.2.1)] over successive thickenings, and algebraization of morphisms by formal GAGA, it lifts to an endomorphism of $E$. This contradicts the non-CM hypothesis since its degree is $p$.

#sub[The chosen completion]
Put $m=h+r$, $n=p^m$. Start with an unramified extension of $Q_p$ of any prescribed degree $b$. Choose $f$ divisible by $b n$ and by the order of a chosen Frobenius lift on $E[n]$. Multiply its $f$-th power by inertia to give the shear $U(p^r)$ modulo $n$. Let $k$ correspond to the closed subgroup generated by this element and the kernel on $E[n]$ inside inertia. The subgroup is open and its inertia is exactly that kernel. Indeed the procyclic subgroup generated by the adjusted lift maps isomorphically onto $f hat(ZZ)$ in the unramified quotient. Thus $k$ contains the prescribed extension and on $G_k$ the action is $U(p^r a)$ for the newly normalized $a$ of §44.

#pagebreak()

#head[46   /   ONE NUMBER FIELD][Prescribing the completions simultaneously]
#set text(size:12.18pt)
For each $p$ choose an embedding into an algebraic closure of $Q_p$ and take the cyclic subgroup $C_n⊂E[n]$ corresponding to the connected kernel, with $n=n_p=p^(h_p+r_p)$ from §45. Use the embeddings to regard all these subgroups over $overline(Q)$. Let $H$ be the field of definition of their sum, and put
$ N=product_(p in calP) n_p, quad
 E_1=E\/(⨁_p C_(n_p)), quad psi:E_1→E $
where $psi$ is dual to the quotient. Each preferred completion $H_(w_0)$ over $p$ is unramified over $Q_p$. The $p$-part is already stable under decomposition and the other parts are unramified by good reduction.

Use §45 at each prime with $b=[H_(w_0):Q_p]$. Denote its field by $k_p$ and put $e_p=e(k_p\/Q_p)$. Choose a common degree $d$ divisible by $[k_p:H_(w_0)]$ and $e_p n_p$ for all $p$. Prescribe degree-$d$ étale algebras as follows.
+ At the preferred $w_0$ take a product of copies of $k_p$.
+ At every other place above $p$ take a totally ramified field extension of relative degree $d$.
+ At one auxiliary finite place prescribe a field of degree $d$.

Choose separable monic polynomials for these algebras, using distinct translates for repeated factors. Coefficient approximation and Krasner’s lemma give a polynomial over $H$ realizing them all. It is irreducible at the auxiliary place. Its field $K$ has the required completions. In particular, for $w|p$ its absolute ramification indices satisfy
$ e_w=e_p quad (w|w_0), quad e_p n_p ∣ e_w quad (w∤w_0). $

Both curves have good reduction over $R_K$ by isogeny invariance. The quotient and dual extend to isogenies of elliptic schemes, using the finite flat closures of their kernels. Let $calA=calE_1 times calE$, let $b_A:tilde(calA)→calA$ blow up the two-torsion and let $q:tilde(calA)→calX$ divide by simultaneous negation. This gives the smooth projective model of §43 since two is invertible.

#pagebreak()

#head[47   /   THE GLOBAL RELATION][Dividing the ramification multiplicities]
#set text(size:11.94pt)
For a homomorphism $g:B→E$ of elliptic curves use additive notation for the line bundle
$ D_g=(g,1)^* (Delta-E times 0-0 times E) quad "on" B times E, $
with $Delta$ the diagonal. By the rigidified Poincaré bundle, $g↦D_g$ is additive in the Picard group and precomposition acts by pullback. For the elliptic scheme $calE$ the chosen Weierstrass differential trivializes the conormal bundle of the origin, giving the rigidification over our base.

Fix $p$ again and let $F$ denote the $p$-power Frobenius of the reduction $E_0$ over $FF_p$, even after extension of constants. On the square of the elliptic model over $ZZ[1\/(6 Delta_E)]$ the vertical class of $D_(F^m)$ is torsion in codimension two. Indeed #link(mild+"#page=2")[Mildenhall’s theorem, as stated by Saito, Theorem 0.2 and (1.1.5)], gives a rational higher cycle whose boundary modulo the two axes is this class at $p$ and zero elsewhere. The modularity hypothesis follows from the modularity theorem over $Q$. Degree-zero line bundles on the fiber curves are torsion over finite fields. The axis classes push to zero by taking divisors of rational primes on the horizontal axes. Localization proves the assertion.

Pass to $R_K$ and pull back by $(psi,1)$. The resulting torsion class on $calA$ is
$ sum_(w|p) e_w i_(w,*) D_(F^m psi_w), $
with $i_w$ the inclusion of a fiber. Flat base change gives precisely the factors $e_w$ by the lengths of the local special fibers. The second pullback is finite flat.

Above $w_0$ the quotient by $C_n$ reduces to $F^m$ upon identifying the twist via $FF_p$. Write $V$ for Verschiebung. Then
$ psi_w=V^m lambda_w, quad deg lambda_w=N\/n, quad
 F^m psi_w=[n] lambda_w, $
where $lambda_w$ is dual to the remaining quotient. Therefore $D_(F^m psi_w)=n D_(lambda_w)$ integrally. By §46 the entire sum is $e_p n$ times an integral vertical class $Z_A$ whose component at every $w|w_0$ is $D_(lambda_w)$. It follows that $Z_A$ is torsion. We divide a specified sum of fiber divisors, without cancelling an integer in a Chow group.

#pagebreak()

#head[48   /   THE KUMMER TRANSFER][Two operations on divisors]
#set text(size:12.29pt)
Take the given fiber divisors of $Z_A$, pull back as line bundles on the blown-up fibers and push their classes into the total blowup. Denote the resulting class by $tilde(Z)$. It pushes to $Z_A$ and is torsion. For the torsion assertion use the graph pullback on Chow groups. Merely taking strict transforms of representatives could introduce exceptional terms.

#sub[Pulling back a vertical relation]
Factor $b_A$ as
$ tilde(calA) → tilde(calA) times_(R_K) calA → calA. $
The first arrow is the graph, a section of a smooth morphism and hence a regular embedding. The second is smooth. Apply flat pullback followed by the refined Gysin homomorphism of the graph (Fulton, #emph[Intersection Theory], §§6.2, 6.6 and 20.1, see also the #link("https://stacks.math.columbia.edu/tag/0FC9")[Stacks Project, Tag 0FC9]). This operation on Chow groups commutes with proper pushforward from a closed fiber by the refined Gysin base-change formula. The graph remains a regular embedding of the same codimension there, with the normal bundle obtained by restriction. On the smooth fiber this composite is the usual pullback of divisor classes. Consequently $tilde(Z)$ is the image of $Z_A$ under a homomorphism, proving the claim.

Set $Z_X=q_* tilde(Z)$ and let $z_p$ be its $p$-primary component, represented by an integer multiple of $Z_X$. The map $q$ is finite flat of degree two by the local blowup charts. Put $L=Nm_q (b_A^* D_psi)$. Then
$ q^* L=2 b_A^* D_psi $
since simultaneous negation preserves the normalized bundle. This norm identity also holds on the ramification divisor, as follows by pullback and pushforward of Cartier divisors.

#pagebreak()

#head[49   /   GENERIC VANISHING][A coboundary on the product]
#set text(size:12.34pt)
Select one $v|w_0$ and work over $k=K_v$. For $a$ normalized on this field, we show
$ p^r a ∪ c_1 (L)=0 quad "on" X_k " with coefficients " mu_n. $
It suffices to show the analogous vanishing for $D_psi$ on the product by §48 and the degree-two trace on the generic Kummer cover. Only this local generic fiber is used.

In §45 write $e,f$ for the adapted Tate basis of $E$. For the quotient $pi:E→E\/C_n$ the new Tate lattice, using $pi$ to identify the rational spaces, has basis $e\/n,f$. Thus on the new lattice the upper-right entry is multiplied by $n$. The quotient curve has trivial $n$-torsion action over $k$ and the dual isogeny has matrix $diag(1,n)$. The other part of the quotient has degree $N\/n$ prime to $p$. Its dual identifies $E_1 [n]$ with $(E\/C_n)[n]$, in which coordinates $psi$ still has matrix $diag(1,n)$.

#sub[The edge map]
The geometric first Chern class of $D_psi$ belongs to the cross summand in degree two with twist one. The two restrictions to the axes are trivial. Identifying this summand with $Hom(E_1 [n],E[n])$ by the Weil pairing gives $±psi$ modulo $n$. Indeed the diagonal acts by the identity as a correspondence, the two axes act by zero on degree one, and pullback precomposes the bilinear form.

Send the first source vector to $f$ and the second to zero. The coboundary of this linear map is exactly $p^r a psi$ modulo $n$. By multiplicativity of Hochschild–Serre this annihilates the first filtration component of the cup product. The class already has filtration at least one. Its possible remaining component has geometric degree one, on which simultaneous negation acts by minus one. The cup is fixed and two is invertible. Filtration three vanishes by the cohomological dimension of $k$. This proves the desired vanishing. #endproof

#pagebreak()

#head[50   /   DETECTION][The order after forgetting supports]
#set text(size:12.15pt)
At the selected $v$ put $lambda=lambda_v$. By the ordinary intersection projection formula on the special fibers, §§47–48 give
$ L|_Y dot q_(v,*) b_(A,v)^* D_lambda
= 2 D_(V^m lambda) dot D_lambda
= 2 (N\/n) D_(V^m) dot D_("id")
= -2 (N\/n) Tr(V^m). $
For the second equality pull both classes back by $(lambda,1)$. For the last equality restrict the normalized bundle to the diagonal. Its degree for an endomorphism $g$ is $deg(1-g)-1-deg g=-Tr(g)$, and both axes have zero intersection with it. If $a_p=p+1-abs(E_0 (FF_p))$, the trace $t_m=Tr(V^m)$ satisfies
$ t_0=2, quad t_1=a_p, quad t_j=a_p t_(j-1)-p t_(j-2) quad (j≥2). $
In particular $t_m≡a_p^m$ modulo $p$ is a unit by ordinarity.

Apply §44 with $c=p^r$ using §49. The resulting value has exact order $p^h$ modulo $n=p^(h+r)$. The class of $Z_X$ in local model cohomology therefore has order at least $p^h$ at this finite level. Passage to its $p$-primary component leaves this image unchanged.

#sub[The global integral class]
The compatible finite cycle classes define an element of $B_4$ by torsion of $z_p$. Here the cycle maps are those of #link(sato+"#page=30")[Sato, Corollary 6.1.4], which gives compatibility with rational equivalence. For the vertical classes, Witt restriction preserves logarithmic symbols and residues, giving coefficient compatibility by #link(sato+"#page=22")[Proposition 4.3.1 and Definition 4.4.5]. The classes also commute with restriction to the completed local model. For the latter statement take the Gysin maps of the smooth fiber applied to its logarithmic divisor classes. Their defining residue diagrams are unchanged under the comparison in §19. The two strict local rings there have the same $p$-adic completion. The base completion leaves the uniformizer unchanged. Thus restriction and reduction of this one integral class give the tested class, proving Theorem E. #endproof

#small[This proof does not infer an upper bound for the order in the integral group from a finite-level calculation. It also makes no injectivity assumption on the integral cycle class map.]

#pagebreak()

#head[51   /   EXPLICIT SPECIALIZATION][A fixed elliptic curve at five]
#set text(size:12.4pt)
Take $E:y^2=x^3+3x+7$ over $Q$. Its discriminant is $-2^4 dot 3^3 dot 53$ and $j=6912\/53$ is nonintegral, excluding complex multiplication. Its reduction at five is the ordinary curve of §10 with $a_5=1$. For $calP=brace.l 5 brace.r$ we may always take $r=0$ in §45.

Indeed the point $P=(1,sqrt(11))$ with ordinate congruent to one reduces to a generator. The polynomial of §11 gives
$ g(7)=-2402560, quad v_5 (g(7))=1, quad v_5 (t([5]P))=1. $
Over the maximal unramified extension of $Q_5 (mu_5)$, normalize the valuation by $v(5)=4$. On any point $Q$ in the formal group one has $v(t([5]Q))≥5$ by the expansion of §11. Consequently no five-torsion point there lifts the reduction of $P$, since subtraction from $P$ would give such a $Q$ with $[5]Q=[5]P$.

The two diagonal characters are trivial modulo five on inertia over the cyclotomic field. Thus an element of this inertia has a unit upper-right entry modulo five. Commute it with an inertia element whose cyclotomic value differs from one modulo five. The resulting pure shear still has a unit entry, proving $r=0$ by closedness.

#note[For every $h≥1$ the finite-level class at the selected place now has order exactly $5^h$ modulo $5^h$. The integral vertical torsion class has order divisible by $5^h$. All these models are over rings $calO_K [1\/318]$.]

For a single prime one may take $f=5^h$ in §45. Indeed $a_5=1$ makes the Frobenius action upper unipotent modulo five for a lift fixing the cyclotomic tower. Its fifth power is the identity modulo five, and each further fifth power increases the precision by at least one.

#small[The script #raw("check_vertical.py") tests the curve, the division polynomial, the matrix calculation and the trace recurrence. It does not construct the large number fields or compute their Chow groups.]

#pagebreak()

#let circ="∘"
#let calD=math.cal("D")
#let calH=math.cal("H")
#head[52   /   CHANGING THE MODEL][The boundary lattice of a good fiber]
#set text(size:12.25pt)
Return to §26. Delete the fibers over a subset $J⊂T$ to obtain $calX^circ$. A superscript $circ$ marks its data, with $S^circ=S∪J$ and $T^circ=T∖J$. The open set obtained by inverting $p$ is unchanged. Use the following lattices at $v in J$, with star denoting integral linear dual.
$ calD_v=lim_(arrow.l r) H^4_(Y_v) (calX_(calO_v),calT_r (2)), quad
 calH_v=H^1 (K_v,M)\/L_v. $

#note[*Local comparison.* Under the boundary map,
$ calH_v ↪ calD_v quad "identifies with" quad
 ((L'_v)_fr)^* ↪ ((B'_v)_fr)^*. $
Thus $calD_v\/calH_v ≃ I_v^vee$ for the free index in §4. It is precisely the kernel of restriction from local integral degree four to generic degree four.]

Indeed #link(sato+"#page=52")[Sato, Theorem 10.1.1] pairs the support group perfectly with $C_(1,r)^3=B'_v\/p^r$ by §3. Normalize the trace using the top boundary isomorphism in §4 and the local generic trace. This changes it at most by a unit and ensures compatibility under reduction, by functoriality of products and boundaries. Taking limits gives the stated dual of the free quotient.

Under these traces the boundary pairs by restriction on the other factor. The integral local Tate pairing is perfect on the free quotients, by local duality and the coefficient sequences. The finite subspaces are rational annihilators, and their compact preimages are saturated. Hence the local generic quotient identifies with the full dual of $(L'_v)_fr$. Now apply localization and §3. In particular any class of the indicated kernel is torsion and lies in $A_v$.

#small[This detects the free index separately from the Brauer quotient, even when both are nonzero. We use $calD$ and $calH$ below for the respective sums over $J$.]

#pagebreak()

#head[53   /   THE DELETION MAP][An exact kernel and cokernel]
#set text(size:12.05pt)
Let $Lambda$ be the image of $L_3^circ$ in $calH$ under localization. Put $W_J=⨁_(v in J) B'_v$, $Phi=ker rho$ as in §26 and $R_J=im(Phi→W_J)$. For a lattice $Lambda$, write $Lambda_Q=Lambda[1\/p]$.

#note[*Theorem F.* For the restriction $r:B_4→B_4^circ$ at arbitrary Selmer ranks,
$ ker r ≃ (calD∩Lambda_Q)\/Lambda, quad
 coker r ≃ ((W_J\/R_J)_tor)^vee. $
Localization of the kernel in $⨁_(v in J) I_v^vee$ has image
$ (calD∩Lambda_Q)\/(calH∩Lambda_Q) $
and kernel $(calH∩Lambda_Q)\/Lambda$.]

Indeed the integral sequence is exact at the two central terms of
$ L_3^circ → calD → H^4 (calX,ZZ_p (2)) → H^4 (calX^circ,ZZ_p (2)), $
where integral notation means inverse limits of the model twists. Use §19 and finiteness at each level. The first image is $Lambda$ by §52. Taking torsion in the injected quotient proves the kernel formula. Restricting to the local models gives reduction modulo $calH$ as asserted.

For the cokernel, the duals of the local quotients in §26 fit in
$ 0→W_J→(Q^circ)^vee→Q^vee→0. $
Applying this diagram to the two maps from $P'$ and dualizing shows that $E^(dsh,circ)\/E^dsh ≃ (W_J\/R_J)^vee$. Taking quotients by divisible subgroups is right exact on discrete groups of finite corank, for short exact sequences. Indeed a surjection carries the divisible subgroup onto a divisible subgroup of finite index in the target. In §28 the left term $coker d$ surjects onto its counterpart for the larger open condition. This proves the assertion including at two. #endproof

#small[For Theorem E take $J=T$ to include the whole support of the chosen cycle. Its class belongs to the kernel and its projection to one $I_v^vee$ already has order at least $p^(h_p)$. Deleting just that one fiber need not remove the other components.]

#pagebreak()

#head[54   /   A CONSISTENCY CHECK][The cost of removing good reduction]
#set text(size:12.27pt)
Suppose $P'$ finite. Rational Poitou–Tate gives full rank of $Lambda$ in $calH$ by relaxing the conditions over $J$. The edge correction at the real places has finite index and hence leaves this assertion unchanged. Write $l_J=ell(calH\/Lambda)$. We deduce
#note[$ b_4-b_4^circ=l_J+h-h^circ+sum_(v in J) (a_v-tau'_v). $]

In fact $ker r$ surjects onto $⨁ I_v^vee$ with kernel of length $l_J$. In the cokernel formula $R_J$ is now finite with length $h-h^circ$, since $ker(Phi→W_J)=Phi^circ$. At each $v$ the torsion of $B'_v$ has length
$ ell((B'_v)_tor)=tau'_v-ell(B_v)=tau'_v-a_v+ell(I_v), $
where $B_v$ without a prime is the Brauer quotient. Subtracting the two lengths gives the formula.

#sub[Cancellation with the extra columns]
Use Theorem D with the same integral tangent bases before and after deletion. Keep the old columns and augment $gamma$ by lifts to $L_3^circ$ of a basis of $Lambda$. The kernel of $L_3^circ→Lambda$ is exactly $L_3$ by localization, §3 and §52. Thus $alpha^circ=alpha$ and block triangularity gives $theta^circ=theta+l_J$. The change per newly omitted place from the explicit local terms is
$ u_v-tau'_v+delta_v=a_v-tau'_v. $
These changes cancel the displayed difference of the model contributions. The same compact exponent results for every choice of $J$.

#small[The size of the deletion kernel can grow without bound by Theorem E. Its cokernel and the new basis index enter with their own signs. One cannot infer growth of the compact exponent from the size of that kernel.]

#pagebreak()

#head[55   /   TWO SELMER RANKS][The determinant for arbitrary ranks]
#set text(size:12.14pt)
We remove the finiteness assumption on $P'$. The result concerns the arithmetic determinant itself. A real comparison for this larger line is a separate question.

Use the conventions of §§26–33. Pair $H$ with $H^*=⨁_(v in S) (L'_v)_fr$ by local duality and write
$ lambda':P'→H^*, quad K_0=ker lambda', quad Phi=ker rho. $
The first map is localization followed by projection. In particular $Phi⊂K_0$ has finite index. Use the following integral tuples, each a basis over $Q_p$ of the space specified.
#table(columns:(1fr,3.8fr),stroke:thin,inset:5pt,
 th[Tuple],th[Choice],
 [$z$],[In $L_3∩P$, spanning $P_Q$],
 [$gamma$],[In $L_3$, projecting to a basis of $(im lambda)_Q$],
 [$d'$],[In $Phi$, spanning $(K_0)_Q$],
 [$f'$],[In $P'$, projecting to a basis of $(im lambda')_Q$])
#v(5pt)
Put $z'=(d',f')$. All these choices exist by the finite indices and elementary linear algebra. Define
$ alpha=ell(L_3\/⟨z,gamma⟩), quad alpha'=ell(Phi\/⟨d'⟩), $
$ theta=ell((im lambda)^sat \/⟨lambda(gamma)⟩), quad
theta'=ell((im lambda')^sat \/⟨lambda'(f')⟩). $
Saturate in $H$ and $H^*$ respectively. In the definition of §31 include the further factor $(⋀ z')^(-1)$ in $det^(-1) P'_Q$ and call the resulting valuation $E_p^†$.

#note[*Theorem G.* For every $p$ with integral tangent bases at $T$,
$ E_p^†=b_4+theta-alpha-theta'-alpha'+epsilon_infinity
-sum_(v in T) delta_v+sum_(v in S) (u_v-tau'_v). $]
If $P'$ is finite then $theta'=0$ and $alpha'=ell(Phi)=h$. A rational change of either Selmer tuple is handled by the inverse wedge rule of §33. Only the torsion subgroup of $P'$ is identified with the arithmetic Brauer quotient at arbitrary ranks.

#pagebreak()

#head[56   /   PROOF OF THEOREM G][The dual index and its sign]
#set text(size:11.99pt)
Use $Y,J_c,R_f$ of §31. The Poitou–Tate description in §32 gives
$ Y_fr=(P'_fr)^*, quad
 0→(P'_tor)^vee→J_c→C_0^*→0. $
Indeed the Tate module of the dual discrete finite Selmer group is $P'_fr$ by §27 with the lattices interchanged. At infinity the discrete condition is zero. The two sequences for $S_n$ in §32 give
$ ell(Y[n])=ell(ct(E)[n]) $
at every level, by cancelling $P_tor\/n$ and the contribution of the free rank of $P$. Thus $ell(Y_tor)=ell ct(E)$. The free quotient of $Y$ supplies the inverse wedge of $z'$, so the determinant calculation gives
$ E_p^†=sum_(v in S∪T) u_v+e_infinity+ell ct(E)
-ell(P\/⟨z⟩)-ell(P'\/⟨z'⟩). $

#sub[Calculation on the dual side]
Write $t'=ell(K_0\/Phi)$, $i'=ell((im lambda')^sat \/im lambda')$ and $A=Q^vee$ in the notation of §26. Comparing $rho$ with the projection onto $A_fr=H^*$ gives the exact sequence
$ 0→A_tor\/rho(K_0)→(coker rho)_tor→(im lambda')^sat \/im lambda'→0. $
The first kernel before taking torsion is finite, so all torsion classes in the last group lift to torsion. Now §30 gives
$ ell ct(E)=b_4-w+i-ell(A_tor)+t'-i'. $
The exact sequences of the two localization maps yield
$ ell(P\/⟨z⟩)=alpha+r_infinity-w-theta+i, $
$ ell(P'\/⟨z'⟩)=alpha'+t'+theta'-i'. $
For the latter equality take the index first in $K_0$ and then in the image of $lambda'$. Substitute these expressions and use
$ ell(A_tor)=e'_infinity+sum_(v in S) tau'_v+sum_(v in T) a_v. $
The terms $w,i,t',i'$ cancel. Theorem A gives exactly Theorem G. #endproof

#pagebreak()

#let rel=math.upright("rel")
#let frB=math.frak("B")
#let frD=math.frak("D")
#let frA=math.frak("A")
#let cone=math.op("Cone")
#head[57   /   RELATIVE COHOMOLOGY][A second model for the dual group]
#set text(size:12.09pt)
Let $A=Sp calO_(K,S)$, $U=A[1\/p]$. For any of our families define relative cohomology by the cone
$ R Gamma_rel (calX\/A,F)=cone(R Gamma(A,F)→R Gamma(calX,F)). $
Here $cone$ denotes the cofiber, with no additional shift. Write $ZZ_p (1)$ for the derived inverse limit of the twists. Denote the retained local quotient and its global map by
$ frA=⨁_(v in T) L'_v\/B'_v, quad rho_T:P'→frA, quad P'_B=ker rho_T. $
Then
#note[$ C'=H^3_rel (calX\/A,ZZ_p (1)) ≃
 ker(H^1 (G,M')→⨁_(v in T) H^1 (K_v,M')\/B'_v). $]
Imposing $L'_v$ at $S$ gives $P'_B$. Imposing zero at $S$ and infinity instead gives $Phi$ of §55.

On $U$ the cone removes the base row of Leray. The remaining rows vanish through degree one, followed by $M'$ in degree two and zero in degree three. Thus relative degrees two and three compute degrees zero and one on $M'$. This description holds also with finite coefficients and over local fields, including the real field. In these degrees no term from geometric degree four contributes.

At $v in T$, the integer ring has zero cohomology in degrees two through four for $calT_r (1)$ by Kummer and #link(sato+"#page=52")[Sato duality] in dimension one. Its Picard and Brauer groups vanish, and degree zero with closed support at twist zero vanishes. The local relative model thus has the same cohomology as the absolute model in degrees two and three and zero in degree four by §3. In degree four use also vanishing in degree five on the base.

Consequently the local integral relative restriction in degree two is an isomorphism by §3 and in degree three is the inclusion of $B'_v$. Relative localization and §19 give the displayed assertion. Removing the base on the whole model accounts for the degree-three support coming from the local fields in twist one.

#pagebreak()

#head[58   /   KUMMER THEORY][A relative Brauer term]
#set text(size:11.96pt)
With the same convention on cones, let
$ frB=H^2_rel (calX\/A,bb(G)_m)[p^infinity], quad
 frD=H^3_rel (calX\/A,bb(G)_m)[p^infinity]. $
These groups depend on $p$ even where the subscript is suppressed.

#note[$ 0→frB→C'→T_p frD→0, quad
 frB=(P'_B)_tor, quad abs(frB)<infinity. $]
For the finiteness, the cone sequence expresses $frB$ as an extension of a subgroup of the kernel in base degree three by
$ B_A=(Br(calX)\/im Br(A))[p^infinity]. $
This last group injects into the Brauer quotient over $K$. Indeed the model Brauer group embeds in the generic one by regularity. If a constant extends on the model, it vanishes locally at each retained finite place. Evaluate on integral lifts of special points of degrees prime to its order as in §3. Thus the constant extends over the base by the residue sequence for Dedekind rings. Now apply #link("https://arxiv.org/pdf/math/0605351#page=2")[Skorobogatov–Zarhin, Theorem 1.2].

The kernel in base degree three is killed by the degree of any closed point of $X$. Normalize the base in the residue field of that point. Properness extends the point over this finite flat cover. Restriction and norm on cohomology of units compose to multiplication by the degree, since finite direct image on the étale site is exact and the norm on units has this property. Base torsion of bounded $p$-power order is finite by Kummer and finite-level finiteness.

In particular the full relative group in degree two is torsion, since the Brauer groups are torsion and the remaining kernel has bounded exponent. Reduction modulo $p^r$ therefore only uses its $p$-primary part. Now apply #link(sato+"#page=25")[Sato, Proposition 4.5.1] to both terms of the cone. The Kummer sequences in degree three have outer terms $frB\/p^r$ and $frD[p^r]$. Their inverse limits give the exact sequence, since all finite-level groups are finite. Its last term is free. All torsion of $C'$ satisfies the remaining compact finite conditions, proving the identification. The same sequences show that $frD$ is of finite corank with finite quotient by its divisible subgroup.

#pagebreak()

#head[59   /   BALANCING CONSTANTS][When the ordinary Brauer quotient suffices]
#set text(size:11.95pt)
View $frB$ as a subgroup of $overline(B)(X)[p^infinity]$ by §§30 and 58. This identification uses naturality of the relative Kummer boundary under restriction to the generic fiber. Its elements are the classes that extend modulo constants at every retained finite place. At $T$ this follows from §4. At the other good places use the Kummer sequence. Every invariant in geometric degree two modulo $p^r$ lifts over the local model by proper smooth base change and cohomological dimension one of the residue field. On the local generic fiber two lifts differ by a constant.

Represent an element by $b in Br(X)[p^infinity]$. At each retained finite place let $c_v in Br(K_v)[p^infinity]$ be the unique constant such that $b-c_v$ extends, using the evaluation argument of §58. Almost all are zero by spreading out. Let $D_S$ be the subgroup of $D=Q_p\/ZZ_p$ generated by the images of the local invariant maps on $p$-primary Brauer groups at $S$ and infinity. Then
#note[$ 0→B_A→frB→^(sigma) D\/D_S, quad
 sigma(b)=sum_(v∉S, v " finite") "inv"_v (c_v) mod D_S $
is exact. The image is cyclic and killed by $24$.]

Global reciprocity gives independence of the representative. If the sum vanishes in the quotient, choose balancing invariants at the omitted places. The Brauer local–global theorem gives a single constant with these prescribed invariants. Subtract it. The resulting class extends everywhere on the model. Indeed lift it at a fixed exponent to Kummer cohomology. Any such lift extends locally because the local extensions in the Brauer group have the same exponent and generic line bundles extend by regularity. Spread out and apply localization using §19 at $p$ and ordinary excision elsewhere. The converse follows by restriction.

For a closed point of degree $d$, evaluate over its residue field and use reciprocity there. At a retained place the extended part evaluates to zero and the remaining invariants sum to $d$ times the original invariant. Hence $d sigma=0$. The second Chern class of a K3 surface has degree $24$ by Noether’s formula. This gives the bound. Thus $frB=B_A$ whenever $S$ is nonempty or $p≥5$.

#pagebreak()

#head[60   /   LOCAL TESTS ON THE RELATIVE GROUP][A finite condition on third cohomology]
#set text(size:12.13pt)
At each $v in S$ or real $v$ use the local pair $X_v\/K_v$ and denote its relative groups of §58 by $frB_v,frD_v$. At a real place take $L'_v=H^1 (K_v,M')$. Write $n=p^r$. Relative Kummer and §57 give
$ 0→frB_v\/n→H^1 (K_v,M'\/n)→frD_v [n]→0, $
$ 0→(frB_v)^hat_p→H^1 (K_v,M')→T_p frD_v→0. $
As in §58, the relative degree-two group of units is torsion by restriction and norm. The Kummer sequences commute with the maps from the global pair. Here $frB_v$ may contain a divisible group. Its subgroup killed by $p$ is finite by relative Kummer in degree two, so its completion is finite and is the full torsion of the middle group. The Tate module in the second line is identified with the free quotient.

Let $F_v$ be the subgroup of $frD_v$ given by evaluating $(L'_v)_fr⊗D$ inside $(T_p frD_v)⊗D$. This inclusion uses saturation. At real places it is zero. In the first line the preimage of $F_v [n]$ is exactly the reduction of $L'_v$. Indeed evaluation at level $r$ identifies the quotient of this saturated lattice by $n$ with $F_v [n]$. Its lifts contain the kernel because integral torsion maps onto $frB_v\/n$.

#sub[The global groups]
Set $frD_f$ equal to the subgroup of $frD$ mapping into each $F_v$. Let $W_r^f$ be the subgroup of $W_r=H^3_rel (calX\/A,calT_r (1))$ mapping into the reductions of $L'_v$ at the same places. At two this can impose a genuine condition on finite coefficients at the real places. We obtain
#note[$ 0→frB\/n→W_r^f→frD_f [n]→0, quad
 0→frB→P'_B→T_p frD_f→0. $]
The first line follows by applying the local characterization to any global Kummer lift. For the second, take limits. Inside $C'$ this imposes the integral conditions since the $L'_v$ are closed. In particular $corank frD_f=rank P'$ without assuming either number is zero.

#pagebreak()

#head[61   /   THE FINITE LAYER][The missing kernel after reduction]
#set text(size:12.25pt)
Let $S'_r$ be the Selmer group on $M'\/n$ with the reductions of the compact finite conditions, including the reductions of full integral degree one at infinity. Use $G$ of §26. With $frA$ as in §57 we have the following exact sequence, with no surjectivity asserted on the right.
#note[$ P'_tor [n] →^(rho_T) frA[n] → W_r^f → S'_r → frA\/n. $]

To prove this, at each $v in T$ take the fiber of restriction from the integral relative local model complex to the relative generic complex, with twist one. By §57 its degree three is zero and its degree four is
$ H^1 (K_v,M')\/B'_v. $
The torsion subgroup is exactly $L'_v\/B'_v$ by saturation. Thus degree three of the fiber modulo $n$ is $(L'_v\/B'_v)[n]$ by the coefficient sequence. In degree three the local relative model modulo $n$ maps to the reduction of $B'_v$, since the next integral model group is zero.

Apply relative localization over $A$ using the sum of these fibers as the support term by §19. Degree two over $U$ is $H^0 (G,M'\/n)$. Its boundary to the degree-three support term is, up to sign, its integral Bockstein followed by localization modulo $B'_v$, by naturality of the two boundary maps. The Bockstein image is $P'_tor [n]$. A degree-three class over $U$ lifts precisely if every restriction at $T$ belongs to the indicated model image. Among reductions of $L'_v$ this is tested by the map to $(L'_v\/B'_v)\/n$. Imposing the other conditions gives the sequence.

#sub[Why the full quotient is needed]
For $Q_v=L'_v\/B'_v$, reduction of the inclusion gives
$ 0→L'_v [n]\/B'_v [n]→Q_v [n]→(B'_v∩n L'_v)\/n B'_v→0. $
For large $r$ the last term has length $ell(I_v)$. In the five-adic example of §10 it has length one already modulo five, whereas the first term is zero.

#pagebreak()

#head[62   /   THE LENGTH COMPARISON][An identity at every finite level]
#set text(size:12.28pt)
Put $d=rank P'$. We claim that for $n=p^r$,
#note[$ ell(frD_f [n])=r d+ell(ct(E)[n])+ell coker(S'_r→frA\/n). $]

Indeed use §32 for the interchanged pair of lattices. The finite Selmer sequence is
$ 0→P'\/n→S'_r→E^vee [n]→0. $
For clarity the compact finite complex for $M'$ can have degree-zero cohomology $C_0$. Its degree one remains $P'$ and its degree two is $E^vee$ by Poitou–Tate, since the discrete annihilator of the compact condition is the rational image. Derived reduction gives the sequence. The local reductions retain all degree-zero invariants, as in §32. Thus
$ ell(S'_r)=r d+ell(P'_tor [n])+ell(ct(E)[n]). $
The last equality uses equality of the lengths of the $n$-torsion and the quotient by $n$ of a finite group.

Now apply §61. The kernel of the first map is $frB[n]$ by §58. The groups $frA[n]$ and $frA\/n$ have equal lengths. Subtract $ell(frB\/n)$ from $ell(W_r^f)$ by §60. This proves the identity.

#sub[Stabilization of the last correction]
For sufficiently large $r$ the target $frA\/n$ is $frA$ and the images form a decreasing sequence. Their intersection is the image of the inverse limit by compactness of the finite sets of lifts. This limit of the $S'_r$ is exactly $P'$ since the compact conditions are closed and the degree-zero groups are finite at each layer. The eventual image is therefore $rho_T (P')$. Taking large $r$ gives
#note[$ ell ct(frD_f)=ell ct(E)+ell coker rho_T. $]
In particular the comparison sees the actual global image inside the sum of the local index groups. Calculating the orders of those groups separately would lose this information.

#pagebreak()

#head[63   /   THE RELATIVE FORMULA][Two relative groups and the exact exponent]
#set text(size:12pt)
Use the determinant of §55 with any tuples $z$ in $P$ and $z'$ in $P'_B$ that are bases over $Q_p$. This is allowed by the inverse wedge rule in §33. Let $overline(z')$ be the image in $T_p frD_f$. Keep integral tangent bases at $T$. Define
$ R_p=ell ct(frD_f)-ell frB-ell(T_p frD_f\/⟨overline(z')⟩). $
#note[*Theorem H.* At every prime, in any ranks,
$ E_p^†=R_p-ell(P\/⟨z⟩)+e_infinity+sum_(v in S) u_v-sum_(v in T) delta_v. $]
Indeed $ell(P'\/⟨z'⟩)=ell im rho_T+ell(P'_B\/⟨z'⟩)$. Apply §60 to the second index. Substituting §62 into the first formula of §56 cancels $ell im rho_T+ell coker rho_T=ell frA=sum_(v in T) a_v$ against Theorem A.

#sub[Computing the relative contribution]
One may start with any rationally independent tuple $z'$ in $P'_B$, including the empty tuple. Put
$ V_r=W_r^f\/im⟨z'⟩, quad g_r=ell(V_r), quad j_r=ell im(V_(2r)→V_r). $
Then $g_(r+1)=g_r$ at some level if and only if $z'$ spans $P'_Q$. At any such level one has
#note[$ R_p=g_r-2j_r. $]
In fact evaluation on the divisible part of $frD_f$ and §60 give
$ 0→(P'_B\/⟨z'⟩)\/p^r→V_r→ct(frD_f)[p^r]→0. $
For the left injection, reduction identifies $P'_B\/p^r$ with the preimage of the divisible part killed by $p^r$ in §60. This follows by comparing its kernel $frB\/p^r$ and quotient $T_p frD_f\/p^r$ with those of the preimage. The transition on the right from $2r$ to $r$ is multiplication by $p^r$. The elementary-divisor argument of §34 now gives both assertions. #endproof

#pagebreak()

#head[64   /   THE RANK-ZERO TEST][A criterion without a choice of cycles]
#set text(size:12.27pt)
Take $z'$ empty. No regulator or auxiliary localization columns are required to decide the following implication.
#note[If the lengths of $W_r^f$ and $W_(r+1)^f$ agree, then $P'$ and $frD_f$ are finite. Conversely, if $P'$ is finite then these lengths eventually agree. In that case
$ R_p=ell(frD_f)-ell(frB). $]
The criterion is a statement about finite cohomology groups and the specified local conditions. It gives no a priori stopping bound when the rank is positive.

#sub[Almost all coefficient primes]
Fix the model once and for all. At every sufficiently large $p$, for every $r≥1$,
#note[$ W_r=W_r^f≃S'_r, quad
ell(W_r)=r rank P'+ell(ct(E)[p^r]). $]
Indeed all places over $p$ are retained and unramified over $Q_p$. Thus $frA=0$ by §10. At the fixed omitted places §37 gives $L'_v=H^1 (K_v,M')$ by rational orthogonality since $L_v$ is torsion. Also $H^2 (K_v,M')=0$ for large $p$ by §40 and local duality. Hence the finite conditions there are vacuous even after reduction. The real groups vanish at odd primes. The global $P'_tor$ vanishes for large $p$ by §30 and the finiteness theorem of Skorobogatov–Zarhin. Now use §§61–62.

Consequently vanishing of just $W_1$ is equivalent, for such a prime, to the simultaneous vanishing of $P'_Q$ and $ct(E)$. Moreover $frD_f=frD$ there, since every local test is vacuous at every level and every discrete class occurs at a finite level by relative Kummer.

#small[At the exceptional primes omitting the local tests or the two end terms of §61 may change the answer. The criterion using $W_r^f$ itself holds without excluding any prime. The companion #raw("check_relative.py") tests the finite algebra on 648 integral complexes. It does not compute a geometric Selmer group.]

#pagebreak()

#head[65   /   THE LEADING TERM REVISITED][A uniform condition on a single group]
#set text(size:12.03pt)
Assume $s_0=0$ as in §18 and use the ordinary divisor-unit basis from §38. Choose the Betti and divisor bases as in §31 and a fixed rational tangent basis. Let
$ D_X=H^3_rel (calX\/A,bb(G)_m). $
This group is defined before choosing a coefficient prime. Choose a finite set $Pi$ of rational primes large enough to contain the exceptions of §64, primes under $S$ and primes dividing the denominators and indices of the bases. Enlarge it for the fixed Picard splitting field as in §38.

#note[*Corollary.* Away from $Pi$ the following conditions are equivalent.
+ The dual group $P'$ is finite at every such prime and the compact exponents have finite support there.
+ The group $⨁_(p∉Pi) D_X [p^infinity]$ is finite.

Whenever $p∉Pi$ and $P'$ is finite, one has
$ E_p=ell(D_X [p^infinity]). $]

Indeed the rational Artin part of $P'$ vanishes as in §38. The rank equality of §34 and $s_0=0$ show that the ordinary products span $P_Q$ when $P'$ is finite. Their index in $P$ vanishes for large $p$ by the unit calculation and the fixed good Frobenius argument of §38, which require no invariant test at the omitted places for this assertion. The omitted local $u_v$ vanish by §§39–40, and the different exponents over $p$ are zero. Apply Theorem H and §64. Conversely if the indicated primary subgroup is finite at a prime outside $Pi$, §60 and §64 imply finiteness of $P'$. This proves the equivalence.

#sub[What this leaves open]
For arbitrary $s_0$ with the bases and hypotheses of §42, Theorem H supplies each exponent in that formula, with the determinant adjustments of §33. For positive $s_0$ one still needs the missing motivic classes and their indices. Even when $s_0=0$ the equivalence above does not prove the required finiteness in general or identify the real period times the finite product with the analytic leading coefficient.