// Typst 0.15. Self-contained. Compile with typst compile K3-Chains.typ
#set document(title:"Rational curves and higher Chow boundaries on a fixed K3 surface",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XX #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Boundaries on a fixed K3 surface #h(1fr)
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

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22.8pt,weight:"bold")[Rational curves and higher Chow boundaries on a fixed K3 surface]
#v(6pt)
#tops[Local surjectivity and geometric indecomposables]
#v(8pt)
Let $X$ be a smooth projective K3 surface over a number field $K$. At a good place $v$ let $Y_v$ denote the smooth special fiber. For a local field use the localization boundary of the smooth model. We use rational coefficients throughout.

#note[*Theorem A.* After a finite extension of the ground field there is a set of places of natural density one at which
$ partial_v : CH^2 (X_(K_v),1)_Q arrow.twohead.r Pic(Y_v)_Q. $
At these places a $Q$-basis of $(N\/A) ⊗ Q$ in the notation of §2 is realized, one direction at a time up to a nonzero integer multiple, by functions on rational curves over finite extensions, at chosen places above $v$. The curves and functions may be taken over number fields.]

#note[*Theorem B.* If the Hodge endomorphism field of the transcendental part is totally real and its relative dimension is odd, then
$ dim_Q CH^2 (Xb,1)_(ind,Q)=infinity. $
This includes every K3 surface of odd geometric Picard rank over a number field. Here $Xb$ is over an algebraic closure of $K$.]

The proof uses a chain of two or three rational curves with an extra pair of points having equal image. We lift the map and then the pair. The local norm gives a class over the completion. A norm all the way to $K$ can sum unrelated contributions from the other places above $v$.

#pagebreak()

#head[02   /   HYPOTHESES][A statement before taking density]
Fix a very ample class $h$ over $K$, $d=h^2$, and a smooth polarized model away from finitely many places. Use the following notation at each good place.
$ Y=Y_v, quad N=Pic(overline(Y)), quad A=Pic(Xb) subset N. $
The inclusion is specialization after choosing an extension of the place. Call the rational span of $A$ old. All intersections in the special fiber are geometric. Write $deg B=h dot B$.

#note[*Local assertion.* Outside finitely many exceptions depending on the fixed polarized surface, the conclusions at a single place in Theorem A hold whenever
+ the residue field is $FF_p$ for a rational prime $p>=5$,
+ the geometric special fiber is not supersingular, and
+ all geometric special divisor classes are fixed by Frobenius.]

One can use the same conditions without first changing the ground field. We may work after a fixed finite Galois extension to define old divisor classes, three auxiliary rational curves and their normalization maps. At any place considered we then allow a finite local extension to make these data available. The degree estimates refer to the original field $FF_p$. Section 11 takes the local norm back. The finite exceptional set may always be enlarged by the images of finitely many places of a fixed extension.

The quotient in Theorem B is by the rational span of products of divisors with constants. In the function description a class of $CH^2 (X,1)$ is represented by functions on integral curves whose divisors push forward to zero in sum, modulo tame symbols. At a good place the boundary is computed from the vertical part of these divisors on the closures, or on proper birational models of the curves followed by pushforward.

#pagebreak()

#head[03   /   THE LATTICE][New classes escape bounded sets]
#set text(size:12.15pt)
The specialization of $A$ is primitive after removing finitely many places. Indeed, for every prime distinct from the residue characteristic the Kummer sequence on the two geometric fibers and smooth proper base change give injectivity modulo that prime. A remaining index is excluded when $p$ is prime to $det A$, since its square divides $abs(det A)$.

Project $N$ orthogonally to $A_RR^perp$, writing $RR$ for the real numbers. The image $M$ is a lattice isomorphic to $N\/A$. Equip this space and all negative definite spaces below with the norm from the negative intersection form. For $B in N$ write
$ B=(e\/d) h + z + u, quad e=deg B, quad
 z in A_RR ∩ h^perp, quad u in M. $
For fixed $u$, choose a lift and then change it by $A ∩ h^perp$ to make $norm(z)<=C$ for a constant depending only on the old lattice. Addition of $h$ then allows arbitrary shifts of $e$ by $d$.

