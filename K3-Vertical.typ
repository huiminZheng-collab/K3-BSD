// Typst 0.15. Self-contained. Compile with typst compile K3-Vertical.typ
#set document(title:"Vertical relations and the dual Selmer group of a K3 surface",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XVIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Vertical relations and duality #h(1fr)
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
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let cmon="https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf"
#let rank=math.op("rank")
#let Z=math.bb("Z")
#let End=math.op("End")
#let FF=math.bb("F")
#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let dualP=math.upright("D")
#let okref="https://github.com/huiminZheng-collab/K3-BSD/blob/76800801acb978177a61673fed40bea6dcc8f996/K3-OddKernel.pdf"
#let Hom=math.op("Hom")
#let lift=math.upright("lift")
#let gal="https://arxiv.org/pdf/1710.04577"
#let CH=math.op("CH")
#let Dec=math.op("Dec")
#let sat=math.upright("sat")
#let et=math.upright("ét")
#let old=math.upright("old")
#let Fr=math.op("Fr")
#let Nm=math.op("N")
#let KPr="https://github.com/huiminZheng-collab/K3-BSD/blob/d560e3624c56ca0ec281dc4c741a118400377ff9/K3-PointFields.pdf"
#let asaito="https://msp.org/ant/2007/1-2/ant-v1-n2-p02-p.pdf"
#let mpk="https://arxiv.org/pdf/1301.6326"
#let Sp=math.op("Spec")
#let Hdg=math.upright("Hdg")
#let clas=math.op("cl")
#let rd="https://github.com/huiminZheng-collab/K3-BSD/blob/a7e06c3831267090abc4818c504992bf2f7767ea/K3-ReductionDensity.pdf"
#let sch="https://www.dpmms.cam.ac.uk/~ajs1005/preprints/int.pdf"
#let sa="https://ems.press/content/serial-article-files/26173"
#let ss="https://ems.press/content/book-chapter-files/27505"
#let sR="https://github.com/huiminZheng-collab/K3-BSD/blob/0667fe202eacd293b52cf4c6f5f2cac30b485949/K3-SpinResidues.pdf"
#let Pic=math.op("Pic")
#let loc=math.op("loc")
#let cls=math.op("cl")
#let coker=math.op("coker")
#let tr=math.upright("tr")
#let tor=math.upright("tors")
#let cris=math.upright("cris")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:22.8pt,weight:"bold")[Vertical relations and the dual Selmer group of a K3 surface]
#v(5pt)
#tops[A geometric quotient and an integral comparison at large primes]
#v(6pt)
Let $X\/K$ be a polarized K3 surface over a number field. At good finite places take divisors on the special fiber modulo the saturation of the old divisor classes. Impose the relations given by boundaries of higher Chow classes, requiring their transcendental parts to be motivically integral away from the chosen places. Write $G_T$ for the resulting group with support in $T$. Its definition is independent of a coefficient prime.

For every sufficiently large prime $p$ set
$ D=H^1_f (K,Br(Xb)[p^infinity]), quad
 G= union_T G_T. $
The local conditions on the geometric Brauer module are propagated from its rational Tate module. The same $G$ works for all these primes, including the vertical divisors in characteristic $p$.

#note[*Main consequence.* Suppose the Hodge endomorphism field is totally real and the transcendental dimension over it is odd. If $G_w$ is torsion on a fixed positive upper density of split places as in §20, then for every sufficiently large $p$ the group $D$ is finite. If the integral regulators of §3 have rank at least the expected $s_0$ at that prime, then
$ G[p^infinity] ≃ Hom(D,Q_p\/Z_p). $]

Before any spanning hypothesis we obtain an exact sequence with two free terms and a finite-level bound for every K3 surface. We also give a determinant identity separating the index of any chosen regulator basis from the order of the dual Selmer group. The two hypotheses in the box concerning cycles are open in general. There is no complex special-value comparison in this note.

#pagebreak()

#head[02   /   GEOMETRY][The group of vertical relations]
#set text(size:12.25pt)
Fix a smooth projective K3 model outside a finite set $S$ of places. Take a finite Galois extension $J\/K$ defining a basis of $NS(Xb)$ by line bundles. Enlarge $S$ to exclude residue characteristic two and ramification of $J$ and to spread out the basis. Write
$ A=CH^2 (X,1)\/Nm_(J\/K) Dec_J, $
where $Dec_J$ is generated by products of divisors with constants over $J$. For a place $w$ outside $S$ set
$ L_w=Pic(X_w)\/(Pic(X_w)∩NS(Xb)_Q). $
The intersection is in the rational geometric Picard group of the special fiber via specialization. This quotient is free.

The map $partial_w:A arrow.r L_w$ is the boundary of a higher cycle, followed by this quotient. In a presentation by functions on curves take the vertical part of the sum of their divisors on the closures, using normalization and pushforward. Products over $J$ have only old boundaries, also after norm. Sections 4–5 give more detail.

#sub[Support]
For a finite set $T$ outside $S$ let $A_T$ consist of classes whose rational transcendental projection is integral in the sense of Scholl at every finite place outside $T$, including $S$. Write $A_0$ for empty support. Set
$ L_T=⊕_(w in T) L_w, quad
 G_T=L_T\/partial_T A_T. $
