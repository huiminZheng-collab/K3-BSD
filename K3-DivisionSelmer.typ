// Typst 0.15. Self-contained. Compile with typst compile K3-DivisionSelmer.typ
#set document(title:"K3 Selmer classes in Kuga–Satake division fields",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#22634C")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XIV #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) K3 classes in Kuga–Satake division fields #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.45pt,fill:ink)
#set par(leading:0.82em,spacing:1.37em,justify:true)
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
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#E9F4EE"),stroke:(left:2pt+teal),breakable:false)[#body]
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
#let GL=math.op("GL")
#let divi=math.op("div")
#let an=math.upright("an")

#let SO=math.op("SO")
#let diag=math.op("diag")


#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"


#let cmon="https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf"




#let sz="https://arxiv.org/pdf/math/0605351"
#let Lie=math.op("Lie")



#let rank=math.op("rank")

#let Z=math.bb("Z")
#let End=math.op("End")
#let Res=math.op("Res")
#let et=math.upright("ét")
#let loc=math.upright("loc")
#let Tr=math.op("Tr")

#let FF=math.bb("F")

#let O=math.cal("O")

#let Hd=math.upright("Hdg")

#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let coker=math.op("coker")
#let Fr=math.op("Frob")
#let vol=math.op("dens")
#let dualP=math.upright("D")

#let okref="https://github.com/huiminZheng-collab/K3-BSD/blob/76800801acb978177a61673fed40bea6dcc8f996/K3-OddKernel.pdf"
#let OKR=link(okref)[OddKernel]
#let Spin=math.op("GSpin")
#let prim=math.upright("prim")
#let divs=math.upright("div")
#let idn=math.op("id")
#let rat=math.upright("rat")
#let intg=math.upright("int")
#let reg=math.upright("reg")
#let mm=math.cal("M")
#let Hom=math.op("Hom")
#let res=math.op("res")
#let pr=math.op("pr")

#let spref="https://github.com/huiminZheng-collab/K3-BSD/blob/0667fe202eacd293b52cf4c6f5f2cac30b485949/K3-SpinResidues.pdf"
#let SPR=link(spref)[SpinResidues]
#let ASref="https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf"
#let disc=math.op("disc")
#let cont=math.op("cont")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let MT=math.op("MT")
#let tors=math.upright("tors")
#let dist=math.op("dist")
#let SL=math.op("SL")
#let PGL=math.op("PGL")
#let ord=math.op("ord")
#let pro=math.op("Pr")
#let PI=math.op("Pic")
#let Tlat=math.cal("T")

#let scref="https://github.com/huiminZheng-collab/K3-BSD/blob/a5819b986a4e0d059c5b09d66ebeb9f6008013bc/K3-SpinContent.pdf"
#let SCR=link(scref)[SpinContent]
#let kza="https://arxiv.org/pdf/2103.09945"
#let kzb="https://arxiv.org/pdf/2505.02165"
#let oam="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Milnes-rationality-conjecture-for-abelian-varieties-October-7-2026/paper.pdf"
#let lift=math.upright("lift")
#let Nm=math.op("N")
#let cov=math.op("covol")
#let lat=math.cal("I")
#let LL=math.cal("L")
#let ZZ=math.cal("Z")
#let ash=math.op("Aut")
#let equalb=math.op("≍")
#let len=math.op("length")

#let Sel=math.op("Sel")
#let Sh=math.op("Ш")
#let MW=math.op("MW")
#let oo=math.op("O")
#let sl=math.op("sl")
#let hom=math.op("Hom")
#let shref="https://github.com/huiminZheng-collab/K3-BSD/blob/936ab4b9ae31335c8fe0d7e97c305a1bd790102d/K3-SpinHeights.pdf"
#let shar="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/paper.pdf"

#let Mat=math.op("Mat")
#let expn=math.op("exp")
#let Cl=math.op("Cl")
#let TSh=math.op("Ш")

#let sem="https://virtualmath1.stanford.edu/~conrad/mordellsem/Notes/L13.pdf"
#let ces="https://arxiv.org/pdf/1301.4724#page=7"

#let obs="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf"
#let Mob=math.op("μ")

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:24pt,weight:"bold")[K3 Selmer classes in Kuga–Satake #linebreak() division fields]
#v(7pt)
#tops[Evaluation at torsion points and a rank or Tate–Shafarevich alternative]
#v(6pt)
Let $X$ be a polarized K3 surface over a number field. For Theorems A–C assume the transcendental rational Hodge structure $T$ in $H^2 (1)$ satisfies
$ End_Hd (T)=Q, quad dim T=2n+1>=3. $
Pass to a fixed finite extension $J$ and choose a Kuga–Satake abelian variety $A$ as in §2. Write $N=2 dim A$ and
$ D_p=H^1_f (J,Br(Xb)[p^infinity]). $
For all sufficiently large primes $p$ and all $a>=1$ put
$ L=L_(p,a)=J(A[p^a], mu_(p^(a+kappa_p))). $
The shift $kappa_p$ in §3 depends only on residue field sizes at bad places and on $p$. It vanishes for everywhere good reduction. All these fields for a given $p$ lie in the same tower $J(A[p^infinity])$.

#note[*Theorem A.* Evaluation gives an injection of $Gal(L\/J)$-modules
$ D_p [p^a] ⊗_(Z\/p^a) A[p^a] ↪ Sel_(p^a)(A\/L). $
The first tensor factor carries trivial action. The image meets the Kummer image of $A(L)_"tors"$ trivially.]

This places the finite layers of a K3 group inside ordinary abelian Selmer groups. Theorem B in §9 makes the resulting alternative quantitative. For example, if $rank NS(Xb)=1$ under the hypotheses above and $D_p [p]!=0$, then
$ rank A(L_(p,1)) >= (N\/1024) phi(p-1)(1-1\/p)p^18 quad "or" quad dim_(FF_p) Sh(A\/L_(p,1))[p] >= N. $
Here $phi$ is Euler’s totient. Both alternatives involve varying fields.

#sub[Arbitrary K3 surfaces]
Theorem E (§21) removes both Hodge restrictions at the cost of a smaller multiplicity. It gives an injection of $floor(N\/dim T)$ copies of $D_p [p^a]$ into ordinary Selmer and a bound using abelian BSD data in §25.

#pagebreak()

#head[02   /   COEFFICIENTS][Putting the K3 module into endomorphisms]
#set text(size:11.86pt)
Fix the Kuga–Satake realization and field as in #link(scref+"#page=2")[SpinContent, §2]. We use only the characteristic-zero setup and the Galois action. The rational even Clifford algebra $C^+(P)$ of primitive twisted second cohomology acts by left multiplication on a sum of its regular modules identified with $H^1 (A(cc),Q)$. The integral lattice is as in that reference. On first cohomology the Galois action lifts the action on $P$ by spin similitudes, by #link(spref+"#page=3")[SpinResidues, §3]. It fixes the old divisor classes downstairs. Its kernel on $T$ therefore acts by scalars upstairs.

