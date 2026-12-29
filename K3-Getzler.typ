// Typst 0.15. Self-contained. Compile with typst compile K3-Getzler.typ
#set document(title:"Global higher Chow classes on K3 surfaces of Picard rank one",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXIV #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Global classes in Picard rank one #h(1fr)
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
#let py="https://arxiv.org/pdf/1607.08758"
#let pub="https://doi.org/10.4171/JEMS/920"
#let getz="https://arxiv.org/pdf/alg-geom/9612004"
#let sn="https://github.com/huiminZheng-collab/K3-BSD/blob/67e73b77f1c47aacd92ba94d73025e4d8ab521c1/K3-SignedNorms.pdf"
#let lm="https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2018/0025/0006/MRL-2018-0025-0006-a009.pdf"
#let riz="https://arxiv.org/pdf/math/0506120"
#let bragg="https://arxiv.org/pdf/1912.06961"
#let bus="https://arxiv.org/pdf/1510.02852"
#let sk="https://stacks.math.columbia.edu/tag/0FC9"
#let calM=math.cal("M")
#let calU=math.cal("U")
#let calV=math.cal("V")
#let calZ=math.cal("Z")
#let calN=math.cal("N")
#let pp=math.op("pr")
#let disc=math.op("disc")
#let dlog=math.op("dlog")
#let Def=math.op("Def")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:22.1pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Global higher Chow classes on K3 surfaces \ of Picard rank one]
#v(5pt)
#tops[An arithmetic application of the Getzler relation]
#v(8pt)
Let $X$ be a smooth projective K3 surface over a number field $K$. Assume that $Pic(Xb)=ZZ h$ with $h$ ample of square $D>=4$ and that $End_hdg (T)=Q$ for the transcendental rational Hodge structure $T$.

#note[*Theorem A.* At a set of good places $v$ of positive natural density the special fiber $Y_v$ has geometric Picard rank two, all its classes are defined over the residue field, and the boundary
$ partial'_v: CH^2 (X,1)_Q arrow.twohead.r Pic(Y_v)_Q \/ Q h $
is surjective. In particular
$ dim_Q Img (CH^2 (X,1)_Q arrow.r CH^2 (Xb,1)_(ind,Q))=infinity. $
The target in the second statement is taken modulo products of geometric divisors with constants.]

The classes are defined over a single field. Their construction uses the Chow relation on the fourth fiber power of the universal K3 surface computed by #link(pub)[Pandharipande and Yin]. After intersecting three factors with the polarization, we obtain a relation among divisors supported over Picard rank jumps. We compute its coefficient in the new direction at a selected prime. Localization gives the desired global class.

The construction allows other nonzero boundaries away from $v$. It gives no integral bound and no leading coefficient formula. Sections 18–20 address degree two and a consequence for odd Picard ranks after a fixed extension.

#pagebreak()

#head[02   /   THE PLAN][From a universal identity to one boundary]
#set text(size:12pt)
Let $S$ be an open of the integer spectrum of a number field and $calY$ a smooth projective K3 family over $S$ with generic surface $Y$. Use rational Chow groups throughout. We have an exact sequence
$ CH^2 (Y,1)_Q arrow.r ⊕_(w in S^((1))) Pic(calY_w)_Q arrow.r CH^2 (calY)_Q. $
Indeed a rational equivalence on the total space is a sum of principal divisors. The functions on horizontal surfaces give a cycle on the generic fiber if their divisors sum to a vertical cycle. Functions on the fibers give rational equivalences there. The first arrow uses orders along the vertical components.

Thus it suffices to find a vertical relation on an arithmetic model with a nonzero projection at one chosen place. We use a fixed chart of the moduli of polarized K3 surfaces. A characteristic-zero Chow relation on the universal family will be closed over an arithmetic base and pulled back along the section corresponding to our surface. At a Picard rank jump the extra divisors in the special fiber will come from the marked Noether–Lefschetz loci of this relation.

#note[The integer $n$ indexing the universal relation grows with the selected prime. Spreading each equality after discarding unspecified primes depending on $n$ could lose the desired contribution. We keep the target place throughout.]

The error in closing the equality is a sum of divisors on special universal families. Sections 13–15 show that these errors contribute only old classes, meaning multiples of $h$, at the target place. Horizontal divisors in moduli contribute with positive intersection multiplicities. For the value of $n$ we use, just one unordered pair of new classes can contribute there.

The Chow identities of #link(py)[Pandharipande–Yin] will only be used in characteristic zero. We write PY and use the section numbers of the linked preprint.

#pagebreak()

