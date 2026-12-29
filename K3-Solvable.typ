// Typst 0.15. Self-contained. Compile with typst compile K3-Solvable.typ
#set document(title:"Integral descent for K3 realizations through solvable extensions",author:"Research note",keywords:("K3 surfaces","Solvable descent","Picard rank","Permutation modules"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXVIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Integral descent through solvable extensions #h(1fr)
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


#let bs="https://arxiv.org/pdf/1709.10031"
#let asu="https://arxiv.org/pdf/2104.01956"
#let toric="https://github.com/huiminZheng-collab/K3-BSD/blob/cbb79b3e65f05dd3c7d554ddf896f8f7329d8d79/K3-Toric.pdf"
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calP=math.cal("P")
#let calR=math.cal("R")
#let calF=math.cal("F")
#let calH=math.cal("H")
#let Ind=math.op("Ind")
#let Res=math.op("Res")
#let SL=math.op("SL")
#let GL=math.op("GL")
#let Fil=math.op("Fil")
#let dR=math.upright("dR")
#let gcd=math.op("gcd")
#let len=math.op("length")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Integral descent for K3 realizations \ through solvable extensions]
#v(5pt)
#tops[One permutation identity for the archimedean and finite comparisons]
#v(7pt)
Fix a finite Galois extension $L\/K$ of number fields, with group $G$. A common problem is to descend a comparison available over $L^H$ whenever $H$ is solvable. Rational character induction controls the analytic product. At an exceptional prime we would also like to preserve the integral cohomology and every local condition, even if the prime divides $|G|$.

#note[*Result.* There are integers $n_H$ supported on solvable $H$, independent of the prime and the motive, such that the critical scalar comparison defect of §§6–7 satisfies
$ e_p (K)=sum_H n_H e_p (L^H) . $
The statement uses one common set of places and the same induced lattices. Section 8 gives the version with regulator columns. For finite Selmer groups the corresponding relation holds on the groups up to direct sum and isomorphism, before taking orders.]

The ingredients from group theory are classical. We give a direct construction of the solvable marks, use Conlon’s theorem and describe the integral correspondences that transport the comparison. For $A_5$ an accompanying short program verifies the lattice identity at every prime using three integer determinants.

#small[This is a reduction. It does not prove an integral special-value theorem over the fields on the right. The extension $L\/L^H$ is solvable. The extension $L^H\/K$ need not be Galois.]

#pagebreak()

#head[02   /   THE PERMUTATION RELATION][Constructing the coefficients]
#set text(size:11.98pt)
Write $[G\/H]$ for a transitive finite $G$-set. In the Burnside ring let $m_J$ count points fixed by $J$, extended additively. We construct
$ e=sum_([H]) n_H [G\/H], quad
 m_J (e)=cases(1 & "if " J " is solvable",0 & "otherwise"). $
The sum runs through conjugacy classes. This is the solvable-family idempotent in the Burnside ring. We include the elementary integrality argument.

Order the classes by decreasing subgroup size. Suppose we have matched the target function $a$ on strictly larger subgroups using a virtual set $Y$. At $H$ we must take
$ n_H=frac(a(H)-m_H (Y),|N_G (H)\/H|). $
Indeed $m_H ([G\/H])=|N_G (H)\/H|$, and different classes of the same size do not interfere.

For $W=N_G (H)\/H$, the sum over $s in W$ of $m_(⟨H,tilde(s)⟩) (Y)$ is divisible by $|W|$, by counting orbits of $W$ on $Y^H$. The target function has the same divisibility because $⟨H,tilde(s)⟩$ is a cyclic extension of $H$ and has the same solvability status. The differences vanish for $s != 1$ by construction. This proves integrality. If $H$ is nonsolvable then no solvable group contains it, so induction gives $n_H=0$. Triangularity gives uniqueness and injectivity of the full mark map.

#sub[Two actual sets]
Write $e=Y_+-Y_-$ by separating signs, and put $A=Y_+$ and $B=Y_- ⊔ G\/G$. Then $A$ and $B$ have the same marks on every solvable subgroup. In particular they have the same cardinality and equal ordinary permutation characters. If $G$ itself is solvable the construction is tautological.

#pagebreak()

#head[03   /   INTEGRAL LINEARIZATION][A matrix for any finite set of primes]
#set text(size:11.88pt)
Fix a prime $p$. Every $p$-hypoelementary group is solvable, since it has a normal $p$-subgroup with cyclic quotient of order prime to $p$. Thus #link(bs+"#page=6")[Bartel–Spencer, Theorem 2.4 (Conlon)] gives
$ FF_p [A] ≃ FF_p [B] quad "as" FF_p [G]"-modules". $
The representation ring here uses direct sum relations. Krull–Schmidt turns equality in its group completion into an isomorphism. Equality in a group defined by short exact sequences alone would be insufficient.

