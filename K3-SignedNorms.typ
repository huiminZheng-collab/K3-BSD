// Typst 0.15. Self-contained. Compile with typst compile K3-SignedNorms.typ
#set document(title:"Global higher Chow classes on K3 surfaces over a fixed number field",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Global classes over a fixed number field #h(1fr)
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


#let frei="https://arxiv.org/pdf/2111.08668"
#let sch1="https://www.dpmms.cam.ac.uk/~ajs1005/preprints/k1.pdf"
#let ee="https://github.com/huiminZheng-collab/K3-BSD/blob/6c8526fc345ff3047a9daaee5adeb2deda058d14/K3-Everywhere.pdf"
#let sk="https://stacks.math.columbia.edu/tag/0C5H"
#let ms="https://arxiv.org/pdf/math/0106124"
#let cp="https://arxiv.org/pdf/1301.6326"
#let calP=math.cal("P")
#let expn=math.op("exp")
#let Img=math.op("im")
#let hdg=math.upright("Hdg")
#let nnm=math.op("N")
#let Div=math.op("div")
#let calY=math.cal("Y")
#let et=math.upright("ét")
#let PP=math.bb("P")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22.1pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Global higher Chow classes on K3 surfaces \ over a fixed number field]
#v(5pt)
#tops[Controlling the sign of a norm at a Picard rank jump]
#v(8pt)
Let $X$ be a smooth projective K3 surface over a number field $K$. Put $A=NS(Xb)$ with the intersection form, $rho=rank A$ and $D_A=A^∨\/A$. Let $T$ be the orthogonal complement of the divisors in rational Betti cohomology in degree two, for a fixed complex embedding.

#note[*Theorem A.* Suppose $3<=rho<=19$ is odd, $End_hdg (T)=Q$, and the exponent of $D_A$ exceeds two. If the absolute Galois group of $K$ acts trivially on $A$, then
$ dim_Q Img (CH^2 (X,1)_Q arrow.r CH^2 (Xb,1)_(ind,Q))=infinity. $
The quotient on the right removes products of geometric divisors with constants. Without the trivial action hypothesis the assertion holds over one fixed finite extension of $K$.]

At a positive density of places we construct a global class with nonzero new boundary. On an infinite selection of these places we can prescribe all new boundaries simultaneously, with finite support there. The remaining places are unrestricted. Section 2 gives two criteria over the original field even when the action on $A$ is nontrivial.

The proof lifts a pair of rational curves and evaluates a function against an old divisor. A minimum in each of two lattice cosets forces a common sign at every contributing place above the chosen prime. This is what permits a norm down to a fixed field.

#pagebreak()

#head[02   /   THE ARITHMETIC STATEMENT][Which fields and which boundaries?]
#set text(size:11.85pt)
Let $G$ be the finite image of Galois on $A$ and $m=expn D_A$. Retain the rank, Hodge and exponent assumptions of Theorem A. Suppose $alpha in D_A$ has order $m$ and one of the following holds.
#v(2pt)
+ The group $G$ fixes $alpha$. Take $U=A_Q$.
+ Take $U=A_Q^G$ and let $pi$ be orthogonal projection to $U$. Assume $dim U>=2$ and the image of $alpha$ in $pi(A^∨)\/pi(A)$ has order greater than two.

In the first case take $pi$ to be the identity. In both cases $U$ contains an ample class and the restricted intersection pairing is nondegenerate. The images of both lattices under $pi$ are lattices since the projection is rational. The order assumption on $pi(alpha)$ holds in both cases.

Fix a smooth polarized model away from finitely many places. At a good place $v$ let $Y_v$ be the special fiber, $N_v=Pic(overline(Y)_v)$ the geometric Picard lattice, and put
$ L_v=Pic(Y_v)_Q\/(Pic(Y_v)_Q ∩ A_Q), $
using specialization. Call classes in $A_Q$ old and those with nonzero image modulo $A_Q$ new. Let $partial'_v$ be the localization boundary followed by passage to $L_v$.

#note[*Theorem B.* There is a positive-density set $calP$ of places where $dim L_v=1$ and $partial'_v: CH^2 (X,1)_Q arrow.r L_v$ is onto for each $v$. There is an infinite subset $Sigma$ of $calP$ on which
$ (partial'_v)_(v in Sigma): CH^2 (X,1)_Q arrow.twohead.r ⊕_(v in Sigma) L_v. $
One can impose Scholl integrality at any fixed finite set of finite places, discarding finitely many places from both sets.]

