// Typst 0.15. Self-contained. Compile with typst compile K3-Everywhere.typ
#set document(title:"Higher Chow groups of K3 surfaces over algebraic number fields",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXI #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Local boundaries and geometric indecomposables #h(1fr)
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


#let jump="https://arxiv.org/pdf/2203.09559"
#let iil="https://arxiv.org/pdf/1803.04448"
#let mz="https://arxiv.org/pdf/1408.5474"
#let ms="https://arxiv.org/pdf/math/0106124"
#let first="https://github.com/huiminZheng-collab/K3-BSD/blob/97b38fab259bbb0e0e433cb35f02523542196591/K3-Chains.pdf"
#let sree="https://arxiv.org/pdf/2401.01052"
#let abr="https://arxiv.org/pdf/1102.1701"
#let co=math.op("coker")
#let GD=math.op("Gal")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22.2pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Higher Chow groups of K3 surfaces \ over algebraic number fields]
#v(5pt)
#tops[Local boundaries and geometric indecomposables]
#v(8pt)
Let $X$ be a smooth projective K3 surface over a number field $K$. Fix a smooth projective model over a nonempty open subscheme of $Sp calO_K$. Write $Y_v$ for its fiber at a finite place $v$. A subscript $Q$ on a group denotes rational coefficients.

#note[*Theorem A.* Outside a finite set of places $v$ of $K$, for every finite extension $B\/K_v$ with residue field $k_B$, the localization map
$ partial_B:CH^2(X_B,1)_Q arrow.twohead.r Pic(Y_v times_(k(v)) k_B)_Q $
is surjective. The exceptional set is independent of $B$. The same assertion holds with the henselian fraction field in place of the completion.]

#note[*Theorem B.* Every projective K3 surface $X$ over $overline(Q)$ satisfies
$ dim_Q CH^2(X,1)_(ind,Q)=infinity. $
Here one quotients by products of divisors with constants. The independent classes remain independent after extension to any algebraically closed overfield.]

The key point is to include supersingular reductions. We separate two new rational curves by old rational curves on the source of a stable map. Each glued pair of branches then has small local intersection, even when the two end curves have large total intersection. A bound on a single branch rules out motion in characteristic $p$. The argument for Theorem B allows the fields of definition of the classes to vary.

#pagebreak()

#head[02   /   STRATEGY][What the local construction must supply]
#set text(size:12.06pt)
At a place $v$, fix a prolongation to $overline(K)$ and identify geometric Picard groups using specialization. Put
$ Y=Y_v, quad N=Pic(overline(Y)), quad A=Pic(Xb) subset N, quad M=N\/A. $
We call a class in $A$ old. Both Picard groups are free and agree with the Néron–Severi groups. We work away from finitely many places and assume residue characteristic $p>=5$. The residue degree is unrestricted.

#note[*Geometric assertion.* For a basis of $M_Q$ one can realize a nonzero multiple of each basis vector as the boundary modulo $A_Q$ of a higher Chow class defined over a number field, at a specified place above $v$. Each class comes from a function on a single rational curve.]

For a smooth surface, elements of $CH^2(X,1)$ can be represented by functions on curves whose divisors sum to zero after pushforward, modulo tame symbols. The localization boundary is the vertical divisor on the model, computed on proper models of the curves and pushed forward. We choose its sign so that a product with a uniformizer gives the specialized divisor.

Sections 3–7 construct a chain with old total class. Sections 8–12 prove rigidity, with special attention to inseparable families. Sections 13–17 lift the chain, evaluate its boundary and prove the geometric assertion. A local norm gives Theorem A. The infinite sequence of geometric Picard jumps supplied by #link(jump+"#page=2")[Tayou, Theorem 1.1] gives Theorem B.

#sub[The geometry of the source]
#align(center)[$ underbrace(tilde(D),+u) ⟷ underbrace(tilde(F)_i,0) ⟷ underbrace(tilde(F)_j,0) ⟷ underbrace(tilde(E),-u) $]
Here the labels give projections to $M$. The arrows signify gluings. One middle component may be omitted. Two further points on opposite ends have the same image and remain unglued. After lifting, their difference becomes a principal divisor on a smooth rational curve.

This extends the density and odd-rank cases of #link(first)[Rational curves and higher Chow boundaries on a fixed K3 surface]. The argument below is self-contained relative to the cited literature. Section 20 explains why descent to one number field remains an additional problem.

#pagebreak()

#head[03   /   THE LATTICE][New classes escape bounded sets]
#set text(size:11.9pt)
Choose a very ample class $h$ over $K$ of square $d$, spread out on the model. Write $deg B=h dot B$. The specialization of $A$ is primitive after removing finitely many places. Indeed, for every prime distinct from the residue characteristic the Kummer sequence on the two geometric fibers and smooth proper base change give injectivity modulo that prime. A remaining index is excluded when $p$ is prime to $det A$, since its square divides $abs(det A)$.