In particular $G_T$ is finitely generated. The groups for smaller supports inject into those for larger supports by §5. We write $G_w$ for singleton support.

This is a quotient of groups of divisors with specified relations. We make no identification with the full Chow group of a model. No global regular model at the bad primes is assumed.

#pagebreak()

#head[03   /   THE COMPARISON][Two free terms and a localization image]
#set text(size:12.08pt)
Put $W=T_p Br(Xb)$, $U=Hom(W,Z_p)(1)$, $V=U[1\/p]$, $r=rank W$.
Let $P=H^1_f (K,U)$ and $P^T$ its relaxation at $T$ as specified in §7. Use the rational preimage on lattices and rational image on discrete modules. Take $p$ sufficiently large for the whole note, independently of $T$ and all cycles. 

Write $M_T$ for the $Z_p$-span of projected étale regulators of $A_T$ in $P^T$ and $M_0$ for empty support. Let $D_T$ be the image of $D$ under the pairings of §7. Use $dualP$ for Pontryagin duality. Set
$ t=rank M_0, quad
 s_0=[K:Q](r-1)-sum_(v|infinity) dim_(Q_p) H^0 (K_v,V). $

#note[*Theorem A.* There is a natural exact sequence
$ 0 arrow.r P\/M_0 arrow.r P^T\/M_T arrow.r G_T ⊗ Z_p arrow.r D_T^dualP arrow.r 0 $
in which both regulator quotients are finite free. For every $a>=1$ one has
$ ell G_T [p^a] <= a(s_0-t)+ell D[p^a] $
with $ell$ denoting $Z_p$-length. The inequality holds also for the union $G$.]

*Theorem B.* Suppose $D$ is finite and $t>=s_0$. Then $P=M_0$ and $G_T [p^infinity] ↪ D_T^dualP$, with equality if $G_T$ is torsion. For totally real endomorphisms and odd relative dimension, torsion of $G_w$ on a positive upper density of places splitting in a fixed sufficiently large $J$ already implies finiteness of $D$. Theorem C in §20 gives the sharper detection statement needed on the first page.

#pagebreak()

#head[04   /   THE PROJECTOR][Removing the old component on cycles]
#set text(size:12.4pt)
Write $D_i$ for the chosen divisor basis and $B$ for its Gram matrix. For $z in CH^2 (X,1)$ put
$ z^tr=z-1\/[J:K] Nm_(J\/K) sum_(i,j)(B^(-1))_(i j) D_i dot u_j, $
where $u_j$ is the pushforward of $z_J dot D_j$ to $CH^1 (J,1)=J^times$. Use additive notation in tensor products. The correction is the projector onto old products. The contraction is basis independent and Galois invariant for a class from $K$. Over $J$ it acts as the identity on products. Restriction followed by norm is multiplication by the degree. Thus $z^tr$ depends rationally only on the image in $A$.

The usual isomorphism $CH^2 (X,1)_Q≃K_1 (X)_Q^((2))$ uses the Adams eigenspace of weight two. In this degree one can see it from coniveau. The middle term consists of functions on curves with zero total divisor modulo tame symbols. In total degree one the generic units that survive are constants, of weight one, and contributions from closed points have weight three. Purity shifts the weight of units on curves by one.

#sub[The boundary on a smooth model]
In §2 the generic divisor relation makes the sum vertical. Changing by a tame symbol changes that sum by a principal divisor on the fiber, since successive differentials in the coniveau complex of the regular model compose to zero. The connecting map of this complex uses the same lift by closures. We choose matching signs for the boundary and inertia.

On the smooth fiber filtration one on $K_0$ modulo filtration two is the Picard group by the determinant. Thus this calculation also reads the divisor component of the $K$-theory boundary.

#pagebreak()

#head[05   /   SUPPORT][Integral lifts and saturated subgroups]
#set text(size:12.17pt)
On a smooth model the rational localization boundary in weight two lies in the weight-one part of $K_0$ of the special fiber, identified with its rational Picard group. This uses the weight shift for the regular immersion of the fiber, whose normal line is trivial. Equivalently use the homological grading and Riemann–Roch transformation in #link(sch+"#page=8")[Scholl, §§2–3]. The connecting class of §4 in filtration one on the fiber is read modulo filtration two by the divisor map, and weight one meets filtration two trivially.

At $w$ outside $S$ the boundary of $z^tr$ is the orthogonal projection of the boundary of $z$. Indeed #link(sch+"#page=8")[Scholl, Proposition 2.2] identifies the rational boundary after cycle class with the inertia residue at an auxiliary prime distinct from the residue characteristic. Specialization is an isomorphism by smooth proper base change. On the degree-one edge the formula in §4 is precisely the orthogonal projection, by the product and trace rules. It commutes with passing to inertia and specialization. The divisor cycle map on the special fiber is rationally injective by Kummer theory. This proves the claim also at non-split places.

Scholl integrality at a smooth place means the rational class comes from $K_1$ of the model. By localization this holds precisely when the projected boundary is zero. At a place in $S$ use the integral subspace of #link(sch+"#page=2")[Scholl] as in #link(sa+"#page=50")[Sato, §10]. We only need its rational linearity and the finite-part result of §6.