#sub[Bounded-degree curves]
For any fixed degree bound, only finitely many places admit a geometric integral curve of bounded degree with nonzero projection. Its arithmetic genus is between zero and $1+e^2\/(2d)$ by adjunction and the index theorem. Thus there are only finitely many Hilbert polynomials. On the geometrically integral loci of the corresponding relative Hilbert schemes the universal curves are relative Cartier divisors. After spreading out a basis of $A$, all intersections with that basis and the self-intersection are locally constant, by Hilbert polynomials and Riemann–Roch. Hence nonzero projection, detected by the square of the orthogonal part, is constructible. Its image in the arithmetic base misses the generic point and is finite.

Consequently the least nonzero norm in $M$ tends to infinity along places with $M!=0$. A bounded vector would give a bounded positive degree lift with $B^2>=-2$ by the preceding reduction. Riemann–Roch then gives an effective divisor and hence a bounded-degree new component.

#pagebreak()

#head[04   /   SUCCESSIVE MINIMA][Opposite rational curves of small degree]
#set text(size:12.05pt)
Starting with $W=0$ in $M_RR$, take a shortest vector $u in M without W$, and enlarge $W$ by $u$. Repeat until we have a rational basis. In the following argument $W$ means the span *before* choosing $u$. Put $r=norm(u)$. The vector $u$ is primitive in $M$, since division by a proper factor would give a shorter vector still outside $W$.

For each of $u,-u$ choose a class with that projection of least positive degree among classes with square at least $-2$. These classes exist by §3. For either degree $e$ one has, for large $r$,
$ sqrt(d(r^2-2)) <= e <= sqrt(d(r^2+C^2))+d. $
The upper bound uses the lift with bounded old perpendicular part, rounded up in steps of $d$. Both classes are effective by Riemann–Roch, since the degree is positive. By #link(ll+"#page=2")[Li–Liedtke, Theorem 1.1] or #link(cgl+"#page=13")[Chen–Gounelas–Liedtke, Theorem 3.1] each has a representative which is a sum of integral rational curves.

#note[*Claim.* Each sum has just one component with multiplicity one.]
Indeed some component has projection outside $W$, of norm at least $r$. Its square is at least $-2$, so its degree is at least the lower bound above. The degree left over is bounded independently of $v$ and $u$. By §3 every remaining component is old. The selected component therefore has the prescribed projection. Minimality of $e$ forces the remainder to vanish. #endproof

Denote the two resulting rational curves by $D,E$. They are distinct. For either curve $B$ the bound on $e$ gives
$ e=sqrt(d)r+O(1), quad norm(z)=O(sqrt(r)), quad p_a (B)=O(r). $
The estimates follow from $B^2=e^2\/d-norm(z)^2-r^2>=-2$. In particular $D dot E=2r^2+O(r)>0$. The class $D+E$ is old and lies in $A$ integrally.

#pagebreak()

#head[05   /   DEGREE CONTROL][Two bounds on the size of the construction]
#set text(size:12.17pt)
Since the geometric Picard group is defined over $FF_p$, its classes descend by the vanishing of the Brauer group of a finite field. Write $rho=rank N$ and remove these $rho$ directions from the normalized Frobenius determinant on $H^2$. Let $P$ be the remaining determinant polynomial with constant term one. The #link(at+"#page=6")[Artin–Tate formula for K3 surfaces] and the Weil bounds give
$ abs(det N) <= abs(det N) dot hash Br(Y)
 = p P(1) <= 2^(22-rho) p. $
By orthogonal projection, the squared covolume of $M$ is $abs(det N)\/abs(det A)$. Minkowski’s second theorem therefore bounds the product of the successive minima in §4 by $O(sqrt(p))$. Indeed at each step any independent set of the next required size has a vector outside the current span, and the greedy lengths are nondecreasing. Since the shortest length tends to infinity, every chosen $r$ is $O(sqrt(p))$. All constants may depend on the fixed polarization and surface.

#sub[A sharp threshold in the quartic case]
Suppose $A=ZZ h$, $d=4$, $rho=2$. Write $Delta=abs(det N)$. A generator of $M$ has squared norm $Delta\/4$. For a class of projection $n$ times this generator,
$ 4 B^2=e^2-n^2 Delta. $
Thus the degrees $e_(+),e_(-)$ in §4 are exactly the first integers at least $sqrt(Delta-8)$ in the two corresponding residue classes modulo four. Every integral curve of positive or negative projection has degree at least the respective threshold for large $Delta$, since $abs(n)>=2$ forces $e>=sqrt(4Delta-8)$.