Write $W=T_p Br(Xb)$, $V=W ⊗ Q_p$, $B=V\/W$ and $U=T_p A$. The dependence on $p$ is implicit. Take $p$ outside a fixed finite set throughout. By #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6] as in #link(okref+"#page=2")[OddKernel, §2], we may take the image on $W$ to be $SO(W)$ with $W$ the unimodular transcendental lattice. The quotient in the Kummer sequence agrees with this lattice away from the divisor discriminant.

Use the equivariant inclusion
$ j:W arrow.r End_(Z_p)(U) $
given on first cohomology by $x mapsto x omega$, with $omega$ the product of a fixed rational orthogonal basis of $T$. Pass to the dual by transpose. The volume is central in the Clifford algebra of $T$ and is fixed downstairs. After excluding fixed denominators, $j$ is split as a map of lattices and its reduction contains an invertible operator. Indeed choose a fixed nonisotropic rational $x$ and exclude primes where $x^2$ or $omega^2$ fails to be a unit.

We require also $p>max(5,2N)$, good reduction of $A$ above $p$, no ramification of $J$ over $p$, and a $J$-polarization of degree prime to $p$. We take $J$ totally imaginary with $A$ everywhere semistable by #link(sem+"#page=24")[Conrad, §6]. All field enlargements precede the prime exclusions.

#pagebreak()

#head[03   /   BAD REDUCTION][How many roots of unity suffice]
#set text(size:11.95pt)
Write $F_i=J(A[p^i])$ for $i>=0$ and $F_infinity=union_i F_i$. Let $S$ be the set of bad finite places of $A$ and put
$ kappa_p=max_(v in S) v_p (q_v^(p-1)-1), quad q_v=abs(k_v), $
where $k_v$ is the residue field and the empty maximum is zero. Exclude also primes dividing a geometric component group order at any $v in S$. The Weil pairing for our polarization gives $mu_(p^i) subset F_i$, so
$ F_a subset.eq L=F_a (mu_(p^(a+kappa_p))) subset.eq F_(a+kappa_p). $
For $y|v$ in $L$ with $v in S$, its residue degree $f$ over $J_v$ is divisible by $p^a$. Indeed $q_v^f equiv 1 mod p^(a+kappa_p)$. The binomial theorem gives $v_p (q_v^((p-1) f)-1)=v_p (q_v^(p-1)-1)+v_p (f)$.

#sub[The inertial image at $v$]
Write $rho$ for the action on $U$. Semistability gives $(rho(sigma)-1)^2=0$ for all $sigma$ in inertia $I$, by #link(sem+"#page=20")[Grothendieck’s criterion and its proof]. The action modulo $p$ is nontrivial. Indeed $A[p]^I$ identifies with the geometric $p$-torsion of the special fiber of the Néron model. This follows over the strict henselization by smooth lifting and unique $p$-division in the reduction kernel. The component group contributes nothing. With torus rank $r_v>0$ the dimension is $N-r_v$, by the semiabelian exact sequence. Rank zero would give good reduction, also by the same calculation on all Tate module levels and the good reduction criterion.

Hence a tame $p$-generator acts by $1+B_v$ with $B_v^2=0$ and $B_v$ nonzero modulo $p$. Indeed inertia has pro-$p$ image, by unipotence modulo $p$ and the congruence filtration, and its maximal pro-$p$ quotient is $Z_p (1)$.

#pagebreak()

#head[04   /   LOCAL RESTRICTION][A vanishing lemma for extensions]
#set text(size:11.76pt)
Each class in $D_p [p^a]$ lifts uniquely in cohomology to $H^1 (J,W\/p^a W)$ by $B^(G_J)=0$ (§7), identifying $W\/p^a W$ with $B[p^a]$ by division by $p^a$. Use a representative $c$ and form the representation over $R_a=Z\/p^a$
$ tilde(rho)(sigma)=mat(1,j(c(sigma));0,1) mat(rho(sigma),0;0,rho(sigma)). $
At $v in S$ the image of inertia here is a $p$-group by §3 and the additive off-diagonal kernel. It is cyclic, as inertia has procyclic maximal pro-$p$ quotient. Its order divides $p^a$. Indeed every $p$-element in $GL_(2N)(R_a)$ has order dividing $p^a$, since modulo $p$ it is unipotent of order at most $p$ and each further $p$th power gains a congruence level. Its projection under $rho$ already has order $p^a$ by §3, since $(1+B_v)^i=1+i B_v$. Thus projection is injective on the inertial image.

Choose a lift $g$ of arithmetic Frobenius at $v$. A Frobenius lift at $y$ can be written $sigma g^f$ with $sigma in I$. Hence $rho(g)^f$ modulo $p^a$ is in the inertia image. So $tilde(rho)(g)^f$ has $p$-power order by the additive kernel. The prime-to-$p$ part of the order of $tilde(rho)(g)$ therefore divides $f$. Its $p$-part divides $p^a$, hence also $f$. Thus $tilde(rho)(g)^f=1$. Inertial injectivity now gives $tilde(rho)(sigma)=1$ as well. The representation is trivial on inertia at $y$ by that same injectivity. It is therefore trivial over $L_y$.

#sub[Good places away from $p$]
Here inertia acts trivially on $End U$ and on $W$. The discrete local condition is the image of the rational unramified one. Thus $c$ is zero on inertia by the injection into $B$. The evaluated classes over $L_y$ are unramified, hence local Kummer classes by good reduction and Lang’s theorem.

#pagebreak()

#head[05   /   AT THE COEFFICIENT PRIME][Evaluation through a finite flat extension]
#set text(size:11.78pt)
Fix a place $v|p$ of $J$ and set $k=J_v$. Let $c$ be the local cocycle with values in $W\/p^a W$ obtained in §4. By definition of $H^1_f (k,B)$ there is a rational finite cocycle $f$ in $V$ whose reduction to $B$ represents $p^(-a)c$. Modify it by a rational coboundary lifting the difference in $B$. There is now equality of cocycles modulo $W$. It follows that $p^a f$ is integral with reduction $c$ modulo $p^a$. This argument allows local invariants.