We can take $calP$ to be the degree-one places in a nonempty Chebotarev set, up to finitely many exclusions. Section 16 describes how to distribute $Sigma$ within it. No assertion of positive density is made for $Sigma$.

#pagebreak()

#head[03   /   SPECIALIZATION][A cyclic subgroup in the discriminant group]
#set text(size:11.98pt)
Use a choice of prolongation of $v$ to identify $A$ inside $N=N_v$. The image sublattice is independent of that choice. After finitely many exclusions it is primitive. Indeed at every prime different from the residue characteristic $p$, Kummer theory and smooth proper base change give injectivity modulo that prime. A remaining index divisible by $p$ would force $p^2$ to divide $abs(det A)$.

If $N\/A$ has rank one, lift an integral generator and write it in $N_Q$ as
$ x+u, quad x in A^∨, quad u perp A, quad r=sqrt(-u^2). $
The index theorem gives $r>0$. The projection to the orthogonal complement maps $N$ onto $ZZ u$. The subgroup of $D_A$ generated by the class of $x$ is independent of the lift and its sign. It is precisely the image of $N$ under orthogonal projection to the old space followed by reduction modulo $A$.

#note[*Place selection.* We can arrange, at a positive-density set of degree-one places, that $N$ has rank $rho+1$, Frobenius fixes $N$ pointwise, and for a choice of prolongation
$ ⟨ x mod A ⟩ = ⟨ alpha ⟩ quad "in " D_A. $
The places may also be required to split in a prescribed finite extension, taken Galois after enlargement.]

This uses the monodromy argument of #link(dc+"#page=7")[Charles, Lemma 16 and §4]. Prescribing the discriminant image is closely related to #link(frei+"#page=2")[Frei–Hassett–Várilly-Alvarado, Theorem 1.1] on specialization of Brauer classes. We give details using the actual rational fixed line at each prime dividing $m$. The congruences will hold on open sets of the Galois image.

#pagebreak()

#head[04   /   THE FIXED LINE][Forcing a given local component]
#set text(size:11.9pt)
For each $ell^e ∥ m$ with $e>0$ use the unimodular lattice
$ Lambda=H^2_et (Xb,ZZ_ell (1)), quad M=(A⊗ZZ_ell)^perp subset Lambda. $
The notation $ell^e ∥ m$ means exact divisibility. By the Kummer sequence $A_ell=A⊗ZZ_ell$ is primitive. The lattice $Lambda$ in $A_ell^∨ ⊕ M^∨$ is the inverse image of the graph of an isomorphism of discriminant groups. Indeed restriction of linear forms to either primitive summand is surjective and the kernel on $Lambda$ is the other summand. Reducing both projections modulo the lattices gives the assertion.

Choose $y in M^∨$ whose class corresponds to the $ell$-part of $alpha$. Its order modulo $M$ is $ell^e$. Then $w=ell^e y$ is primitive in $M$. By adding a vector of $M$ to $y$ we may suppose $w^2 != 0$. A nondegenerate quadratic form cannot vanish on a whole open ball.

On the rational space choose a determinant-one isometry $g$ arbitrarily near the identity fixing precisely the line of $w$, simply, and having no other root of unity as eigenvalue. Indeed $w^perp$ is nondegenerate of even dimension. In an orthogonal basis on this complement choose an invertible skew-adjoint operator $D$ using two-dimensional blocks. The Cayley transform
$ (1+t D)(1-t D)^(-1) $
works for sufficiently small nonzero $t in Q_ell$. There are only finitely many roots of unity of bounded degree over a local field. The calculation takes place over a field of characteristic zero, including when $ell=2$.

In a small open neighborhood in the special orthogonal group the eigenvalue one persists by odd dimension and stays simple. Shrink to exclude all other roots of unity as above. Solving by a nonzero minor gives a continuous eigenvector $w'$ congruent to $w$ modulo $ell^e M$. Thus $M^∨ ∩ Q_ell w'=ZZ_ell ell^(-e) w'$, since $M^∨ subset.eq ell^(-e) M$.

