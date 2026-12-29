// Typst 0.15. Self-contained. Compile with typst compile K3-Inose.typ
#set document(title:"Integral descent from Kummer squares to K3 surfaces of discriminant two",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXVI #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) K3 surfaces of discriminant two #h(1fr)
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
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let fin=math.upright("fin")
#let Frob=math.op("Frob")

#let forms="https://github.com/huiminZheng-collab/K3-BSD/blob/5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let RR=math.bb("R")
#let GL=math.op("GL")

#let even="https://github.com/huiminZheng-collab/K3-BSD/blob/3a4f7ae7bc71164946701d1ee0d63b2cf17f432b/K3-Even.pdf"
#let sz="https://arxiv.org/pdf/0911.2261"
#let sz2="https://arxiv.org/pdf/1612.05993"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let calC=math.cal("C")
#let calL=math.cal("L")
#let calD=math.cal("D")
#let calF=math.cal("F")
#let coker=math.op("coker")
#let Bl=math.op("Bl")

#let bi="https://github.com/huiminZheng-collab/K3-BSD/blob/4ac83f2a1b44cf035f46ed9c464b2137a34b31a7/K3-BoundaryIndex.pdf"
#let kk="https://arxiv.org/pdf/1409.2931"
#let SL=math.op("SL")
#let disc=math.op("disc")
#let diag=math.op("diag")
#let II=math.upright("II")
#let sld=math.frak("sl")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Integral descent from Kummer squares \ to K3 surfaces of discriminant two]
#v(6pt)
#tops[A leading coefficient with nineteen rational divisor classes]
#v(6pt)
#set text(size:11.87pt)
Let $E\/Q$ have even squarefree minimal discriminant $Delta$ in absolute value and let $E[p]$ be irreducible for $p=2,3,5,7$. Put $K=Km(E times E)$. Let $Y\/Q$ be a projective K3 surface satisfying

+ Galois acts trivially on $NS(overline(Y))$.
+ A rational algebraic correspondence over $Q$ identifies the transcendental quotient of $Y$ with $Sym^2 H^1 (E)$.

#note[*Theorem A.* The geometric Picard rank of $Y$ is nineteen, the absolute Néron–Severi discriminant is two and $Y$ is geometrically non-Kummer. For all sufficiently large finite sets of primes $S$ there are isomorphisms
$ H_S (Y) ≃ H_S (K) ≃ ⨁_p H_f^1 (Q, ad^0 (T_p E) ⊗ (Q_p \/ZZ_p))^*. $
Here $H_S$ is the integral divisor boundary cokernel of §2 and the star denotes Pontryagin duality.]

The proof first determines the integral transcendental lattice from the rational representation. It then divides the action of a correspondence on boundary images at every prime in its denominator. We exhibit the Inose family explicitly. Sections 14–15 give a transfer principle over number fields.

#small[This note uses #link(bi)[The integral boundary index of Kummer squares] as an input. The numerical formula uses Allen’s deformation theorem with the convention of #link(even+"#page=3")[the even level note, §3]. This is a research draft without a claim of priority or external peer review.]

#pagebreak()

#head[02   /   CONVENTIONS][The arithmetic group and the scalar]
#set text(size:11.85pt)
For a K3 surface $Z$ define $calC_S (Z) ⊆ CH^2 (Z,1)$ by requiring its rational transcendental projection to be Scholl integral at the places of $S$. The projection subtracts the divisor projector formed with the inverse intersection matrix. We use #link(sch+"#page=4")[integrality via alterations] as in #link(bi+"#page=3")[the boundary index note, §3]. Put
$ H_S (Z)=coker(calC_S (Z) →^partial ⨁_(q ∉ S) Pic(Z_q)). $
Here $Z_q$ is the smooth special fiber over $FF_q$ and $partial$ is the vertical divisor boundary. All sums have finite support. A sufficiently large $S$ means any finite superset of a fixed finite set depending on the curves, surfaces and chosen correspondences.

Write $N=|Delta|$, $r$ for the number of prime factors of $N$ and $e$ for the indicator of $Delta>0$. Let $m$ be the modular degree of $E$ and $omega$ a minimal differential. Define $D_infinity=2 pi abs(integral_(E(cc)) omega ∧ overline(omega))$.