The image $z=j(p^a f)$ is a lattice cocycle for $End U$ with rational class in $H^1_f$. The extension of $U$ by $U$ with action
$ sigma mapsto mat(1,z(sigma);0,1) mat(rho(sigma),0;0,rho(sigma)) $
is crystalline after inverting $p$, where $rho$ denotes the Tate module action. Indeed it splits over $B_cris$ and both constituents are crystalline. The Hodge–Tate weights are those of the Tate module. By Breuil–Kisin, this lattice comes from a $p$-divisible group over $O_k$. See #link("https://www.math.uni-bonn.de/people/scholze/CDM.pdf#page=30")[Scholze, Theorem 4.18] in the convention with cyclotomic weight one.

Reducing the lattice extension modulo $p^a$ therefore gives a finite flat model of the middle term. Since $k$ is unramified and $p>2$, Raynaud’s theorem gives an exact sequence of finite flat group schemes with both ends $A[p^a]$ over $O_k$. Indeed the generic-fiber functor is fully faithful and reflects exactness here. See #link("https://math.stanford.edu/~conrad/papers/gpscheme.pdf#page=36")[Conrad, Lemma 4.1]. This step is carried out before passing to $L$.

Over each $L_y$ above $k$, pull back the sequence by any $t in A[p^a](L_y)$, extending the point by properness. The resulting flat torsor has class $sigma mapsto j(c(sigma))t$ on the generic fiber.

#pagebreak()

#head[06   /   EVALUATION][The map to ordinary Selmer groups]
#set text(size:12.02pt)
The flat torsor in §5 gives a local Kummer class. Indeed for an abelian scheme over the integers of a local field, flat descent, Lang’s theorem on the special fiber and smooth lifting give trivial first cohomology of the abelian scheme. Apply the flat Kummer sequence. The same proof with finite étale coefficients justifies the last assertion of §4. See #link(ces)[Česnavičius, Propositions 2.5 and 2.7].

For $x in D_p [p^a]$, choose a representative $c_x$ of the unique lift of §4. Set $R_a=Z\/p^a$ and $U_a=U\/p^a U=A[p^a]$. Define
#note[$ Phi_a (x ⊗ t)(sigma)=j(c_x (sigma)) t, quad sigma in G_L, quad t in U_a. $]
The target coefficients and the coefficients of $c_x$ are both trivial over $L$. The latter assertion follows from the inclusion $j$, which stays injective modulo powers of $p$. Consequently the formula is independent of representatives and bilinear. Conjugation on $G_L$ and the cocycle formula give equivariance under $Gal(L\/J)$ when $x$ is given the trivial action.

We use the ordinary $p^a$-Selmer group with local images of $A(L_y)\/p^a A(L_y)$ in first cohomology at every place. At bad places the homomorphism is zero by §4. At the other finite places §§4–5 give exactly the required conditions. The base is totally imaginary. Thus the formula lands in $Sel_(p^a)(A\/L)$.

#sub[Why restriction needs a proof]
Restriction to a large field can annihilate a class, and a finite flat evaluation need not be independent of the evaluations of the other classes. In §§7–8 we compute the joint image on the smaller absolute Galois group of the infinite division field. This also separates our image from Kummer classes of torsion points.

#pagebreak()

#head[07   /   RESTRICTION][The joint image over the division tower]
#set text(size:11.9pt)
Write $P_p=SO(W)$ and $M=W\/p W$. By #link(okref+"#page=5")[OddKernel, §§5–6], $M$ is simple over $FF_p$, with scalar commutant, no invariants and $H^1 (P_p,M)=0$.

Write $D_p [p^a]=⨁_i (Z\/p^(a_i)) x_i$ with $1<=a_i<=a$. The group is finite by finite coefficients and ramification restricted to finitely many places, as in #link(okref+"#page=11")[OddKernel, §11]. Use cocycles $c_i$ with values in $W\/p^(a_i) W$ at their own levels. The joint restriction to the kernel $N_T$ of the action on $W$ has image
$ R=⨁_i W\/p^(a_i) W. $
Indeed the classes modulo $p$ represent the independent socle elements $p^(a_i-1)x_i$. By inflation–restriction they stay independent on $N_T$. A proper image modulo $p$ would give a nonzero equivariant quotient to $M$ vanishing on the image, hence a relation by the scalar commutant. Apply Nakayama. This is the argument of #link(okref+"#page=9")[OddKernel, §9].

The image on $G_(F_infinity)$ is still all of $R$. Otherwise the quotient of $R$ by this image is an equivariant quotient of $N_T\/G_(F_infinity)$, which is central in the full linear action on $U$ by §2. Thus the quotient is trivial as a representation. This is impossible for any nonzero quotient of $R$ since its simple factors are copies of $M$. The argument uses that the restricted cocycle is a homomorphism and equivariant under conjugation.

#pagebreak()

#head[08   /   INJECTIVITY][Independence and the point torsion subgroup]
#set text(size:12pt)
A tensor in Theorem A can be written as $sum_i x_i ⊗ t_i$, with $t_i$ specified modulo $p^(a_i) U_a$. The map at level $a$ on $x_i$ uses $p^(a-a_i)c_i$ by compatibility of the unique cohomology lifts. The joint image calculation lets us select $sigma in G_(F_infinity)$ on which every coordinate except $i$ vanishes and $c_i (sigma)$ is any chosen element of $W\/p^(a_i) W$. Take one with $j(c_i (sigma))$ invertible at that level, by §2. Vanishing of the evaluation would give
$ p^(a-a_i) j(c_i (sigma)) t_i=0 " in " U_a, $
which forces $t_i=0$ modulo $p^(a_i) U_a$. This proves injectivity even on the indicated subgroup.

#sub[Removing point torsion]
A Kummer class from a torsion point of $A(L)$ restricts to zero on $G_(F_infinity)$. Prime-to-$p$ torsion contributes zero, and any division of a $p$-primary torsion point by $p^a$ can be taken in $A[p^infinity]$. Thus the intersection asserted in Theorem A vanishes. #endproof

The ordinary descent sequence now gives the numerical inequality
#note[$ N len_(Z_p) D_p [p^a] <= a rank A(L)+len_(Z_p) Sh(A\/L)[p^a]. $]
Only the bounded layers of the Tate–Shafarevich group enter this inequality.

#pagebreak()

#head[09   /   STRUCTURE][A common subgroup for all torsion points]
#set text(size:11.98pt)
Put $D_a^*=D_p [p^a]$, $s=2^n$, $l=N\/s$ and $Lambda=A(L)\/A(L)_tors$. Write $Gamma=Gal(L\/J)$. In the notation of Theorem A we have the following refinement.