#pagebreak()

#head[05   /   CHEBOTAREV][Simultaneous conditions on Frobenius]
#set text(size:11.84pt)
Pass temporarily to a finite Galois extension splitting $A$, including the prescribed field, with connected algebraic monodromy for the finitely many primes used. By #link(dc+"#page=7")[Charles, Lemma 16], the rational Zariski closure on each $M[1\/ell]$ is the special orthogonal group. The compact image is open in its local points. Its Lie algebra is stable under the Zariski closure, is nonzero since the compact image is infinite, and must be the full Lie algebra by simplicity in odd dimension at least three.

The joint image contains a product of identity neighborhoods. Intersect it with a product of deep principal congruence subgroups. The intersection still has open projections and is the product of these projections. Indeed in a closed subgroup of a finite product of pro-$ell$ groups for distinct primes, powers approaching one in the chosen exponent ring and zero in the others isolate any coordinate by the Chinese remainder theorem.

Choose the elements of §4 inside this product. A coset of an open normal subgroup of the absolute Galois group of $K$ lies inside the resulting open conditions and the subgroup of the temporary field. Take its conjugacy saturation and apply Chebotarev. Discard places of residue degree greater than one, a density-zero set, and finitely many bad places. Choose the Frobenius representative by prolongation so that the specified conditions hold.

At every selected place the fixed subspace of the full degree-two twist has dimension $rho+1$, unchanged under taking powers. The #link(cp)[Tate theorem for K3 surfaces in odd characteristic] gives $rank N=rho+1$ and all of $N$ is Frobenius fixed. Integrally the fixed lattice is $N⊗ZZ_ell$ by primitivity from the Kummer sequence. Its projection to $M^∨$ is exactly $ZZ_ell ell^(-e) w'$ by the graph description. The old projection modulo $A_ell$ therefore generates the required cyclic subgroup at $ell$. This holds for every prime dividing $m$, proving §3. #endproof

#pagebreak()

#head[06   /   TWO SIZE ESTIMATES][The length of the new direction]
#set text(size:12.05pt)
Along the selected places, with residue field $FF_p$, we have
$ r arrow.r infinity, quad r = O(sqrt(p)). $

#sub[The upper bound]
The block determinant in the basis of §3 gives $abs(det N)=abs(det A)r^2$. Since every geometric divisor class is defined over $FF_p$, the Artin–Tate formula gives
$ abs(det A) r^2 dot abs(Br(Y_v)) = p abs(product_(i=1)^(21-rho) (1-lambda_i)) <= p dot 2^(21-rho), $
where $lambda_i$ are the remaining eigenvalues in degree two with twist one. See #link(at+"#page=6")[Auel–Shaikh, equation (2.2)]. We used the Weil bounds and the fact that the geometric Picard group has no torsion.

#sub[Escape from bounded sets]
Fix a very ample class $h$ over $K$. If $r$ were bounded on an infinite subsequence, the lift $x+u$ could be adjusted by $A$ to have bounded old projection. Adding a fixed sufficiently large multiple of $h$ gives a class of bounded positive degree with square at least $-2$. By Riemann–Roch it has an effective representative. At least one integral component has nonzero new projection.

This cannot occur at infinitely many places. Integral curves of bounded $h$-degree have bounded arithmetic genus by the index theorem and adjunction. Use the finitely many associated relative Hilbert schemes after spreading out a basis of old divisors over a fixed extension. On the locus of effective Cartier divisors, squares and intersections with this basis are locally constant by flatness and Riemann–Roch. Integral curves in smooth fibers belong to this locus. A nonzero orthogonal projection is detected by its negative square. The image of this constructible locus misses the generic point of the arithmetic base, hence is finite. #endproof

#pagebreak()

#head[07   /   A DEGREE FUNCTION][Minimizing two opposite lifts]
#set text(size:12pt)
Choose an ample real class $H in U_RR$ with $H^2=1$, avoiding every hyperplane perpendicular to a nonzero element of $U$ over $Q$. This is possible since $U$ has dimension at least two and contains a rational ample class. Work inside the open positive cone generated in $U_RR$ by a basis of integral ample classes. These classes and all their Galois conjugates remain ample at the places considered after finite exclusions. In particular $H$ is ample there, is on no rational ray, and its pairing separates distinct rational vectors of $U$.