Project $N$ orthogonally to $A_RR^perp$, writing $RR$ for the real numbers. The image $M$ is a lattice isomorphic to $N\/A$. Equip this space and all negative definite spaces below with the norm from the negative intersection form. For $B in N$ write
$ B=(e\/d) h + z + u, quad e=deg B, quad
 z in A_RR ∩ h^perp, quad u in M. $
For fixed $u$, choose a lift and then change it by $A ∩ h^perp$ to make $norm(z)<=C$ for a constant depending only on the old lattice. Addition of $h$ then allows arbitrary shifts of $e$ by $d$.

#sub[Bounded-degree curves]
For any fixed degree bound, only finitely many places admit a geometric integral curve of bounded degree with nonzero projection. Its arithmetic genus is between zero and $1+e^2\/(2d)$ by adjunction and the index theorem. Thus there are only finitely many Hilbert polynomials. Use the open loci of relative effective Cartier divisors on the corresponding Hilbert schemes. These contain the integral curves by #link("https://stacks.math.columbia.edu/tag/062Y")[Stacks, Tag 062Y (2)] and properness. After spreading out a basis of $A$, all intersections with that basis and the self-intersection are locally constant, by Hilbert polynomials and Riemann–Roch. Hence nonzero projection, detected by the square of the orthogonal part, is constructible. Its image in the arithmetic base misses the generic point and is finite.

Consequently the least nonzero norm in $M$ tends to infinity along places with $M!=0$. A bounded nonzero vector would give a bounded positive degree lift with $B^2>=-2$ by the preceding reduction. Riemann–Roch then gives an effective divisor and hence a bounded-degree new component.

#pagebreak()

#head[04   /   SUCCESSIVE MINIMA][Opposite rational curves of small degree]
#set text(size:12.05pt)
All choices on the special fiber are geometric. Starting with $W=0$ in $M_RR$, take a shortest vector $u in M without W$, and enlarge $W$ by $u$. Repeat until we have a rational basis. In the following argument $W$ means the span *before* choosing $u$. Put $r=norm(u)$. The vector $u$ is primitive in $M$, since division by a proper factor would give a shorter vector still outside $W$.

For each of $u,-u$ choose a class with that projection of least positive degree among classes with square at least $-2$. These classes exist by §3. For either degree $e$ one has, for large $r$,
$ sqrt(d(r^2-2)) <= e <= sqrt(d(r^2+C^2))+d. $
The upper bound uses the lift with bounded old perpendicular part, rounded up in steps of $d$. Both classes are effective by Riemann–Roch, since the degree is positive. By #link(ll+"#page=2")[Li–Liedtke, Theorem 1.1] or #link(cgl+"#page=13")[Chen–Gounelas–Liedtke, Theorem 3.1] each has a representative which is a sum of integral rational curves.

#note[*Claim.* Each sum has just one component with multiplicity one.]
Indeed some component has projection outside $W$, of norm at least $r$. Its square is at least $-2$, so its degree is at least the lower bound above. The degree left over is bounded independently of $v$ and $u$. By §3 every remaining component is old. The selected component therefore has the prescribed projection. Minimality of $e$ forces the remainder to vanish. #endproof

Denote the two resulting rational curves by $D,E$. They are distinct. For either curve $B$ the bound on $e$ gives
$ e=sqrt(d)r+O(1), quad norm(z)=O(sqrt(r)), quad p_a(B)=O(r). $
The estimates follow from $B^2=e^2\/d-norm(z)^2-r^2>=-2$. In particular $D dot E=2r^2+O(r)>0$. The class $D+E$ is old and lies in $A$ integrally.

#pagebreak()

#head[05   /   SUPERSINGULAR LATTICES][A bound for the largest minimum]
#set text(size:12.2pt)
Suppose that $overline(Y)$ is supersingular. The theorem of Artin and Rudakov–Shafarevich on the discriminant group, as stated in #link(mz+"#page=5")[Shimada–Zhang, Theorem 2.2], gives $p N^∨ subset N$. Duals are taken in the rational spans using the respective pairings. View $M$ as the projected lattice of §3. Pairing a vector perpendicular to $A$ with a projection gives its pairing with the original vector, up to sign. Thus
$ M^∨=N^∨ ∩ A^perp, quad p M^∨ subset N ∩ A^perp subset M. $