#head[03   /   THE PLACES][Controlling the gluing of the lattices]
#set text(size:11.98pt)
We recall the argument of #link(sn)[Global higher Chow classes over a fixed number field, §§3–5] for one old class. We may specify a fixed finite Galois extension $J\/K$ beforehand. There is a positive-density set of degree-one places split in $J$ with
$ N=Pic(overline(Y)_v)=ZZ h+ZZ A_0, quad gcd(h dot A_0,D)=1, $
where this is a basis and Frobenius fixes $N$. We exclude finitely many places including those of bad reduction and those dividing $2D$. The generator $h$ is fixed by ampleness. On the special surface all invariant classes descend since the Brauer group of a finite field vanishes.

For each exact prime power $ell^e ∥ D$ with $e>0$ take in the unimodular lattice $H^2_et (Xb,ZZ_ell (1))$ the perpendicular lattice $M$ to $h$. Primitivity and unimodularity identify the two discriminant groups by the graph of the ambient lattice in the two duals. Indeed restriction to either primitive summand is onto its dual. Take $y in M^∨$ giving a generator of $M^∨\/M$, cyclic of order $ell^e$. Then $w=ell^e y$ is primitive. We may change $y$ by $M$ to ensure $w^2!=0$.

#note[The argument uses $End_hdg (T)=Q$, where $T=h^perp$ in rational Betti cohomology. Dimension $21$ alone would not imply this. The connected algebraic monodromy on $M[1\/ell]$ is then the full special orthogonal group by #link(dc+"#page=7")[Charles, Lemma 16].]

Pass temporarily to a finite Galois extension containing $J$ and giving connected algebraic monodromy at these primes. The compact image at each prime is open in the local points. Its Lie algebra is a nonzero ideal by Zariski density and infinitude, hence is the full algebra by simplicity.

#pagebreak()

#head[04   /   THE FIXED LINE][Finding the places]
#set text(size:11.98pt)
The joint image contains a product of identity neighborhoods. Intersect it with a product of deep principal congruence subgroups. Its projections are still open. This intersection is the product of its projections since the congruence subgroups are pro-$ell$ for distinct primes. Powers approaching the identity exponent in one factor and the zero exponent in the others isolate any chosen coordinate.

At each prime fix the line of $w$ simply and act on the nondegenerate even-dimensional complement by an element near the identity with no root of unity as eigenvalue. One may use the Cayley transform of a small invertible skew-adjoint operator. The finitely many roots of unity of bounded local degree other than one can be avoided. On a sufficiently small open set in the special orthogonal group, one remains a simple eigenvalue by odd dimension. By continuity the fixed line has a generator $w'≡w$ modulo $ell^e M$. Thus
$ M^∨ ∩ Q_ell w'=ZZ_ell ell^(-e) w'. $
This includes the case $ell=2$.

Chebotarev applied to a finite-level neighborhood gives the asserted density. More precisely take the conjugacy saturation over $K$ of an open coset inside the conditions and inside the subgroup of the temporary field. Discard the density-zero set of places of higher residue degree. The #link(cp)[Tate theorem] gives geometric rank two since every power of Frobenius has the same fixed subspace. The fixed lattice equals $N⊗ZZ_ell$ by Kummer primitivity. At the residue characteristic primitivity of $h$ follows from $p ∤ D$.

The graph description of §3 shows that the projection of the fixed lattice to the old dual surjects modulo the old lattice. Indeed $ell^(-e) w'$ represents a generator. This proves the degree condition at each prime dividing $D$. Compare #link(frei+"#page=2")[Frei–Hassett–Várilly-Alvarado, Theorem 1.1] on specialization of Brauer classes.

#pagebreak()

#head[05   /   MINIMAL DEGREES][The pair at a selected prime]
#set text(size:11.92pt)
Let $u$ be the orthogonal projection of $A_0$ off $h$ and put $r=sqrt(-u^2)$. Then $r$ tends to infinity along the selected primes. In fact a bounded subsequence would give new classes of bounded positive degree and square at least $-2$ by adjustment by multiples of $h$. By Riemann–Roch one obtains integral new curves of bounded degree. Their genera are bounded by adjunction and the index theorem. Use the model over the fixed extension of §12 where $h$ is a line bundle. On the corresponding finitely many Hilbert schemes, effective Cartier divisors with negative square of the orthogonal projection form a constructible locus since degrees and squares are locally constant there. Its image misses the generic point of the arithmetic base and is finite.