At a selected place fix the sign of $u$ and the prolongation of §5. In each coset $x+A$ and $-x+A$ choose a vector $z_+$ and $z_-$ respectively minimizing $H dot z$ under
$ z^2 >= r^2-2, quad H dot z>0. $
Write $e_±=H dot z_±$, $y_±=pi(z_±)$. The $y_±$ are unique even when the $z_±$ need not be. Indeed the degree only uses the projection and separates distinct projections.

#note[Uniformly for all minimizers, in any fixed Euclidean norm on the old space,
$ sqrt(r^2-2)<=e_±<=r+O(1), quad z_±=r H+O(sqrt(r)). $]

For the upper bound round $(r+C)H$ to the given lattice translate. The error lies in a fixed bounded set. Taking $C$ larger than the maximum absolute $H$-pairing of an error plus one guarantees the required square for large $r$. For the other estimates decompose $z=e H+z_0$ with $z_0 perp H$. The negative definite norm squared of $z_0$ is at most $e^2-r^2+2$. This also gives compactness for bounded positive degree under the square condition, proving attainment.

The class of $x$ is a generator of $⟨ alpha ⟩$, so the image of $x$ in $pi(A^∨)\/pi(A)$ has order greater than two. In particular $y_+ != y_-$.

#pagebreak()

#head[08   /   THE OLD TEST DIVISOR][Separating the two ends]
#set text(size:12.1pt)
Put $B=z_++z_- in A$. For all sufficiently large selected places the rational vectors $y_+,y_-$ are linearly independent. In fact if they were proportional along an infinite subsequence, then
$ y_+-y_- = (e_+-e_-) y_+ \/ e_+. $
This is a bounded sequence in the fixed lattice $pi(A^∨)$. None of its terms is zero by §7. On a further subsequence it is constant, so $y_+$ lies on a fixed rational line. But $y_+\/r$ tends to $H$, contradicting the choice of $H$.

#note[Choose $W in U ∩ A$, clearing denominators, with
$ W dot B=0, quad t=W dot z_+ >0. $
This is possible by independence and nondegeneracy on $U$. In particular $W dot z_- = -t$.]

We will need a divisor representing a multiple of $W$ on a fixed union of rational curves. Choose a rational basis of $A_Q$ consisting of integral ample classes. Represent each by a sum of integral rational curves over the algebraic closure, using #link(cgl+"#page=13")[Chen–Gounelas–Liedtke, Theorem 3.1]. The union of the resulting curves is connected since their sum is ample with connected support. Indeed a disjoint decomposition would give two mutually orthogonal classes of positive square by ampleness.

Write $C_1,dots,C_l$ for its distinct curves. We can multiply $W$ by a positive integer and then write
$ W=sum_i m_i C_i, quad m_i in ZZ, $
using the same notation for the divisor and its class and rescaling $t$ accordingly. The curves, their normalizations and the points needed in §12 may all be defined over one fixed finite extension. Exclude finitely many places so all these curves and their Galois conjugates specialize to geometrically integral old curves.

#pagebreak()

#head[09   /   SPECIAL CURVES][Only two new components can occur]
#set text(size:11.98pt)
The special classes $z_++u$ and $z_- -u$ have positive degree against $H$ and square at least $-2$. By Riemann–Roch and Bogomolov–Mumford they are sums of integral rational curves. For any new integral curve with projection $n u$, adjunction and the index theorem give
$ H dot C >= sqrt(n^2 r^2-2). $
Thus in either sum there can be only one new component counted with multiplicity, since its total degree is $r+O(1)$. The new component has the prescribed projection. Minimality excludes any remaining old components, which would have strictly positive degree.

Write $D_+,D_-$ for the resulting integral rational curves. They meet since $D_+ dot D_- = z_+ dot z_- + r^2 = 2r^2+O(r)$ by §7. Their sum has old class $B$.

#sub[Other effective representatives]
Consider any effective cycle of old class $B$ containing a new component. Its nonzero projected coefficients $n$ sum to zero. The total $H$-degree is $e_++e_-=2r+O(1)$. Hence there must be exactly two new components with coefficients $+1,-1$, each of multiplicity one. Indeed three or more components counted with multiplicity would already exceed this bound for large $r$, as would two with absolute coefficients at least two.

