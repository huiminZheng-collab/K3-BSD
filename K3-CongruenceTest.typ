// Typst 0.15. Self-contained. Compile with typst compile K3-CongruenceTest.typ
#set document(title:"A congruence criterion for the dual Selmer group of a K3 surface",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  Working paper #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Boundaries modulo a coefficient prime #h(1fr)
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
#let gx="https://github.com/huiminZheng-collab/K3-BSD/blob/498fbc2de6a913d218c3967ae7348db31f9cd855/K3-Getzler.pdf"
#let Ad=math.op("Ad")
#let Cl=math.op("Cl")
#let idn=math.op("id")
#let Vol=math.op("vol")
#let opp=math.upright("op")
#let Tr=math.op("Tr")
#let rm="https://github.com/huiminZheng-collab/K3-BSD/blob/26c7ea01978ed5b2fa5d4ebeb44e3a2adfbfb98e/K3-RealMultiplication.pdf"
#let okref="https://github.com/huiminZheng-collab/K3-BSD/blob/76800801acb978177a61673fed40bea6dcc8f996/K3-OddKernel.pdf"
#tag[01   /   WORKING NOTE   ·   CONDITIONAL CRITERION]
#v(5pt)
#text(size:21.8pt,weight:"bold",hyphenate:false)[#set par(justify:false)
A congruence criterion for the dual \ Selmer group of a K3 surface]
#v(6pt)
#tops[The distinction between exact support and divisibility]
#v(7pt)
Work over a fixed number field $F$ as in #link(rm)[Higher Chow boundaries on K3 surfaces with real multiplication]. Write $d=[E:Q]$ and $m=dim_E T$ with $E$ totally real and $m$ odd. Fix a finite Galois extension $J\/F$ for the large-image hypotheses of #link(Kvert+"#page=16")[Vertical relations, §16]. Use sufficiently large primes $p$ as there. Fix a finite set $S$ of finite places satisfying all exclusions in §2 there and take $p$ away from it.

Write $L_w$ for the free quotient of the special Picard group by the saturation of the old classes at a good place. At $w$ outside $S$ and away from $p$, write $B_w=L_w ⊗ ZZ_p$. Let $A(p)$ consist of integral higher Chow classes in $CH^2 (X_F,1)$ whose rational transcendental projections are Scholl integral at $S$ and above $p$. Write $b_w$ for the projected boundary. Use finite sums in $A(p) ⊗ ZZ_p$.

#note[*Test at a place $v$.* For some $a_v>=0$ find a list of classes $z_i$ in this tensor product satisfying
$ b_v(z_i)=p^(a_v) e_i, quad
 b_w(z_i) in p^(a_v+1) B_w quad (w!=v), $
where the $e_i$ span $B_v\/p B_v$ after reduction. All boundary indices here and below exclude $S$ and the places over $p$.]

No bound on the number of other places in the supports is required. The exponent $a_v$ may vary. This is an additional test on the full tuples produced by the geometric constructions. Individual surjectivity gives no such divisibility by itself.

#pagebreak()

#head[02   /   RECIPROCITY][An exponent bound]
#set text(size:11.98pt)
Let $W=T_p Br(Xb)$ and $D=H^1_f (F,W ⊗ (Q_p \/ ZZ_p))$ with the discrete conditions propagated from the rational representation. Use the local pairings
$ ⟨ "loc"_w x, b ⟩_w in Q_p \/ ZZ_p, quad x in D, quad b in B_w, $
of #link(Kvert+"#page=7")[Vertical relations, §§6–7 and 14]. For an allowed class $z$, global reciprocity gives
$ sum_w ⟨ "loc"_w x,b_w (z) ⟩_w=0. $
Indeed the projected regulator is finite at the excluded places by the imposed tests. The other terms use the integral identification of the local quotient with $B_w$. Each sum has finite support.

Call a set of places detecting if the associated local functionals on all $B_v$ jointly separate $D[p]$.

#note[*Proposition.* If the test of §1 holds on a detecting set, $D$ is finite. Take any finite detecting subset $I$ there. Then $p^a D=0$ for $a=max_(v in I) a_v$, with $a=0$ for an empty detecting set. In particular if all selected exponents are zero then $D=0$.]

The finite subset exists since $D[p]$ is finite by restricted ramification. If $D[p]=0$ the conclusion is immediate. For $x in D[p^(a+1)]$ and $v in I$, multiply each test class at $v$ by $p^(a-a_v)$. Every off-target term in reciprocity vanishes. At $v$ this gives
$ ⟨ "loc"_v (p^a x),e_i ⟩_v=0. $
The spanning condition and detection imply $p^a x=0$. Any element of $D$ of order larger than $p^a$ would have a multiple of order exactly $p^(a+1)$, a contradiction. A bounded-exponent group with finite $p$-torsion is finite here since $D$ is $p$-primary. #endproof

#pagebreak()

#head[03   /   THE DENSITY TEST][How many places suffice?]
#set text(size:11.85pt)
Use upper natural density relative to the places splitting completely in $J$. Among those places a set with upper density greater than
$ frac(1+2d(m-1),p) $
is detecting for the given sufficiently large $p$. This is the residual argument of #link(Kvert+"#page=20")[Vertical relations, §§20–21]. We recall the inputs explicitly so the hypothesis of §2 can also be used independently of that argument.