#note[*Theorem B.* There is a unique subgroup $E_a subset.eq D_a^*$ for which the kernel of the composite
$ D_a^* ⊗ U_a arrow.r^(Phi_a) Sel_(p^a)(A\/L) arrow.r Sh(A\/L)[p^a] $
is $E_a ⊗ U_a$. All tensor products here are over $R_a$. Thus there are $Gamma$-equivariant injections
$ E_a ⊗ U_a ↪ Lambda\/p^a Lambda, quad
 (D_a^* \/ E_a) ⊗ U_a ↪ Sh(A\/L)[p^a]. $]

For $1<=t<=a$ define
$ R_(n,p)(t)=cases(phi(p^t)&"if " n=1, (1-1\/p)p^((2n-2)t)&"if " n>=2). $
If $E_a$ has an element of order $p^t$, then
$ rank A(L)-rank A(F_(t-1)(mu_(p^(a+kappa_p)))) >=l phi(p-1) R_(n,p)(t). $
In particular, below this rank threshold, the Tate–Shafarevich group contains an abstract subgroup isomorphic to
$ (p^(t-1) D_a^*)^N. $
Indeed $p^(t-1) E_a=0$ then, so multiplication by $p^(t-1)$ gives a surjection from the quotient to $p^(t-1)D_a^*$. Dualize and use noncanonical self-duality of finite abelian groups. For $t=1$ the full injection is equivariant.

The proof uses the two commuting algebras on $U$. Our choice of the volume of $T$ in §2 is important for compatibility with algebraic endomorphisms.

#pagebreak()

#head[10   /   THE TWO ALGEBRAS][The commutant acts on the evaluation map]
#set text(size:11.87pt)
Let $C_T=C^+(W)$ over $Z_p$, inside the even Clifford algebra of $P$ at $p$. The $G_J$ action on first cohomology lies in $C_T^times$. Indeed every rotation of $W$ is a product of an even number of reflections in vectors of unit norm by #link(okref+"#page=5")[OddKernel, §5]. Their Clifford product lifts this rotation and fixes the orthogonal complement by conjugation. The action of §2 differs by a scalar. The scalar is a unit by preservation of the lattice. We use $C_T$ on cohomology and its opposite on $U$.

The algebra generated by the image on cohomology over $Z_p$ is all of $C_T$. In a unimodular orthogonal basis each product of two distinct basis vectors is a unit scalar times such an image. These products generate. Moreover
$ C_T ≅ Mat_s (Z_p), quad s=2^n. $
For clarity, $W$ is a sum of $n$ hyperbolic planes and a unit line. Split off each plane using isotropy over $FF_p$, Hensel lifting and a dual isotropic vector. Multiplying the hyperbolic summand by the unit line generator identifies its Clifford algebra with rescaled form with $C_T$, by the ordered monomial bases. The split Clifford algebra acts on the exterior algebra on $n$ generators by exterior multiplication and contraction. These give matrix units by projecting to exterior monomials and moving between them. Equal ranks prove the assertion.

Thus $U$ is a sum of $l$ standard modules for the opposite matrix algebra, by the diagonal idempotents. By Faltings’s integral isogeny theorem
$ End_J (A) ⊗ Z_p = End_(G_J)(U) ≅ Mat_l (Z_p). $
Together the two algebras generate $End(U)$. The map $j$ of §2 lands in the first algebra on $U$, so it commutes with the second. The integral statement also follows from the rational one by saturation, since a morphism killing $A[p]$ factors through multiplication by $p$.

#pagebreak()

#head[11   /   THE KERNEL][Separating point classes from torsors]
#set text(size:12pt)
The map $Phi_a$ commutes with $End_J (A) ⊗ Z_p$ acting on $U_a$ and the Selmer group. This follows by moving the endomorphism past $j(c_x (sigma))$ in §6. The ordinary Kummer sequence is functorial for the same action. By equivariance under $Gamma$, the kernel in Theorem B is thus stable under the full algebra $End_(R_a)(U_a)$ acting in the second tensor factor.

Choose a basis of $U_a$. Project onto the first basis vector to define $E_a$ by the set of possible first coordinates of this kernel in $(D_a^*)^N$. The matrix units then give the kernel as $(E_a)^N$ and show uniqueness, independently of the basis. Here tensoring by $U_a$ preserves exact sequences since $U_a$ is free. This proves the assertion concerning the Tate–Shafarevich group.

The kernel maps into $A(L)\/p^a A(L)$ by inverse Kummer, then to $Lambda\/p^a Lambda$. The second map loses only the image of torsion, so §8 proves injectivity on the kernel. This proves the first part of Theorem B.

#sub[Input to the rank bound]
Suppose $x in E_a$ has order $p^t$. We have obtained
#note[$ U\/p^t U ↪ Lambda\/p^a Lambda, quad u mapsto "the free point class of " Phi_a (x ⊗ u). $]
This injection respects both $Gamma$ and the endomorphism algebra. In particular, a subgroup whose action on $U\/p^t U$ has order divisible by $p^t$ must exhibit at least that much $p$-power in its image on the rational representation $Lambda ⊗ Q$.

We will use an additive subgroup with a large normalizer, together with a commuting element acting by a primitive scalar on $U\/p U$. The latter supplies an additional rationality factor in the rank bound.

#pagebreak()

#head[12   /   INSIDE THE DIVISION GROUP][An additive group fixing the roots of unity]
#set text(size:11.87pt)
Split $W=Z_p e ⊕ W_0 ⊕ Z_p f$ as a module, where $e,f$ are isotropic, $e f+f e=1$ and $W_0$ is orthogonal to them. Its rank is $r=2n-1$. For $y in W_0$ put
$ u_e (y)=1+e y in C_T^times, quad u_f (y)=1+f y. $
Each family is additive under multiplication, since $e y e z=0$ and similarly for $f$. They lift rotations. For example conjugation by $u_e (y)$ fixes $e$, sends $z in W_0$ to $z+2(y,z)e$ and sends $f$ to $f-y-(y,y)e$. These formulas follow from the Clifford relations.

#sub[Removing scalar ambiguity]
Let $h_b$ scale $e,f$ by $b,b^(-1)$ respectively and fix $W_0$, with $b in Z_p^times$. Lift $h_b$ and the rotation of $u_e (y)$ by elements of $G_J$. On cohomology the second lift is a scalar times $u_e (y)$, and the first conjugates $u_e (y)$ into $u_e (b y)$. The commutator therefore acts by $u_e ((b-1)y)$. Use $b=2$ to realize all these operators in the first derived group. This works for $f$ as well.

In particular these lifts fix all $p$-power roots of unity since the cyclotomic character is abelian. This is where the use of a cyclotomic extension in §3 allows the full additive group to survive at precisely the desired level.

We obtain a subgroup $H subset.eq Gamma$ isomorphic to the additive group $W_0\/p^a W_0$ using $u_e$. On the roots of unity its action is trivial and on $F_a$ the dual action determines it uniquely. Faithfulness follows from the ordered Clifford monomials and the regular lattice of §2.