Each of the two components now has degree at least its respective minimum. Equality of the sum forces equality in both and excludes all other components. The old projections to $U$ are therefore $y_+,y_-$.

#note[The conclusion concerns numerical classes after projection. Several different curves may represent the same class. What matters is that the two intersection numbers with $W$ are always $t$ and $-t$ in the order specified by $u$.]

#pagebreak()

#head[10   /   A RATIONAL CURVE IN CHARACTERISTIC ZERO][Lifting the pair]
#set text(size:11.85pt)
Glue the two normalizations at a pair above one intersection point. The resulting genus-zero stable map is finite and birational on each of its two distinct components. It is rigid on the special K3. Indeed the geometric Picard rank is $rho+1<=20$, so the surface is not supersingular. See #link(ll+"#page=4")[Li–Liedtke, Lemma 2.6]. The component maps are normalization maps and the two images meet properly, which allows tangency at the chosen point.

One can also check rigidity directly. A moving family of distinct rational image curves would make the surface uniruled. A dominant generically finite map from a resolved ruled surface would then force all degree-two cohomology to be algebraic by pullback and trace, contradicting the rank. In a deformation through the specified map the image cycle, if constant, has its two components with multiplicity one. The component maps are then their normalizations with only finitely many choices of gluing. A contracted tree cannot occur in an unmarked stable map with only two noncontracted vertices.

The line bundle of the total class $B$ lifts over our chosen model after finite extension of the local field, by spreading out a fixed geometric basis. Moreover
$ 0<h dot B=O(r)=O(sqrt(p))<p $
for all sufficiently large selected places, by §§6–7. Hence its first-order obstruction to lifting in the unrestricted K3 deformation space is nonzero in some tangent direction.

#note[The dimension argument of #link(cgl+"#page=12")[Chen–Gounelas–Liedtke, Theorem 2.11 and Corollary 2.12] now gives a lift of this map on the given K3 family after finite local extension. We spell out the local argument on the next page.]

Here and below one may first enlarge the residue field to define the two curves, the normalization maps and the specified preimages of the intersection.

#pagebreak()

#head[11   /   THE LOCAL DEFORMATION][Why the specified map lifts]
#set text(size:11.76pt)
Write $R$ for the complete valuation ring after extending the local data. Take a formal family over $R[[s]]$ restricting at $s=0$ to the given model and transverse to lifting $B$. This uses smoothness of the unrestricted K3 deformation space and the tangent obstruction given by cup product with $c_1(B)$, which is nonzero by pairing with $c_1(h)$. See #link(bht+"#page=13")[Bogomolov–Hassett–Tschinkel, Proposition 16]. On this slice the line bundle lifts precisely along $s=0$. In any Artin deformation with nonzero $s$, pass to the first nonzero layer of $s$ in the maximal ideal filtration. The unique bundle lift at the preceding layer, by $H^1(calO)=0$, then has nonzero obstruction along that layer.

Mark two auxiliary smooth points on each component at immersion points and impose a transverse target equation at each, lifted formally. These markings extend uniquely with a nearby map. The marked source is stable with smooth deformation space of relative dimension one. With source and target fixed, the spaces for deformations and obstructions of the map $f_0$ are the cohomology in degrees zero and one of $f_0^* T_Y$ on the source. Their Euler characteristic is two by Riemann–Roch. Thus the local dimension bound after the four incidence equations is
$ dim R[[s]] + 1 + 2 - 4 = 1. $
This is the map deformation estimate in #link(cgl+"#page=12")[CGL, equation (2.3.2)].

Every such map deformation lifts the line bundle by taking the determinant of the direct image of the source structure sheaf. The map stays finite. The direct image is flat over the Artin base and is perfect, locally admitting a two-term finite free resolution, since on the special smooth surface it is Cohen–Macaulay of codimension one and a free presentation lifts by flatness. Its determinant on the special surface is the line bundle of the image cycle. Thus the map deformation ring factors through $s=0$.

The stabilizer is trivial since the two images are distinct and the normalization maps are isomorphisms on dense opens, also ruling out infinitesimal automorphisms. In an étale chart of the stable map space for our model, the completed local ring has Artinian special fiber by rigidity. It is finite over $R$ by completeness. The dimension bound gives a horizontal prime. Normalizing that branch gives the lift over a finite extension.