#note[*Theorem B.* Under the assumptions of §1,
$ |H_S (Y)|=m\/2^(r-1+e), $
$ lim_(s→2) (s-2)^19 L_fin (H^2 (Y),s)
= D_infinity frac(2^(r-2+e),N) |H_S (Y)|. $
The hypotheses hold for the Inose model of §9 attached to $E,E$. For fixed $E$ this is the only isomorphism class over $Q$ by §13. The orders are unbounded as $E$ varies.]

The right side uses an elliptic period and a group of cycles on $Y$ itself. The analytic function includes all finite bad factors. We do not replace the specified strict boundary problem by an unrestricted vertical kernel.

#small[For the second hypothesis of §1 it also suffices that the good primes satisfying $"#" Y(FF_q) ≡ 1+a_q (E)^2 mod q$ have upper natural density exceeding one half, by #link(forms+"#page=2")[K3-Forms, §§2–3]. The first hypothesis on divisors is still required.]

#pagebreak()

#head[03   /   THE ORTHOGONAL LATTICE][What constant divisor classes force]
#set text(size:11.92pt)
For $Z=Y,K$ use $H_Z=H^2 (Z(cc),ZZ(1))$ and $A_Z=NS(overline(Z))$. The orthogonal $T_Z=A_Z^perp$ and the quotient $B_Z=H_Z \/A_Z$ satisfy $B_Z=T_Z^∨$ integrally by unimodularity and primitivity. Comparison gives the same description over $ZZ_p$ with Galois action. By hypothesis $rank T_Y=3$. The discriminant modules of $A_Y$ and $T_Y$ are Galois equivariantly identified, with opposite forms. Indeed both are the quotient of $H_Y$ by $A_Y ⊕ T_Y$, via orthogonal projection. Thus Galois acts trivially on $T_Y^∨ \/T_Y$ at every prime.