Any effective old divisor with a new component must contain components of both signs. Its smallest possible degree is $e_(+)+e_(-)$, attained by $D+E$. This explains why bounded-degree plane sections cannot suffice on a fixed surface.

#pagebreak()

#head[06   /   THE MARKED PAIR][Keeping one intersection free]
#set text(size:12.18pt)
Choose points $x in tilde(D), y in tilde(E)$ of the two normalizations with equal image $P$. We need to join the normalizations in a tree while leaving these two points free. A large intersection number alone need not give two disjoint pairs of branches.

Fix three distinct integral rational curves $F_1,F_2,F_3$ on $Xb$. These exist by #link(cgl+"#page=2")[Chen–Gounelas–Liedtke, Theorem A]. Spread them and their parametrizations out as in §2. Their reductions are integral rational curves, pairwise distinct away from finitely many places. None can be $D$ or $E$. For $B=D,E$ we have uniformly
$ B dot F_i= (deg F_i) r\/sqrt(d) + O(sqrt(r)), quad
 mult_P B=O(sqrt(r)). $
The intersection formula follows from §4 since $F_i$ is old. For the multiplicity, blowing up the surface at $P$ drops the arithmetic genus by $m(m-1)\/2$ for $m=mult_P B$, leaving a nonnegative genus.

At most one $F_i$ meets $D$ only at the selected point $x$ of its normalization. Indeed if two did so, their local equations $f_i,f_j$ at $P$ would generate an ideal containing $frak(m)_P^b$ with $b=F_i dot F_j$. This follows by bounding the colength by the fixed global intersection number. Pullback to the branch $x$ gives
$ min(D dot F_i,D dot F_j) <= b mult_P D. $
Here each total intersection is its order on this one branch. The order of the maximal ideal on a branch is its multiplicity, at most that of $D$. The inequality contradicts the two estimates above for large $r$. The same reasoning at $y$ eliminates at most one of the three curves for $E$.

#pagebreak()

#head[07   /   THE CHAIN][A rigid stable map with two free points]
Choose a remaining curve $F$, and points $x'!=x$ and $y'!=y$ on the respective normalizations mapping into $F$. Their images decide which chain to use.

+ If they have the same image, glue $x'$ to $y'$ directly.
+ Otherwise pick points over their images on $tilde(F)$. They are distinct. Glue one to $x'$ and the other to $y'$.

In both cases this gives a genus-zero stable map $f_0:T_0 arrow.r overline(Y)$ with no contracted components and with $x,y$ distinct smooth points of the source. They need not be smooth points of the image. The chain has ends mapping birationally to $D,E$, with a possible middle component mapping birationally to $F$.

#note[*Rigidity.* The map represents an isolated point of the stable map space of the geometric special fiber. Indeed the surface is not supersingular, the components map birationally and any two adjacent branches meet properly because they belong to distinct integral curves. Apply #link(ll+"#page=4")[Li–Liedtke, Lemma 2.6]. No infinitesimal rigidity or transversality is required.]

Let $L$ denote the class of the image cycle. By construction
$ L in A, quad h dot L = O(sqrt(p)), quad 0<h dot L<p $
for all sufficiently large $p$. In particular $c_1 (L)$ pairs nontrivially with $c_1 (h)$ in Hodge cohomology modulo $p$. The old class $L$ lifts on the given model after the fixed extension in §2. The curves, chain and auxiliary points require only a finite residue extension, which can be made by unramified base change. We continue over the resulting complete discrete valuation ring.

#pagebreak()

#head[08   /   MIXED CHARACTERISTIC][Lifting the specified stable map]
#set text(size:12.15pt)
Let $R$ be the complete local integers just chosen, and $calX\/R$ the given smooth K3 model. Choose a lifting line bundle $calL$ for $L$. Use the relative moduli of unmarked genus-zero stable maps of class $calL$.

We apply #link(cgl+"#page=12")[Chen–Gounelas–Liedtke, Theorem 2.11 and Corollary 2.12] over $Sp R$. The relevant relative dimension in the special fiber at $[f_0]$ is zero by §7. This is the expected dimension for genus zero on a K3 surface in their convention. The dimension bound therefore forces a horizontal component through this specified point. The total degree is less than $p$, so inseparable positive-degree covers of degree divisible by $p$ cannot occur. In particular the map used here has trivial automorphism scheme by its distinct birational components.