#pagebreak()

#head[12   /   GLOBAL CYCLES][A function and its corrections]
#set text(size:11.85pt)
The generic source is smooth. A persistent node would separate the source into two families by partial normalization, giving an individual specialization to $D_+$, impossible since geometric generic divisor classes specialize into $A$. The generic map has degree one onto its image since any higher degree would divide both multiplicities of the special image. Denote its integral rational image by $R_0$.

The curve is defined over a number field under the selected embedding into an algebraic closure of the local field. In characteristic zero, rational curves of a fixed degree on a K3 form a finite set. Indeed the images in the Chow variety of maps from $PP^1$ of fixed degree form a constructible set. A positive-dimensional family of distinct images would make the surface uniruled. The finite image set thus acquires no new points after algebraically closed extension.

Choose a finite extension $J\/K$ inside this embedding defining all data, with split normalizations. The class of $R_0$ is $B$ by injectivity of specialization. Write $f:PP^1 arrow.r R_0 subset X_J$ for the normalization. For large $r$ its degree exceeds those of the fixed $C_i$. Choose
$ Div(g)=f^* W $
on the projective line, possible by $B dot W=0$.

On the normalization $nu_i$ of each $C_i$ choose a function with divisor
$ -m_i nu_i^* R_0 + sum_(e " incident to " i) epsilon_(i e) l_e [P_(i e)]. $
Here $e$ runs over an oriented spanning tree of the intersection graph, $epsilon_(i e)$ are the two opposite incidence signs, and at either end use a preimage of the same intersection point. Enlarge $J$ to define them. Choose integers $l_e$ so each divisor has degree zero. This is possible by removing leaves successively since $sum m_i C_i dot B=0$. The node terms cancel after pushforward and the remaining terms cancel $f_* Div(g)$ by Cartier intersection, even at singular points. These functions together give $xi in CH^2 (X_J,1)$.

#pagebreak()

#head[13   /   CONJUGATES][Why the same sign test applies everywhere]
#set text(size:11.98pt)
Retain the chosen identification of the geometric special fiber and its old lattice at $v$. For each $w$ of $J$ above $v$ choose an embedding into the algebraic closure of $K_v$ inducing $w$. Relative to the initial embedding the old classes of $R_0,W$ become $sigma B,sigma W$ for some $sigma in G$. We view all specializations in the same $N$. They need not arise from the same model of the source. The class of the specialized image cycle of $R_0$ is $sigma B$.

#note[*Claim.* If the specialized cycle contains a new component, there are exactly two components, of multiplicity one and projections $u,-u$ in that order. Their pairings with $sigma W$ are $t,-t$ for the very same $t>0$ as in §8.]

In case 1 of §2, $sigma$ fixes the class of $x$ in $D_A$ since it fixes $alpha$ and $x$ generates the same subgroup. Thus it preserves each coset $±x+A$ separately. For the ample class $sigma H$ the minima are $sigma z_±$. The argument of §9 applies with every old vector acted on by $sigma$, and the intersection numbers are unchanged. Equivalently the isometry acting by $sigma$ on the old space and fixing $u$ preserves $N$ by §3. This argument uses only the degree bounds and the cosets, without assuming that the isometry preserves effectiveness.

In case 2, $sigma H=H$ and $sigma W=W$. Even if $sigma B!=B$, its degree is still $e_++e_-$. Apply the degree argument of §9 in the *original* two cosets inside $N$. Every new pair attains the two minima and therefore has the same two projections $y_+,y_-$ to $U$. These give precisely the claimed pairings. #endproof

At least one place contributes such a pair, by construction of $R_0$. It remains to see how these pairings govern the orders of the function.

#pagebreak()

#head[14   /   THE SIGN][An intersection calculation on a regular surface]
#set text(size:11.87pt)
At a place $w$ above $v$, extend the normalization map to a morphism $F$ to the smooth local model by successively blowing up closed points of $PP^1$ over the valuation ring. See #link(sk)[Stacks, Lemma 54.4.3]. The resulting regular arithmetic surface has connected special fiber $sum a_i E_i$. We may compute geometrically after a finite unramified extension splitting its components. The pushforward of the fiber is the specialization of the image cycle.