Consequently $A_T$ is saturated in $A$, being defined by rational subspaces. For $T' subset.eq T$ the kernel of $partial_(T without T')$ on $A_T$ is $A_(T')$. This proves injectivity of $G_(T') arrow.r G_T$ and the assertion about empty support. #endproof

#pagebreak()

#head[06   /   REALIZATIONS][Finiteness away from the support]
#set text(size:12.06pt)
Exclude primes dividing $[J:K]$ or the old Gram determinant. The old lattice splits off by cup product, and the Kummer sequence identifies its orthogonal complement in geometric $H^2 (1)$ with $W$, self-dual by the form. Thus $U$ is the corresponding part of $H^2 (2)$. The projected class of $z$ agrees rationally with the regulator of $z^tr$ by the product and trace rules and the degree-one Hochschild–Serre edge.

We use the normalization in which a unit on a smooth divisor gives its Kummer class followed by Gysin. This agrees rationally with the degree-two Chern character. Restrict off the finite exceptional set of a presentation by functions on curves. There the functions are units on disjoint smooth curves and Riemann–Roch for the immersion gives precisely this leading term. Purity in codimension two makes restriction injective in degree three. See #link("https://www.ms.u-tokyo.ac.jp/journal/26-3-1.pdf#page=43")[Asakura–Sato, Theorem 10.1] and #link(ss+"#page=19")[Saito–Sato, §3.2].

#note[For $z in A_T$ the projected integral regulator is finite at every place outside $T$.]
Apply #link(sa+"#page=51")[Sato, Theorem 10.1 and Remark 10.2] with both indices two to $z^tr$. The geometric degree-three condition is automatic on a K3 surface. Away from $p$ there is no monodromy-weight assumption. Above $p$ take $p>=5$ unramified in $J$ over $Q$ and outside the residue characteristics of $S$. The model is smooth, so the identity alteration suffices and crystalline purity gives the required weight condition. Membership descends to the direct summand. Since the integral condition is a rational preimage this is enough. #endproof

For divisibility arguments we always use the actual integral cycle class, including its reductions. A rational comparison would not determine that information.

#pagebreak()

#head[07   /   LOCAL MAPS][A lattice of allowed residues]
#set text(size:12.36pt)
Write $C_w=H^1 (K_w,U)\/H^1_f (K_w,U)$. For $w$ outside $S$ we construct injections
$ j_w:L_w ⊗ Z_p ↪ C_w $
such that the projected regulator of every $z in A$ maps to $j_w partial_w z$. Define $P^T$ by permitting exactly these sublattices at the places of $T$ and retaining the finite conditions elsewhere. The group $D_T$ in §3 is the image under
$ D arrow.r Hom(L_T ⊗ Z_p,Q_p\/Z_p) $
obtained by localization and pairing with the $j_w$. This formulation avoids assuming that a lattice at a place above $p$ exhausts the local quotient.

#sub[Places away from the coefficient prime]
For $w ∤ p$, inertia restriction identifies $C_w$ with $U(-1)^(Fr_w=1)$ by the cohomological dimension of the residue field and torsion freeness of the inertia target. The divisor map is an isomorphism from $L_w ⊗ Z_p$ to this module. Indeed the Tate theorem for K3 surfaces over finite fields gives rational surjectivity, see #link(mpk)[Madapusi Pera, Theorem 1]. The geometric Picard lattice is saturated at $p$ by the Kummer sequence, and invariant classes descend over a finite field. The old summand splits integrally before taking invariants. Orthogonal projection thus gives the assertion. Compatibility follows from §5 since equality can be checked in the rational inertia target.

Consequently, when $T$ avoids $p$ the group $D_T$ identifies with the usual localization image by local duality. The next five sections prove the assertion about $j_w$ at the coefficient prime. They may be omitted for this restricted version.

#pagebreak()

#head[08   /   AT THE COEFFICIENT PRIME][Cohomology supported on the fiber]
#set text(size:12.1pt)
Let $F=K_w$ be unramified over $Q_p$, with residue field $k$. Write $cal(X)$ for our smooth projective model over the integers of $F$, $Y$ for its special fiber, $T_n$ for Sato’s $p$-adic étale Tate twist of weight two modulo $p^n$, and $U^+=H^2_et (Xb,Z_p (2))$. Enlarge the fixed exclusions so a polarization extends and has degree prime to $p$.

We use #link(ss+"#page=26")[Saito–Sato, §4.1, (S1)–(S7)] and #link(ss+"#page=29")[Lemma 4.2.3]. On the generic fiber the coefficient is $mu_(p^n)^(⊗2)$. By the vanishing of the odd geometric groups and the degree bound on Galois cohomology we have
$ H^3 (X_F,T_n)=H^1 (F,U^+\/p^n). $
The support calculation gives
$ H^3_Y (cal(X),T_n)=0, quad
 Pic(Y)\/p^n ≃ N^2 H^4_Y (cal(X),T_n) subset.eq H^4_Y (cal(X),T_n). $