Write $W=sld_2 (ZZ_p)$ for the trace-zero endomorphisms of $T_p E$ in a basis. A fixed rational correspondence as in §1 identifies $T_Y$ rationally with the adjoint by the polarization. Under this identification write $L$ for the image lattice and $alpha tr(X Y')$ for its form. The scalar exists by Serre open image and absolute irreducibility of the rational adjoint. We may rescale the identification locally, changing $alpha$ by the inverse square.

#note[*Lattice claim.* At every prime $L$ is homothetic to $W$. After scaling to equality the scalar is a unit.]

For odd $p$ the residual image contains $SL_2 (FF_p)$. Indeed $E[p]$ is absolutely irreducible by #link(bi+"#page=2")[the boundary index note, §2]. Inertia at two contains a transvection by $v_2 (Delta)=1$. Two conjugate transvections with different fixed lines give both elementary subgroups. Their trace-zero adjoint module is irreducible, including for three. Conjugate by upper and lower elementary matrices and extract the linear terms by differencing at $±1$. Any invariant subspace is then an ideal of the simple Lie algebra $sld_2$.

#pagebreak()

#head[04   /   AT TWO][Excluding the other trace lattices]
#set text(size:11.6pt)
At odd $p$ scale into $W$ with nonzero reduction. Irreducibility and Nakayama give $L=W$. The trace pairing is unimodular, so $alpha$ is integral. If divisible by $p$, the nontrivial module $p^(-1)L\/L$ would lie in the trivial discriminant module. This proves the odd assertion.

Now take $p=2$. Write $H=diag(1,-1)$, $X=E_(12)$, $Z=E_(21)$. The trace dual of $W$ is
$ M=ZZ_2 H\/2 + ZZ_2 X+ ZZ_2 Z. $
Scale so that $L⊆M$ but $L⊈2M$. Its pairing cannot be everywhere even. Otherwise $L\/2L$ would occur in the trivial discriminant module. But a lift of a residual three-cycle acts with adjoint trace zero modulo two, by $(tr g)^2 \/det g-1$, whereas the identity has odd trace. This trace is independent of the lattice.

For any element with strictly half-integral diagonal the trace of its square has valuation $-1$. Evenness of the K3 lattice would force $4 ∣ alpha$, making the whole pairing on $M$ even. Hence $L⊆W$. The image modulo two on the two off-diagonal coordinates is nonzero and therefore full. Indeed the swap and a transvection act there by the standard irreducible plane. Two elements with independent projections have unit trace pairing, so $alpha$ is integral and hence a unit.

If $L≠W$ its image in $W\/2W$ is a complementary plane to the scalar line. The only invariant such plane is $a=b+c$ in coordinates $a H+b X+c Z$, by the swap and transvection. Consequently
$ v=(H+2X+2Z)\/4 in L^∨. $
Write $4v=I+2R$ with $R=mat(0,1;1,-1)$. Modulo two $R$ has order three. Conjugation by a residual transposition sends it to its inverse, which differs by $I$. Thus $(g-1)v=(g R g^(-1)-R)\/2 ∉ W$ for any lift of that transposition. This contradicts triviality on the discriminant module and proves the claim. #endproof

#pagebreak()

#head[05   /   DESCENT OF DIVISORS][A zero-cycle of degree one]
#set text(size:11.9pt)
The trace form has determinant $-2$. Sections 3–4 therefore give $|disc T_Y|=|disc A_Y|=2$. This also excludes every geometric Kummer surface. Indeed on the Kummer surface of an abelian surface $D$ the transcendental orthogonal lattice is $T_D$ with its form doubled. To see this, the quotient pullback followed by blowdown gives an integral isomorphism of transcendental quotient lattices by #link(sz+"#page=5")[Skorobogatov–Zarhin, Proposition 1.3], Kummer theory and comparison. Dualize and use that the composite on $T_D$ is multiplication by two. Thus a rank-three Kummer transcendental lattice has discriminant divisible by eight.

#sub[Descent without a rational point]
Every element $D in A_Y$ is invariant. Its line bundle obstruction $b(D) in Br(Q)$ is killed by the Euler characteristic $2+D^2 \/2$. Indeed lifting Galois action up to scalars on the line bundle gives a scalar two-cocycle. On the determinant of cohomology this cocycle is raised to the Euler characteristic, hence becomes a coboundary.

For any prime $p$ we can find two vectors modulo $p$ with unit intersection and both Euler characteristics units. For odd $p$ use a hyperbolic pair for $D^2 \/2$ over $FF_p$, since the form is nondegenerate of rank nineteen. For $p=2$ the polar form has rank eighteen. In a nondegenerate eighteen-dimensional complement to its radical take two orthogonal hyperbolic pairs $e_i,f_i$ for the quadratic refinement, by the classification over finite fields. Use $e_1+f_1$ and $e_1+e_2+f_2$. They pair to one and each has quadratic value one.

Lift the two classes integrally. Multiples prime to $p$ descend, giving by intersection a zero-cycle of degree prime to $p$. As this works for every prime, an integral combination gives degree one. Thus $Br(Q) → Br(Y)$ is injective and all classes descend. The same splitting by a zero-cycle works after any extension.

#pagebreak()

#head[06   /   SPECIALIZATION][The integral quotient at each good prime]
#set text(size:11.55pt)
Put $D=E times E$. The orthogonal lattice of $D$ with twist one is the trace-zero lattice by integral Künneth, the axes and diagonal. Its Kummer counterpart agrees as a Galois lattice, by §5. Thus the rational identifications of §1 give a $Q$-linear isomorphism $B_K ⊗ Q → B_Y ⊗ Q$ carrying one lattice to a homothetic lattice at every prime by §§3–4 and duality. Only finitely many primes require any scaling. A single rational scalar makes this an integral isomorphism with integral inverse. Both maps are induced by rational correspondences over $Q$. Indeed the transpose induces the adjoint in the opposite direction and the composites are nonzero rational scalars on the transcendental parts by absolute irreducibility and Betti comparison.

Choose integral correspondences $C,C'$ inducing $a$ times this isomorphism and $b$ times its inverse, respectively, for positive integers $a,b$. Enlarge $S$ to spread the correspondences and old divisors and include all primes dividing $a b$ and the two old discriminants. At $q ∉ S$ put
$ L_q (Z)=Pic(Z_q) \/ (Pic(Z_q) ∩ (A_Z)_Q), $
using geometric specialization. The specialized old lattice is primitive since a saturation index would have square dividing its discriminant and any prime in that index differs from $q$. For such a prime primitivity follows from smooth proper base change and the geometric Kummer sequence.

The maps $C\/a$ and $C'\/b$ on these quotients are integral and mutually inverse. To verify denominators fix $p ∣ a b$. The geometric quotient by old classes embeds as a saturated lattice after tensoring with $ZZ_p$ in $B_Z ⊗ ZZ_p$ by the same Kummer sequence. The arithmetic quotient is the invariant part by §7. Thus it too is saturated. Smooth proper base change transfers divisibility of the maps. The two composites on these special quotients before division are $a b$ by the same comparison. For this last equality a single auxiliary prime different from $q$ suffices.

#pagebreak()

#head[07   /   THE FINITE KERNEL][Arithmetic invariants and old products]
#set text(size:11.55pt)
For $Y$ the old lattice is constant. For $K$ we need its permutation descriptions on Sylow subgroups. At odd primes use the sixteen exceptional classes and the lifts of the axes and diagonal, since saturation of the exceptional classes has two-power index. At two use #link(bi+"#page=12")[the boundary index note, §12] on a subgroup of order two. Still at two, for the first cohomology on a subgroup of order three it suffices that three is a unit.

More precisely we use vanishing of $H^1 (G,A_Z)$ for the finite cyclic image $G$ of Frobenius on the *special geometric Picard lattice*. It follows from these statements by inflation–restriction and torsion freeness, since the kernel on old classes is finite. Taking invariants thus commutes with passing to the quotient by old classes. Finite fields have trivial Brauer group. This proves the arithmetic assertion of §6.

For a positive integer $n$ let $r_n$ on $CH^2 (Z,1)$ be the finite cycle class in degree three with twist two, followed by the Hochschild–Serre edge and projection to
$ H^1 (Q,B_Z (1)\/n). $
The geometric odd groups vanish. Let $D_Z$ be generated by transfers of products of divisors with constants over finite extensions. We claim
#note[$ ker r_n=n CH^2 (Z,1)+D_Z. $]
For a prime power $n=p^j$, pass if necessary to an extension of degree prime to $p$ on which the old lattice is a permutation lattice over $ZZ_p$. Only $K$ at two needs an extension, the cubic fixed field of a transposition. Modulo $p^j$ the permutation basis can be lifted to divisor classes with their stabilizers. Indeed a $p$-adic fixed vector is a $ZZ_p$-linear combination of integral fixed vectors by flatness. Use §5 or the rational point of $K$ to descend line bundles.

#pagebreak()

#head[08   /   DIVIDING THE ACTION][The same integral boundary image]
#set text(size:11.65pt)
If $r_n (x)=0$, the unprojected edge comes from first cohomology of $A_Z ⊗ mu_n$ by the coefficient sequence. Over the field just chosen this group is supplied by transfers of divisor products by Shapiro and Kummer theory. Subtract them. The remaining degree-three class comes from field cohomology by Hochschild–Serre since geometric first cohomology vanishes. Evaluation on the degree-one zero-cycle kills it, because $CH^2 (F,1)=0$ for fields $F$. This argument includes real places.

Now apply the #link(sst+"#page=19")[Merkurjev–Suslin injection in degree three] as in #link(bi+"#page=5")[the boundary index note, §5]. Transfer back and use coprimality of the degree with $p$. This proves the kernel claim for prime powers. The general case follows by coprimality in the quotient by $D_Z$. The reverse inclusion follows from the product formula for the cycle class.

Let $x in calC_S (K)$. By functoriality $r_a (C x)=0$. The correspondence preserves strictness since it takes divisor products to divisor products and the discarded projector has image in such products rationally. Use Scholl functoriality after applying the target projection. By §7 write $C x=a y+z$ with $z in D_Y$. Thus $y$ is strict since the test is rational. All products in $D_Y$ have only old boundaries by the projection formula. In the free special quotients, cancellation gives
$ partial y = (C\/a) partial x. $
Here we use compatibility of localization with spread correspondences, also visible by #link("https://arxiv.org/pdf/0710.5453#page=8")[Scholl II, Proposition 2.2] rationally and torsion freeness. Apply the same argument to $C'$ to obtain equality of the images. This division is on boundary images. It does not assert integral divisibility in the correspondence ring.

On $Y$ all old coordinates are realized independently by a divisor times the chosen prime by §5. On $K$ use #link(bi+"#page=14")[the boundary index note, §14] after a final enlargement. Theorem A now follows from the group isomorphism in that note. #endproof

#pagebreak()

#head[09   /   AN EXPLICIT FAMILY][The Inose equation over the rationals]
#set text(size:11.77pt)
Write $E:y^2=x^3+a x+b$ in short form, with $a b ≠ 0$ since there is no complex multiplication. In this section $d=-16(4a^3+27b^2)$ need not be minimal. Take the minimal elliptic surface with section
$ Y: y^2=x^3-3a^2 x+B(s), quad B(s)=(d(s+s^(-1))+864 b^2)\/64. $
Let $Z$ be the corresponding surface after substituting $s=t^6$. These are the models $F^((1))$ and $F^((6))$ in #link(kk+"#page=5")[Kumar–Kuwata, §2.1]. We check the equal-curve case.

The finite nonzero singular parameters satisfy $B(s)=±2a^3$. Since $B(1)=-2a^3$ and $B(-1)=2a^3+27b^2≠±2a^3$, there is a double discriminant zero at one, and two simple zeros elsewhere. The fibers are $I_2$ and two $I_1$ by the unit fourth invariant. At zero and infinity the minimal orders of $c_4,c_6$ and the discriminant are $4,5,10$, giving $II^*$. On $Z$ both end fibers become smooth by scaling with weights two and three once in the local parameter, starting from the Laurent equation with $s=t^6$. There remain six $I_2$ and twelve $I_1$ fibers. In each case the discriminant degree is twenty-four, so the fundamental line bundle has degree two. Both are K3 surfaces by the elliptic surface canonical bundle formula and Leray.

The zero section, a fiber and the nonidentity components of the reducible fibers of $Y$ generate
$ U_"hyp" ⊕ E_8 (-1)^2 ⊕ A_1 (-1), $
where the first summand is a hyperbolic plane. They are individually fixed by Galois by the marked fiber diagrams. We verify next that these generate the full geometric lattice.

#pagebreak()

#head[10   /   THE COMMON COVER][An explicit change of variables]
#set text(size:11.55pt)
The Kummer pencil has equation
$ x_2^3+a x_2+b=t_2^2 (x_1^3+a x_1+b). $
Substitute $t_2=t^3$ and put $z=x_2-t^2 x_1$. The quadratic in $x_1$ has leading coefficient $3 t^4 z$. Completing the square gives
$ w=6t^2 z x_1+3z^2+a(1-t^4), $
$ w^2=-3z^4+c z^2+2h k z+h^2 $
with $h=a(1-t^4)$, $k=-6b(1-t^6)\/h$ and $c=-6a(1+t^4)$. Set
$ u=(w+h+k z)\/z^2, quad v=(u^2+3)z-k u. $
Substituting gives
$ v^2=2h u^3+c u^2+6h u+3c-3k^2. $
Taking $x' = 2h u + c\/3$, $y'=2h v$, one obtains
$ (y')^2=(x')^3-48a^2 t^4 x'+d(1+t^(12))+864 b^2 t^6. $
Thus $x=x'\/(2t)^2$, $y=y'\/(2t)^3$ give the model of $Z$. All steps are invertible on dense opens. For example recover $z=(v+k u)\/(u^2+3)$.

Consequently there are dominant rational maps over $Q$
#note[$ K ←^f Z →^g Y, quad deg f=3, quad deg g=6. $]
These are the base changes just described, with the stated degrees since the generic fibers are geometrically integral. For the plane cubic this also follows from smoothness at the generic parameter.

#small[Compare #link(kk+"#page=5")[Kumar–Kuwata, equations (2.2)–(2.6) and Remark 2.2]. The field of definition of the reverse geometric double cover is immaterial here.]

#pagebreak()

#head[11   /   THE TWO MULTIPLIERS][Three and six on the quotient lattices]
#set text(size:11.65pt)
Resolve the maps. Exceptional curves are algebraic, so on the orthogonal transcendental spaces the two pullbacks are similarities of multipliers three and six. They are rational isomorphisms by simplicity of the transcendental Hodge structure of a projective K3 surface. Indeed a summand missing the holomorphic line has type $(1,1)$ and is algebraic by Lefschetz. Both pullbacks are nonzero on the holomorphic line.

Thus $Y$ has geometric Picard rank nineteen. The lattice displayed in §9 has absolute discriminant two, so it has no larger integral overlattice of the same rank. This proves the first hypothesis of §1. The graph correspondence $C=g_* f^*$ gives the other hypothesis via the Kummer correspondence.

To make the scaling explicit, set $C'=f_* g^*$. On orthogonal transcendental lattices $C'C$ and $C C'$ act as eighteen. The source and target discriminants for $C$ are sixteen and two respectively, since the product lattice has discriminant two and the Kummer form is doubled. Taking determinants of the similarities gives
$ |det(C\:T_K → T_Y)|=216, quad |det(C'\:T_Y → T_K)|=27. $
On the quotient lattices one takes the transpose of the opposite map. Hence
#note[$ C:B_K → B_Y " is three times an integral isomorphism," $
$ C':B_Y → B_K " is six times its inverse." $]
Indeed §6 gives homothety at every prime and the absolute determinants on the quotients are $3^3$ and $6^3$. This explains the exact integers divided out by the argument of §§7–8 in this family. The form on the orthogonal and the integral quotient play different roles here.

#pagebreak()

#head[12   /   THE FULL VALUE][All nineteen divisor factors]
#set text(size:12pt)
Return to the hypotheses of §1. The preferred Kummer model is unnecessary for computing the divisor Euler product on $Y$. Since the classes are fixed and the comparison is over $Q$, the finite function factors as
$ L_fin (H^2 (Y),s)=zeta(s-1)^(19) L_fin (Sym^2 H^1 (E),s). $
This includes the factors at bad reduction by taking local invariants on the rational realizations. By #link(even+"#page=13")[the modular integral at even squarefree level, §13] the second factor is regular at two with value $D_infinity m\/(2N)$. The pole order is therefore nineteen.

By Theorem A and #link(bi+"#page=2")[the boundary index note, Theorem B] we have $m=2^(r-1+e)|H_S (Y)|$. Substitution proves the leading coefficient formula. The family of #link(bi+"#page=17")[§17 there] gives the unboundedness assertion. Specifically use
$ y^2+x y=x^3+x^2-x+t, quad t=139+1260 k, $
with $k≥1$ and $-432t^2-485t+89$ squarefree. A positive density of parameters qualifies. Form the Inose model after changing to short Weierstrass coordinates. Then
#note[$ |H_S (Y)| ≥ frac(7N,1600 · 2^(r-1+e)). $]
This tends to infinity, allowing the exceptional set to depend on the member. #endproof

#sub[Scope]
The comparison concerns a class of surfaces over $Q$ with a specified elliptic realization and constant divisor classes. The use of rational correspondences in the hypotheses is essential to this proof. The argument gives no general descent of local higher cycles from varying extensions and no special-value theorem for arbitrary K3 surfaces over number fields.

#pagebreak()

#head[13   /   FIXING THE ELLIPTIC CURVE][Which surfaces do the hypotheses describe?]
#set text(size:12.01pt)
#note[*Proposition.* For fixed $E$ every $Y$ in §1 is isomorphic over $Q$ to the Inose model $Y_0$ of §9.]

Indeed both orthogonal transcendental lattices identify rationally with the same Hodge structure by algebraic correspondences over $Q$. The resulting map is a rational similarity since a Galois-invariant form on the adjoint is unique up to scalar. By §§3–4 the lattices are homothetic at every prime under this map. Scale by a single rational number as in §6 to get an integral Hodge isomorphism $T_Y → T_(Y_0)$. The two determinants agree, so the cube of its similarity factor is one. It is an isometry.

By #link("https://www.math.uni-bonn.de/people/huybrech/K3Global.pdf#page=294")[Huybrechts, Lectures on K3 Surfaces, Corollary 14.3.5] on uniqueness of primitive embeddings in this rank, extend the isometry to the full K3 lattices. It remains a Hodge isometry since the complements are algebraic. Every such extension commutes with Galois on $H^2_et (1)$. Indeed this holds on the transcendental part by construction and on the complements by the constant action. It suffices to check on the rational decomposition.

After possibly changing the overall sign and composing with reflections in divisor roots, we may send the ample chamber to the ample chamber by #link("https://www.math.uni-bonn.de/people/huybrech/K3Global.pdf#page=149")[the Weyl group action, Proposition 8.2.6]. These operations preserve Galois equivariance. By #link("https://www.math.uni-bonn.de/people/huybrech/K3Global.pdf#page=135")[global Torelli, Theorem 7.5.3], this fixed Hodge isometry is induced by a unique complex isomorphism.

The isomorphism is algebraic and defined over $overline(Q)$ since the isomorphism scheme is locally of finite type and has #link("https://www.math.uni-bonn.de/people/huybrech/K3Global.pdf#page=92")[zero tangent space] by vanishing of vector fields. Every conjugate induces the same étale map, hence the same Betti map by comparison. Uniqueness gives descent to $Q$. #endproof

#pagebreak()

#head[14   /   A TRANSFER PRINCIPLE][Changing the ground field]
#set text(size:11.9pt)
The integral comparison between the two surfaces has a version over any number field. For this section use the definitions of §2 over a number field $F$ with finite places in place of primes. Write $B_Z$ using a fixed embedding in $cc$.

#note[*Proposition.* Let $V,Z$ be projective K3 surfaces over $F$, each with a zero-cycle of degree one. Suppose two integral correspondences over $F$ act on the Betti quotients as $a i$ and $b i^(-1)$ for positive integers $a,b$ and a lattice isomorphism $i:B_V → B_Z$. For each $p ∣ a b$ suppose that on both geometric Picard lattices over $ZZ_p$ a Sylow $p$-subgroup of the finite joint image acts by permuting a basis. Then for every sufficiently large finite $S$,
$ H_S (V) ≃ H_S (Z). $
This statement requires no finiteness of the groups.]

Include in $S$ all ramified places of the joint splitting extension and all places above denominator primes. At each denominator prime the restriction to any cyclic decomposition image has vanishing first cohomology on the $p$-adic old lattice. Restriction to its Sylow subgroup is injective by transfer and that subgroup lies in a conjugate of the given one. This gives the required arithmetic saturation in §6 at $p$. For the cycle argument pass, separately at each $p$, to the fixed field of a Sylow subgroup in the finite splitting extension. Its degree is prime to $p$. The zero-cycles allow the same line-bundle descent and evaluation as in §§7–8. The projected images therefore agree integrally.

To restore old coordinates, invert primes killing the class groups of the fixed fields of cyclic subgroups in the splitting extension. At each remaining place take the fixed field of its decomposition group. The place below the chosen prime has residue degree one over the ground place. The product and norm argument of #link(bi+"#page=14")[the boundary index note, §14] applies. #endproof

#pagebreak()

#head[15   /   CONSEQUENCES][Two statements over number fields]
#set text(size:12.05pt)
#note[*Base change.* For the surfaces in §1 and every finite extension $F\/Q$,
$ H_S (Y_F) ≃ H_S (K_F) $
for all sufficiently large finite sets of places of $F$.]