Matrices intertwining two permutation actions are precisely the matrices constant on diagonal orbits in $A times B$. Lift the entries on these orbits to integers. For a finite nonempty set $P$ of primes, first choose the modular isomorphisms separately, then lift simultaneously by the Chinese remainder theorem. This yields
$ C: ZZ[B] arrow.r ZZ[A], quad p ∤ det C quad (p in P). $
In particular $C$ is a rational isomorphism and an integral isomorphism over each $ZZ_p$ in question. No single unimodular matrix over $ZZ$ is required.

#sub[Local bijections]
At any place $v$ the decomposition group in $G$ is solvable. At finite places this follows from wild inertia, cyclic tame inertia quotient and cyclic residue quotient. At infinity the order divides two. By the injectivity of the mark map for that group, the restrictions of $A$ and $B$ to it are isomorphic as sets. Thus the two étale algebras are locally isomorphic, even at ramified places.

These local bijections need not equal the restriction of $C$. For comparison maps we will use the single global matrix $C$ and its induced local linear maps. For context see #link(asu+"#page=10")[Sutherland, _Stronger arithmetic equivalence_, §3].

#pagebreak()

#head[04   /   CORRESPONDENCES][From matrices to restriction and transfer]
#set text(size:11.94pt)
For a finite $G$-set $Y$ let $K[Y]_"et"$ denote its finite étale algebra over $K$, the product of $L^H$ over its orbits $G\/H$. A $G$-invariant integral matrix from $B$ to $A$ gives a finite correspondence of these zero-dimensional schemes. Its entries are the multiplicities of the geometric pairs of points. This description is integral, since an orbit of pairs is exactly one closed point over $K$.

Composition is matrix multiplication. After extension to $L$ it is the usual sum over intermediate points, and base change is injective on cycles of finite étale schemes. Thus the adjugate of $C$ is also an integral correspondence in the reverse direction. It is equivariant since it equals $(det C) C^(-1)$ over $Q$.

#sub[The cycle consequence]
Let $X\/K$ be smooth projective. Tensor these correspondences with the diagonal of $X$. Their action on higher Chow groups is a sum of flat pullbacks and finite pushforwards with integral coefficients. The composition rule follows by flat base change on the finite étale squares, or from the orbit correspondence calculation above. Both composites are multiplication by $det C$. For every $r,s$ and $p$ this gives
$ CH^r (X_(K[A]_"et"),s) ⊗ ZZ_((p))
 ≃ CH^r (X_(K[B]_"et"),s) ⊗ ZZ_((p)), $
where $ZZ_((p))$ is localization at $p$. Products of fields mean direct sums of groups. For coefficients modulo $m$, choose §3 simultaneously at all primes dividing $m$. Neither finite generation nor descent of all invariant cycles is needed.

The construction commutes with a projector over $K$ whenever that projector is defined over the coefficient ring in use. At primes in a projector denominator, one may work with the full integral groups and rational projected subspaces, taking intersections for the lattices. The matrix and its local inverse preserve those intersections.

#pagebreak()

#head[05   /   GALOIS COHOMOLOGY][The finite and discrete conditions]
#set text(size:11.82pt)
Let $T$ be a finite free $ZZ_p$-representation of $G_K$, rationally de Rham above $p$ and unramified outside finitely many places. Put $V=T ⊗ Q_p$. Use unramified and crystalline finite conditions, their inverse images on $T$, their images on $V\/T$ and their reductions on $T\/p^n$. At real places use the rational zero condition with these same propagation rules.

For any such coefficient $M$, define $D(Y,M)$ to be the direct sum of the corresponding Selmer groups over the orbit fields of $Y$. Then
$ D(A,M) ≃ D(B,M). $
Indeed Shapiro identifies ordinary global cohomology over these fields with that of $M ⊗ ZZ_p [Y]$ over $K$. Local Shapiro uses the restriction of the permutation set to the decomposition group and all places over the given place.

Away from $p$, restriction to inertia followed by Shapiro for the inertia orbits tests the unramified condition over every extension. This is valid for ramified extensions as well. Above $p$, tensoring an induced rational representation with the crystalline period ring commutes with induction by the projection formula. Local Shapiro thus identifies the kernels defining the finite conditions. The integral and discrete assertions follow by functorial propagation. At infinity use the same local Shapiro statement with the specified convention. Applying $C$ over $ZZ_p$ proves the claim. The construction also commutes with reduction in $n$.