More explicitly, near this point take an étale scheme chart. Its completed local ring has dimension at least one and is finite over the complete base, since its reduction modulo the uniformizer is Artinian with finite residue field. This finiteness follows by lifting a vector space basis and successive approximation. A horizontal prime followed by normalization gives a finite extension of discrete valuation rings. Pulling back the universal map on the chart gives a stable family
$ f:T arrow.r calX $
over this extension with precisely the chosen special map. We enlarge the ring freely below.

#sub[Why the degree matters]
The transverse deformation used in the dimension theorem is available here even if $L$ is an integral multiple of another class. Its first-order obstruction is cup product with $c_1 (L)$ on $H^1 (T_Y)$, nonzero by Serre duality and §7. Section 9 gives the dimension argument in this particular case. We need to preserve the gluing of the source, so a statement about lifting only the image cycle would be insufficient.

#pagebreak()

#head[09   /   A DIMENSION CHECK][The transverse deformation in this case]
#set text(size:12pt)
Here are details behind §8. Use the formally smooth 20-parameter deformation space of a K3 surface over Witt vectors, as in #link(bht+"#page=13")[Bogomolov–Hassett–Tschinkel, Proposition 16]. Take $B=R[[s]]$, with the given family at $s=0$ and a transverse tangent in $s$ obstructing $L$. Since $H^1 (calO_Y)=0$, the formal lifting locus of the line bundle has no choices of class. In this slice it is precisely $s=0$. Indeed the obstruction has nonzero derivative and the line bundle extends along $s=0$. Equivalently, in any Artin test ring take the first nonvanishing layer of $s$ in the maximal ideal filtration. The obstruction differs from the unobstructed value at zero by the nonzero tangent obstruction times that layer.

