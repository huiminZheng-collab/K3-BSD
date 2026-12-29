// Typst 0.15. Self-contained. Compile with typst compile K3-RealMultiplication.typ
#set document(title:"Higher Chow boundaries on K3 surfaces with real multiplication",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXV #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) K3 surfaces with real multiplication #h(1fr)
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
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22.3pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Higher Chow boundaries on K3 surfaces \ with real multiplication]
#v(5pt)
#tops[Clifford operators and the separation of new divisor classes]
#v(7pt)
Let $X$ be a projective K3 surface over a number field $K$, with geometric Picard lattice $P$ of rank $rho$. Let $T=P_Q^perp$ in rational Betti cohomology of degree two at a complex embedding. Assume
$ E=End_hdg (T) " is totally real", quad d=[E:Q], quad m=dim_E T " is odd". $

#note[*Theorem.* Over one fixed finite extension $F\/K$ there is a set of good places of positive natural density where the special fiber $Y_v$ has geometric Picard rank $rho+d$, every geometric divisor class is rational over the residue field and
$ partial'_v: CH^2 (X_F,1)_Q arrow.twohead.r Pic(Y_v)_Q \/ P_Q $
is onto, separately for each such $v$. The image of
$ CH^2 (X_F,1)_Q arrow.r CH^2 (Xb,1)_(ind,Q) $
is infinite dimensional.]

Here $P_Q$ denotes the old classes under specialization. The last target is the geometric higher Chow group modulo products of divisor classes with constants. The assertion includes every odd geometric Picard rank and also some even ranks. When $d>1$, several new directions must be reached at the same place.

We use the two geometric constructions in #link(sn)[Signed norms] and #link(gx)[Picard rank one], both research drafts. This note explains their precise role. The theorem permits other nonzero boundaries at other places. The problem of imposing support at just one place remains open in this approach.

#pagebreak()

#head[02   /   OVERVIEW][Why several directions are accessible]
#set text(size:11.9pt)
By Zarhin's description of the Hodge group, in the totally real case $m>=3$ and the field acts by self-adjoint operators. The Hodge plane is in one real block. See #link(dc+"#page=6")[Charles, §§3–4]. For odd geometric Picard rank the transcendental dimension is odd. The endomorphism field cannot be CM and both $d$ and $m$ are odd. For $d=1$ the stated result is already #link(gx+"#page=18")[Picard rank one, Theorem B]. We focus on $d>1$.

Write $N=Pic(overline(Y)_v)$, $M=N ∩ P^perp$, $W=M_Q$, and put $L=pp_W N$ using orthogonal projection. These are attached to a place where the old lattice is primitive and all divisors are rational. The negative intersection form is positive definite on $W$. We use its norm.

#note[The shortest length $R$ of $M$ controls the lengths of $d$ linearly independent vectors when $rank M=d$. We construct an action of $E$ with bounded denominators on the special divisor space through the Kuga–Satake variety.]

Next choose a large auxiliary prime $ell$ and finitely many K3 surfaces rationally Hodge isometric to $X$. At suitable places the projections of the new lattices on these surfaces enlarge $L$ by a fraction of a short vector. For each of $d$ independent directions one of these surfaces makes that direction much shorter than every independent vector. This selects a unique line for a geometric construction.

For $rho>=2$ the construction is a function on a rational curve corrected on fixed old curves. For $rho=1$ we use the Chow identity of #link(py)[Pandharipande–Yin] contracted against the polarization. Finally we transfer the resulting vertical relations back to $X$. All extensions used to define the auxiliary surfaces are made before choosing the places.

#pagebreak()

#head[03   /   THE FAMILY][One Kuga–Satake variety]
#set text(size:11.84pt)
Choose a primitive ample $h in P$ and put $V=h^perp$ in rational cohomology with twist one. After finite extension use a full Clifford Kuga–Satake variety $A$ with
$ H=H^1 (A(cc),Q) ≃ Cl(V), quad j:V arrow.r End(H), $
where $j$ acts by left multiplication. A sign or a fixed nonzero rational normalization of the quadratic form used in the Clifford algebra is harmless. In particular $j(x)^2=c(x dot x) idn$ for a fixed $c in Q^times$.