Indeed the first group is the kernel of the divisor map modulo $p^n$ on $k(Y)^times$. There is no $p$-torsion in $Pic(Y)$ and the constants are $p$-divisible. The second group is the cokernel of that divisor map. Here $N^2$ means vanishing at the generic point of the special fiber.

Under localization a class of functions on curves with zero total generic divisor maps to the class of its vertical divisor in this subgroup. This is the connecting map on the coniveau row in Lemma 4.2.3. More explicitly, the class lifts to cohomology supported on the union of its generic curves by the row kernel, since their total divisor is zero. Take the boundary with support on the intersection of their closures with $Y$. At each vertical curve the map is the sum of orders by (S4), with a common sign fixed using a divisor times a uniformizer. Forgetting the curve supports gives the cokernel in the display. Changing the vertical entry changes the answer by a principal divisor. These identifications commute with reduction.

#pagebreak()

#head[09   /   THE TOP CLASS][An integral surjectivity argument]
#set text(size:12.05pt)
#note[*Lemma.* Restriction on $H^4 (cal(X),T_n)$ to the geometric generic fiber is injective for every $n$. Hence the boundary from $H^3 (X_F,T_n)$ onto $H^4_Y (cal(X),T_n)$ is surjective.]

For $n=1$ use proper base change and the ordinary Kato syntomic description in #link(ss+"#page=27")[Saito–Sato, after (S7)]. Work over the Witt vectors of $k$, which are the integers of $F$. For the smooth lift with trivial log structures the complex is the mapping fiber of
$ "inc" - phi_2 : Omega^(>=2)_(Y\/k) arrow.r Omega^bullet_(Y\/k), $
in the derived category, where $phi_2$ is divided Frobenius.

See #link("https://webusers.imj-prg.fr/~wieslawa.niziol/Chernclasses3.pdf#page=5")[Nizioł, §2.1.1, (2.2)] and the construction in #link(sa+"#page=61")[Sato, Appendix A.5] specialized to trivial log structures. The divided-power de Rham complex in the source has in degree $q$ the factor $J^([2-q])$ for the immersion of the lift modulo $p$. It computes the indicated truncation by the filtered divided-power Poincaré lemma. Locally one may embed the smooth lifted chart into itself, where $J=0$. For a common smooth ambient refinement the extra divided-power variables contract by sending $x^([m]) d x$ to $x^([m+1])$, preserving the shifted filtration. This computes the two objects and inclusion independently of the local Frobenius lifts.

Now $H^3_"dR"(Y\/k)=0$ and inclusion identifies both fourth groups with $H^2 (Y,Omega^2)=k$ by Hodge degeneration. The fixed space of a Frobenius-semilinear map on this line has dimension at most one over $FF_p$. Thus $ell H^4 (cal(X),T_1)<=1$. By (S6) the length at level $n$ is at most $n$. The square of the polarization class restricts to a generator of order $p^n$ by its degree, proving both assertions. #endproof

#pagebreak()

#head[10   /   THE LOCAL QUOTIENT][The integral lattice at the coefficient prime]
#set text(size:12.3pt)
Write $C=H^1 (F,U^+)$, $B=lim_(arrow.l n) H^4_Y (cal(X),T_n)$ and $R=Pic(Y)⊗Z_p$. The localization boundary gives
$ 0 arrow.r lim_(arrow.l n) H^3 (cal(X),T_n) arrow.r C arrow.r^delta B arrow.r 0. $
Indeed §§8–9 give exactness at every level and the groups are finite. On the left use (S7), and on the right use surjectivity. The coefficient triangles (S6) and the vanishing of $H^3_Y (cal(X),T_1)$ make the coefficient inclusions on degree-four support injective. Hence $B$ is torsion free. Explicitly, if $p b=0$, inclusion sends each $b_n$ to $p b_(n+1)=0$. Moreover $R subset.eq B$ is saturated. If $p b in R$, its first component vanishes, so by §8 it lies in $p R$. Cancel $p$.

The left term is exactly $H^1_f (F,U^+)$. Rationally this is #link(sa+"#page=41")[Sato, Theorem 9.1] with $i=r_"Sato"=2$. The equality range holds since $2>=2-p+3$ and the good fiber is pure. The geometric odd groups vanish, so the entire generic degree three is the degree-one edge. The torsion freeness of $B$ then gives equality integrally, including local torsion.

#note[*Local conclusion.* Inverting $delta$ modulo the finite condition gives a saturated inclusion
$ R ↪ H^1 (F,U^+)\/H^1_f (F,U^+). $]
It applies directly to the class of every higher cycle by §8. In particular a class whose boundary is divisible by $p^a$ has finite reduction modulo $p^a$. The next page identifies its image.

#pagebreak()

#head[11   /   THE LOCAL QUOTIENT][Identifying the geometric condition]
#set text(size:12.04pt)
Use the rational preimage to define $H^1_g$ on lattices. Then
$ Pic(Y) ⊗ Z_p ≃ H^1_g (F,U^+)\/H^1_f (F,U^+). $
Here $g$ denotes the de Rham condition. We give the extra argument since §10 alone suffices if one simply uses the smaller specified relaxation.