#pagebreak()

#head[13   /   SCALARS][A primitive scalar commuting with the additive group]
#set text(size:11.89pt)
Choose $y in W_0$ of unit norm $d=(y,y)$ and write $X=e y$, $Y=f y\/d$. Then $X^2=Y^2=0$, $X Y+Y X=-1$. Thus
$ ((1+X)(1+Y)(1+X))^2=(X+Y)^2=-1. $
By §12 the Galois image contains the scalar $-1$ on $U$.

The cyclotomic character maps onto $Z_p^times$ since $J$ is unramified at $p$. Select $gamma in G_J$ mapping to a Teichmüller unit $b$ of order $p-1$. Every square in $SO(W)$ belongs to the commutator group. Indeed the group is generated by involutions, by negating each reflection in an even product of unit reflections, using the odd dimension. Hence we can multiply $gamma^2$ by a product of commutators so as to act trivially on $W$, without changing its cyclotomic value $b^2$. By §2 this new element acts on $U$ by a scalar whose square equals $b^2$ by the Weil pairing. Either sign is available.

Take the image $tau$ with scalar $b$ in $Gamma$. It is central and has order $p-1$. Indeed it acts by $b$ on $U_a$ and by $b^2$ on the roots of unity. These actions determine it, and $b$ still has exact order $p-1$ modulo $p$. In particular it commutes with $H$.

#sub[The action of the normalizer]
Any lift of a rotation of $W_0$ fixing $e,f$ normalizes $H$ and acts on it by the given rotation. Lifts of $h_c$ act by arbitrary unit scalings $c$. Both assertions again follow by checking on $F_a$ and the roots of unity.

#pagebreak()

#head[14   /   RATIONAL POINTS][Counting simultaneous characters]
#set text(size:11.98pt)
Continue with the injection at the end of §11. Inside $Lambda ⊗ Z_p$ take the $b$-eigenspace of $tau$. It is a direct summand by the idempotent
$ 1\/d sum_(i=0)^(d-1) b^(-i) tau^i, quad d=ord(tau), $
since $p$ does not divide $d$. Modulo $p^a$ this summand contains the injected $U\/p^t U$. On the latter, $u_e (y)$ for a unit vector $y$ has order $p^t$ by §12. Thus its order on the summand in characteristic zero is at least $p^t$. After extending scalars to $overline(Q_p)$ there is a character $alpha$ of $H$ of order $p^j$, $j>=t$, occurring together with the eigenvalue $b$.

#note[Each nonzero simultaneous eigenspace for $H$ and $tau$ has dimension at least $l$. Indeed the algebra $End_J (A) ⊗ overline(Q_p) ≅ Mat_l (overline(Q_p))$ of §10 operates unitally on it, since it acts on rational points and commutes with $Gamma$.]

The representation on $Lambda ⊗ Q$ is rational. For the finite abelian subgroup generated by $H$ and $tau$ its character multiplicities are invariant under the absolute Galois group of $Q$ acting on roots of unity. The orders $p^j$ and $p-1$ are coprime. Thus we can keep $alpha$ fixed while sending $b$ to all primitive roots of order $p-1$. It follows that the $alpha$-space alone has dimension at least $l phi(p-1)$.

All characters in the normalizer orbit of $alpha$ occur with this same total multiplicity, by conjugation on the full representation. The remaining factor in the estimate comes from a lower bound for the orbit. In this argument $overline(Q_p)$ denotes an algebraic closure of $Q_p$, and the rational conjugacy assertion is applied in the cyclotomic field embedded there.

#pagebreak()

#head[15   /   THE ORBIT][The rank forced by a point class]
#set text(size:11.9pt)
Raising $alpha$ to the power $p^(j-t)$ gives a character of order $p^t$ in the dual of $H$. This operation is equivariant. By the perfect pairing of $W_0$, after choosing a primitive $p^t$th root, this character corresponds to a primitive vector $v$ modulo $p^t$. If $r=1$, the scalings in §13 already give at least $phi(p^t)$ distinct vectors.

#sub[Primitive vectors in rank at least three]
Suppose $r>=3$. The integral special orthogonal group of $W_0$ is transitive on primitive vectors modulo $p^t$ of a given norm. Modulo $p$, apply Witt’s extension theorem to the lines, including isotropic lines. If needed correct the determinant by a reflection orthogonal to the target vector. Its perpendicular contains a vector of nonzero norm since $r>=3$. Lift the resulting rotation integrally by lifting a product of reflections.

If vectors agree modulo $p^i$, $1<=i<t$, the target minus the current vector divided by $p^i$ gives $y$ orthogonal modulo $p$ to their common reduction $v_0$. Choose $z$ with $(z,v_0)=1$ modulo $p$. Lifting $z,y$, the skew map
$ B(w)=(z,w)y-(y,w)z $
takes $v_0$ to $y$ modulo $p$. The rotation $(1+p^i B\/2)(1-p^i B\/2)^(-1)$ gives the desired correction modulo $p^(i+1)$. This proves transitivity.

Split a hyperbolic plane from $W_0$. In one coordinate choose any unit, choose the $r-2$ outside coordinates arbitrarily, and solve uniquely for the partner coordinate giving the prescribed norm. Thus the orbit has size at least
$ (p^t-p^(t-1))p^((r-2)t)=(1-1\/p)p^((2n-2)t). $
Every counted character is nontrivial on $p^(t-1) H$ by its order. This subgroup fixes $F_(t-1)(mu_(p^(a+kappa_p)))$. Thus §14 bounds the rank increase over that field, proving Theorem B. #endproof

#pagebreak()

#head[16   /   DUALITY][Two copies in the finite quotient]
#set text(size:11.95pt)
Let $S_p (L)=Sel_(p^infinity)(A\/L)$ with local Kummer conditions. Put $C_p (L)=Sh(A\/L)[p^infinity]$ and $C^0=C_p (L)\/C_p (L)_divi$, dividing by its maximal divisible subgroup. This quotient is finite by finite $p$-Selmer and the structure of cofinitely generated $Z_p$-modules. Write $c_p (L)$ for the $Z_p$-corank of $S_p (L)$.

#note[*Theorem C.* There is a canonical subgroup $E_a subset.eq B_a subset.eq D_a^*$ such that $C^0$ contains an abstract subgroup isomorphic to
$ (D_a^* \/ B_a)^(2N). $
If $B_a$ has an element of order $p^t$, then
$ c_p (L) >= l R_(n,p)(t). $
When $C_p (L)$ is finite we have $B_a=E_a$, so the stronger rank increase in §9 applies to this same subgroup.]