Take a smooth connected étale chart of the moduli of primitively polarized surfaces through the given point, with level and orientation, and with a lift to the spin cover giving the abelian scheme. In characteristic zero this is the full Clifford construction of #link(cp+"#page=13")[Madapusi Pera, §§3–4], in particular #link(cp+"#page=17")[Proposition 4.6] for comparison and descent. One may localize étale and extend the field to choose the point. On the chart there is a rational embedding of variations by $j$ with compatible maps of $q$-adic local systems at every prime $q$.

Spread the chart, its point and both families over a fixed open of the integer spectrum, keeping the chart smooth and étale over polarized moduli. For every $q$ the corresponding map of local systems extends over the open where $q$ is invertible. Indeed both systems are lisse there and the fundamental group of the generic fiber surjects onto that of the regular connected chart, since every connected finite étale cover stays connected on the generic fiber by normality.

Choose an integer $b>0$ so $b j$ is integral on Betti lattices. The index of its image in its saturation is a fixed integer $b'$ by local constancy. The same statements hold at each $q$ away from the residue characteristic by comparison and transport.

#pagebreak()

#head[04   /   ODD DIMENSION][Operators made from volume elements]
#set text(size:11.88pt)
Over a normal closure of $E$ decompose $T$ orthogonally into eigenspaces $T_i$ of dimension $m$ for embeddings $sigma_i:E arrow.r overline(Q)$. Use the same notation after twisting. In the Clifford algebra take the ordered product $omega_i$ of an orthogonal basis of $T_i$. It spans the image of the top exterior power under antisymmetrization and has nonzero scalar square. Write it also for its left multiplication operator.

Since $m$ is odd, $omega_i$ commutes with vectors of $T_i$ and anticommutes with vectors orthogonal to $T_i$. In particular it commutes with the product of an oriented orthonormal basis of the Hodge plane, which is contained in one block. This product supplies the Kuga–Satake complex structure.

#note[The sum of the volume lines descends to a rational subspace of $End(H)$ because Galois permutes the lines. Every rational element in it is a Hodge endomorphism by the complex structure calculation. Thus every $omega_i$ lies in $B ⊗ overline(Q)$, where $B=End^0 (A_cc)^opp$ acts by pullback on cohomology.]

Here we use full faithfulness up to isogeny for first cohomology of abelian varieties. For $e in E$ form the operator
$ Phi_e (f)=sum_i frac(sigma_i(e),2)(f+omega_i f omega_i^(-1)). $
Its representing tensor belongs to $B ⊗ B^opp$ over $Q$. Rescaling a volume element cancels between the two factors and Galois permutes the summands. On $j(T)$ it acts by $e$, and on $j(V ∩ P_Q)$ it acts by zero.

Define a basis of $B$ over a fixed finite extension and spread it after clearing denominators. For a fixed integral basis of $E$ one positive integer $a$ makes all $a Phi_e$ sums of left and right products by actual endomorphisms. The same formulas then act on the endomorphism rings of the special fibers.

#pagebreak()

#head[05   /   SPECIALIZATION][Real multiplication on divisor classes]
#set text(size:11.78pt)
Consider a degree-one place of residue characteristic $p$ with all geometric classes rational, finite height and $rank M=d$. Discard the finitely many primes needed to make the preceding data good. The compatible realizations of $j$ give an injection
$ j_v : N_Q ∩ h^perp arrow.r End^0 (overline(A)_v)^opp $
such that $b j_v$ takes integral classes to actual endomorphisms.

Lift the polarized special surface with a basis of its geometric Picard group starting with $h$. This is possible in the fixed étale chart by the finite-height lifting argument of #link(lm)[Lieblich–Maulik, §4] and #link(bragg+"#page=26")[Bragg, Proposition 6.2]. The independent logarithmic Chern classes give independent deformation equations. One can work after unramified completion and algebraize by the polarization. On a complex embedding of the characteristic-zero lift the integral Hodge endomorphism associated by $b j$ to a primitive-cohomology divisor is algebraic on the abelian variety. It is defined over the algebraic closure of the lift field and specializes by good reduction. Comparison on the family identifies its realizations with the prescribed images for every $q!=p$. Injectivity on endomorphisms makes this independent of choices. Compare #link(cp+"#page=22")[Madapusi Pera, Theorem 4.17].