#note[For finite groups this gives the exact length relation
$ len D(G\/G,M)= sum_H n_H len D(G\/H,M). $
If finiteness is known on the solvable side it follows on the left. For a prescribed finite set of places of $K$, one can relax the conditions at all places above that set on both sides. The comparison respects localization maps and their kernels and cokernels.]

#pagebreak()

#head[06   /   CRITICAL REALIZATIONS][A scalar defect with chosen conventions]
#set text(size:11.68pt)
Consider a pure realization $M$ over $K$ with rational coefficients. Here is the precise framework for the comparison. Write $M_J$ for its base change to $J$ restricted to $Q$. The real period comparison from Betti plus to the de Rham tangent quotient is assumed to be an isomorphism. The rational degree-zero invariants and finite degree-one Selmer groups on both sides of Tate duality vanish at the prime under consideration. Assume the finite $L$-function has a nonzero regular value $l_J$ at zero after the specified motivic twist. Thus for $M=T_X (2)$ this means the value for the untwisted transcendental part at two.

Put $Delta_J=det^(-1) B_J^+ ⊗ det t_J$. For a rational generator $z_J$, the absolute real trivialization $lambda_J (z_J)$ uses the inverse of the absolute comparison determinant in the corresponding bases. Rationality means that
$ r_J=|l_J| lambda_J (z_J) in Q_(>0). $
The normalized element is $u_J=r_J^(-1) z_J$ up to sign. Its absolute image is $1\/|l_J|$, independent of bases.

#sub[The finite comparison]
Use a lattice fixed over $K$ and its restrictions. Fix a common finite set of places of $K$ containing infinity, those over $p$, all ramification of $L$ and all bad data. Take all places above it. Let $calL_J$ be the direct determinant lattice of compactly supported cohomology in the rational comparison line, using the full finite Euler convention of #link(toric)[the toric-period draft, §20]. Assume the compact fibre is perfect and the comparison defined, with the convention of §7a also at real places at two. Write $theta_J$ for the rational comparison. Define
$ ZZ_p theta_J (u_J) = p^(e_p (J)) calL_J. $
This measures the scalar lattice equality. We use no conjectural isomorphism of integral local conditions with a de Rham lattice.

#pagebreak()

#head[07   /   EXACT DESCENT][The determinant identity]
#set text(size:11.55pt)
Use products over orbits for $L$-values and tensor products for lines. Assume the hypotheses and rationality of §6 over the fields $L^H$ with $n_H != 0$. For nonsolvable $G$ these data descend to $K$. For solvable $G$ the identity is immediate with the hypotheses at $K$. In either case
$ e_p (K) = sum_H n_H e_p (L^H). $

*Proof.* The correspondences of §4 give an isomorphism over $Q$ between the two sums of realizations over $K$, namely $M$ tensored with the rational permutation representations of $B$ and $A$. For Betti and de Rham this follows by finite étale base change, or by applying the maps to the geometric points and descending. The real comparison is natural. For Galois invariants and finite cohomology use §5 and the inverse transpose for duals. Thus the required vanishing and real isomorphism hold on the extra summand over $K$.

Artin formalism gives equality of the products of the finite functions, including ramification. The identity, initially on a half-plane, supplies the continuation at the point for the remaining factor over $K$ along the same continuation. The determinant map $Delta_B arrow.r Delta_A$ preserves the real trivializations up to sign. Apply it to any product of rational generators on $B$. Its image differs from the product of chosen generators on $A$ by a nonzero rational number. Since $|l_A|=|l_B|$, rationality follows for the missing factor. The normalized products correspond up to sign.

Choose $C$ as in §3 for $p$. Integral Shapiro gives quasi-isomorphisms of global and local cochain complexes compatible with localization up to homotopy, hence also of their compactly supported mapping fibres. Including the ramification of $L$ ensures global Shapiro for restricted ramification. Thus the direct determinant lattices correspond. Section 7a verifies compatibility with the rational comparison. Equality of the total exponents on the two sides now proves the identity by additivity. #endproof

#pagebreak()

#head[07a   /   LOCAL COMPARISONS][Compatibility under Shapiro]
#set text(size:11.83pt)
We give the comparison details for the convention of §6. Over the ground field one may work directly with induced coefficient systems. Shapiro is compatible with the triangle of global finite, compactly supported and local finite complexes. For the finite terms defined by truncating cochains and imposing the degree-one condition, this follows from §5. Acyclicity of the rational global finite complex follows from the vanishing hypotheses and Poitou–Tate. At infinity rationally only invariants remain.