*Proof.* The map from the source of Theorem A to $S_p (L)$ is injective. Indeed the kernel of the coefficient change on first cohomology is the Kummer image of $A(L)[p^infinity]$ by the multiplication sequence. Define $B_a$ by the kernel of the further map to $C^0$ as in §11. This kernel is $B_a ⊗ U_a$ by the same two algebras. It lies in $S_p (L)_divi$ because the point term $A(L) ⊗ Q_p\/Z_p$ in the descent sequence is divisible, so that sequence splits as a sequence of abelian groups.

For $x in B_a$ of order $p^t$ this embeds $U\/p^t U$ in the $p^a$-torsion of $S_p (L)_divi$. The latter is the reduction modulo $p^a$ of its Tate module, free of rank $c_p (L)$. Apply §§12–15 to this lattice over $Z_p$, retaining the matrix multiplicity and the normalizer orbit. Omit the rational conjugacy factor, since we only have a $Q_p$-representation. This gives the corank bound.

#pagebreak()

#head[17   /   THE PAIRING][Where the second copy comes from]
#set text(size:12pt)
The polarization of §2 gives a perfect Cassels–Tate pairing on $C^0$ with values in $Q_p\/Z_p$. Indeed its degree is prime to $p$, and the left and right kernels before taking the finite quotients are the maximal divisible subgroups. See #link("https://math.mit.edu/~poonen/papers/sha.pdf#page=2")[Poonen–Stoll, §1]. The pairing is invariant under $Gamma$ by functoriality under field automorphisms and invariance of the sum of local invariants.

Let $b,tau$ be as in §13. The image of $(D_a^* \/ B_a) ⊗ U_a$ is contained in the $b$-eigenspace of $tau$ on $C^0$. By invariance this entire eigenspace is perfectly dual to the $b^(-1)$-eigenspace. Indeed the averaging idempotents for these two eigenvalues are adjoint. They are orthogonal as operators since $b-b^(-1)$ is a unit, so the eigenspaces have zero intersection. Finite abelian groups are abstractly self-dual, giving the two copies in Theorem C. #endproof

#sub[An explicit bound on the order]
For example if $C_p (L)$ is finite and the rank increase in §9 is below the threshold for $t$, then
#note[$ v_p (abs(Sh(A\/L)[p^infinity])) >= 2N len_(Z_p)(p^(t-1) D_p [p^a]). $]
This uses the quotient argument of §9. Still assuming finiteness, at $a=t=1$ even a single nonzero class forces either the rank increase there or a $p$-torsion subgroup of dimension at least $2N$. One may use this conclusion with the finiteness theorem claimed in the #link(shar)[OpenAI preprint on Tate–Shafarevich groups]. The unconditional formulation with $C^0$ and $c_p (L)$ avoids relying on that preprint.

#pagebreak()

#head[18   /   PASSAGE UP THE TOWER][A compatible injection at infinite level]
#set text(size:11.93pt)
Fix $p$ as above. Write $L_a=L_(p,a)$ and define the ordinary Selmer group over $F_infinity$ as the direct limit of $S_p (L_a)$ under restriction. These fields are nested and cofinal in the division tower. There is a $Gal(F_infinity\/J)$-equivariant injection
#note[$ D_p ⊗_(Z_p) U ↪ Sel_(p^infinity)(A\/F_infinity). $]
Indeed on $D_p [p^a] ⊗ U$ take Theorem A with the second factor reduced modulo $p^a$, then pass to $S_p (L_a)$ as in §16. On going up one level, the lift of the same class is represented by $p c_x$ modulo $p^(a+1)$. Evaluation on the reduction of the same Tate vector gives the coefficient inclusion $A[p^a] ↪ A[p^(a+1)]$ after restriction. The injections therefore give the claimed injection in the limit.

#sub[Growth at a fixed prime]
If $D_p$ is infinite, its finite $p$-torsion implies it has elements of order $p^a$ for every $a$. Choose any $1<=t<=a$. By Theorem C either
$ c_p (L_a)>= l R_(n,p)(t) quad "or" quad
 v_p (abs(C^0))>=2N(a-t+1). $
Here $C^0$ is at $L_a$. The second inequality follows because an element of order $p^a$ retains order at least $p^(a-t+1)$ in $D_a^* \/ B_a$ if $B_a$ is killed by $p^(t-1)$. If all the groups $C_p (L_a)$ are finite, the first alternative can be replaced by the rank increase in §9.

More precisely, let $r$ be the corank of $D_p$, which is cofinitely generated by finiteness of $D_p [p]$. On any subsequence with $1+c_p (L_a)=p^(o(a))$ we have
$ liminf_(a arrow.r infinity) v_p (abs(C^0))\/a >= 2 N r. $
Take $t=ceil(epsilon a)$ for $0<epsilon<1$. Eventually $p^(t-1)B_a=0$, so the quotient in §16 has length at least $r(a-t+1)$ by §9. Let $epsilon$ decrease to zero. A lower limit below $2N$ therefore forces $D_p$ finite.

#pagebreak()

#head[19   /   EXTRACTING THE SCALAR PART][A test using intermediate fields]
#set text(size:11.9pt)
Fix $a,p$ and let $m=p-1$. The element $tau$ in §13 is central of order $m$. For each $d|m$ set $M_d=L^(⟨ tau^d ⟩)$. Define two integers, using the Möbius function $mu$, by
$ r_star = sum_(d|m) mu(m\/d) rank A(M_d), quad
 h_star = sum_(d|m) mu(m\/d) v_p (abs(C^0 (M_d))). $
Here $C^0 (M)$ is the $p$-primary Tate–Shafarevich group over $M$ modulo its divisible subgroup, as in §16.

#note[*Corollary D.* Suppose $C_p (L)$ is finite. For $1<=t<=a$,
$ r_star < l phi(p-1) R_(n,p)(t) quad ==> quad
 2N len_(Z_p)(p^(t-1)D_p [p^a]) <= h_star. $
In particular, at $a=t=1$, if the rank inequality holds and $h_star < 2N$, then $D_p=0$.]

*Proof.* For rational points the invariants under $tau^d$ give $A(M_d)$. After extension of scalars the Möbius sum selects just the eigenspaces of exact order $m$. Every simultaneous eigenspace counted in §14 with eigenvalue conjugate to $b$ lies there, and so do all its translates under the normalizer, since $tau$ is central. Thus the stated rank inequality forces $p^(t-1)E_a=0$.