Now use a single $q!=p$. On cohomology $W_(Q_q)$ is exactly the Frobenius-fixed space in $T_(Q_q)$ by Tate, using smooth proper base change. The action on $T$ of §4 commutes with Frobenius by the tensor construction over the chosen field. Hence $Phi_e$ preserves $j_v(W)$ after tensoring with $Q_q$. This implies rational preservation by faithfulness of scalar extension and the injection of the rational endomorphism algebra tensored with $Q_q$ into cohomological endomorphisms.

Transport gives a unital $E$-action on $W$ by the identities on $T_(Q_q)$. It is self-adjoint by the same comparison. Thus $W$ has dimension one over $E$.

#pagebreak()

#head[06   /   THE DENOMINATORS][Uniform integrality on the new lattice]
#set text(size:11.84pt)
For $x in M$ and $e$ in the chosen integral basis put $y=a e x in W$. Then
$ b j_v (y) = a Phi_e (b j_v (x)) $
is an actual endomorphism in the pullback convention.

At every $q!=p$ it follows from §3 that $b' y$ is integral in degree-two cohomology. The divisor lattice is saturated there by Kummer theory. Since $M$ is the orthogonal kernel, $b' y in M ⊗ ZZ_q$. We now treat $p$ without using a crystalline comparison.

#note[The Clifford identities force $y^2$ and $y dot M$ to be $p$-integral outside a fixed finite set.]