Choose the smallest positive degrees $a,b$ for which
$ A=(a\/D) h+u in N, quad B=(b\/D) h-u in N, quad A^2,B^2>=-2. $
The degrees in each coset advance in steps of $D$. Their residues are opposite units modulo $D$. Hence $a!=b$ because $D>2$. Orient $u$ so that $a<b$. Put
$ L=A+B=n h, quad x=A^2, quad y=B^2, quad z=A dot B. $
Both classes are primitive and effective. The degree estimates give
$ a,b=sqrt(D) r + O(1), quad x,y=O(r), quad z=a b\/D+r^2. $

#note[*Minimality.* In an effective splitting of $L$ with a new integral component, there are exactly two components, of classes $A,B$, of multiplicity one.]

Indeed an integral component with projection $j u!=0$ has degree at least $sqrt(D(j^2 r^2-2))$. The nonzero coefficients sum to zero. The total degree $a+b$ allows just $+1,-1$ for large $r$. These consume at least $a,b$ respectively, exhausting the total degree. This also applies to splittings given first as sums of effective classes, by taking integral components.

#pagebreak()

#head[06   /   THE UNIVERSAL RELATION][The contraction in characteristic zero]
#set text(size:11.88pt)
On a smooth étale chart $U$ of the moduli stack of primitively polarized K3 surfaces of degree $D$ write $pi:calX arrow.r U$ for the universal surface with polarization $h$. We restrict to ample polarizations. Use the same letter for a lift of a relative class to a divisor, unique up to a class from the base. We explain the arithmetic chart in §12. Work first over the complex numbers.

On the fourth fiber power use subscripts for the markings. Intersect the unnormalized exported Getzler relation of #link(py+"#page=25")[PY, equation (24) and §§6.3–6.5] for $L=n h$ with $h_2 h_3 h_4$ and push to the first factor. In other words, on the class of codimension five apply
$ C(gamma)=(pp_1)_* (gamma h_2 h_3 h_4) in CH^2 (calX)_Q. $
We work modulo
$ pi^* CH^2 (U)_Q + h pi^* CH^1 (U)_Q. $

#note[The output is a sum of pushforwards from marked Noether–Lefschetz divisors. Only the image of each relative divisor at the generic point of the marked locus, modulo $h$, is needed.]

Indeed a divisor with zero generic restriction differs from zero by a cycle over a proper subset of the marked base by localization. In codimension one on a smooth family with integral fibers such vertical components are full inverse images of base divisors. After pushforward these give terms of the first discarded kind. Multiples of $h$ give terms of the second kind. Likewise a codimension-two cycle supported over codimension at least two in $U$ is pulled back from the base by dimension.

We use the complete split terms of PY. The assertion that the omitted terms in their main theorem are supported over Noether–Lefschetz loci would not alone specify the coefficients needed here.

#pagebreak()

#head[07   /   REDUCTION TO PAIRS][Terms that disappear]
#set text(size:11.9pt)
We recall how the terms are organized. In the unsplit part of #link(py+"#page=25")[PY, §6.3], a divisor representing $L$ on the universal family equals $n h$ modulo a pullback. Terms with a positive-codimension base factor leave only base terms or a multiple of $h$ over a base divisor. In particular the classes denoted by $Z(L)$, $lambda$ and $kappa$ here are used only through their positive base codimension. Write $N_i$ for the genus $i$ invariants of PY.

The remaining unsplit terms are in Strata 1 and 2. Each matching of two diagonals in Stratum 1 gives one term with $L$ on the pair containing mark one. It yields $n D h^2$ under $C$. The term on the other pair gives a base multiple of $h$. Including all three matchings gives $36 N_1 (L)n D h^2$. In Stratum 2 each triple containing mark one with $L$ on the complementary marking gives $n D h^2$. The other terms have a base factor after contraction. Thus the total is $-36 N_1 (L)n D h^2$, cancelling the first contribution.

For a split distribution into two nonzero classes already in the polarization lattice the extra factor $-lambda$ leaves discarded terms. For a split distribution into three nonzero classes the support has base codimension at least two after the excess factors, by #link(py+"#page=30")[PY, §6.4, Case B]. This also leaves discarded terms.

#note[We are left with the distributions into two nonzero classes spanning a rank-two lattice with $h$. These are computed on the marked divisor and pushed to $U$ as in #link(py+"#page=27")[PY, §6.4, Case A].]

We keep all such terms in the relation. The next pages compute the coefficient for a pair of the numerical type in §5. Section 15 shows why this is the only type that can give a new contribution at the selected point.

#pagebreak()