Let $j$ be the generic inclusion. If $delta x in R$, each finite boundary vanishes off a closed subset $Z$ of positive codimension in $Y$ by §8. On that open the finite class extends to $T_n$, so it maps to zero there in hypercohomology of $tau_(>=3) R j_* mu_(p^n)^(⊗2)$ by (S2). Its image is therefore zero globally by #link(ss+"#page=25")[Saito–Sato, Lemma 3.5.5] with $q=2$, twist two and codimension at least two. See also #link("https://arxiv.org/pdf/math/0610426#page=63")[Hagihara, Appendix A.2]. Thus the class comes from $tau_(<=2) R j_* mu_(p^n)^(⊗2)$. Such a lift in degree three is unique by truncation. Passing to the limit and rationalizing puts $x$ in $H^1_g$ by #link(ss+"#page=9")[Saito–Sato, Corollary 2.2.3].

For the reverse inclusion, (S5) bounds the dimension of the rational quotient by the rank of
$ lim_(arrow.l n) H^1 (Y,W_n Omega^1_(Y,"log"))=Pic(Y)⊗Z_p. $
Indeed the lower truncation gives all of $H^1_g$ rationally by the same corollary. On the smooth fiber the log sheaf in (S5) is the quotient of the sheaf of units by $p^n$ powers via $d "log"$. Thus the extra term in the inverse limit is $T_p Br(Y)=0$ by finiteness of the Brauer group of a K3 surface over a finite field, by #link(mpk)[the Tate theorem] and #link("https://www.jmilne.org/math/articles/1975a.html")[Milne, On the conjecture of Artin and Tate]. The inclusion has full rank and is saturated by §10. #endproof

#pagebreak()

#head[12   /   THE LOCAL QUOTIENT][Removing the old lattice at the coefficient prime]
#set text(size:12.35pt)
In the setting of §§8–11 the old summand of $U^+$ is $NS(Xb)⊗Z_p (1)$. Pass to a completion of $J$ to make the old classes constant. This extension is unramified of degree prime to $p$. Above it the quotient of local degree one by the finite subgroup on the old part is one copy of $Z_p$ per old divisor, by Kummer theory and valuation. Indeed the finite condition for $Q_p (1)$ consists of units after tensoring. The de Rham condition is unrestricted there.

Under §10 the product of an old divisor with a uniformizer gives exactly its specialization. This follows from the vertical divisor computation of §8. It also normalizes the possible common sign in the comparison. Taking invariants gives the entire old local quotient downstairs. To see this directly, use restriction followed by trace and divide by the extension degree. The local conditions descend by the same argument, and the vertical divisor specializes with multiplicity one by unramifiedness. The old lattice over the splitting field is saturated over $Z_p$ by the unit Gram determinant, as is its invariant part inside the invariant Picard lattice.

Thus §11 induces precisely
$ j_w:L_w⊗Z_p ≃ H^1_g (K_w,U)\/H^1_f (K_w,U) subset.eq C_w $
by taking the quotient by old classes on both sides. This proves the claim of §7 even at $p$, with the de Rham relaxation there. Neither ordinary reduction nor surjectivity of a global regulator was used.

#sub[Scope of the local statement]
The full Picard comparison in §11 only requires good projective K3 reduction over an unramified base, $p>=5$ and a polarization of unit degree. Passing to the projected lattice uses the additional fixed prime exclusions of §6.

#pagebreak()

#head[13   /   INTEGRAL REGULATORS][Why the two quotients are free]
#set text(size:12.4pt)
Let $U_a=U\/p^a$, $W_a=W\/p^a$. We shall use
$ A\/p^a A ↪ H^1 (K,U_a). $
This is the first equivalence of #link(rd+"#page=12")[Paired reduction tests, Theorem C]. We recall the proof to separate it from any density argument. Over $J$ the degree-three cycle map with finite coefficients is injective on $CH^2 (X_J,1)\/p^a$, by #link(asaito+"#page=7")[Asakura–Saito, (2-3)]. Its target identifies with degree one on geometric degree two. The old part of degree one is exactly accounted for by products since the old divisors are defined over $J$ and the constants give the full Kummer group. Hence zero projection gives divisibility modulo products there. Take the norm and invert $[J:K]$ modulo $p^a$. Conversely the norms have zero projection.

By §5, $A_T\/p^a A_T$ also injects. The groups $P^T$ are finitely generated over $Z_p$ by finite ramification and finiteness with finite coefficients, and torsion free because $H^0 (K,U_1)=0$. For this vanishing use a Galois scalar on the Kuga–Satake module acting trivially on $W$ and nontrivially on the cyclotomic twist modulo $p$, as in #link(rd+"#page=5")[Paired reduction tests, §5].

If $p x in M_T$ with $x in P^T$, write $p x$ as the image of $z in A_T ⊗ Z_p$. Its reduction in $H^1 (K,U_1)$ vanishes. Thus $z in p (A_T ⊗ Z_p)$ by the injection. Cancellation gives $x in M_T$. This proves freeness of $P^T\/M_T$, also for empty support. Moreover
$ P ∩ M_T=M_0 $
by §5, flatness of $Z_p$ and injectivity of $j_w$. #endproof

#pagebreak()