Write $lambda_i$ for Euclidean successive minima and $n=rank M>0$. Then
$ lambda_(i) (M) lambda_(n+1-i)(M^∨) >= 1. $
Indeed two independent systems of the indicated sizes cannot be mutually orthogonal, and a nonzero integral pairing has absolute value at least one. By Minkowski’s second theorem the product over $i$ of the left sides is bounded in terms of $n$ alone, since the two covolumes multiply to one. Hence
$ lambda_(n) (M) <= frac(C_n,lambda_1 (M^∨)) <= frac(C_n p,lambda_1 (M)) = o(p) $
by §3. The constants are uniform because $n<=22$.

#note[Each greedy length $r$ in §4 is at most $lambda_(n) (M)$, since among $n$ independent short vectors some vector lies outside the preceding span. Thus at supersingular places the degrees and arithmetic genera of both $D,E$ are $o(p)$.]

This bound does not give $D dot E=o(p)$. We will arrange that no node of the source joins these two curves directly. At nonsupersingular places we need no upper bound in terms of $p$.

#pagebreak()

#head[06   /   AUXILIARY CURVES][A fixed configuration in characteristic zero]
#set text(size:12pt)
By #link(cgl+"#page=2")[Chen–Gounelas–Liedtke, Theorem A], choose integral rational curves on $Xb$ of increasing degrees with respect to $h$, each degree greater than the sum of its predecessors. We extract twenty curves $F_i$ satisfying the following conditions.

+ Every two curves meet.
+ No triple has all three pairwise intersection sets equal to the same singleton $brace.l P brace.r$ with each of the three curves having only one point over $P$ on its normalization.

For the first condition apply the infinite Ramsey theorem to pairs and for the second apply it to triples in the resulting subsequence. To justify the desired colors, suppose first that an infinite subsequence is pairwise disjoint. Alternatively suppose that every triple is as excluded in the second condition. In the latter case fix the first two curves. Every further curve meets each of them only at their unique common point $P$, and has just one branch there. The same holds for intersections between further curves.

In either case there is a nonconstant rational function $f$ with divisor supported on the first $rank A+1$ members of this subsequence. Indeed a nonzero integral relation between their classes gives a nonzero principal divisor, by distinctness of the curves. On the normalization of any later member the divisor of $f$ is supported on at most one point. It has degree zero, so $f$ restricts to a constant $c$ there. The member is therefore a component of the zero divisor of $f-c$. All such divisors have degree bounded by the degree of the pole divisor of $f$, a contradiction.

Spread out the twenty curves and their normalization maps over one finite extension of $K$. Away from finitely many places the images remain distinct and integral with the given normalizations. For each pair retain an intersection and for each triple retain witnesses to the second condition, either distinct image points or distinct normalization points over the same image. These finite data persist after further spreading out.

#pagebreak()

#head[07   /   SEPARATING THE ENDS][A chain with one or two old curves]
#set text(size:12.05pt)
Choose $x in tilde(D), y in tilde(E)$ with equal image, using $D dot E>0$. Reserve them as smooth points of the source. Split the twenty curves into two groups of ten. Work in one group. For $B=D,E$ and any fixed $F_i$, §4 and adjunction give
$ B dot F_i = (deg F_i)r/sqrt(d)+O(sqrt(r)), quad mult_P B=O(sqrt(r)). $
For the second estimate blow up $P$. The drop in arithmetic genus is $m(m-1)/2$ for $m=mult_P B$. Each branch multiplicity is at most $m$.

Discard any $F_i$ whose pullback to $tilde(D)$ is supported at $x$. At most one is discarded. If two were so concentrated, their equations at the image point would generate an ideal containing the $b$-th power of its maximal ideal for $b=F_i dot F_j$, by the colength bound. Pulling back to the branch $x$, where the order of the maximal ideal is its branch multiplicity, gives $min(D dot F_i,D dot F_j)<=b mult_P D$, impossible. Apply the same rule at $y$ on $E$.

For each of the at least eight remaining curves, take the sets of points on $tilde(F)_i$ mapping to images of $tilde(D) without brace.l x brace.r$ and $tilde(E) without brace.l y brace.r$, respectively. Both are nonempty. Distinct choices give the chain $D,F_i,E$. If all such choices fail, each pair of sets consists of the same single point over some $P_i$. Then $F_i$ has just one branch at $P_i$, since every preimage would belong to both sets.

An intersection of $F_i,F_j$ outside $brace.l P_i,P_j brace.r$ gives the chain $D,F_i,F_j,E$. If this too fails, at most two indices have any one value of $P_i$, by §6. Take four distinct values. For each pair choose one intersection. Direct the edge from $i$ to $j$ when the chosen point is $P_i$, and from $j$ to $i$ otherwise. A vertex with two outgoing edges forces its two neighbors to meet outside their prescribed pair. Such a vertex exists since there are six edges. This proves existence in either group.

#pagebreak()