#head[08   /   A MARKED DIVISOR][Reading off one coefficient]
#set text(size:11.95pt)
Fix one unordered pair $A,B$ on a marked rank-two locus, with numerical data as in §5 and $L=A+B$. On the geometric generic K3 of this locus take the quotient of its rational Picard group by $Q h$ and use $A$ as coordinate one. Then $B$ has coordinate minus one. We compute the coefficient before pushing from the locus to the moduli chart. The Chow relation has not been divided by $12 N_1 (L)$.

For a product of four divisor insertions, one on each marking, the rule is to take the new coordinate on mark one and the $h$-degrees on the other three. A missing mark in $brace.l 2,3,4 brace.r$ gives zero because its sole polarization insertion has degree below the top dimension. A missing first mark likewise cannot yield a divisor there. A diagonal on two of the last three markings against the two polarization classes gives $D$. If a bare diagonal pairs the first marking to another, the remaining divisor on mark one is old.

#sub[The terms involving genus one]
Assign $A$ to the genus-one vertex. After removing $N_1 (A) N_0 (B)$ the contributions are
#note[
$ "Stratum 1" quad -36 D z b, $
$ "Stratum 2" quad -12 (b^3-3a b^2), $
$ "Stratum 4" quad -24 b^3. $]

In Stratum 1 there are three choices of a pair of $B$ markings containing one, each with coefficient $12 z$ and a diagonal on the remaining pair. In Stratum 2 only the four choices with one $A$ and three $B$ insertions contribute. The terms with a missing mark or a base factor disappear. Stratum 4 puts $B$ on all four marks. Stratum 3 contributes nothing.

#pagebreak()

#head[09   /   THE GRAPH FACTORS][Counting the labelled splittings]
#set text(size:12.05pt)
The sum on the preceding page is $36 b (a b-b^2-D z)$ after removing the indicated factors. Interchange $A,B$ and reverse the coordinate sign to obtain the second genus-one term.

For Strata 5 through 7 divide by $N_0 (A) N_0 (B)$. In Stratum 5 the self-edge on the $A$ component gives a factor $x\/2$ and the joining edge gives $z$. There is one $A$ marking and there are three $B$ markings. In Stratum 6 all markings are on $B$ with the same edge factors. Thus with $A$ on the loop these give
$ frac(x z,2)(b^3-3a b^2-b^3)=-frac(3,2) x z a b^2. $
Adding the reverse assignment gives
$ frac(3,2) z a b (a y-b x)=frac(3,2) z^2 a b (b-a), $
since $x=a^2\/D-r^2$, $y=b^2\/D-r^2$, $z=a b\/D+r^2$.

#note[*Stratum 7.* The coefficient of the two-edge graph in #link(getz+"#page=8")[Getzler, Theorem 1.8] is $-2$. The two parallel edges can be exchanged. The labelled legs prevent an exchange of vertices. Thus the weight for each assignment is $-z^2$.]

There are three partitions into two pairs and two assignments for each. For three choices the first marking carries $A$, giving $a b^2$ each. For three choices it carries $B$, giving $-a^2 b$ each. Hence the result is
$ -3 z^2 a b (b-a). $
This counts a single unordered splitting. All six labelled terms are already present in #link(py+"#page=30")[PY, §6.4, Stratum 7]. An extra factor of one half would incorrectly cancel the preceding contribution.

#pagebreak()

#head[10   /   NONVANISHING][A bound from the logarithmic derivative]
#set text(size:12pt)
Put $nu(C)=N_1 (C)\/N_0 (C)$ for either primitive class. Adding §§8–9 gives the following coordinate of the contracted split relation, divided by $N_0 (A)N_0 (B)$,
#note[
$ -frac(3,2)z^2 a b (b-a)
  +36 a(a^2+D r^2)nu(B)
  -36 b(b^2+D r^2)nu(A). $]

For completeness write
$ P(q)=product_(j>=1) (1-q^j)^(-24)=sum_(s>=0) P_s q^s. $
For $s=C^2\/2+1>=0$ the primitive formulas in #link(py+"#page=11")[PY, §§1.4–1.5] give
$ N_0 (C)=P_s, quad N_1 (C)=sum_(j=1)^s j sigma_1 (j)P_(s-j), $
where $sigma_1$ is the divisor sum. The empty sum is zero. Differentiating the product gives $q P'\/P=24 sum_(j>=1) sigma_1 (j) q^j$. Positivity therefore yields
$ 0<= N_1 (C)<= s sum_(j=1)^s sigma_1 (j)P_(s-j)=s^2 P_s\/24. $