#head[14   /   POITOU–TATE][From local residues to a dual group]
#set text(size:12.34pt)
We have the exact sequence
$ 0 arrow.r P arrow.r P^T arrow.r L_T ⊗ Z_p arrow.r D_T^dualP arrow.r 0. $
The middle map uses the inverses of the injections in §7 on their images. To prove exactness, first allow the full local quotient $C_w$ at every $w in T$. Apply change of local conditions in #link(mil+"#page=65")[Poitou–Tate duality] with finite coefficients and take inverse limits.

More explicitly, the condition on $U_a$ is the reduction of the lattice condition, and the annihilator on $W_a$ is the inverse image of the discrete condition by #link(bk)[Bloch–Kato, §3] and local duality. As $H^0 (K,W_1)=0$ by #link(rd+"#page=6")[Paired reduction tests, §6], the dual global group at this layer is exactly $D[p^a]$. These groups are finite by restricted ramification. At every good place outside $T$ away from $p$ the conditions are unramified. In particular the finite groups can all be taken over one fixed ramification set for this $T$.

Inverse limits are exact here by finiteness. They recover the lattice groups since rational preimages are closed, and the localized targets are the full quotients $C_w$ by the local coefficient sequence and completeness. The dual of the direct limit on the other side is $D^dualP$. This proves exactness at the full local quotient.

Pull back to $L_T ⊗ Z_p$ by the $j_w$. The image in $D^dualP$ identifies with $D_T^dualP$ by duality since the local lattice is compact and its image is closed. Finally quotient the first two groups by $M_0,M_T$ and the local lattice by $partial_T A_T ⊗ Z_p$. The intersection at the end of §13 proves exactness on the left. This proves the sequence in Theorem A. #endproof

#pagebreak()

#head[15   /   AT FINITE LEVEL][A bound without a spanning hypothesis]
#set text(size:12.3pt)
Let $C_a$ be the finite Selmer group for $U_a$ with the unrelaxed conditions of §14. There is a canonical injection
$ G_T [p^a] ↪ C_a \/ (M_0\/p^a M_0). $
The indicated subgroup injects by saturation in §13 and the saturation of $P$ in global degree one.

Indeed represent an element by $y in L_T$ and choose $z in A_T$ with $partial_T z=p^a y$. Take the projected regulator of $z$ modulo $p^a$. It belongs to $C_a$ since at each place of $T$ a local integral lift of $j_w y_w$ can be multiplied by $p^a$ and subtracted. Changing $z$ by an element of $A_0$, or changing $y$ by a boundary and $z$ by the corresponding multiple, leaves the resulting coset unchanged.

If the coset is zero, subtract a class of $A_0$ giving the same reduction. The result lies in $p^a A_T$ by §13. Taking its boundary and cancelling in the free $L_T$ proves that $y$ is itself a boundary. The construction is compatible with enlarging $T$.

By finite Greenberg–Wiles duality,
$ ell C_a=a s_0+ell D[p^a]. $
See #link(rd+"#page=16")[Paired reduction tests, §16]. The finite invariants cancel against local torsion, the tangent dimension contributes $[K:Q](r-1)$ and the infinite places give the subtracted invariants in §3. This proves the bound, even on the union. In particular $G[p^infinity]$ is cofinitely generated, since its subgroup killed by $p$ is finite.

If $D$ is finite, $P\/p^a P$ injects into $C_a$ for all $a$, so $rank P<=s_0$ by division by $a$ and passage to the limit. If also $t>=s_0$, saturation gives $P=M_0$. The first part of Theorem B follows from the exact sequence and freeness. #endproof

#pagebreak()

#head[16   /   DETECTION][Why the split places suffice]
#set text(size:12.15pt)
Suppose the endomorphism field $E$ of the transcendental Hodge structure is totally real and $m=r\/[E:Q]$ is odd, necessarily at least three. Fix $J$ large enough for #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6] with connected image closure at the rational level. For large $p$ the image $Gamma$ of $G_J$ on $W$ is the product over $lambda|p$ of the full integral special orthogonal groups on unimodular modules of rank $m$ over the unramified rings $O_lambda$. See #link(okref+"#page=5")[OddKernel, §§5–6] for the image and the vanishing $H^1 (Gamma,W_1)=0$.

#note[For any cofinite set of good places split in $J$ away from $p$, the map from $D$ to the product of the local groups there is injective.]

It suffices to detect every nonzero element of $D[p]$. Represent one by a $W_1$-valued cocycle. It stays nonzero over $J$ by restriction and trace. Its restriction to the kernel of the image on $W_1$ over $J$ is a nonzero homomorphism by the vanishing above and inflation. Its image is stable under $Gamma$.

In a block where a value is nonzero, choose an orthogonal coordinate with nonzero component. In each block take the matrix fixing one axis and negating the others, fixing the chosen axis in that block. Take a Galois lift over $J$. Multiplying by a kernel element if necessary makes the value nonzero in the chosen residual coinvariant line. Chebotarev gives split places with this property. Conjugation preserves detection of a global class.

In each block the simple residual eigenvalue one lifts to an exact fixed line since the dimension is odd. The complement has invertible Frobenius minus one. Thus reduction embeds the residual coinvariant line into the discrete coinvariants by division by $p$. The localized class is nonzero. #endproof