Indeed square the endomorphism $b j_v (y)$ and take its anticommutators with the $b j_v (x')$ for $x' in M$. The results are rational scalars
$ b^2 c y^2, quad 2 b^2 c (y dot x') $
by comparison at one other prime. Those scalars are integers since the endomorphisms are integral and the endomorphism ring is a finite free abelian group. Take $p$ away from the numerator and denominator of $2 b^2 c$.

By Artin–Tate over $FF_p$, with all geometric classes rational,
$ abs(det N) dot abs(Br(Y_v)) = p abs(product_i (1-lambda_i)) <= 2^22 p $
where the product omits the divisor eigenvalues in twisted degree two. See #link(at+"#page=6")[Auel–Shaikh, (2.2)]. Thus for large $p$ the valuation of $det N$ is at most one. Away from $det P$ the lattice splits at $p$ as $P ⊥ M$. Adjoining $y$ to $M ⊗ ZZ_p$ gives an integral lattice by the scalar identities. A proper enlargement would lower the determinant valuation by at least two, impossible.

Consequently $a b' e M subset.eq M$, uniformly in $v$. Both the square and the mixed pairings were used at $p$.

#pagebreak()

#head[07   /   GEOMETRY OF NUMBERS][Short independent classes]
#set text(size:11.95pt)
Write $Delta=abs(det P)$ and use Euclidean volume for the norm on $W$. The old lattice is primitive outside finitely many primes by Kummer theory away from $p$ and the fixed determinant at $p$. Orthogonal projection of $N$ to $P_Q$ lies in $P^∨$, so
$ M subset.eq L subset.eq Delta^(-1) M, quad [N:P ⊥ M]<=Delta. $

Take a shortest nonzero vector $x$ of $M$ with length $R$. Let $e_1,dots,e_d$ be the fixed integral basis. The $d$ vectors $a b' e_i x$ belong to $M$ and are independent since $W$ is an $E$-line. By self-adjointness their norms are at most $C R$, where one may take
$ C=max (1,a b' max_(i,j) abs(sigma_j (e_i))). $

#note[The constant $C$ is fixed before any auxiliary prime or any neighboring K3 surface is chosen. It works over every further extension at the indicated degree-one places.]

Let $c_d$ be the volume of a radius one-half ball in dimension $d$. Packing disjoint open balls of radius $R\/2$ gives $Vol(W_RR \/ M)>=c_d R^d$. The index of the subgroup generated by the short vectors is therefore at most $C^d\/c_d$ by the determinant bound. Also $abs(det M)<=Delta abs(det N)$ by the index formula. Section 6 implies $R=O(p^(1\/(2d)))$.

Finally $R$ tends to infinity. Otherwise adding a bounded multiple of $h$ to a bounded-length shortest vector gives an effective class of bounded degree by Riemann–Roch. Some integral component is new. As in #link(sn+"#page=6")[Signed norms, §6], the finitely many Hilbert polynomials and the constructible condition of nonzero orthogonal projection give only finitely many places. Here we spread a fixed basis of $P$ and use the intersection numbers with it and the square to test the projection.

#pagebreak()

#head[08   /   PREPARATION][A finite list of surfaces]
#set text(size:11.8pt)
Fix the Betti K3 lattice $Lambda$ and $D=h^2$. Choose an odd prime $ell$ split completely in the normal closure of $E$, away from $Delta D$, with
$ ell>max(C^d\/c_d, 100 C^2 Delta). $
Take it large enough that the integral transcendental lattice at $ell$ decomposes into unimodular orthogonal blocks under the idempotents of $calO_E ⊗ ZZ_ell$. This requires only finitely many further exclusions since the rational operators for an integral basis have fixed denominators.

For every residue vector $v_0 in Lambda \/ ell Lambda$ of square zero with old part $k h$, $k!=0$ modulo $ell$, choose a lift $v$ with square divisible by $2 ell^2$. This is possible by adding $ell$ times a vector using unimodularity and then using evenness. Put
$ Lambda_0=brace.l x in Lambda : x dot v ≡ 0 ("mod" ell) brace.r, quad
 Lambda'=Lambda_0+ZZ v\/ell. $
The new even unimodular lattice has the same signature. Its old lattice $P'=P_Q ∩ Lambda'$ has index $ell$ in $P$, since the transcendental part of $v_0$ is nonzero and $h dot v$ is a unit at $ell$.

Use #link(gx+"#page=19")[Picard rank one, §§18–20] for each of these finitely many neighbors. The same rational period gives a projective K3 surface $Z$. The rational isometry to $X$ is algebraic by #link(bus+"#page=2")[Buskin]. Spreading the surface and correspondence over a smooth connected base over the algebraic numbers preserves the integral source lattice inside the constant rational target by parallel transport. Specialization at an algebraic point therefore realizes the prescribed neighbor over a number field.

Choose a single field $F$ containing all data, including bases of all old Picard groups, the charts required in rank one, and the data of §§3–4. Enlarge it to make algebraic monodromy connected at $ell$.

#pagebreak()

#head[09   /   THE PLACES][A rank-one form modulo the auxiliary prime]
#set text(size:11.7pt)
Use the identity component of the centralizer in #link(dc+"#page=7")[Charles, Lemma 16]. At the split prime $ell$ the full centralizer in $SO$ allows block determinants with product one. The connected algebraic monodromy on twisted transcendental cohomology is the product of the $d$ block special orthogonal groups. The compact image is open in the local points. Its Lie algebra is stable under the Zariski closure, hence an ideal with nonzero projection on each simple factor since each projected compact group is infinite. The odd dimension $m>=3$ ensures simplicity of each Lie algebra.

In the first block choose a primitive vector of norm $-D$ modulo $ell$, and in each other block a primitive vector of norm zero modulo $ell$. Such vectors exist by the hyperbolic plane in each reduced block. Here norm denotes the original quadratic form. Lift to vectors of nonzero square over $Q_ell$, possible even in the isotropic residue classes by nondegeneracy.

Fix each resulting line simply and on its even-dimensional perpendicular space use the Cayley transform of a small invertible skew-adjoint operator. One can avoid every root of unity on that complement since only finitely many have bounded local degree. We can work arbitrarily close to the identity, hence in the image. These conditions persist on an open set, including the fixed lines modulo $ell$. Indeed determinant one in odd dimension forces eigenvalue one, and a simple kernel line varies continuously.

#note[On a positive-density set of degree-one places the full geometric Picard group is rational, its rank is $rho+d$, and on $M\/ell M$ the intersection form is isometric to
$ "diag"(-D,0,dots,0). $]

Use Chebotarev on the conjugacy saturation of an open coset inside the conditions. Degree above one has density zero. Tate gives the rank and rationality since passing to powers adds no fixed directions. Kummer primitivity identifies $M ⊗ ZZ_ell$ with the full integral fixed sublattice in the transcendental lattice. Its block description proves the displayed claim. The rank $22-d(m-1)<=20$ ensures finite height.

#pagebreak()

#head[10   /   DIRECTION SELECTION][Putting each vector in a neighbor]
#set text(size:11.95pt)
Fix such a place and a prolongation identifying the $ell$-adic lattice with the one used in §8 via smooth proper base change and comparison. The vectors from §7 give a basis of $M\/ell M$ by the index bound. At least one is outside the radical of the reduced form. Add one such vector to each vector in the radical. Divide each resulting vector by its positive integral content in $M$. These contents are units at $ell$.

We obtain $d$ independent primitive vectors $t$ in $M$, each satisfying
$ norm(t)<=2 C R, quad t^2 ≡ -D k^2 ("mod" ell), quad k != 0 ("mod" ell). $
The integer $k$ may depend on $t$. For each use the neighbor corresponding to $v_0=t+k h$ modulo $ell$, with $t$ read by the chosen identification.

#note[We compare all special Picard groups inside the same rational space $N_Q$. The correspondence for a neighbor carries its old subspace to $P_Q$, and the new orthogonal space is always $W$.]

Indeed spread the correspondence and its transpose over the good open. On degree-two cohomology they are inverse isometries by generic comparison and smooth proper base change. The same holds on rational geometric Picard groups by the injective cycle class map. In particular the special classes are rational for every neighbor. Denote the transported integral Picard lattice by $N'$ and its projection by $L'=pp_W N'$.

At a prime $q!=p$ the lattice $N' ⊗ ZZ_q$ is the intersection of the rational divisor space with the transported integral cohomology lattice by Kummer theory. The latter is precisely $Lambda' ⊗ ZZ_q$ in the corresponding marking. It agrees with the original lattice away from $ell$. At $p$ the two Picard lattices agree as well, after excluding the fixed denominators of both correspondences. Indeed each direction acts integrally there and their composites are identities on rational divisor spaces.

#pagebreak()

#head[11   /   THE FIXED LATTICE][Computing the projection exactly]
#set text(size:11.98pt)
We claim
$ L'=L+ZZ t\/ell. $
Only $ell$ needs checking. Write $Lambda_ell=Lambda ⊗ ZZ_ell$ and similarly for other integral lattices. At this prime $N_ell=P_ell ⊥ M_ell$ and $L_ell=M_ell$. Use local lifts to write the defining vector of §8 as
$ v=t+k h+ell x, quad x in Lambda_ell. $
Every vector of $N'_ell$ differs from a $ZZ_ell$-multiple of $(t+k h)\/ell$ by a vector in $Lambda_ell$ lying in the rational divisor space, hence in $N_ell$. This gives one inclusion.

For $z in M_ell$ adjust by a multiple of $h$ to put $z$ in the kernel of pairing with $v$ modulo $ell$. This is possible since $h dot v$ is a unit. It gives an integral class of the neighbor projecting to $z$. Likewise choose $a_0 in P_ell$ so that $a_0-x$ is in that kernel. Then
$ v\/ell+a_0-x=(t+k h)\/ell+a_0 in N'_ell. $
This proves the claim. The adjustment is necessary since $v\/ell$ itself need not be a rational divisor class over $Q_ell$.

#note[The old projection of a lift of $t\/ell$ has order $ell^2$ in the local discriminant group of $P'$.]

Indeed the old projection in the displayed lift is $k h\/ell+a_0$. Its $ell$ multiple pairs with $v$ by a unit, so is outside $P'_ell$, whereas its $ell^2$ multiple belongs to $P'_ell$. Any other lift differs by an element of $P'_ell$ by primitivity. The old lattice on each neighbor is primitive at the places in question after the usual finite exclusions.

Let $u$ generate $L' ∩ Q t$. Since $t$ is primitive in $M$, the vector $t\/ell$ generates that line locally at $ell$ in $L'_ell$. Thus the old projection attached to $u$ still has order greater than two.

#pagebreak()

#head[12   /   SEPARATION][One line below the degree bound]
#set text(size:12.02pt)
Put $r=norm(u)$. Section 11 gives
$ frac(R,ell Delta)<=r<=frac(2 C R,ell), $
since $L' subset.eq (ell Delta)^(-1) M$. Thus $r$ tends to infinity with the place and is $O(sqrt(p))$ by §7.

For $s' in L'$ independent of $t$ write $s'=s+j t\/ell$ with $s in L$ and $j in ZZ$. Then $Delta s in M$ and
$ norm(t ∧ s')=norm(t ∧ (Delta s))\/Delta>=frac(sqrt(3)R^2,2 Delta). $
Indeed the plane lattice generated by the two vectors in $M$ has shortest length at least $R$. In any planar lattice take a shortest vector and extend it to a basis. Reducing the parallel component of the second vector to at most half the first length gives the indicated lower bound on area.

#note[Consequently
$ norm(s')>=frac(sqrt(3)R,4 C Delta)>5r. $
This applies to each of the $d$ choices of neighbor, in turn.]

Write $x+u$ for an integral lift in $N'$ with $x in (P')^∨$. By §11 the two cosets $x+P'$ and $-x+P'$ are distinct. Moreover
$ N' ∩ (P_Q+Q u)=P'+ZZ(x+u). $
Indeed the coefficient of $u$ is integral by the choice of a generator. Subtracting that multiple leaves an old integral class. The displayed sublattice is saturated.

Use a real ample class $H$ in the old space with $H^2=1$. For any new integral curve of projection $s'$ the index theorem on the old space and adjunction give
$ H dot C_0 >= sqrt(norm(s')^2-2). $
No class with an effective representative of degree at most $2r+O(1)$ can therefore have any component with projection outside $Q u$. All constants can be taken uniformly since only finitely many auxiliary surfaces occur.

#pagebreak()

#head[13   /   AT LEAST TWO OLD CLASSES][Using the function construction]
#set text(size:11.78pt)
Take $rho>=2$ and one of the neighbors $Z$ just selected. We explain precisely how to use #link(sn+"#page=7")[Signed norms, §§7–15] with the full old space and trivial action on $P'$. The initial place-selection argument of that paper is replaced by §§3–12 here.

Choose $H$ in §12 as in that paper, in the cone generated by a fixed ample basis and perpendicular to no nonzero rational vector. In the two cosets minimize $H dot z>0$ subject to $z^2>=r^2-2$, obtaining $z_+,z_-$. Rounding a large multiple of $H$ gives degree $r+O(1)$, and the negative definite complement gives $z_±=r H+O(sqrt(r))$. For large $r$ the minima are independent. Otherwise along a subsequence the difference is a bounded nonzero lattice vector, as the degrees differ by $O(1)$. Fixing that difference would put $H$ on a rational line.

Thus an old integral divisor can pair with these vectors by $t_0,-t_0$ for $t_0>0$. The special classes $z_++u,z_- -u$ are represented by integral rational curves by Bogomolov–Mumford and minimality. Indeed §12 excludes all independent projections. Two new components exceed the degree of either class, and the minimum excludes residual old curves. In any effective representative of their sum with a new component, the same budget forces precisely these two classes.

#note[The lift of the pair in §§10–11 of that paper uses only rigidity from geometric rank less than $22$, and a positive integral ample degree $O(r)<p$ for the total class. Both hold here.]

The function on the lifted normalization and the corrections on old curves give a global class by the norm of §§12–15 there. Every contributing specialization has the same two projections and opposite test intersections. The negative intersection form on the regular source gives the same strict sign in every contribution. Thus the boundary modulo old classes is a nonzero multiple of $u$.

#pagebreak()

#head[14   /   ONE OLD CLASS][Using the contracted Getzler relation]
#set text(size:11.78pt)
For $rho=1$ use #link(gx+"#page=5")[Picard rank one, §§5–17]. Let $h'$ be the ample generator of $P'$, $D'=(h')^2$, and $H=h'\/sqrt(D')$. The two cosets of §12 give opposite, distinct degree residues modulo $D'$. In particular $D'>2$. Choose the two minimal positive degrees $a_1<a_2$ giving classes $A_1,A_2$ of square at least $-2$ with projections $u,-u$, orienting $u$ accordingly.

Both degrees equal $sqrt(D')r+O(1)$. The budget of §12 forces exactly this pair in any effective splitting with a new component of $A_1+A_2=n h'$. Within the line the integral projections are multiples of $u$ and sum to zero, so only $+1,-1$ are possible, each once. Minimality then exhausts the degree.

#note[The marked pair $h',A_1$ is saturated by §12. Although the special Picard rank can exceed two, the logarithmic Chern classes of the pair remain independent by #link(bragg+"#page=26")[Bragg, Proposition 6.2].]

Thus the marked branch through the point is a horizontal smooth divisor as in §13 of that paper. Its generic lattice has the given basis. Other marked branches through the point cannot contribute a different new pair by the degree bound. The generic Picard rank on the special moduli chart is still one by the tangent argument of §14 there. Consequently the error of closure has only old contribution, even for $n$ depending on the place.

The normalized coefficient in the $A_1$ direction is
$ -frac(3,2)(A_1 dot A_2)^2 a_1 a_2 (a_2-a_1)+O(r^5), $
strictly negative for large $r$. Positive local intersection lengths and the localization argument of §§15–16 give a global class with projection a nonzero multiple of $u$. All chart data may be included in $F$ at §8, so no subsequent splitting condition is needed.

#pagebreak()

#head[15   /   TRANSFER][Spanning the full new quotient]
#set text(size:11.95pt)
For each of the $d$ independent vectors $t$ at the chosen place take the corresponding neighbor and class of §13 or §14. On its good model over an open integer spectrum the tuple of boundaries is a finite sum of vertical divisors whose image in codimension two on the model vanishes.

Transfer that tuple by the correspondence of §8. As in #link(gx+"#page=20")[Picard rank one, §20], flat pullback to the relative product, intersection with the spread correspondence and proper pushforward act on the Chow group of the smooth model. By compatibility with the closed fibers each vertical entry goes to its image under the specialized correspondence. See #link(sk)[Stacks Project, §42.64]. Thus the transferred tuple still has zero image on the model. All good opens here contain the selected place after finitely many uniform exclusions for the correspondences.

By localization there is a class over $F$ with this transferred boundary tuple. We use the exactness
$ CH^2 (X_F,1)_Q arrow.r ⊕_(w in S^((1))) Pic(Y_w)_Q arrow.r CH^2 (calX)_Q $
for a smooth projective model $calX$ over such an open $S$. It follows by writing the rational equivalence as principal divisors on the model, as in §2 of that paper.

#note[At $v$ the image is a nonzero multiple of $t$ under the identification $N_Q \/ P_Q ≃ W$. Each of the $d$ directions is obtained on the same original surface over the same field.]

Their independence proves surjectivity onto the whole new quotient. In particular no action of $E$ on the higher Chow group is required. The operators of §4 served only to obtain the short independent directions with a uniform size bound.

The choice of a neighbor can depend on the place. Since every list in §8 is finite this introduces no varying field of definition. The argument also avoids any assertion that the isometries are isomorphisms of integral Chow motives.

#pagebreak()

#head[16   /   THE SUPPORT][Independent classes and remaining conditions]
#set text(size:11.95pt)
Choose the places $v_1,v_2,dots$ successively from the positive-density set, avoiding repetitions and the boundary supports of all previously chosen classes. At each place choose $d$ classes mapping to a basis of its new quotient. Successive subtraction of earlier classes gives surjectivity onto the direct sum of the new quotients on this infinite selection. We make no density assertion for the selection.

Suppose a nonzero finite linear combination of the original classes became a sum of products of divisors and constants over the algebraic closure. The cycles and a witness to the equality descend to a finite extension. At a place above the largest index with a nonzero coefficient the new boundary is nonzero by the basis condition and flat pullback, which multiplies the geometric boundary by the ramification index. Products have only old boundaries. This contradiction proves the last assertion of the theorem. #endproof

#sub[What remains for a support condition]
One may impose any fixed finite list of Scholl integrality conditions after dropping finitely many places, by the finite codimension argument of #link(sn+"#page=17")[Signed norms, §17]. Subtract a finite list of classes spanning the image of the tests and avoid their boundary supports.

#note[Surjectivity at each place, or on an infinite selection with the other coordinates ignored, does not imply that the image contains any vector supported at a single place among all good places.]

For instance in the space of finitely supported rational sequences the kernel of summation surjects onto every proper subset of coordinates by correcting at an omitted index. It contains no nonzero vector supported at a single index. Additional control of the full image is therefore needed to apply the singleton criterion of #link(Kvert+"#page=20")[Vertical relations, §20].

The argument makes no claim of a special-value identity or of priority. Its geometric inputs include the proofs in the two linked companion drafts, which should be checked along with this note.