By §5, $s=O(r)$ for both classes. Consequently the two terms involving $nu$ together are $O(r^5)$. The absolute value of the first term is bounded below by a positive constant times $r^6$ since $b-a>=1$, the two degrees grow linearly in $r$, and $z$ grows quadratically.

#note[The coefficient in the $A$ direction is strictly negative for large $r$. This is uniform even when the smaller of the two arithmetic genera is zero.]

All estimates permit constants depending on $D$, which is fixed. The sign is with the orientation $a<b$ and the conventions of §§8–9.

#pagebreak()

#head[11   /   THE CHOW IDENTITY][Keeping the marked branches]
#set text(size:11.82pt)
Here is the precise form we use for each $n$. Index by components of marked divisors $f_i:U_i arrow.r U$ recording splittings with one new direction in characteristic zero. Write $F_i$ for the induced map on surfaces. Then for suitable divisor classes $R_i$ on the marked families,
$ sum_i (F_i)_* R_i in pi^* CH^2 (U)_Q + h pi^* CH^1 (U)_Q. $
The generic classes of $R_i$ are the contracted two-part expressions of §7. One can take linear combinations of the marked divisor classes themselves, by §6. Choose the markings on a dense open and close them as in §12. Only auxiliary finite covers of identical marked data are divided by their generic degrees. Distinct splittings are counted separately. A splitting into classes of distinct degrees can be marked by specifying its smaller-degree class.

The sum is finite. For a component class of degree at most $n D$ the index theorem bounds the square above. Admissibility in PY bounds it below by $-2(n D)^2$, using divisibility at most $n D$. Saturations have bounded index by the determinant. In particular every primitive admissible pair of §5 on a marked divisor occurs with the coefficient of §10 times the two positive genus-zero factors, counting the pair once.

#sub[Field of definition]
On a chart over a number field, all the marked components and relative classes used here are defined over its algebraic closure by the relative Picard construction. The equality modulo the two indicated groups descends there from the complex numbers. Spread the finitely many cycles, functions and discarded classes witnessing it over a finitely generated algebra over the algebraic closure and specialize at a closed point of a smooth open. This preserves the equality by specialization of Chow groups.

Pass to a finite field extension of definition and average by proper pushforward divided by its degree. This gives the relation over the chart field. Conjugation permutes the marked data and preserves the numerical formula for every primitive pair under consideration.

#pagebreak()

#head[12   /   ONE ARITHMETIC CHART][Closing the marked loci]
#set text(size:11.8pt)
Choose once a finite Galois extension $J\/K$ and a smooth affine chart $U$ over $J$, étale over the stack of primitively ample polarized K3 surfaces of degree $D$, with a point representing $X_J$. Take the polarization as a relative Picard class in this stack. After étale localization and extension we can choose a section of the universal surface, rigidify along it and use an actual polarizing line bundle. This uses smoothness of the surface family and the existence of a geometric point on the chosen surface.

Spread these data over a fixed open $S$ of $Sp calO_J$, away from $2D$. Write $calX arrow.r^pi calU$ for the polarized family, $s:S arrow.r calU$ for the point spread out. The scheme $calU$ is smooth of relative dimension $19$ over $S$ and étale over the moduli stack. The pullback by $s$ is the chosen good model after base change, shrinking $S$ once. We apply §§3–5 with this $J$.

#note[Classes of fixed degree and square form a finite unramified space over the chart. There is a universal bundle after rigidification.]

Indeed the relative Picard space is separated, unramified and locally of finite type by #link(riz+"#page=10")[Rizov, Theorem 3.1.1 and Proposition 3.1.3]. A sufficiently positive uniform twist by $h$ makes every such class effective by Riemann–Roch. The fixed Hilbert polynomial then bounds the classes via the Cartier locus of a relative Hilbert scheme. For properness over a DVR extend a divisor on the generic fiber by closure in the regular smooth total space. Uniqueness modulo the integral closed fiber is automatic. The numerical conditions persist, so properness and quasi-finiteness give finiteness.

We close marked branches in these finite spaces, using products for several classes, and use the rigidified bundles to extend $R_i$. Intersection numbers persist on closure.

#pagebreak()

#head[13   /   THE LOCAL BRANCH][Why the desired pair occurs]
#set text(size:11.86pt)
Fix a selected $v$ and $w$ above it in $J$. At $s(w)$ over an algebraic closure of the residue field the Picard lattice has basis $h,A$. The surface has finite height since a supersingular K3 surface here has rank $22$. The logarithmic Chern classes of the two basis vectors are independent in $H^1 (Omega^1)$ by #link(bragg+"#page=26")[Bragg, Proposition 6.2]. This holds even if the residue characteristic divides the discriminant of the pair.