#head[08   /   RIGIDITY][Which singularities have to be small?]
#set text(size:12pt)
Glue the normalizations at the chosen points. All components have distinct images, with multiplicity one. The total class $L$ lies in $A$, and cutting at any node gives two sides of projections $u$ and $-u$. The two groups of §7 give different sums of degrees of the middle curves by the choice in §6. Exclude primes dividing any nonzero difference of such sums. Choose a chain with
$ h dot L ≢ 0 quad (mod p). $
Its genus-zero stable map $f_0:T_0 arrow.r overline(Y)$ has trivial stabilizer scheme, since it is birational on each component with distinct images. The source is reduced, and infinitesimal automorphisms vanish on the dense open where the map is immersive.

When $overline(Y)$ is nonsupersingular, rigidity follows from #link(ll+"#page=4")[Li–Liedtke, Lemma 2.6]. Adjacent branches belong to distinct integral curves and intersect properly. We give a separate criterion for supersingular surfaces.

#note[*Rigidity criterion.* Let a chain of projective lines map birationally on each component to distinct integral curves on a K3 surface over an algebraically closed field of characteristic $p>=5$. Suppose each image component has arithmetic genus less than $(p-1)/2$. At each glued pair require
$ delta_1+delta_2+I-1 < (p-1)/2, $
where the deltas are those of the individual formal image branches and $I$ is their local intersection multiplicity. Then the map is isolated in the stable map space.]

In our supersingular case each genus is $o(p)$ by §5 or is fixed. A branch delta is at most its curve’s arithmetic genus. At each node at least one component is old, so the intersection is at most $O(r+1)=o(p)$ by §7. This verifies the criterion. There is no restriction on intersections of nonadjacent images.

#pagebreak()

#head[09   /   LOCAL ALGEBRA][Specialization of one image branch]
#set text(size:11.98pt)
Consider a deformation over a complete equal-characteristic discrete valuation ring $R$ with algebraically closed residue field $k$, uniformizer $pi$ and fraction field $H$. The target is the constant smooth surface. Suppose the source has smooth integral generic fiber mapping birationally to its image, and special fiber a subchain as in §8. All statements can be made after a finite extension of the trait.

Fix a geometric generic image branch. Make the corresponding point of the generic normalization rational by a finite extension and extend it to a section by properness. Write $z$ for its special point on the source. At $z$ and its image form the homomorphism of completed local rings
$ A'=R[[s,t]] arrow.r B', quad U=B'\/im(A'). $
The quotient is a module. The special map is finite, so $B'$ is finite over $A'$ by completeness and lifting generators modulo the maximal ideal of $A'$. In particular $U$ is complete for the $pi$-adic topology.

On the special fiber the map at $z$ sees one formal branch if the source is smooth there, and two distinct branches if $z$ is a node. Indeed the component maps are normalizations, and the two branches at a node come from different integral curves. Comparing their rings inside the common direct sum of normalized branch rings gives
$ dim_k U\/pi U = cases(delta_1 & "at a smooth point", delta_1+delta_2+I-1 & "at a node"). $

For two branches with equations $a,b$, the cokernel of the map from the ring of their union to the direct sum of their rings has length $dim_k k[[s,t]]\/(a,b)=I$. The source node itself contributes length one. Other source points over the same target do not enter this calculation. Lifting a basis modulo $pi$ by successive approximation shows that $U$ is finite over $R$ with rank at most the displayed bound.

#pagebreak()

#head[10   /   BRANCHES][Jets on the generic fiber]
#set text(size:12pt)
We explain why §9 bounds the delta of the chosen geometric generic branch. Fix $a>=1$. Let $D'$ be the actual local ring of the total source at $z$ and $J$ the ideal of the section. Then $D'\/J=R$, and $D'\/J^a$ is finite over $R$ by the filtration by powers of $J$. This local ring is complete since $R$ is complete and its maximal ideal is nilpotent modulo $pi$. Hence
$ D'\/J^a ≃ B'\/J^a B'. $
After inverting $pi$ we obtain the order $a-1$ jets of the generic source at the chosen point. The same argument applies to the target section. Its ideal pulls back into the source section ideal. Consequently $U ⊗_R H$ surjects onto the cokernel of the map from target jets to source jets.

After algebraic closure this latter cokernel has dimension
$ dim_(overline(H)) overline(H)[[t]] \/ (C + t^a overline(H)[[t]]), $
as a vector space, where $C$ is the image of the completed geometric target ring in the normalized branch ring $overline(H)[[t]]$. Indeed terms of order at least $a$ on the target vanish in the truncated source. For $a$ large the conductor contains $t^a overline(H)[[t]]$, so the displayed dimension equals the delta of this single formal branch.