Over $J$ use the product of the integral special orthogonal groups on the $d$ geometric blocks grouped by primes over $p$, and vanishing of first cohomology on the linear image with residual coefficients as in #link(okref+"#page=5")[Odd kernel, §§5–6]. Take $p$ prime to $[J:F]$. For a nonzero element of $D[p]$ the associated residual cocycle remains nonzero over $J$. Inflation and restriction give a nonzero translation subgroup over the kernel of the residual action. Its projection in some block spans that block over its residue field, by irreducibility.

Outside proportion $2d(m-1)\/p$ every block has simple eigenvalue one by the Cayley count of §21 cited above. Conditional on such a residual matrix, the cocycle is uniform on a translate of the translation subgroup. Projection onto the selected coinvariant line has at least $p$ values. Thus the probability of a zero there is at most $1\/p$. Simple residual fixed lines lift to full fixed lines by odd orthogonal dimension. The residual coinvariant is detected by the integral divisor lattice through the pairing of §2. Chebotarev in the finite joint quotient gives the bound because the detection condition is invariant under conjugation.

#note[Consequently a fixed positive relative upper density of successful tests, independent of $p$, would suffice for finiteness at every sufficiently large $p$. The successful sets may vary with $p$.]

The same comparison works for a single prime if the displayed threshold is met. The conclusion concerns the dual Selmer group and does not assert exact support for motivic classes.

#pagebreak()

#head[04   /   THE REMAINING PROBLEM][What the geometric result supplies]
#set text(size:11.93pt)
In applying #link(rm+"#page=9")[the geometric construction, §§8–16], we may restrict to a positive-density set splitting in $J$. Indeed choose an open coset inside $G_J$ mapping into the conditions of §9. This is possible because the linear image of $G_J$ is open. Take its conjugacy saturation in the Galois group, retaining the splitting condition. The resulting relative density is fixed before choosing $p$.

For each $p$ we may impose the tests at $S$ and above $p$ by §16 of that paper, losing only finitely many places. The projected images at the remaining places span rationally. Clearing denominators gives the target equalities of §1 for suitable exponents by elementary divisors over $ZZ_p$. The effect on the other coordinates is the issue.

#note[*Equivalent lattice test.* In the rational span over $Q_p$ of the allowed boundary tuples find, for each basis vector of $B_v$, a tuple taking that value at $v$ and lying in $p B_w$ at every other index.]

To go from §1 to the formulation in the box, invert a unit minor and divide by $p^(a_v)$. Conversely each tuple is a finite rational combination of allowed tuples over $Q_p$. One power of $p$ clears all coefficients for this finite list. This gives §1 without requiring a uniform denominator over all $v$.

For a concrete finite family of cycles form the matrix of its projected boundaries on the union of their supports together with every coordinate of the target place, even when absent from the supports. Over $ZZ_p$ saturate its column lattice in the full coordinate lattice on that union. Reduce this saturated lattice modulo $p$ and test whether the entire target coordinate subspace lies in it. This suffices since a unit target minor can be inverted without changing divisibility elsewhere. Failure for one finite family leaves open the possibility of adjoining more columns.

The page-one test has not been proved for the geometric families in general. This note records a conditional reduction, with the dependencies on the earlier arithmetic arguments indicated above.

#pagebreak()

#head[05   /   MINORS][When a fixed matrix can work]
#set text(size:11.92pt)
Let $C$ be an integral matrix of boundary columns including all target rows $I$. Choose any rational basis of its column space among the columns. Denote the resulting matrix by $B$ and its rank by $r$. For a row set $J$ of size $r$ put $d_J=det B_J$ and $m_p=min_J v_p(d_J)$, with valuation of zero infinite. Empty minors have determinant one.

#note[*Criterion.* The test of §4 holds for this matrix exactly when every $J$ with $v_p(d_J)=m_p$ contains $I$. Exact rational support on the target, with full target span, holds exactly when every $J$ with $d_J!=0$ contains $I$.]

Choose a minimizing $J$ and form $U=B B_J^(-1)$. Its $J$ rows are the identity. Its other entries are signed ratios of row minors to $d_J$ by Cramer's rule, hence $p$-integral. Consequently its columns form a basis of the saturated lattice over $ZZ_p$. Projection to $J$ identifies its reduction with the full coordinate space on $J$. For every minimizing set the same holds, so each such set must contain $I$ if the test succeeds.

Conversely suppose every minimizing set contains $I$. For each $i in I$, the column of $U$ corresponding to $i$ has every entry outside $J$ divisible by $p$. Indeed replacing $i$ by the other row gives a non-minimizing set. Thus that column reduces to the desired coordinate vector. The identical argument with nonzero determinants and zero entries proves the rational statement.

#sub[Consequence for experiments]
If a fixed matrix lacks exact rational support, the weaker test can succeed at only finitely many coefficient primes. A nonzero minor omitting a target row stays a unit outside its finite set of prime divisors. Thus any proof using this distinction for infinitely many primes must vary the matrix. For instance the single column $(1,5)^t$ passes for its first coordinate at five and fails at all other primes. The accompanying #raw("boundary_test.py") checks this criterion on integer matrices. Its built-in tests concern only linear algebra.