#pagebreak()

#head[17   /   FINITENESS][Torsion at a set of places of positive density]
#set text(size:12.16pt)
Retain §16. Suppose $G_w$ is torsion on a subset of positive upper natural density among the split places. At each such place away from $p$, $D_w$ is finite by §14. We recall why this forces $D$ finite, following #link(sR+"#page=9")[Frobenius residue criterion, §9].

If $D$ is infinite, its finite $p$-torsion implies a nonzero Tate module. A compatible tower of classes of orders $p^a$ gives a cocycle $c:G_K arrow.r W$ by §14 and passage to the limit. Its rational class is nonzero since otherwise one bounded denominator kills the tower. It remains nonzero over $J$. On the kernel of $G_J arrow.r Gamma$ its values span a nonzero rational subspace by §16 and the vanishing for $W_1$ applied successively. This span contains a whole standard block by irreducibility over each coefficient field and restriction of scalars.

For a split Frobenius $sigma$ with linear action $g$, finiteness of the local image kills the divisible tower. Thus
$ c(sigma) in (g-1)W[1\/p]. $
Indeed the condition holds modulo the lattice after division by each $p^a$. On the compact joint image of the linear action and the cocycle, conditional Haar measure over $g$ is uniform on a translate of the image of the kernel. That image has infinite projection to the rational coinvariants, since every odd orthogonal block of determinant one has a fixed vector. Hence the displayed condition has conditional measure zero.

Use the image of $G_J$ in the joint image of $G_K$, a normal open subgroup. On the locus of maximal rank for $g-1$ the condition is closed. The complement has measure zero, by the proper algebraic rank locus in the open linear image. The closure is therefore null. This condition is conjugacy invariant, so finite Chebotarev approximation gives upper density zero. This is the desired contradiction. #endproof

#pagebreak()

#head[18   /   THE GLOBAL GROUP][One group for all sufficiently large primes]
#set text(size:12.37pt)
Suppose $G$ is torsion. This means precisely that every single good divisor direction outside $S$ admits a rational lift with the prescribed integrality away from that place. Indeed every element of $G$ is a finite sum of classes from singleton support.

Under the hypotheses on $E,m$ in §16, Theorem B gives finiteness of $D$ and §16 gives a finite detecting set $T$ with $D_T≃D$. Enlarge $T$ at will. If $t>=s_0$, then for each such $T$ the comparison map is an isomorphism
$ G_T [p^infinity]=G_T ⊗ Z_p ≃ D^dualP . $
These maps agree on inclusions, hence give the assertion on the first page under this stronger hypothesis. In fact one can choose at most $dim_(FF_p) D[p]$ places by successively reducing the kernel on $D[p]$.

#sub[Two additional conclusions]
Even without the rank hypothesis, if $G$ is torsion then
$ "corank"_(Z_p) G[p^infinity] <= s_0-t $
under the same odd relative dimension hypothesis, by §§15 and 17. This quantifies how much divisible vertical torsion could remain when too few integral classes are available.

If $G$ is torsion and the rank hypothesis holds for every sufficiently large $p$, the primary isomorphisms give
$ ⨁_(p ∉ Sigma) G[p^infinity] ≃ ⨁_(p ∉ Sigma) D_p^dualP, $
where $Sigma$ is a fixed finite set and $D_p$ denotes the group called $D$ at that prime. Finiteness away from $Sigma$ on one side is then equivalent to finiteness on the other. We make no claim of a uniform finite exceptional set for the rank hypothesis without assuming it.

#pagebreak()

#head[19   /   DETERMINANTS][Separating a basis index from the group order]
#set text(size:12.15pt)
Assume $D$ is finite. Choose $s_0$ elements of $A_0$ with independent regulators spanning the lattice $Z_0$ over $Z_p$. Then $P=M_0$ by §15. Take any finite support $T$ for which $G_T$ is torsion. Choose $h=rank L_T$ elements of $A_T$ whose boundaries are rationally independent. Write $B_T$ for their integral boundary matrix in a basis of $L_T$ and $Z_T$ for the span of their regulators together with $Z_0$. Section 14 gives
$ [P^T:Z_T]=[P:Z_0] p^(v_p (det B_T))\/abs(D_T). $
Indeed the boundary index of $P^T$ in the local lattice is $abs(D_T)$ and $Z_T ∩ P=Z_0$.

#note[If $D arrow.r D_T$ is injective the factor sought on the global arithmetic side is
$ frac([P:Z_0],abs(D))=p^(-v_p (det B_T)) [P^T:Z_T]. $]
By §13 we even have $P^T=M_T$, since the free quotient embeds in the finite group $G_T⊗Z_p$. Thus $[P^T:Z_T]$ is the index in the regulator image of all classes with this support. By §7 and §12 the chosen local lattices are saturated. Hence $P^T$ is saturated in global degree one. Its rank is $s_0+h$. Consequently the last index can be read by applying the single reduction test of #link(rd+"#page=4")[Paired reduction tests, §4] to the enlarged list. If its probability at level $a$ is $alpha_a$, then
$ [P^T:Z_T]=p^(a(s_0+h)) alpha_a $
as soon as successive values of the right hand side agree, by elementary divisors. The finite test does not itself construct a detecting set or rational lifts.