The boundary contribution of the function on $R_0$ is the pushforward of the vertical part of $Div(g)$ on this surface. This computes the orders on the normalization of the image closure, since exceptional components mapping to points have zero pushforward. The functions on the fixed curves contribute only old classes at all these places.

Suppose the new pair occurs. Each of the two curves comes from just one component $E_+,E_-$ respectively, with fiber multiplicity and mapping degree both one. Every other component is contracted. Use the closure $calD$ of the conjugate divisor representing $W$ and form the vertical divisor
$ Z=Div(g)-F^* calD=sum b_i E_i. $
The numbers $b_+,b_-$ at the two ends are the actual orders of $g$ there. Neither new image is contained in the support of the specialized old divisor. The pullback can have exceptional components elsewhere.

By projection formula, $Z dot E_+ = -t$, $Z dot E_-=t$, and all other intersections vanish. Thus
$ -(b_(+)-b_(-))t=Z^2
 = -sum_(i<j) a_i a_j (E_i dot E_j)(b_i\/a_i-b_j\/a_j)^2 <0. $
The equality uses that the whole fiber has zero intersection with each component. Equality to zero would force all ratios equal by connectedness, contradicting $Z dot E_+ != 0$.

#note[It follows that $b_(+)-b_(-) > 0$. No disjointness of the horizontal intersection divisor from singular or contracted points is required.]

#pagebreak()

#head[15   /   THE GLOBAL NORM][A nonzero boundary over the ground field]
#set text(size:12.08pt)
Take $eta_v=nnm_(J\/K) xi$ in $CH^2 (X,1)$, using proper pushforward. Localization commutes with this pushforward. At $w$ with a new pair the geometric boundary modulo old classes is
$ (b_(+,w)-b_(-,w))u, $
with strictly positive integer coefficient. If no new component occurs the projection vanishes. These assertions concern the total function cycle of §12. Its corrections ensure that the generic divisor is zero.

The finite field trace acts on $N$ by the sum of the residue embeddings. Since the full lattice is fixed by Frobenius at $v$, the result under the identification $L_v=Q u$ is
$ partial'_v eta_v =
 (sum_(w " with a new pair") [k(w):k(v)] (b_(+,w)-b_(-,w)))u != 0. $
There is at least one term by §13. The calculation used no ramified extension of $J_w$ for the orders. If such an extension is used, the corresponding orders are divided by the ramification index before taking this trace.

#note[The degree of $J$ may depend on $v$. All the $eta_v$ belong to the higher Chow group over the *same* field $K$. Their new boundaries at the chosen places prove the individual surjectivity assertion of Theorem B.]

For each $eta_v$ the full boundary is supported on only finitely many good fibers. This follows by spreading out the functions and taking the vertical parts of their divisors. There is no reason from the calculation above for those other fibers to be absent. The norm formula controls all contributions above $v$ but imposes no sign at a different place.

#pagebreak()

#head[16   /   INDEPENDENCE][Prescribing many coordinates]
#set text(size:11.94pt)
Choose $v_1,v_2,dots$ in $calP$ successively, each new place outside the supports of the earlier classes and distinct from the preceding places. Put $Sigma=brace.l v_i brace.r$. The restricted boundary of $eta_(v_i)$ has zero coordinates after $i$ and a nonzero $i$-th coordinate. By subtracting rational combinations of earlier classes and rescaling, we obtain classes with any single prescribed coordinate and all others zero in $Sigma$. This proves surjectivity onto the direct sum in Theorem B before the additional local conditions.

We may require $Sigma$ to meet infinitely often every finite-level Chebotarev set having positive-density intersection with $calP$. There are only countably many finite Galois extensions inside a fixed algebraic closure and finitely many conjugacy classes in each quotient. List the admissible sets with repetitions so each occurs infinitely often, and at each step choose within the next intersection. Only finitely many places are then forbidden.

#sub[Independence after extension of scalars]
Suppose some finite rational linear combination of the original $eta_(v_i)$ is geometrically decomposable. The relation, the products and the finite cycle data witnessing it are defined over a common finite extension after clearing denominators. Use any place above $v_i$ for the largest index with nonzero coefficient. Under extension the geometric boundary multiplies by the ramification index. The earlier terms have zero new boundary there. A product of a generic divisor and a constant has old boundary, whereas the last term still has nonzero new boundary. This contradiction proves independence in $CH^2 (Xb,1)_(ind,Q)$.