#note[Each geometric generic branch is thus bounded by the special expression in §9 at the specialization of its own normalization point. We need no flatness of $U$ and no upper bound for the delta of the whole image singularity.]

Any chosen geometric generic branch is available after finite extension because the normalizing map is already defined and a point over the algebraic closure has finite field of definition. This argument also allows a purely inseparable extension.

#pagebreak()

#head[11   /   MOTION][Why a rational image cannot move]
#set text(size:11.7pt)
Let $k$ be algebraically closed of characteristic $p>=5$. Suppose a curve in a linear system on a K3 surface parametrizes distinct integral rational images whose geometric generic member has every individual branch delta below $(p-1)/2$. Take the function field $F$ of the *reduced image curve* in the linear system. Let $Z$ be the normalization over $F$ of its generic member. It is a regular geometrically integral curve. Indeed its finite birational map is an isomorphism on a dense open and the source embeds locally over an affine of the image in the common function field. The tensor product of that field with $overline(F)$ is a domain by geometric integrality of the image.

Pass to $F^("sep")$. Normality is preserved. After the remaining purely inseparable extension to $overline(F)$ every point still has just one point above it in the normalization. To see this, take a normal affine ring $A_0$ over $F^("sep")$ in this curve. Each element integral over $A_0 ⊗ overline(F)$ in its fraction field has some $p$-power in $"Frac"(A_0)$, integral over $A_0$, hence in $A_0$. The normalization is therefore radicial.

At each closed point of $Z_(overline(F))$ its completed ring lies between the corresponding formal image branch ring and its normalization, by finiteness and the single branch property. Its delta is thus below the same bound. Over $F^("sep")$ each closed point has just one geometric point above it. Apply #link(iil+"#page=14")[Ito–Ito–Liedtke, Definition 5.1 and Theorem 5.7] there. It follows by descent that $Z$ is smooth.

In affine coordinates the generic equation is $s_0+sum a_i s_i$ for basis sections $s_i$, with $i>0$ in the sum. The $a_i$ generate $F$. A nonzero $k$-derivation of $F$ differentiates this equation to a section nonzero on the generic divisor, since it is nonzero and not a multiple of the equation. The kernel of restriction is the line generated by the equation. At a general smooth point of the incidence surface, the base derivative is therefore nonzero in the normal direction to the divisor. Projection to the K3 has differential of rank two, so it is dominant and generically separable. After finite separable extension the smooth genus-zero curve splits. A ruled surface would dominate the K3 separably, impossible by pullback of its nonzero two-form.

#pagebreak()

#head[12   /   ISOLATION][From stable maps to a moving image]
#set text(size:12.02pt)
We finish the proof of the criterion in §8. If the map were not isolated, take an integral curve through its point in an étale chart with nonconstant image in the moduli of maps. Such charts are available near this map because the stabilizer scheme is trivial. See #link("https://stacks.math.columbia.edu/tag/0DSL")[Stacks, Tag 0DSL] for the Deligne–Mumford locus. Pass to a branch of the parameter curve and complete. We can first extend its function field finitely to split the generic components and nodes.

After partial normalization at persistent nodes we have families smoothing connected subchains. Indeed the deformation of a source node has equation $a b=c$ with $c$ in the maximal ideal. Precisely the edges with $c=0$ persist, and the others are contracted in passing to the generic dual graph. No contracted components can appear on the generic fiber, since each subchain has positive degree. Each generic component maps birationally and distinct components have different images. A multiple cover or a repeated image would give a coefficient at least two in the specialization of the image cycle, contrary to multiplicity one.

At least one component image moves. Otherwise the generic maps are the normalizations of fixed curves and every node is a choice from the finite pairs above intersections of distinct images. This would give only finitely many maps. The moving component gives a curve in a linear system, since the Picard scheme has no continuous part. Equivalently use its image divisor over the finite cover of the parameter curve and shrink the base so that this divisor is flat.

The geometric generic branch bounds from §§9–10 apply after completing, and hence over the original geometric generic point. Branch deltas are unchanged by extension of algebraically closed fields, as also seen from the finite jets in §10. The same applies on passing to the reduced image curve in the linear system. Section 11 gives a contradiction. This proves rigidity. #endproof

#pagebreak()

#head[13   /   MIXED CHARACTERISTIC][Lifting the specified chain]
#set text(size:12.12pt)
All components, maps and marked points of §7 are defined over a finite residue extension. Pass to finite local extensions as necessary and write $R$ for the resulting complete discrete valuation ring. A fixed number field extension suffices to define the old basis by line bundles and to spread it out. Hence $L$ lifts as a line bundle $calL$ on our given smooth model $calX\/R$.