On $p$-primary Tate–Shafarevich groups, restriction identifies $C_p (M_d)$ with the invariants under $tau^d$. Restriction and corestriction preserve local triviality, and both the degree and the size of the group acting are prime to $p$. Use the two composites, multiplication by the degree and the sum of translates. In particular all these groups are finite. The same Möbius sum on lengths selects exactly the eigenspaces of order $m$ over $Z_p$. Both eigenspaces in §17 occur, giving the bound by §9. Finally a $p$-primary group with no $p$-torsion is zero. #endproof

#pagebreak()

#head[20   /   APPLICATION TO BSD][Normalized abelian leading coefficients]
#set text(size:11.89pt)
For this section assume the statement of #link(obs)[OpenAI, The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields, Theorem 1.1] for $A$ over the fields $M_d$. We refer to the preprint dated 25 December 2026. None of the proofs in §§2–19 uses its analytic assertions.

Write $L_M (s)=L(A\/M,s)$ including all finite factors and omitting the gamma factors. Set $u_M=ord_(s=1) L_M (s)$ and $L_M^*=lim_(s arrow.r 1)(s-1)^(-u_M)L_M (s)$. Define
$ beta_M=frac(L_M^* abs(A(M)_tors) abs(A^∨(M)_tors),Omega_M (A) R_M (A) product_(v " finite") c_v (A)). $
Use the period of that theorem, including the absolute discriminant to the power $-dim(A)\/2$ and the finite differential factors, the absolute determinant of the Poincaré height pairing with the dual summed over $M$ on bases modulo torsion, and the local Tamagawa numbers. The assumed statement gives $beta_M=abs(Sh(A\/M))$. Only after this identification do we take a valuation.

#note[In Corollary D one may therefore use
$ r_star=sum_(d|m) mu(m\/d) u_(M_d), quad
 h_star=v_p (product_(d|m) beta_(M_d)^(mu(m\/d))). $]
At level one, absence of the indicated central zeros in the primitive part and a $p$-unit normalized product suffice to prove $D_p=0$. The criterion permits nonzero orders and nonunit products up to the precise bounds in §19.

These are statements about central values and zeros of abelian varieties over several fields. Even a proof of the assumed theorem for every such field does not by itself bound either displayed integer as $p$ or $a$ varies. The height argument in #link(shar)[the companion finiteness preprint, §30] ends with a positive constant for fixed geometric data and a fixed base field.

#pagebreak()

#head[21   /   GENERAL K3 SURFACES][Transfer without a Hodge restriction]
#set text(size:11.91pt)
Let $X$ now be any polarized K3 surface over a number field $K$, with
$ r=dim_Q T=22-rank NS(Xb), quad 2<=r<=21. $
We retain the field enlargement $J$, abelian variety $A$, $N=2 dim A$, and $L=L_(p,a)$ of §§2–3, with the changes in §22. For $M=K,J$ put
$ D_p (M)=H^1_f (M,Br(Xb)[p^infinity]). $
As throughout this paper, the discrete local conditions are images of the rational ones, unramified away from $p$ and crystalline at $p$.

#note[*Theorem E.* For all sufficiently large $p$ there are $k=floor(N\/r)$ vectors in $U=T_p A$ such that simultaneous evaluation at their reductions gives injections, for every $a>=1$,
$ (D_p (J)[p^a])^k ↪ Sel_(p^a)(A\/L) $
whose images meet the point torsion Kummer subgroup trivially. These injections are compatible in the sense of §18 and yield
$ D_p (J)^k ↪ Sel_(p^infinity)(A\/F_infinity). $
They restrict to injections with $K$ in place of $J$ in the sources.]

The vectors are chosen once for each $p$. The individual copies need not be stable under the whole Galois group of the division field. Scalar actions persist and give the numerical bounds in §25. Restriction from $K$ is injective once $p$ does not divide $[J:K]$, by corestriction, and it preserves the local finite conditions.

#sub[Strategy]
First show that each class is detected on the kernel of the division representation. Then choose vectors so that the evaluations on an arbitrary tuple of values in $W\/p^a W$ recover that entire tuple. This avoids requiring independence of the conjugates of a single class when $T$ has extra endomorphisms.

#pagebreak()

#head[22   /   THE LINEAR IMAGE][Detecting one class over the division tower]
#set text(size:11.86pt)
Use the Kuga–Satake construction of #link(scref+"#page=2")[SpinContent, §2] on $P$ of dimension 21, with the same regular lattice. The proof of #link(spref+"#page=3")[SpinResidues, §3] only requires the divisor action and the commutant action to be trivial and determinant one on $P$. Arrange these over $J$ as before. Thus the kernel of the action on $W$ acts by scalars on $U$. Use $j(x)$ from §2 with the volume $omega_P$ of $P$ in place of that of $T$. This works for either parity of $r$. All fixed rational decompositions and basis choices are integral and unimodular at the primes considered, after excluding finitely many.

Put $E=End_Hd (T)$ and let $G_p$ be the image on $W$. For large $p$,
$ (W\/p W)^(G_p)=0, quad H^1 (G_p,W\/p W)=0. $
Indeed after a fixed field extension #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6] supplies the full integral Mumford–Tate factors for large $p$. For $E$ totally real with $dim_E T$ odd, use #link(okref+"#page=5")[OddKernel, §§5–6]. In the remaining cases the group contains the central scalar $-1$ on $W$, by the special orthogonal and unitary descriptions in #link(cmon+"#page=15")[Cadoret–Moonen, proof of Proposition 6.2]. This kills invariants and first cohomology since inner conjugation with coefficient action induces the identity and 2 is invertible.

Hence $B^(G_J)=0$. At level one inflation–restriction detects each nonzero class on $N_T$. Its restriction is an equivariant homomorphism. If zero on $G_(F_infinity)$ it factors through the central scalar quotient $N_T\/G_(F_infinity)$ and takes invariant values, impossible. Multiplying a nonzero class of order $p^i$ by $p^(i-1)$ now gives detection at every level, using the compatible coefficient inclusions of §8.

#pagebreak()

#head[23   /   CLIFFORD MULTIPLICATION][A simultaneous choice of Tate vectors]
#set text(size:11.95pt)
We claim that one can choose $t_1,...,t_k in U$ with
#note[$ W^k arrow.r U, quad (x_i) mapsto sum_(i=1)^k j(x_i)t_i $
a split injection of $Z_p$-modules. This $k$ is maximal by ranks.]
It suffices to choose the vectors modulo $p$ to get an injection. A nonzero maximal minor then lifts to a unit. For the remainder of §§23–24 in the counting argument all spaces are over $FF_p$.

Take the $t_i$ independently and uniformly. For a fixed nonzero tuple $(x_i)$, failure on that tuple has probability $p^(-d)$ where
$ d=dim sum_i im j(x_i). $
Indeed the displayed sum of independent evaluations is uniform on this image. It suffices to count tuples up to common nonzero scalar.