In the formally smooth deformation space of the K3 surface over the Witt ring each line bundle contributes one equation, with tangent functional the Serre dual of its logarithmic Chern class. See #link(lm)[Lieblich–Maulik, Proposition 4.1 and Corollary 4.2] and #link(cgl)[Chen–Gounelas–Liedtke, Proposition 2.1]. Thus deforming $h,A$ gives a smooth horizontal divisor in the space deforming $h$. The completed local picture is the same on the chart with its finite marking space. In particular the point is on the closure of a characteristic-zero marked divisor.

#note[The generic geometric lattice of this branch is precisely the span of $h,A$.]

Indeed the period domain in characteristic zero for this pair has dimension $18$ and an independent extra class imposes another condition by local Torelli. The pair is saturated by specialization into the lattice with basis $h,A$. Thus $A$ and $B=n h-A$ are primitive on this branch. Positive degrees and squares at least $-2$ ensure effectivity and admissibility in PY. This branch therefore occurs in §11.

Conversely, any marked pair meeting the point specializes to an effective splitting by semicontinuity. If new it must be this same pair by §5. In that case any saturation marking is already determined because $h,A$ form a basis. The smaller degree singles out $A$ on every branch, including conjugates.

#pagebreak()

#head[14   /   MIXED CHARACTERISTIC][Controlling the error of closure]
#set text(size:11.9pt)
Extend the discarded base cycles in §11 by closure on $calU$ and use their pullbacks and products with $h$. The resulting equality for the extended classes can fail in $CH^2 (calX)_Q$ only by pushforwards of divisor classes from the special universal families at finitely many primes of $J$, by localization. The primes can depend on $n$.

Consider the component $V$ of $calU_w$ through $s(w)$. Other components are disjoint by smoothness. Its geometric generic K3 surface has finite height since the finite-height locus is open and contains the given point.

#note[*Claim.* The geometric generic Picard rank on $V$ is one.]

Otherwise choose $h$ and a second class forming a saturated pair at the geometric generic point. The class $h$ is primitive by the moduli condition. After a generically finite separable extension and shrinking, both classes spread over an étale cover of an open of $V$, by the unramified Picard description. The logarithmic Chern classes are independent by the same finite-height result. Independence persists on an open by base change. At a geometric closed point there all deformations along the cover preserve both classes. The Kodaira–Spencer image would have dimension at most $18$ by the two independent tangent conditions. The chart is étale over polarized moduli, so its image has dimension $19$. This proves the claim.

A divisor class on the family over $V$ is now a rational multiple of $h$ modulo pullbacks. Subtract the multiple on the generic fiber, using injectivity of Picard groups under extension to the geometric generic fiber by Hilbert 90. By localization the difference is represented by full inverse images of base divisors since the family is smooth with geometrically integral fibers.

After pushforward these two types belong to the two discarded groups on the arithmetic chart, locally around the section at $w$. This controls the error even at a prime chosen before the relation was written down.

#pagebreak()

#head[15   /   THE SECTION][Pulling the relation to the arithmetic model]
#set text(size:11.92pt)
Use the refined Gysin map for the regular embedding $s$, of codimension $19$, with its base change to the universal family. We use compatibility with proper pushforward, flat pullback and Chern classes, as in Fulton, _Intersection Theory_, §§6 and 20, and #link(sk)[Stacks Project, §42.64]. We may remove other primes from $S$ for this $n$, keeping every $w$ above $v$. We may also shrink the chart around the section.

The pullback of the first discarded group is zero since $CH^2 (S)=0$. The second gives products of $h$ with divisors on $S$, hence old vertical terms. Section 14 puts the vertical errors into these same groups after removing primes away from $v$ and components missing the section.

Every marked horizontal divisor misses the generic point of $s$ by rank one. The refined intersection on the marked base is therefore a zero-cycle on a finite scheme over closed points of $S$. By smooth pullback and compatibility with the first Chern class, its contribution on the model is obtained by restricting the marked divisor class at each point and multiplying by the local intersection coefficient.

#note[At each point with a new pair, the map of the marked branch to the chart is formally a smooth horizontal Cartier divisor by §13, after passage to a strict unramified completion. Its local coefficient is strictly positive.]

Indeed the equation pulled back to the completed DVR has positive finite order since the section passes through the point and generically avoids the divisor. This computes the intersection length. Proper pushforward counts residue degrees, also positive. This computation on the completion concerns only local multiplicities. The equality of cycles modulo rational equivalence is used on the global model.