Away from $p$ the rational local finite model is the pair of inertia invariants with differential $1-"Fr"$. Under induction from a local extension of residue degree $f$, the invariants become $f$ copies of the upper inertia invariants, cyclically permuted with the upper Frobenius on the return. Choose representatives by successive Frobenius powers. Eliminating $f-1$ identity blocks reduces the complex to the upper pair. The induced kernel map evaluates on the identity coset and the cokernel map adds the transported components, as follows by evaluating a cocycle on the $f$th power of Frobenius. This is unramified Shapiro. The eliminations are triangular and permutations, so the identity cancellation on the determinant is preserved up to sign.

Above $p$, the projection formula with crystalline or de Rham period rings followed by evaluation at the identity coset identifies the period modules over $Q_p$ with those upstairs viewed by restriction of scalars. It preserves Frobenius and filtration. The two-term model with differential
$ x mapsto ((1-phi)x, x " mod " Fil^0) $
is therefore the same over $Q_p$, and the connecting map from the fundamental sequence of period rings commutes with Shapiro. This proves compatibility with identity cancellation also here.

At infinity use ordinary local cochains on both sides, including at two, before forming the compact fibre. Only the fibre needs an integral perfect determinant in §6. There is no division by two on the integral cochains.

#pagebreak()

#head[08   /   REGULATORS][What can be transported with the cycles]
#set text(size:11.68pt)
Here is a version with rational regulator columns. Assume the dual rational invariants and dual finite Selmer group vanish and that there are no rational invariants on the original side either. Use rational spaces $Z_J$ of finite motivic classes, with comparison maps to real regulator quotients and finite Selmer groups. Require the spaces and comparison diagrams to be additive functors on the finite étale correspondences of §4. This includes all intermediate fields and their products, all $K$-embeddings including conjugation, restriction and transfer with base change and the degree relation. For instance, start with rational projected higher Chow groups and impose local linear conditions functorial for these maps. Choosing separate spans of cycles over unrelated fields does not automatically meet this requirement.

Suppose that over the indicated solvable layers the spaces are finite-dimensional, the Betti map is injective, the real regulators identify the spaces over $RR$ with its cokernel, and realization over $Q_p$ identifies them with finite Selmer groups. Then these properties descend to $K$, by applying §4 to the entire diagrams and taking the extra summand. This argument applies separately at each prime.

#sub[The modified line]
In the convention of §6 replace the line by
$ det^(-1) Z_J ⊗ det^(-1) B_J^+ ⊗ det t_J . $
For the real determinant append lifts of the regulator columns. Changing a lift adds a Betti column combination. On the finite side the inverse determinant of $Z_J$ maps by realization to the inverse determinant of rational finite degree-one cohomology. This supplies the global finite complex factor in §7a. Assume on the right of §7 that the nonzero absolute leading coefficient divided by the augmented real determinant is rational in rational bases. With this additional hypothesis, the normalized products agree by §7. One can use leading Laurent coefficients in place of the values when they exist, since orders add and nonzero leading coefficients multiply.

#note[This proves the same defect identity under the stated comparison hypotheses. The descent supplies no regulator class if the required classes over the intermediate fields have yet to be constructed.]

#pagebreak()

#head[09   /   THE ALTERNATING GROUP][A relation of rank eighty-one]
#set text(size:11.89pt)
Let $G=A_5$. Use $D_10$ for the order-ten normalizer of a five-cycle subgroup and $S_3$ for the order-six normalizer of a three-cycle subgroup. A point stabilizer is $A_4$. The actual sets of §2 are
$ A = G\/A_4 ⊔ G\/D_10 ⊔ G\/S_3 ⊔ G\/1, $
$ B = G\/G ⊔ G\/C_3 ⊔ 2(G\/C_2). $
Both have size 81. For clarity here are the marks, with one copy of each orbit per column. The column for $C_2$ must be counted twice on the right.
#align(center)[
#set text(size:10.8pt)
#table(columns:8,stroke:none,inset:(x:7pt,y:3pt),align:center,
 [$J$],[$A_4$],[$D_10$],[$S_3$],[$1$],[$G$],[$C_3$],[$C_2$],
 table.hline(stroke:0.6pt+teal),
 [$1$],[5],[6],[10],[60],[1],[20],[30],
 [$C_2$],[1],[2],[2],[0],[1],[0],[2],
 [$C_3$],[2],[0],[1],[0],[1],[2],[0],
 [$C_5$],[0],[1],[0],[0],[1],[0],[0],
 [$V_4$],[1],[0],[0],[0],[1],[0],[0],
 [$S_3$],[0],[0],[1],[0],[1],[0],[0],
 [$D_10$],[0],[1],[0],[0],[1],[0],[0],
 [$A_4$],[1],[0],[0],[0],[1],[0],[0],
 table.hline(stroke:0.5pt+linecol))]