#pagebreak()

#head[20   /   FEWER LIFTS][Positive density suffices for the order formula]
#set text(size:12.13pt)
Retain the hypotheses on $E,m,J$ in §16. Let $cal(B)$ be the set of places split in $J$ outside $S$ with $G_w$ torsion. Write $c$ for its upper natural density relative to the split places.

#note[*Theorem C.* Suppose $c>0$. For every sufficiently large $p$, $D$ is finite and some finite subset $T$ of $cal(B)$ away from $p$ has $D_T≃D$. If also $t>=s_0$ at this prime, then
$ G[p^infinity] ≃ D^dualP, $
even when $G$ itself has positive rank.]

Finiteness follows from §17. To prove detection, fix $0!=x in D[p]$. The proof in §16 gives a nonzero translation image in $W_1$ over the kernel of the residual linear representation over $J$. In at least one block its projection spans the whole block over the residue field. Indeed, over that field take a basis in which the form is similar to a sum of squares. Even sign changes separate the axes since $m>=3$, and signed permutations permute them transitively. Only spanning over the residue field is needed.

Condition on a residual linear element $g$ with simple eigenvalue one in every block. The values of the cocycle on its lifts are uniform on a translate of this additive image. The projection of the latter to the chosen coinvariant line is nonzero by spanning, so has order at least $p$. The conditional chance of local vanishing is at most $1\/p$ by the lifting of the line in §16.

These counts use finite Chebotarev over $K$ in a joint quotient including $J$, conditioning on splitting in $J$. The good linear condition is invariant under conjugation, since the blocks are permuted. Equivalently one can use the condition that the total multiplicity of one is $[E:Q]$ over $FF_p$.

#pagebreak()

#head[21   /   THE DENSITY BOUND][An explicit threshold]
#set text(size:12.3pt)
The proportion of residual linear elements excluded in §20 is at most $2[E:Q](m-1)\/p$. We recall the count from #link(sR+"#page=7")[Frobenius residue criterion, §7]. In one block over a field of size $q$ put $N=m(m-1)\/2$. On skew-adjoint matrices $Y$ the polynomial
$ det(1+Y) dot [u] det(u+Y) $
has degree at most $2(m-1)$ and is nonzero, as seen on an orthogonal sum of invertible skew planes and a zero axis over the algebraic closure. The brackets take the linear coefficient in $u$. Where the polynomial is nonzero the Cayley map gives distinct special orthogonal elements with simple fixed line. There are at least $q^N-2(m-1)q^(N-1)$ of them. The group has order at most $q^N$ by the odd orthogonal order formula. Sum the failure bounds over the blocks.

Consequently, in addition to the fixed exclusions it suffices that
$ p > (1+2[E:Q](m-1))\/c. $
Then $cal(B)$ cannot be contained in the vanishing set for any nonzero $x in D[p]$. Choose a finite detecting set $T$ inside it as in §18. The group $G_T$ is generated by the finitely many finite $G_w$ there. Thus when $t>=s_0$, Theorem B identifies its primary part with $D^dualP$. On enlarging $T$, the primary groups still inject into this same dual, compatibly with that identification. Their union gives Theorem C. #endproof

If $E=Q$, almost every split place has $rank L_w=1$ by the regular locus of §17 and the finite field Tate theorem. One class in $A_(\{w\})$ with nonzero new boundary at each place of a positive-density subset therefore suffices for the lifting hypothesis. No uniform bound on the nonzero multiples is required.

#pagebreak()

#head[22   /   CONTEXT][What remains to be constructed]
#set text(size:12.26pt)
Consider a surface of geometric Picard rank one with $E=Q$. Then $r=m=21$. In addition to the fixed exclusions the threshold in §21 is $41\/c$. The input is a supply, at a fixed positive upper density of split places, of functions on curves with zero total generic divisor, a nonzero new vertical divisor at the chosen place, and integral transcendental projection everywhere else. Having a class with uncontrolled boundaries at other places would not suffice. For $c>0$ the count in §§20–21 itself gives finiteness for primes above the threshold, since the detecting set is finite and all its localization images are finite.

#sub[Related work]
The method of constructing vertical relations on self-products of modular curves has important precedents in Mildenhall and Flach. See also #link("https://arxiv.org/abs/math/0402006")[Kimura, Zero-cycles on self-product of modular curves]. The regulator and torsion comparisons in #link(ss)[Saito–Sato, A p-adic regulator map and finiteness results for arithmetic schemes] are particularly relevant. The quotient here retains only new divisor directions, with a condition on the projected class outside the selected support. For the distinction between Chow groups and Lichtenbaum Chow groups of models see #link("https://www.math.lmu.de/~axr/L-torsion.pdf")[Rosenschon–Srinivas]. No priority claim is intended.

#sub[Relation to the leading term]
The group $D$ uses degree-one Galois cohomology of a geometric Brauer module. It is distinct from the arithmetic Brauer group of the surface. Even the comparison of §20 does not construct a real regulator basis, identify the complex leading coefficient, or settle the exceptional primes. The results concern the integral global terms of a possible special-value formula. They do not assume a general special-value theorem for abelian varieties.