The relation of §11 now gives a tuple of vertical divisors whose pushforward is zero in the Chow group of the model. At every $w$ over $v$ its new coordinate is strictly negative by §§10 and 13. No extra terms from deeper strata are required.

#pagebreak()

#head[16   /   THE NORM][A class defined over the original field]
#set text(size:12pt)
Use §2 on the model over $S$. There is an element
$ xi in CH^2 (X_J,1)_Q $
whose boundary is the tuple obtained in §15, with the convention that divisors of functions give positive orders at zeros. We may shrink $S$ again to come from an open of $Sp calO_K$, still keeping all places over $v$.

Take $eta_v$ to be proper pushforward of $xi$ by $X_J arrow.r X$. By compatibility with localization, its boundary at $v$ is the sum of the residue pushforwards of the boundaries above $v$. This compatibility follows also by pushing the principal divisors in §2 using the field norm.

#note[All summands have the same strictly negative coordinate modulo $h$ under the identifications of the special fibers with $Y_v$.]

To see this, $v$ splits completely in $J$. The polarization may have required an extension as a line bundle. Its geometric class is nonetheless fixed over $K$ and specializes identically under all the identifications. The special lattice has trivial Frobenius action. The pair is intrinsic on that lattice because §5 characterizes it by the two minimal degrees and orders them by size. Thus every summand uses the same $A$ as coordinate one.

This gives a nonzero element in the one-dimensional quotient for each selected place outside finitely many exceptions. Rescaling over $Q$ proves the first assertion of Theorem A. The auxiliary fields of definition of the Chow identities in §11, possibly varying with $n$, have already been removed before taking closures. The construction requires no splitting condition on those fields.

#sub[Support]
The other boundaries of $eta_v$ can include contributions from other intersections of the arithmetic section with marked divisors. Removing places in the proof provides no assertion of vanishing there. The cycle over the field has finite boundary support on any fixed good model.

#pagebreak()

#head[17   /   INDEPENDENCE][Infinitely many simultaneous tests]
#set text(size:12.03pt)
On a fixed good model put
$ L_v=Pic(Y_v)_Q \/ Q h. $
Choose selected places $v_1,v_2,dots$ inductively, avoiding the finite boundary supports of all previously chosen $eta_(v_i)$ and avoiding repetitions. Put $Sigma=brace.l v_i brace.r$. Projection to these places gives a surjection
$ CH^2 (X,1)_Q arrow.twohead.r ⊕_(v in Sigma) L_v. $
Indeed each successive class has a nonzero diagonal entry and zeros in all later coordinates. Subtracting earlier classes and rescaling gives the individual coordinate vectors. There is no restriction on coordinates outside $Sigma$.

#note[*Geometric independence.* The classes remain linearly independent after base change to the algebraic closure and passage to the quotient by decomposables.]

Suppose a finite rational combination were a sum of products of divisors with constants over the algebraic closure. All these data and a witness to the equality are defined over a finite extension, by finite presentation of the cycles and relations. Take the largest index $i$ with nonzero coefficient and a place above $v_i$.

Under extension the geometric boundary is multiplied by the ramification index, by flat pullback of vertical cycles along the extension of DVRs. The contributions of the earlier classes vanish in the quotient by $h$. The last class still has nonzero contribution. A product has boundary equal to the specialization of the divisor times the valuation of the constant, hence is old. This is a contradiction and finishes Theorem A. #endproof

#sub[What the argument needs]
The coincidence of the two residues in degree two prevents the estimate of §10. We next give a way to change the integral lattice at the expense of extending the number field. This also removes the discriminant restriction of the higher-rank construction in #link(sn)[the companion note].

#pagebreak()

#head[18   /   A CONSEQUENCE][All odd ranks with scalar endomorphisms]
#set text(size:11.89pt)
Write $P=NS(Xb)$ and $T=P_Q^perp$ in rational degree-two cohomology. For a good place define $L_v$ by taking the image of the rational Picard group of the special fiber modulo the geometric specialization of $P_Q$.

#note[*Theorem B.* Let $X$ be a projective K3 surface over a number field of odd geometric Picard rank with $End_hdg (T)=Q$. Over one fixed finite extension $F$ there is a positive-density set of places where $dim L_v=1$ and the global boundary surjects onto $L_v$ separately for each place. In particular
$ dim_Q Img (CH^2 (X_F,1)_Q arrow.r CH^2 (Xb,1)_(ind,Q))=infinity. $]