The same correspondences work. The degree-one zero-cycles remain of degree one and restriction preserves the Sylow hypothesis. Indeed the image after restriction is a subgroup of the original image, so one can restrict a permuted basis after conjugation. The set of places may depend on $F$.

#sub[An estimate when integral division is unavailable]
For any two projective K3 surfaces over a number field define $G_S$ by using in §2 the quotients by old directions at every remaining place. Suppose integral correspondences act on the generic rational transcendental quotients by maps whose composites in either order are multiplication by the same positive integer $d$. There is no assumption on divisor actions or zero-cycles here.

For all sufficiently large $S$ the induced maps on $G_S$ have both kernel and cokernel killed by $d$. Indeed they preserve strictness as in §8. Their composites act by $d$ on the new special quotients. To see this use a single auxiliary coefficient prime inverted in $S$, smooth proper base change and the cycle class injection modulo the old rational subspace. The new special quotients are torsion free by their definition, so the equality on the coordinates is integral. Passing to cokernels preserves both composition identities. In particular the maps are isomorphisms after inverting $d$.

#sub[Limitation]
Neither assertion alone establishes independent lifts at individual places above a rational prime that splits in $F$. In particular the first assertion compares two boundary problems over $F$. The calculation of either group over $Q$ does not determine their common value over $F$. The Selmer order and leading coefficient formulas proved here remain over $Q$.