Apply the dimension argument of #link(cgl+"#page=12")[Chen–Gounelas–Liedtke, Theorem 2.11 and Corollary 2.12] to the unmarked stable map $f_0$. Its relative dimension on the geometric special fiber is zero by §8 and §12. This is the expected dimension for genus zero on a K3 surface. The dimension bound through this point is at least one over the trait. Section 14 spells out the argument locally using $h dot L ≢ 0 quad (mod p)$.

#note[Only a neighborhood of the chosen map is used. The degree can exceed $p$. The component maps are birational onto distinct images, so the point lies in the open locus with unramified stabilizers. We impose no separability hypothesis on other maps of this degree.]

Take an étale scheme chart through the point, enlarging the residue field if necessary. Its completed local ring has Artinian reduction modulo a uniformizer and is finite over $R$ by lifting a basis and successive approximation. Since its dimension is at least one, it has a horizontal prime. Quotient by such a minimal prime and normalize to get a finite extension of complete discrete valuation rings. Pulling back the universal map gives a stable family
$ f:T arrow.r calX $
over the extended ring through the specified map. We continue to denote the extended ring by $R$.

#pagebreak()

#head[14   /   A DIMENSION CHECK][The transverse deformation in this case]
#set text(size:11.61pt)
Here are details behind §13. Use the formally smooth 20-parameter deformation space of a K3 surface over Witt vectors, as in #link(bht+"#page=13")[Bogomolov–Hassett–Tschinkel, Proposition 16]. Let $Y$ here denote the special K3 after residue extension. The first-order obstruction on $H^1 (Y,T_Y)$ is cup product with $c_1 (L)$ by the Atiyah extension. The trace of $c_1 (L)c_1 (h)$ is the nonzero residue of $h dot L$ by §8. Thus Serre duality makes the obstruction map nonzero.

Take $B=R[[s]]$, with the given family at $s=0$ and a transverse tangent in $s$ obstructing $L$. Since $H^1(calO_Y)=0$, the formal lifting locus of the line bundle has no choices of class. In this slice it is precisely $s=0$. Indeed the obstruction has nonzero derivative and the line bundle extends along $s=0$. Equivalently, in any Artin test ring take the first nonvanishing layer of $s$ in the maximal ideal filtration. The obstruction differs from the unobstructed value at zero by the nonzero tangent obstruction times that layer.