#sub[The three possible bounds on $d$]
If the span of the $x_i$ contains a nonisotropic vector, then $d=N$ since the corresponding Clifford element is invertible. Otherwise the span is totally isotropic, of dimension $h<=floor(r\/2)$. We have $d=N\/2$ for $h=1$ and $d>=3N\/4$ for $h>=2$.

To see this, recall that $j$ on $U$ is the transpose of left multiplication by $x omega_P$ on the regular modules. For isotropic $x$ the kernel there equals the kernel of multiplication by $x$ into the odd algebra since $omega_P$ is central and invertible. Extend $x$ to an ordered basis of $P$ with $x$ first. Its kernel consists of the span of even monomials containing $x$. Indeed left multiplication inserts $x$ in all other basis monomials. Exactly half contain $x$. For two independent orthogonal isotropic vectors put them first and second. They anticommute, so the common kernel is spanned by monomials containing both, exactly one quarter. Passing to the dual proves the bounds.

#pagebreak()

#head[24   /   COUNTING][Bounding the probability of a relation]
#set text(size:11.95pt)
The contribution to the union bound from tuples whose span contains a nonisotropic vector is at most
$ ((p^(r k)-1)\/(p-1)) p^(-N) <= 1\/(p-1). $
For $h>=2$ there are at most $p^(r h)$ choices of an ordered spanning basis for the isotropic space and $p^(h k)$ choices of tuples in it. Since $h k<=N\/2$, their total contribution is at most
$ r p^(r^2-N\/4). $
This tends to zero since $r<=21$ and the regular lattice gives $N>=2^20$.

For $h=1$ and $r>=3$ the same estimate by spanning vectors gives a contribution at most $p^(r+k-N\/2)$, again tending to zero. For $r=2$ there are at most two isotropic lines by nondegeneracy. Each gives at most $(p^k-1)\/(p-1)$ projective tuples. Thus the last contribution is at most $2\/(p-1)$ in this case. The sum is below one for large $p$, proving the claim of §23.

#sub[Proof of Theorem E]
For each tuple of Selmer classes evaluate their lifts at the chosen vectors and add the results, as in §6. The local arguments of §§3–6 used only semistability, the stated prime exclusions and the integral equivariant inclusion into endomorphisms. These hold with $omega_P$ as well. On $G_(F_infinity)$ we apply the split injection of §23 pointwise to the restricted cocycles. A zero sum forces all restricted cocycles to vanish, hence every class is zero by §22. Torsion Kummer classes vanish on this subgroup, and the argument of §18 gives compatibility at all levels. This proves Theorem E. #endproof

The count uses only the rank of the regular Clifford module and the dimension of the transcendental subspace. No compatible choice of vectors across different primes is required.

#pagebreak()

#head[25   /   THE GENERAL BOUND][A scalar estimate for every K3 surface]
#set text(size:11.65pt)
By Serre’s homothety theorem, as stated by #link("https://arxiv.org/pdf/1710.04577#page=7")[Galateau–Martínez, Theorem 3.1], the image on $U$ contains all scalar $c$th powers for a fixed positive integer $c$. Apply the theorem at all $p$-power levels and use compactness. Choose a Teichmüller scalar $b$ in this subgroup of order $m=(p-1)\/gcd(c,p-1)>2$ for large $p$. It gives a central element $tau in Gamma$ of order $m$ by the argument of §13. Use $r_star,h_star$ of §19 for this $m$ and $tau$. Write $s_b$ for the corank of the $b$-eigenspace of $S_p (L)$.

#note[*Corollary F.* With the notation of §21, for all sufficiently large $p$ and every $a>=1$,
$ (N\/r) len_(Z_p) D_p (K)[p^a] <= a s_b + h_star\/2. $
The same bound holds with $J$ in place of $K$. If $C_p (L)$ is finite, replace $s_b$ by $r_star\/phi(m)$. Assuming abelian BSD as in §20 both terms on the right can then be read from that section, with the new $m$.]

*Proof.* Each evaluation lies in the $b$-eigenspace by §6. In $S_p (L)$ its full image from §21 has intersection with the divisible part of length at most $a s_b$. Its remaining quotient lies in the $b$-part of $C^0$ by §16, of length at most $h_star\/2$ by §§17 and 19. Here restriction and corestriction give the same identification for the finite quotients even with divisible parts, since averaging with the prime-to-$p$ degree splits off invariants and preserves divisibility. Under finiteness the rational point representation gives equal multiplicities for primitive characters, so $s_b=r_star\/phi(m)$.

This gives the assertion with $floor(N\/r)$ on the left. Apply it to $A^r$ with the same fields and scalar. Require $p>2r N$ here. The bad set and division fields are unchanged and the scalar acts diagonally. The regular multiplicity and both right-hand terms scale by $r$, and $floor(r N\/r)=N$. Divide by $r$. #endproof

#pagebreak()

#head[26   /   CONTEXT][What the transfer leaves open]
#set text(size:11.98pt)
For the number-field leading term in weight two, the transcendental group $D_p$ is on the dual side of the Bloch–Kato problem for $h^2 (X)(2)$. The coefficient $Br(Xb)[p^infinity]$ is a geometric Galois module. The Bloch–Kato group considered here is different from the arithmetic Brauer quotient of $X$ and from the kernel defined by requiring literal local vanishing everywhere.

A separate problem is the construction of global regulator classes and the calculation of their integral indices. Even vanishing of all the $D_p$ would leave that problem. In the Euler product over all finite places the divisor contribution to $L(H^2 (X),s)$ produces poles at $s=2$. The center in weight two is $3\/2$. The abelian leading coefficients in §20 enter at $s=1$ through evaluation at torsion points. We have no identity of these products with the weight-two leading coefficient.

#sub[Related arguments]
#link("https://arxiv.org/abs/1210.6085")[Bruin–Najman] study restrictions on rank growth through rational representations of Galois groups. For the factor $R_(n,p)(t)$ compare #link("https://arxiv.org/pdf/1403.3722#page=2")[Bardestani, Karimianpour, Mallahi-Karai and Salmasian, Theorem 1] on faithful representations of adjoint Chevalley groups over finite local rings. Their type $B_n$ bound for $n>=3$ has the same numerical factor. We count characters directly because the point representation need not be a faithful representation of that adjoint group. The matrix multiplicity and the simultaneous scalar action in §14 use the abelian variety.

For the independent localization approach to the same dual Selmer group see #link(shref)[Short endomorphisms and global residues for K3 surfaces]. The present argument uses no algebraicity of a Kuga–Satake correspondence on a product with the K3 surface. It uses the Galois realization on cohomology and the endomorphisms of the abelian variety.