Add $l$ auxiliary smooth marks to make each source component have three special points, counting nodes. Choose immersion points and impose a transverse target equation at each image, lifted formally over $B$. Such marks extend uniquely with any nearby map by the implicit function theorem. The marked source has smooth deformation space of relative dimension $l-3$. For fixed source and target the map has tangent and obstruction spaces $H^i (T_0,f_0^* T_Y)$ for $i=0,1$, of Euler characteristic two. The relative Hom deformation ring, described by deforming the graph, has at most $h^1 (T_0,f_0^* T_Y)$ relations in a minimal presentation over the deformation base. Thus the map deformation bound (as in #link(cgl+"#page=12")[equation (2.3.2)]) after the $l$ conditions gives local dimension at least
$ dim B+(l-3)+2-l=1. $

Every Artin deformation of the map lifts $L$ by the determinant of the direct image of the structure sheaf. The map stays finite, and this sheaf is flat over the Artin base. On the special smooth surface it has projective dimension one, being Cohen–Macaulay of codimension one. The kernel of a free presentation stays flat and is free locally by reduction and Nakayama. Its two-term resolution gives the determinant with divisor the image cycle. Thus the map deformation ring factors through $s=0$, giving the bound for the specified model.

#pagebreak()

#head[10   /   SPECIALIZATION][A rational curve and a pair over one point]
#set text(size:12.25pt)
The generic source is geometrically smooth. Otherwise split its nodes after finite extension. A persistent node specializes to a node of the chain. Cutting at this node gives two subfamilies by partial normalization, since the local smoothing parameter of a persistent node is zero. The dual graph is a tree and cutting any edge of the special chain leaves one side consisting of a single end. That side would specialize a generic image cycle to $D$ or $E$. This contradicts its nonzero projection to $M$. Indeed specialization commutes with proper pushforward, and extending algebraically closed fields from $overline(K)$ to $overline(K_v)$ preserves the geometric Néron–Severi group. Every local geometric generic divisor therefore specializes into $A$. One can also read the two sides by contracting exactly the smoothed edges in the dual graph.

The generic map is birational onto its image. Any larger degree would divide every multiplicity in the specialization of the pushforward cycle, whereas the special images are distinct of multiplicity one. After finite extension the generic source is $bold(P)^1$.

#sub[Lifting equal images]
We still have to find two points with equal image on the generic source. At the pair $(x,y)$ of §7 the completed local ring of $T times_R T$ is $R[[a,b]]$, now writing $R$ for the extended integers. Pull back the target diagonal, locally cut out by two equations $g_1,g_2$ by smoothness. Modulo the uniformizer $pi$ their common zero is isolated at this pair. Indeed the two branches lie on distinct integral curves with finite intersection and the normalizations are finite.

Thus $pi,g_1,g_2$ form a system of parameters in a regular local ring. They are a regular sequence in any order. Consequently
$ R[[a,b]]\/(g_1,g_2) $
is nonzero, finite over $R$ by completeness, and torsion free. A generic point after finite extension gives sections $P,Q'$ specializing to $x,y$ with equal image. They are distinct because their specializations are distinct. This argument also allows tangency and ramification.

#pagebreak()

#head[11   /   LOCALIZATION][The difference of the endpoint valuations]
#set text(size:12.1pt)
Write $L'$ for the final local field. Choose a function $g$ on the generic projective line with divisor $P-Q'$. Its divisor pushes to zero. Thus the image curve and $g$ give $xi in CH^2 (X_(L'),1)$. We compute the boundary with the sign given by the vertical divisor.

At each node the smoothing has equation $a b=pi^j$ up to a unit, $j>=1$. Resolve these singularities. Each node is replaced by a path of $j$ edges with $j-1$ exceptional components, all contracted by the map. This is the standard resolution of a split node of thickness $j$, or follows inductively by blowing up the ideal $(a,pi)$ in that chart. The special fiber stays reduced. Let $b_0,dots,b_s$ be the vertical orders of $g$ on the resulting chain from $D$ to $E$, so $s$ is the sum of the thicknesses.

Intersect the principal divisor with each component. Since the total fiber has zero intersection with that component, its self-intersection is minus its valency. The two sections meet just the ends with multiplicity one. Hence
$ 1-b_0+b_1=0, quad b_(i-1)-2b_i+b_(i+1)=0 quad (0<i<s). $
Thus $b_0-b_s=s$. Pushing to the surface and projecting off old divisors gives
$ partial xi mod A = b_0 u - b_s u = s u != 0. $
The middle curve, if present, is old.

By compatibility of localization with proper pushforward, the norm to $K_v$ multiplies this direction by the residue degree, as Frobenius fixes $N$. Products of old classes with a uniformizer over a field defining the old classes, followed by the same norm, span the old part rationally. Taking the basis from §4 proves the local assertion. #endproof

#pagebreak()

#head[12   /   ARITHMETIC FIELDS][Realization over a finite extension]
#set text(size:12.29pt)
Fix an embedding of $overline(K)$ into an algebraic closure of $K_v$. The image of the generic map of §10 is defined over $overline(K)$ under this embedding. Indeed, on a fixed characteristic-zero K3 surface the integral rational curves of any given degree form a finite set. To see this, parametrize morphisms from the projective line of this degree and take their image cycles in the Chow variety. The parameter space is of finite type. A positive-dimensional family of distinct images would cover the surface, making it uniruled, impossible for a characteristic-zero K3 surface. The finite image therefore consists of algebraic points and acquires no new points over an algebraically closed extension.

On the normalization, distinct points with equal image form a finite set of pairs, since the image curve has only finitely many singular points and normalization is finite. Consequently the two sections on the generic fiber determine algebraic points on this normalization. A function with the given divisor may be chosen over $overline(K)$. It differs from the local one only by a constant. The effect on the boundary is old, being a multiple of the specialization of the entire image curve.

#note[All these data descend to some number field $J\/K$. At the chosen place above $v$ the resulting class has nonzero new boundary in the prescribed direction. Indeed after a common finite local extension boundary pullback multiplies by the ramification index under geometric identification, by flat pullback of the special fiber.]

Since the boundary is integral and $u$ is primitive in $M$, the nonzero coefficient of $u$ at this number-field place is an integer. It may change under extension. The existence of a nonzero boundary and its rational direction are independent of these choices. The construction imposes no condition on boundaries at other places of $J$, including the other places above $v$.

#pagebreak()

#head[13   /   THE PLACES][Density and infinite rank]
#set text(size:11.95pt)
Let $T$ be the rational transcendental Hodge structure of $X$ under a fixed complex embedding and $E_0=End_Hdg (T)$. Set $m=dim_(E_0) T$. By #link(dc+"#page=8")[Charles, Theorem 1 and its proof], after a finite extension a density-one set of places has good reduction and geometric Picard rank
$ rank A + cases(bracket.l E_0:Q bracket.r & "if " E_0 " is totally real and " m " odd", 0 & "otherwise"). $
In both cases intersect with the density-one set of ordinary reductions of #link("https://arxiv.org/pdf/0902.1548")[Bogomolov–Zarhin, Theorem 0.1] after extending the field as needed. The geometric divisor classes there are fixed by Frobenius. Indeed define the old classes over the extension. On the Tate-twisted transcendental part the Frobenius condition in that proof excludes all roots of unity other than one, and the action on divisors has finite order. Intersect with degree-one places and discard finitely many exceptions. This proves Theorem A. The extension can be taken Galois, since places of larger relative residue degree have density zero in a further extension, and the conditions persist at degree-one places. Thus even over the initial field the local assertion holds on a positive-density subset by taking completely split places.

#sub[Independence]
Under the hypothesis of Theorem B there is a new direction at each of these places. Construct a sequence of classes as in §12, choosing each successive place outside the supports of all earlier classes. This is possible since each earlier function cycle spreads out with zero boundary outside finitely many places of its number field of definition. Exclude their images on the base.

Given a finite rational relation modulo products over $overline(K)$, descend the classes, products and relation to a common number field by finite presentation of cycle data. Choose a place extending the designated place of the last term with nonzero coefficient. All earlier terms have zero boundary. Products have old boundary and the last term retains nonzero projection by §12. This contradiction proves Theorem B. Finally odd geometric Picard rank makes $dim_Q T$ odd, excluding a CM field and forcing $m$ odd. #endproof

#pagebreak()

#head[14   /   DESCENT][What happens under a global norm]
#set text(size:12.18pt)
Keep the hypotheses at $v$ in §2. For a number field $J\/K$ and a class $xi_J$ supplied by §12, the new part of its norm boundary is
$ partial_v N_(J\/K) xi_J mod A
  = sum_(w|v) [k(w):k(v)] (partial_w xi_J mod A). $
Here all geometric divisor lattices are identified using the base model. There is a single specified term on the right. Other summands can affect the answer. The local norm in §11 has just one place, which explains why it gives local surjectivity even without control of this sum.

One can always realize the local result over the henselization. Indeed the finite étale $K_v^h$-algebra $J ⊗_K K_v^h$ splits into field factors indexed by the places over $v$, where $K_v^h$ denotes the fraction field of the henselized local integers. Restrict the number-field class to the factor corresponding to the chosen place and take its norm to $K_v^h$. Completion leaves the residue field and valuation unchanged. The calculation in §11 applies to this factor and gives the same rational direction. This argument also handles the old classes.

#note[*The outstanding global question.* On a fixed surface, produce number-field classes with controlled boundary sums at $v$ and motivic integrality away from $v$. Local surjectivity and geometric infinite rank leave both conditions open. They do not establish the lifting hypothesis for a fixed field in #link(Kvert+"#page=20")[Vertical relations, Theorem C].]

In #link(nod+"#page=14")[Primitive boundaries, §14] a different construction realizes a split integral boundary at one prime for certain quartics while varying the surface. Here the surface stays fixed and the auxiliary fields of definition can vary.

#pagebreak()

#head[15   /   REFERENCES][Methods and limitations]
#sub[Rational curves]
The use of reduction to build rational curves goes back to #link(bht)[Bogomolov–Hassett–Tschinkel, Constructing rational curves on K3 surfaces]. We use #link(ll)[Li–Liedtke, Rational curves on K3 surfaces], Theorem 1.1 and Lemma 2.6 in the linked version, for decompositions into rational curves and rigidity. For the specified lift we use the dimension theorem in #link(cgl)[Chen–Gounelas–Liedtke, Curves on K3 surfaces], Theorem 2.11 and Corollary 2.12. All three references are to the linked preprints. Our argument retains an extra coincident pair on the two ends and controls the total polarization degree before lifting.

#sub[Reduction and higher cycles]
See #link(dc)[Charles, On the Picard number of K3 surfaces over number fields] for the density theorem, and #link(at+"#page=6")[Auel–Shaikh, §2] for the finite-field normalization. The idea of detecting indecomposability by new special divisors has precedents in #link("https://arxiv.org/abs/1102.1701")[Sreekantan on abelian surfaces] and #link("https://arxiv.org/abs/2401.01052")[his construction on degree-two K3 surfaces]. The use of two branches with common image as a function cycle is also classical. We make no priority claim.

#sub[Scope of the conclusions]
Only new boundary directions enter the independence proof. We give no lower bound for indecomposables defined over one fixed number field, nor for the subspace integral at all finite places. The density assertion involves local groups. The construction alone provides neither a basis of global integral regulators nor an evaluation of the complex leading coefficient. The arguments are independent of any proposed comparison with Selmer groups.