Add $l$ auxiliary smooth marks to make each source component have three special points, counting nodes. Choose immersion points and impose a transverse target equation at each image, lifted formally over $B$. Such marks extend uniquely with any nearby map by the implicit function theorem. The marked source has smooth deformation space of relative dimension $l-3$. For fixed source and target the map has tangent and obstruction spaces $H^(i) (T_0,f_0^* T_Y)$ for $i=0,1$, of Euler characteristic two. The relative Hom deformation ring, described by deforming the graph, has at most $h^1 (T_0,f_0^* T_Y)$ relations in a minimal presentation over the deformation base. Thus the map deformation bound (as in #link(cgl+"#page=12")[equation (2.3.2)]) after the $l$ conditions gives local dimension at least
$ dim B+(l-3)+2-l=1. $

Every Artin deformation of the map lifts $L$ by the determinant of the direct image of the structure sheaf. The map stays finite, and this sheaf is flat over the Artin base. On the special smooth surface it has projective dimension one, being Cohen–Macaulay of codimension one. The kernel of a free presentation stays flat and is free locally by reduction and Nakayama. Its two-term resolution gives the determinant with divisor the image cycle. Thus the map deformation ring factors through $s=0$, giving the bound for the specified model.

#pagebreak()

#head[15   /   SPECIALIZATION][A rational curve and a pair over one point]
#set text(size:12.0pt)
The generic source is geometrically smooth. Otherwise split its nodes after finite extension. A persistent node specializes to a node of the chain. Cutting at this node gives two subfamilies by partial normalization, since the local smoothing parameter of a persistent node is zero. The dual graph is a tree and cutting any edge of the special chain separates $D$ from $E$. One side would specialize a generic image cycle to $D$ plus possibly old components. This contradicts its nonzero projection to $M$. Indeed specialization commutes with proper pushforward, and extending algebraically closed fields from $overline(K)$ to $overline(K_v)$ preserves the geometric Néron–Severi group. Every local geometric generic divisor therefore specializes into $A$. One can also read the two sides by contracting exactly the smoothed edges in the dual graph.

The generic map is birational onto its image. Any larger degree would divide every multiplicity in the specialization of the pushforward cycle, whereas the special images are distinct of multiplicity one. After finite extension the generic source is $bold(P)^1$.

#sub[Lifting equal images]
We still have to find two points with equal image on the generic source. At the pair $(x,y)$ of §7 the completed local ring of $T times_R T$ is $R[[a,b]]$, now writing $R$ for the extended integers. Pull back the target diagonal, locally cut out by two equations $g_1,g_2$ by smoothness. Modulo the uniformizer $pi$ their common zero is isolated at this pair. Indeed the two branches lie on distinct integral curves with finite intersection and the normalizations are finite.

Thus $pi,g_1,g_2$ form a system of parameters in a regular local ring. They are a regular sequence in any order. Consequently
$ R[[a,b]]\/(g_1,g_2) $
is nonzero, finite over $R$ by completeness, and torsion free. A generic point after finite extension gives sections $P,Q'$ specializing to $x,y$ with equal image. They are distinct because their specializations are distinct. This argument also allows tangency and ramification.

#pagebreak()

#head[16   /   LOCALIZATION][The difference of the endpoint valuations]
#set text(size:12.1pt)
Write $L'$ for the final local field. Choose a function $g$ on the generic projective line with divisor $P-Q'$. Its divisor pushes to zero. Thus the image curve and $g$ give $xi in CH^2(X_(L'),1)$. We compute the boundary with the sign given by the vertical divisor.

At each node the smoothing has equation $a b=pi^j$ up to a unit, $j>=1$. Resolve these singularities. Each node is replaced by a path of $j$ edges with $j-1$ exceptional components, all contracted by the map. This is the standard resolution of a split node of thickness $j$, or follows inductively by blowing up the ideal $(a,pi)$ in that chart. The special fiber stays reduced. Let $b_0,dots,b_s$ be the vertical orders of $g$ on the resulting chain from $D$ to $E$, so $s$ is the sum of the thicknesses.

Intersect the principal divisor with each component. Since the total fiber has zero intersection with that component, its self-intersection is minus its valency. The two sections meet just the ends with multiplicity one. Hence
$ 1-b_0+b_1=0, quad b_(i-1)-2b_i+b_(i+1)=0 quad (0<i<s). $
Thus $b_0-b_s=s$. Pushing to the surface and projecting off old divisors gives
$ partial xi mod A = b_0 u - b_s u = s u != 0. $
Every middle component is old.

#note[Thus the boundary has precisely the desired new direction over the chosen local extension. The thicknesses enter with the same sign. This step uses the fact that every edge of our chain separates the marked ends.]

#pagebreak()

#head[17   /   ARITHMETIC FIELDS][Realization over a finite extension]
#set text(size:12pt)
Fix an embedding of $overline(K)$ into an algebraic closure of $K_v$. The image of the generic map of §15 is defined over $overline(K)$ under this embedding. Indeed, on a fixed characteristic-zero K3 surface the integral rational curves of any given degree form a finite set. To see this, parametrize morphisms from the projective line of this degree and take their image cycles in the Chow variety. The parameter space is of finite type. A positive-dimensional family of distinct images would cover the surface, making it uniruled, impossible for a characteristic-zero K3 surface. The finite image therefore consists of algebraic points and acquires no new points over an algebraically closed extension.

On the normalization, distinct points with equal image form a finite set of pairs, since the image curve has only finitely many singular points and normalization is finite. Consequently the two sections on the generic fiber determine algebraic points on this normalization. A function with the given divisor may be chosen over $overline(K)$. It differs from the local one only by a constant. The effect on the boundary is old, being a multiple of the specialization of the entire image curve.

#note[All these data descend to some number field $J\/K$. At the chosen place above $v$ the resulting class has nonzero new boundary in the prescribed direction. Indeed after a common finite local extension boundary pullback multiplies by the ramification index under geometric identification, by flat pullback of the special fiber.]

Since the boundary is integral and $u$ is primitive in $M$, the nonzero coefficient of $u$ at this number-field place is an integer. It may change under extension. The existence of a nonzero boundary and its rational direction are independent of these choices. The construction imposes no condition on boundaries at other places of $J$, including the other places above $v$. This proves the geometric assertion of §2. #endproof

#pagebreak()

#head[18   /   THEOREM A][Local traces at any residue degree]
#set text(size:12.13pt)
Take any finite extension $B\/K_v$ and let $sigma$ be a topological generator of $GD(overline(k(v))\/k_B)$ acting on $N$. This action has finite image and preserves $A$. Since the Brauer group of a finite field vanishes, descent of line bundles identifies
$ Pic(Y times_(k(v)) k_B)_Q = N_Q^sigma. $
The invariants sequence for $0 arrow.r A_Q arrow.r N_Q arrow.r M_Q arrow.r 0$ is exact by averaging.

For a direction $u$ from §4 take the data of §17 at the chosen place $w$ of $J$ and form the compositum $C=B J_w$ inside an algebraic closure. Pulling the class up from $J_w$ to $C$ multiplies its geometric boundary by the ramification index. Write $a u$ for the resulting projected boundary, $a!=0$. Push the class down to $B$. By compatibility of localization with proper pushforward its projected boundary is
$ a sum_(i=0)^(b-1) sigma^i u, quad b=[k_C:k_B]. $
Indeed the residue pushforward becomes the sum over the residue embeddings after geometric base change. Since $sigma^b u=u$, this is $a b$ times the group average of $u$. Individual averages may vanish, but together they span $M_Q^sigma$. Products of old divisors with a uniformizer over a field defining them, followed by the same norm construction, supply $A_Q^sigma$.

For the henselian version write $H$ for the fraction field of the henselization of the local integers. Take the factor of $J ⊗_K H$ at $w$ and compose it with the prescribed finite extension of $H$ inside a fixed algebraic closure. Completion preserves residue fields and normalized valuations. Thus the same calculation applies to the classes of §17 over these henselian fields. All exclusions were made on the original number field. This proves Theorem A. #endproof

#pagebreak()

#head[19   /   THEOREM B][Independence over the algebraic closure]
#set text(size:12.02pt)
Any projective K3 surface over $overline(Q)$ descends to a number field $K$. By #link(jump+"#page=2")[Tayou, Theorem 1.1] there are infinitely many good places with $rank N>rank A$. This uses the number field theorem, which allows bad reduction elsewhere. No distribution between supersingular and nonsupersingular places is required.

At one of these places outside the finite exceptional set choose a nonzero new direction. Section 17 supplies a class $xi_1$ over a finite extension and a specified prolongation of the place where its projected boundary is nonzero. Each such class spreads out away from finitely many places of its own field with zero boundary there. For a function cycle this follows by taking the closure and discarding the finitely many supporting fibers of the vertical divisor.

Inductively choose the next jumping place outside the images on $K$ of these finite supports for all preceding classes. Choose $xi_j$ and its place as above. Suppose there is a finite rational relation between these classes modulo products of divisors with constants over $overline(K)$. Clear denominators and descend the relation to a common number field, including the finite cycle data witnessing equality. Extend the designated place of the last term with nonzero coefficient to the common field. Earlier terms have zero boundary. Products have old boundary, while the projected boundary of the last term is multiplied by a positive ramification index. This is impossible.

For an algebraically closed overfield, clear denominators and spread a putative relation and its witnesses over a finitely generated $overline(K)$-algebra. After shrinking, the cycles, the products and the chains witnessing equality specialize at a closed point with residue field $overline(K)$. Indeed there are finitely many cycles and faces to meet properly, and one may impose flatness on the cycles and their face intersections before specialization. This would give the excluded relation. Compare #link(ms+"#page=3")[M. Saito, §1.3]. This proves Theorem B. #endproof

#pagebreak()

#head[20   /   SCOPE AND REFERENCES][The arithmetic descent problem]
#set text(size:12pt)
If the geometric special divisor classes at $v$ are all rational over $k(v)$, the projected boundary of a global norm from $J$ is
$ partial_v N_(J\/K) xi mod A_Q = sum_(w|v) [k(w):k(v)] (partial_w xi mod A_Q). $
In general the terms are residue traces. Section 17 controls one term in this sum. Other terms could cancel it. Moreover the construction does not control the support at other primes. Passing to a further extension and taking the norm of the pullback multiplies the same sum by the degree of that extension.

#note[Theorem B concerns geometric classes. The proof provides no infinite-rank assertion over a single number field. Theorem A concerns rational coefficients. Neither theorem computes a complex leading coefficient.]

#sub[Precedents]
For the arithmetic detection of geometric indecomposability see #link(ms)[M. Saito, On Mildenhall’s theorem], Theorem 0.3, for elliptic self-products. For a good ordinary reduction result on abelian surfaces see #link(abr)[R. Sreekantan, Higher Chow cycles on Abelian surfaces and a non-Archimedean analogue of the Hodge-D-conjecture], especially §8.3 on K3 surfaces. His #link(sree+"#page=16")[degree-two K3 paper, §5.2] formulates the local boundary problem. We make no priority claim.

#sub[Geometric inputs]
The deformation arguments draw on #link(bht)[Bogomolov–Hassett–Tschinkel], #link(ll)[Li–Liedtke] and #link(cgl)[Chen–Gounelas–Liedtke]. The additional inputs for supersingular fibers are the lattice theorem cited in §5 and #link(iil)[Ito–Ito–Liedtke on deformations of rational curves]. The final arithmetic input is #link("https://doi.org/10.2140/ant.2025.19.77")[S. Tayou, Picard rank jumps for K3 surfaces with bad reduction], Algebra & Number Theory 19 (2025), 77–112. Theorem numbers in the body refer to the linked versions.