This proves Theorem A since trivial action on $A$ implies case 1 of §2. The finite extension in that theorem can be chosen once to trivialize the action on $A$. The transcendental Hodge structure and geometric lattice are unchanged. #endproof

#pagebreak()

#head[17   /   LOCAL CONDITIONS][A fixed finite set of integrality tests]
#set text(size:11.95pt)
Identify $CH^2 (X,1)_Q$ with the weight-two part of $K_1(X)_Q$, as follows also from the coniveau description by functions and tame symbols. At any one finite place use Scholl’s rational integral part. It has finite codimension in the global group.

Indeed choose a regular proper alteration model at the place, with smooth generic fiber after alteration, as in #link(sch1+"#page=8")[Scholl, Corollary 1.3.4]. Pull back the generic class. By localization, the obstruction to extension is its boundary in $G_0(Y)_Q$ for the special fiber $Y$ of the regular model. One can take the weight-two part of a lift by the rational Adams decomposition. Scholl’s criterion tests the original class by this extension after pullback.

The group $G_0(Y)_Q$ is finite dimensional. Its dimension filtration has successive quotients generated by the images of the rational Chow groups. We can take a projective alteration model. The reduced special fiber has dimension at most two over a finite field. For each integral component take a projective resolution, also including the lower dimensional components. Pushforwards from these resolutions span the rational Chow groups, since each integral subvariety is dominated generically finitely by a subvariety on a resolution. For divisors on smooth projective surfaces use finite generation of Néron–Severi and finiteness of the connected Picard group over the finite field. For zero-cycles, over the algebraic closure any two points on a connected projective variety are joined by a chain of curves. Degree-zero classes on the normalizations are torsion over the algebraic closure of a finite field. Descent by a finite norm gives finite rational dimension over the finite field.

For a fixed finite set of tests take a finite list of global classes spanning the joint image of the obstruction maps. Delete their finitely many supporting places and the test places from $calP$ and $Sigma$. Subtracting combinations of the list enforces all tests without changing any remaining coordinate. This concludes Theorem B. #endproof

#pagebreak()

#head[18   /   EXAMPLES AND LIMITS][What has descended]
#set text(size:11.98pt)
For example let $A$ be the orthogonal sum of a hyperbolic plane and a rank-one lattice of square $-2d$ with $d>=2$. The discriminant group is cyclic of order $2d$. The transcendental dimension is the prime $19$, so the Hodge endomorphism field is $Q$. Indeed it is totally real or CM, and in the totally real case the relative dimension is at least three by Zarhin’s theorem. See #link(dc+"#page=7")[Charles, §§3–4]. Case 1 applies whenever the action on the discriminant group is trivial, including the case of a split geometric Picard lattice. The proof requires no choice of an elliptic fibration.

The same prime-dimension argument applies at geometric ranks $5,9,11,15,17,19$. At ranks $7,13$ we retain the endomorphism assumption. If $D_A$ has exponent at most two, the opposite cosets used here coincide. At rank one there is no nonzero old test divisor orthogonal to the total ample class. These cases require additional ideas.

#sub[Relation to other work]
For the use of nonzero reduction boundaries to detect indecomposables on elliptic self-products see #link(ms+"#page=2")[M. Saito, On Mildenhall’s theorem]. The geometric ingredients here are Bogomolov–Mumford and the deformation theory of stable maps used by Bogomolov–Hassett–Tschinkel, Li–Liedtke and Chen–Gounelas–Liedtke. The arithmetic input in §§3–6 is from orthogonal monodromy, the Tate theorem and Artin–Tate. We make no priority claim.

The problem with the unconstrained norm in #link(ee)[Higher Chow groups of K3 surfaces over algebraic number fields, §20] is cancellation between prolongations. Sections 7–15 prevent this under the present assumptions. Surjectivity after restricting to $Sigma$ allows other nonzero coordinates outside $Sigma$. We do not obtain classes supported at single places among all good places, a uniform integral index or an equality of leading coefficients.