The proper subgroups listed exhaust the solvable classes. Each entry is the number of cosets with stabilizer containing $J$, as one can also compute by the explicit subgroups in the program. Hence at every prime the defect satisfies
$ e_p (K)=e_p (L^(A_4))+e_p (L^(D_10))+e_p (L^(S_3))
 + e_p (L)-e_p (L^(C_3))-2e_p (L^(C_2)). $

#pagebreak()

#head[10   /   VERIFICATION][An exact certificate for every prime]
#set text(size:11.9pt)
The accompanying #raw("K3-A5.py") constructs the two $A_5$-sets using explicit permutations on five letters. It finds 119 diagonal orbits on $A times B$. Each integer vector of length 119 gives a candidate map by assigning a coefficient to all entries in each orbit. The file includes three fixed vectors, encoded by digits with three subtracted. Their verification requires only Python’s standard library.

For each matrix the program checks equivariance entry by entry on a generating pair. It then uses fraction-free elimination with exact division, carrying row permutation signs, to compute the three determinants. Run with assertions enabled.
#note[
#raw("python K3-A5.py")
#v(3pt)
The first two determinants have greatest common divisor 256. The third is odd. Their joint greatest common divisor is one. For every prime at least one of the three equivariant maps is therefore invertible over the local integers, including at 2, 3 and 5.]
This certificate verifies the particular permutation relation independently of the general induction theorem. It makes no assertion about a single integral inverse over all primes.

#sub[Application to the K3 comparison]
For $T_X (2)$ as in #link(toric)[the companion calculation], take a totally real Galois field of potential modularity of the elliptic curve. At every solvable subgroup the corresponding curve is modular by solvable descent. The same applies over the quadratic starting field there. One may keep a totally even twist throughout or apply §11. One obtains a reduction of each exceptional valuation comparison to the corresponding modular fields under the hypotheses of §6.

The local norm and the global cohomology are both transported through the permutation representations. An exact evaluation of their defect over the modular fields is still needed. In particular, rationality of a period quotient over these fields alone gives no control of its valuation at a specified small prime.

#pagebreak()

#head[11   /   THE QUADRATIC STEP][Eliminating the twist even at two]
#set text(size:11.65pt)
Suppose $M$ and $M ⊗ chi$ are critical as in §6, with $chi$ the character of a quadratic extension $J\/K$. Take $S$ also containing all its ramification. Use the lattice $T$ for $M$ and its character twist. If the hypotheses of §6 hold for $M$ over $K$ and $J$, rational direct summand descent gives the rational conditions for the twist. Then at every prime
$ e_p (K,M ⊗ chi)= e_p (J,M)- e_p (K,M). $

Indeed the rational sum of the two characters identifies with the permutation representation. Map the two basis vectors to the sum and difference of the two coset vectors. The rational comparison works exactly as in §7. At odd primes this is an integral isomorphism. At two the cokernel on coefficient lattices is $T\/2T$ with its original action, since the two coset vectors agree in the quotient. We check the determinant directly.

Use the ordinary-local compact fibre of §7a and assume its integral complex for $T$ is perfect. Its rational Euler rank is zero. In fact the rational global finite complex is acyclic, and the local finite models have total Euler rank $dim B^+ - dim t=0$ by the real isomorphism. The compact complex for $T\/2T$ is the cone of multiplication by two on the one for $T$. Its alternating cohomology length is thus the Euler rank just computed, by reduction of a bounded free representative. The triangle of the lattice map also gives perfectness for the twist, since the target and this cone are perfect. Thus the map has determinant of valuation zero. There is no extra factor of two.

#note[Consequently for the totally even character of #link(toric)[the elliptic self-product calculation] one may first reduce to the untwisted comparisons over the two starting fields and then use §7 over each. Keep the actual K3 lattice and its twist. A rational correspondence with a symmetric square need not identify the integral lattices at exceptional primes. This last quadratic argument is about determinants. It gives no splitting of the integral permutation module at two and no direct-sum identity of the two-primary Selmer groups in this step.]