We use Theorem A and, for odd ranks from three through nineteen, #link(sn)[Global higher Chow classes on K3 surfaces over a fixed number field, Theorems A and B]. The latter argument assumes the exponent of $P^∨\/P$ exceeds two and works after trivializing the action on $P$. We arrange the exponent hypothesis by a rational Hodge isometry to another K3. At rank one the same change gives a polarization of degree at least four.

#sub[An integral neighbor]
Fix an embedding into $cc$ and put $Lambda=H^2 (X(cc),ZZ)$, $M=P^perp ∩ Lambda$. Let $ell$ be an odd prime away from $det P$. Modulo $ell$ the lattice splits orthogonally as the sum of the two nondegenerate summands coming from $P$ and $M$.

Choose a vector of nonzero norm in the first and one of opposite norm in the second. This is possible since $rank M>=3$, so its reduction over the finite field contains a hyperbolic plane. Lift their sum to $v in Lambda$. Adding $ell$ times a suitable vector makes $v^2$ divisible by $ell^2$ by nondegeneracy and oddness of $ell$. It is then divisible by $2 ell^2$ by evenness.

#pagebreak()

#head[19   /   HODGE ISOMETRY][Returning to algebraic numbers]
#set text(size:11.91pt)
Set
$ Lambda_0=brace.l t in Lambda : t dot v ≡ 0 ("mod" ell) brace.r, quad
Lambda'=Lambda_0 + ZZ v\/ell. $
This is even and integral. The inclusions of $Lambda_0$ into both lattices have index $ell$, so $Lambda'$ is unimodular of the same signature. By classification it is a K3 lattice. Its intersection $P'$ with $P_Q$ is precisely the kernel of pairing with $v$ modulo $ell$ on $P$. Indeed a nonintegral multiple of $v$ with denominator $ell$ cannot have its component in $M$ cancelled by a vector of $Lambda$, as seen over $ZZ_ell$. The nonzero $P$ component gives index $ell$ in $P$, so
$ abs(det P')=ell^2 abs(det P). $
The discriminant group has exponent divisible by $ell$.

Give $Lambda'$ the same rational period. Surjectivity of the K3 period map realizes it by a complex K3 surface $Z$, projective since $P'$ contains a class of positive square. The identity on the rational spaces is a Hodge isometry from $Z$ to $X$. It is induced by a rational algebraic correspondence by #link(bus+"#page=2")[Buskin, Theorem 1.1].

#note[The pair consisting of a surface and such a correspondence can be realized over a number field with the same lattice data.]

Spread $Z$ and the correspondence over a smooth connected finite-type base over the algebraic numbers, with $X$ constant. Shrink so the family is smooth projective and cycle components are flat. Their classes give a map of rational local systems. It is an isometry throughout since it is one at the original complex point. It is Hodge on every fiber by algebraicity. Transport along a path keeps the integral source lattice fixed inside the constant rational target. Thus its intersection with $P_Q$ is still $P'$. Specialize at an algebraic point and descend the finite data to a number field.

#pagebreak()

#head[20   /   TRANSFER][Passing the boundary back to the surface]
#set text(size:11.88pt)
Choose $F$ containing the fields of definition of $Z$, the correspondence and bases of both geometric Picard groups. Since the transcendental Hodge structures agree, apply Theorem A or the #link(sn)[companion note] to $Z_F$ as appropriate. Discard finitely many places to spread both smooth projective models and the correspondence $Gamma$.

At each remaining place the correspondence and its transpose induce mutually inverse maps on degree-two rational $ell$-adic cohomology for a prime different from the residue characteristic. This follows from the isometry on the generic fibers, comparison and smooth proper base change. They therefore give inverse maps on rational geometric Picard groups by injectivity of the divisor class map. These maps are Frobenius equivariant, preserve the old subspaces and commute with specialization. They identify the two spaces $L_v$.

#note[One can transfer the vertical relation itself. This avoids any requirement that the correspondence be an isomorphism of Chow motives.]

On the smooth models over the good open, act on codimension-two Chow groups by flat pullback to the product, intersection with the closure of $Gamma$ and proper pushforward. By the projection formula for the closed fibers and compatibility of refined intersection with base change, a tuple of vertical divisors maps to its componentwise image by the special correspondences. See #link(sk)[Stacks Project, §42.64].

A class for $Z_F$ has a tuple of boundaries whose pushforward is zero by §2. The transferred tuple therefore gives a class for $X_F$ by the same exactness. Its image at the selected place is nonzero. The argument of §17 applies with the full old subspace and proves Theorem B. #endproof

#sub[Scope]
Theorem B allows a fixed extension. Neither theorem isolates a single place among all good places or gives an exact special-value formula. These are research arguments for verification. No claim of priority is made.