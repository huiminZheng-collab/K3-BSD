// Typst 0.15. Self-contained. Compile with typst compile K3-SpinHeights.typ
#set document(title:"Short endomorphisms and global residues for K3 surfaces",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#22634C")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Short endomorphisms and global residues #h(1fr)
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

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:24pt,weight:"bold")[Short endomorphisms and global #linebreak() residues for K3 surfaces]
#v(7pt)
#tops[One integral endomorphism for all coefficient primes away from the place]
#v(7pt)

Let $X$ be a polarized K3 surface over a number field, with transcendental Hodge structure $T$ in $H^2 (1)$. Suppose $E=End_Hd (T)$ is totally real of degree $d$ and $dim_E T=2n+1>=3$. This includes every odd geometric Picard number. After a fixed finite extension to $J$ set
$ D_p=H^1_f (J,Br(Xb)[p^infinity]), quad D=⨁_p D_p. $
We use a fixed Kuga–Satake variety $A$. At a density-one set of good places $w$ we construct a rank-$d$ lattice $lat_w$ of endomorphisms of $A_w$ in the rational algebra generated by Frobenius. Write $Delta_w=abs(disc NS(X_w))$ over the residue field. We use the normalized Rosati norm of §2.

#note[*Theorem A.* The group $D$ is finite if and only if there is a constant $C$ such that at a set of places $w$ of positive upper natural density some nonzero $x in lat_w$ satisfies
$ norm(x)<= C Delta_w^(1\/(2d)) $
and admits integral global residue lifts at every prime $p$ different from the residue characteristic, in the sense of §3. The same $x$ must work for all these primes. The global cohomology classes may vary with $p$.]

If $D$ is finite this bound holds throughout our density-one set. Otherwise the normalized minimum tends to infinity in density. We prove a two-sided estimate for it using actual local images of $D_p$, including at 2 and 3. We give two routes to the rationality input in §§5–6. Neither constructs the required global lifts or proves the general leading-term formula.

#pagebreak()

#head[02   /   GEOMETRY][The operator space and the metric]
#set text(size:11.84pt)
Use the choices and notation of #link(scref+"#page=2")[SpinContent, §§2–4]. Thus $P$ is primitive rational $H^2 (1)$, $Tlat=NS(Xb)^perp$ in integral cohomology, $T=Tlat ⊗ Q$ and $C^+(P)$ acts on $H=H^1 (A(cc),Q)$ with the left regular lattice, allowing multiplicity. Put $N=dim H$ and $h=n d$. We take $J$ totally imaginary and sufficiently large for #SCR, for adelic openness in #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6], and for all Galois actions on $H$ to factor through its Mumford–Tate group $G$. Include also the fields of definition of the de Rham tensors for a fixed basis of $E$ used below. Make these choices once before taking densities.

Write $pi$ for the residue-field Frobenius of $A_w$ and $z$ for its pullback, corresponding to geometric Frobenius. We use the degree-one places of #SCR, so $q=abs(k_w)$ is prime. We omit finitely many further places as needed. Write $T_i$ for the components indexed by embeddings of $E$ over a splitting field. In the even Clifford symbol decomposition define
$ LL=⨁_(i=1)^d ∧^(2n) T_i subset End H. $
This is a rational subspace by descent. Let $e$ project to it by normalized trace on the commutant, followed by the indicated symbol projection and reinclusion. For $b in E$ let $e_b=b e$ using the block scalar action. These are rational Hodge tensors by the construction and #link(spref+"#page=4")[SpinResidues, §4].

We show there are rational endomorphisms $u_b in Q[pi]$ with pullback $e_b (z)$ simultaneously. Define
$ W_w={u_b:b in E}, quad lat_w=W_w ∩ End_(k_w)(A_w), quad norm(x)^2=frac(Tr_H (x^∗ (x^dagger)^∗),N). $
Here $∗$ means pullback, and $dagger$ is Rosati for a fixed polarization. The trace on first cohomology of a polynomial in $pi$ is independent of the realization. We will verify positivity directly.

#pagebreak()

#head[03   /   ARITHMETIC][Exact local conditions and the minimum]
#set text(size:11.95pt)
For $p != q$ let $H_p=H^1_et (A_(overline(J)),Z_p)$ and $B_p=Br(Xb)[p^infinity]$. In $D_p$ we take the images of the rational Bloch–Kato finite conditions for $T_p Br(Xb) ⊗ Q_p$. On lattices we take the inverse images of the corresponding rational conditions. The rational conditions are unramified away from $p$ and given by the kernel after passage to crystalline period coefficients above $p$.

#note[A lift at $(w,p)$ of $x in End_(k_w)(A_w)$ means a class in
$ H^1 (J,End_(Z_p)(H_p)(1)) $
finite away from $w$, with tame residue at $w$ equal to $x^∗$. The residue lies in the integral endomorphisms fixed by conjugation. Smooth proper base change is understood.]

Denote by $lat_w^lift$ the subgroup of $lat_w$ passing all these tests. Put
$ m_w=min_(0!=x in lat_w^lift) norm(x), quad M_w=product_(p != q) abs(loc_w D_p). $
An empty minimum, an infinite factor or an unbounded product gives $infinity$. All implied constants below depend only on the fixed data. For positive quantities $a equalb b$ means they bound one another up to such constants.

#sub[The pointwise statement]
*Theorem B.* At every place under consideration,
$ [lat_w:lat_w^lift] equalb M_w, quad m_w equalb Delta_w^(1\/(2d)) M_w^(1\/d). $
If $M_w$ is infinite the lifting subgroup is zero. The index equality is exact away from a fixed finite set of primes in the sense of §11. The estimates still include the primes of that set when $p != q$.

A second estimate, independent of the global cohomology, is
$ min_(0 != x in lat_w) norm(x) equalb Delta_w^(1\/(2d)). $
Thus the scale in Theorem A is intrinsic to the full lattice. The role of the global lifting conditions is measured by the extra factor in Theorem B.

#pagebreak()

#head[04   /   INTERPOLATION][A trace criterion for rationality]
#set text(size:11.91pt)
We recall precisely the spectral input. The distinct eigenvalues of $z$ are indexed by sign vectors of length $h$, with $2^h$ values and $3^h$ distinct ratios. Write $g$ for the action on $P$. In a splitting field one has
$ z=c product_(j=1)^h (a_j+b_j J_j), quad c^2 product_j (a_j^2+b_j^2)=q. $
Each $J_j$ is the product of two orthonormal vectors on a rotation plane, and the $J_j$ commute and square to $-1$. There are $n$ planes per block. All $a_j b_j != 0$ and $g$ has one fixed line per block. This holds in every prime-to-$q$ realization and in the crystalline one by #link(scref+"#page=4")[SpinContent, §§3–4, 7–8]. In particular $e_b (z)$ is a linear combination of products of the $J_j$ and acts by a scalar on every eigenspace of $z$, even when it has large multiplicity.

Let $r=2^h$ and fix $b in E$. We claim that it suffices to prove compatibility over $Q$ of
#note[$ h_j (b)=Tr_H (z^j e_b (z)), quad 0<=j<r. $]
Indeed in each realization there is a unique polynomial of degree less than $r$ taking $z$ to $e_b (z)$. Its coefficient vector solves the system with right side $(h_j (b))_j$ and matrix
$ (Tr_H (z^(i+j)))_(0<=i,j<r). $
This is a rational matrix independent of the realization, and invertible since it is the product of a Vandermonde matrix, a diagonal matrix of positive multiplicities and the transpose Vandermonde. Thus the same polynomial $P_b in Q[t]$ works everywhere and $u_b=P_b (pi)$ has the desired property.

We give two arguments for this input. The first uses compatibility of Frobenius in the Mumford–Tate group. The second uses only a divisor pairing from the OpenAI rationality preprint, with no need to represent the Hodge projector by a cycle on the generic fiber.

#pagebreak()

#head[05   /   FIRST ROUTE][The compatible conjugacy class]
#set text(size:11.93pt)
The Mumford–Tate action on $H$ lifts the product of special orthogonal actions on $T$ as in #link(scref+"#page=7")[SpinContent, §7]. In particular the linear map $e_b$ commutes with conjugation by $G=MT(H)$. Hence the function
$ G arrow.r bb(A)^1, quad y mapsto Tr_H (y^j e_b (y)) $
is regular, conjugation invariant and defined over $Q$. Its value at the semisimple Frobenius class is therefore rational and independent of the prime as soon as that class is compatible over $Q$.

#sub[Inputs and their scope]
At good places of odd residue characteristic and for coefficient primes different from that characteristic this is #link(kza+"#page=2")[Kisin–Zhou, Theorem 1.1], published in #link("https://annals.math.princeton.edu/2025/202-3/p03")[_Annals of Mathematics_ 202 (2025)]. This already provides the rational endomorphisms $u_b$ for all prime-to-$q$ comparisons.

For the matching at $q$ we use the additional theorem in their preprint #link(kzb+"#page=38")[_Strongly compatible systems associated to semistable abelian varieties_, Theorem 5.3.10]. See also §§5.3.3–5.3.4. Good reduction is semistable. Here the Weil–Deligne representations are unramified with zero monodromy. The common class defined over $Q$ gives exactly the common values of the displayed invariant functions. We take the dual representation when passing from the Tate module to cohomology, with geometric Frobenius throughout.

In detail, $e_b$ is a morphism on $End H$ in the representation category of $G$. The tensor functor of §5.3.4 sends it to the corresponding crystalline map. On our degree-one places geometric Frobenius acts by the linear crystalline $phi$, since the arithmetic convention gives $phi^(-1)$ in §4.3.8. We have $D_cris (e_(b,et))=e_(b,dR)$ by Blasius, _A $p$-adic property of Hodge classes on abelian varieties_, Theorems 0.3 and 5.3. See also #link("https://www.math.ru.nl/personal/bmoonen/Papers/SMCfinal.pdf#page=59")[Moonen, Theorem 5.6.3]. Thus the entry at $q$ computes the expression of §4. This proves the trace assertion. #endproof

#pagebreak()

#head[06   /   SECOND ROUTE][A pairing with two mixed divisors]
#set text(size:11.95pt)
Alternatively take #link(oam)[OpenAI, _Milne’s rationality conjecture for abelian varieties_, Theorem 1.1] as input. This is the October 7, 2026 preprint. It concerns a rational Hodge class on an abelian variety over $overline(Q)$ with good reduction. Its pairing on the reduction with a complementary product of divisors gives one rational number in all the indicated realizations, including the crystalline one. We use this statement directly. The stronger algebraic specialization result of its Corollary 6.4 is unnecessary.

Write $g_A=dim A$ and fix an ample class $theta$ from a polarization. On $H$ use the perfect pairing with values in $Q(-1)$ given by integration of the cup product against $theta^(g_A-1)$. It identifies $End H$ with $H ⊗ H(1)$. In particular a homomorphism of the reduction defines a mixed divisor class on $A_w^2$ under this identification with rational coefficients.

For clarity let $psi$ be this pairing and send $x ⊗ y$ with its twist to $v mapsto psi(v,y)x$. With $m$ the addition map, the mixed class
$ C=m^∗ theta-pr_1^∗ theta-pr_2^∗ theta $
corresponds to $kappa dot idn$, where $kappa=(g_A-1)! (integral theta^(g_A))\/g_A!$. Indeed write $theta=sum_i d_i e_i ∧ f_i$ in a symplectic basis. Each $d_i psi(e_i,f_i)$ equals $kappa$. Specialize $C$ and pull back by $alpha times 1$ on the reduction. Dividing by $kappa$ gives the tensor of $alpha^∗$ without lifting the endomorphism $alpha$.

#sub[The contraction]
The rational Hodge bilinear form $(X,Y) mapsto Tr_H (Y e_b (X))$ on $End H$ now corresponds by the perfect pairings to a Hodge tensor in
$ H^(⊗ 4)(2) subset H^4 (A^4,Q(2)). $
Use the cup product duality. Reordering the four pairs of degree-one factors has sign $(-1)^6=1$. Pair its specialization with the mixed divisors for $pi$ and $pi^j$ on factors $(1,2)$ and $(3,4)$ and with $theta^(g_A-1)$ on each factor. The total codimension is $2+2+4(g_A-1)=4g_A$. The contraction is $h_j (b)$. Rational multilinearity and Theorem 1.1 give the assertion of §4. #endproof

#pagebreak()

#head[07   /   THE TRACE FORM][One line over the endomorphism field]
#set text(size:11.93pt)
Let $v_i$ denote the component of $e(z)$ on the $i$th block. It is a scalar times the product of all $n$ plane bivectors in that block. Put $alpha_i=(v_i,v_i)$ using exterior norm. Each $v_i$ is nonzero, and
$ v_i^2=(-1)^n alpha_i dot idn, quad Tr_H (v_i v_j)=0 quad (i != j). $
For the trace equality conjugate by a plane vector times the central volume element of $P$ to negate just one selected plane. The coefficient rule is $u_b^∗=sum_i i(b) v_i$. In particular $W_w$ is one-dimensional over $E$ with $b dot u_c=u_(b c)$. This coefficient action need not be multiplication in the ambient algebra. Opposite spectral vertices correspond to $pi mapsto q pi^(-1)$ and negate each plane sign. Thus $u_b^dagger=(-1)^n u_b$.

Write $a=Tr_H (z)\/N=c product_j a_j$. For each plane let $t_j,t_j^(-1)$ be the corresponding rotation eigenvalues. Expansion as in #link(spref+"#page=5")[SpinResidues, §5] gives
$ alpha_i=a^2 product_(j " in block " i) frac((1-t_j)(1-t_j^(-1)),(1+t_j)(1+t_j^(-1))). $
These numbers are positive in a complex splitting, by the Weil bounds on the unit circle and exclusion of $±1$ as rotation eigenvalues. Equivalently positivity follows from Rosati. The rational pairing is
$ ⟨ u_b,u_c ⟩=sum_i alpha_i i(b) i(c). $
This identity can be read after extending scalars. The $alpha_i$ form the conjugates of a single element of $E$ by nondegeneracy of the field trace and rationality of the pairing against $u_1$.

Finally the norm of the product of the $v_i$ is computed in #link(scref+"#page=10")[SpinContent, §10]. With $b_w^2=abs(Br(X_w))$ one has
$ product_i alpha_i=4^(-h) a^(2d-2) Delta_w b_w^2. $

#pagebreak()

#head[08   /   LATTICES][The determinant away from the residue prime]
#set text(size:11.81pt)
Write $delta_w$ for the determinant of the pairing of §7 on an integral basis of $lat_w$. We show that $delta_w\/Delta_w$ belongs to a fixed finite subset of $Q_(>0)$. At any $p != q$ let $L_p$ be the full integral twisted second cohomology, $M=L_p^(g=1)$ and $F=M^perp$. By #link(scref+"#page=5")[SpinContent, §5],
$ v_p (disc F)=v_p (Delta_w). $
We have $W_w ⊗ Q_p=(LL ⊗ Q_p)^(g=1)$ via pullback, since both have dimension $d$ and the distinct embeddings of $E$ separate the components of $u_1^∗$. The lattice $lat_w ⊗ Z_p$ is its intersection with $End_(Z_p)(H_p)$. Indeed the latter condition detects integrality in the rational endomorphism algebra by factorization through multiplication by $p$ as in #SCR, §9. Intersecting with a rational subspace commutes with completion.

Over a finite local splitting field write $R$ for its integers, $T_(i,R)$ for the intersection of $T_i$ with $Tlat ⊗ R$, and $F_(i,R)$ for its intersection with $F ⊗ R$. Set
$ F'=⨁_i F_(i,R), quad I'=⨁_i det F_(i,R). $
The invariant line in $∧^(2n) T_i$ is exactly the determinant of the moving space. It is saturated integrally by taking the indicated determinant lattice, since $F_(i,R)$ is saturated in $T_(i,R)$. By §7 the trace form on these lines is the orthogonal sum of their determinant pairings. Consequently
$ disc I'=disc F' $
up to units. No change of the pairing by a factor of $N$ occurs because of our normalized trace.

Outside a fixed finite set, block projections are integral and the symbol decomposition is integral and split. Here $F'=F ⊗ R$ and $I'=lat_w ⊗ R$. Thus $v_p (delta_w)=v_p (Delta_w)$ at all such $p != q$.

#pagebreak()

#head[09   /   BAD LATTICES][Uniform bounds and the prime of reduction]
#set text(size:11.76pt)
At each remaining fixed $p$, use a fixed splitting field. The projections on $T_i$ have bounded denominators, so $F'$ lies between $F ⊗ R$ and a fixed $p$-power multiple thereof, by applying the projections to the moving subspace. Likewise the fixed lattice $⨁_i ∧^(2n) T_(i,R)$ in $LL$ over the splitting field is commensurable with the intersection of $LL$ there with integral endomorphisms of $H$. Intersect these two fixed lattices with the varying invariant space. The same bounds on the denominators still hold in both directions. Flatness preserves intersections, and we obtain a uniform bound on the difference of valuations of $delta_w$ and $Delta_w$ by §8. This includes $p=2$.

#sub[At the prime $q$]
Choose an integral basis $beta_1,...,beta_d$ of $O_E$ and write $I_0=sum_j Z u_(beta_j)$. By §7 its determinant is
#note[$ disc I_0=disc(E) 4^(-h) a^(2d-2) Delta_w b_w^2. $]
At the unramified degree-one places in use the de Rham realizations of the fixed tensors $e_(beta_j)$ preserve the endomorphisms of the integral first de Rham lattice, after excluding finitely many places by spreading out. Applying them to crystalline Frobenius therefore gives integral crystalline operators, by §§4–6 and crystalline–de Rham comparison. The Dieudonné argument of #link(scref+"#page=9")[SpinContent, §9] implies $I_0 ⊗ Z_q subset.eq lat_w ⊗ Z_q$.

Now $0<abs(Tr_H (z))<=N sqrt(q)<q$ for large $q$. Nonvanishing follows from §4. Also $Delta_w b_w^2<=4^h q<q^2$ by Artin–Tate and the Weil bound. Exclude primes dividing $2N disc(E)$. Then $v_q (disc I_0)=v_q (Delta_w)<=1$. The pairing on $lat_w$ is $q$-integral by §7 and the integral trace of products of endomorphisms. A proper over-lattice would lower the valuation by at least two, so the two $q$-lattices coincide.

#pagebreak()

#head[10   /   GEOMETRY OF NUMBERS][The cost of a finite-index constraint]
#set text(size:11.9pt)
We have proved $delta_w equalb Delta_w$, with the ratio in a fixed finite set. Moreover there is a fixed order $R_0 subset.eq O_E$ acting on $lat_w$ and preserving $lat_w^lift$ everywhere in our family. Indeed, for a fixed positive integer $c$ all the maps $c e_(beta_j)$ preserve the integral Betti endomorphism lattice and hence all its étale realizations. At $p != q$ they preserve the local image lattices of §8. At $q$ the lattice is stable under $O_E$ by §9. Thus one can take $R_0=Z+c O_E$. The étale maps commute with Galois and the local conditions, so on the summand the same order preserves liftability.

Let $I subset.eq lat_w$ be any nonzero $R_0$-stable subgroup. A nonzero $x in I$ gives $R_0 x subset.eq I$ of full rank, since $W_w$ is an $E$-line. Fix a basis $gamma_1,...,gamma_d$ of $R_0$. From §7 each multiplication has operator norm at most $max_i abs(i(gamma_j))$, independently of $w$. Consequently Hadamard’s inequality gives
$ [lat_w:I] sqrt(delta_w)=cov(I)<=cov(R_0 x)<=C_0 norm(x)^d $
with $C_0=product_j max_i abs(i(gamma_j))$. Conversely Minkowski’s first theorem applied to the Euclidean ball gives a nonzero $x in I$ with $norm(x)^d<=C_1 cov(I)$, where $C_1$ depends only on $d$.

#note[All successive minima of $I$ are comparable to
$ Delta_w^(1\/(2d)) [lat_w:I]^(1\/d). $
Indeed the $d$ multiples of a shortest vector by the basis elements give independent vectors of comparable bounded length.]

In particular any shortest element of $lat_w$ generates a sublattice under the order of uniformly bounded index. This avoids a principality assumption on the coefficient ideals. Taking $I=lat_w$ already proves the final estimate in §3.

#pagebreak()

#head[11   /   DUALITY][Comparing the two integral residue problems]
#set text(size:11.86pt)
For $p != q$ set $U_p=Hom_(Z_p)(T_p Br(Xb),Z_p)(1)$. By Kummer theory and unimodularity, $U_p (-1)=Tlat_p=Tlat ⊗ Z_p$. Let $A_p=Tlat_p^(g=1)$ and let $A'_p$ be the image in $A_p$ of the residue map for classes in $H^1 (J,U_p)$ finite at all places other than $w$. By the integral duality statement of #link(spref+"#page=8")[SpinResidues, §8],
$ (A_p\/A'_p)^dualP ≅ loc_w D_p, $
where the superscript denotes Pontryagin duality. This statement uses finite Poitou–Tate duality with the propagated conditions and passage to limits. It allows nonzero global invariants and includes $p=2$ since $J$ is totally imaginary.

Let $I_p=lat_w ⊗ Z_p$. Write $I'_p$ for the intersection of $I_p$ with the residue image for the full integral endomorphism representation of §3. These are closed submodules. On the rational summand $LL$ choose once an isomorphism $f:LL arrow.r T$ by contraction against an $E$-volume form in each block followed by identification with $T$ by the pairing. This is defined over $Q$ and equivariant for the special orthogonal product. Let $j$ be its inverse followed by inclusion into $End H$.

Choose an integer $b>=1$ making $b f e$ and $b j$ integral on the fixed lattices. After twisting by one they act on the global cohomology and preserve all the finite conditions by functoriality. They induce maps
$ I_p\/I'_p arrow.r A_p\/A'_p arrow.r I_p\/I'_p, $
with either composite equal to $b^2$ on its domain. Indeed the rational compositions before clearing denominators are the identity on the summands, and §8 identifies their invariant spaces.

Both quotients are generated by at most $d$ elements over $Z_p$. Either both are infinite, or their lengths differ by at most $2d v_p (b)$, since each kernel is killed by $b^2$. In particular the orders agree exactly at $p ∤ b$.

#pagebreak()

#head[12   /   THE LOCAL IMAGES][The lifting index and its distribution]
#set text(size:11.92pt)
For a finite set of primes $p != q$ with finite quotient $I_p\/I'_p$, reduction maps $lat_w$ onto the direct sum of the quotients by the Chinese remainder theorem. If a quotient is infinite the image there is dense and hence infinite. Thus
$ [lat_w:lat_w^lift]=product_(p != q) [I_p:I'_p] $
also for an unbounded product. Combining with §11 gives the explicit bound, when finite,
#note[$ b^(-2 d) M_w<= [lat_w:lat_w^lift] <= b^(2d) M_w. $]
The two quantities are infinite together. In that case §10 forces the lifting subgroup to be zero since every nonzero stable subgroup has finite index. Otherwise apply §10 to that subgroup. This proves Theorem B. #endproof

#sub[Detecting infinite groups]
If $D$ is finite then $M_w<=abs(D)$ throughout. For the converse, first suppose some $D_p$ is infinite. The argument in #link(spref+"#page=9")[SpinResidues, §9] gives that $loc_w D_p$ is infinite at density one. More explicitly, the compatible tower in the divisible part yields a rational cocycle with nonzero translation image on the kernel of the linear action. Its rational span contains a full coefficient block. Over a regular linear coordinate its projection into the coinvariants is infinite. Hence a finite local image, which would annihilate the entire divisible tower, has conditional probability zero. This argument applies also at the exceptional coefficient primes.

Otherwise infinitely many $D_p$ are nonzero if $D$ is infinite. Fix $B>0$ and take any such sufficiently large $p>B$. At all $w$ with $M_w<=B$ away from $p$ one has $loc_w D_p=0$. By #link(okref+"#page=8")[OddKernel, Theorem B], the density of this last event is $1\/abs(D_p)<=1\/p$. Indeed the finite group is stable under the local coefficient ring by functoriality. Letting $p$ grow gives upper density zero for the bounded product event. Theorem B now implies Theorem A. #endproof

#pagebreak()

#head[13   /   A SINGLE RESIDUE][A shortest element and its exact test]
#set text(size:11.94pt)
Choose a shortest nonzero $x_w$ in $lat_w$ by any rule, without regard to the global conditions. Section 10 gives a fixed bound on $[lat_w:R_0 x_w]$. Outside a fixed finite set $S$, including primes up to that bound and divisors of $b$ and of the index of the order, $x_w$ therefore generates $I_p$ over $O_E ⊗ Z_p$ at every $w$ with $p != q$. The kernel $I'_p$ is stable under this ring. Thus at every such pair
#note[$ p^a x_w " lifts integrally at " (w,p) quad ⟺ quad loc_w (p^a D_p)=0. $]
Indeed $p^a x_w in I'_p$ is equivalent to $p^a I_p subset.eq I'_p$. Use §11 and duality. By enlarging $S$ for the results of #OKR, the density for this test at a fixed $p ∉ S$ is $1\/abs(p^a D_p)$ with value zero for infinite groups. The finite case follows from its Theorem B, and the infinite case from §12. The same probabilities hold conditional on any positive-density isomorphism type of $Br(X_w)[p^infinity]$, by #link(scref+"#page=13")[SpinContent, §§13–15] and the uniform conditional translation calculation in #link(okref+"#page=9")[OddKernel, §§9–10]. The group type depends only on the linear coordinate.

#sub[All primes at once]
There is a positive integer $m$ with $m x_w$ lifting at all $p != q$ for all places under consideration if $D$ is finite. For example $b^2 abs(D)$ works by §11. Conversely even a fixed $m$ working on a positive upper density set suffices by Theorem A. This version has no moving list of exceptional coefficient primes and requires no simultaneous choice of a generator of a fractional ideal.

The adjective “shortest” refers here to the full lattice, independent of any unknown global group. Constructing lifts of these elements is a further arithmetic problem.

#pagebreak()

#head[14   /   MIXED DIVISORS][The projection of an arbitrary endomorphism]
#set text(size:11.8pt)
For $y in End_(k_w)(A_w) ⊗ Q$ let $x$ be its orthogonal projection to $W_w$ in the normalized Rosati metric. Then $x$ is rational and
#note[$ e(y^∗)=x^∗ $ 
in every realization used here, including crystalline. There is a fixed $c>=1$ with $c x in lat_w$ whenever $y$ is integral.]

Indeed $e$ is self-adjoint for the bilinear trace pairing $(Y,Z) mapsto Tr_H (Y Z)$. In the central simple algebra decomposition, normalized trace on the commutant is the orthogonal projection to the Clifford factor. In an orthogonal basis adapted to the blocks, distinct even monomials pair to zero. Their product is a multiple of a nonempty monomial, whose trace vanishes by sign conjugation as in §7. This proves self-adjointness in all realizations, since the tensors correspond over an algebraic closure.

Now $y^∗$ commutes with $z$, so $e(y^∗)$ belongs to the fixed part of $LL$, which is spanned by the $u_b^∗$ also at $q$ by §4. Its trace pairings against that space coincide with those of $y^∗$. Trace against $W_w$ is the Rosati pairing up to the fixed sign and normalization by §7. The traces of actual endomorphisms are rational and independent of the realization. This follows for first cohomology from the degree polynomial, or from the Lefschetz trace formula applied to multiplication by integers composed with the endomorphism, using the exterior algebra description. Nondegeneracy gives the identity. Clearing fixed denominators away from $q$ and using integrality of the de Rham projector at $q$ as in §9 proves the assertion.

#sub[Consequence]
It suffices in Theorem A to find integral $y$ with integral lifts everywhere away from $q$, whose *projection alone* is nonzero and has the prescribed bound. Apply $c e$ to the lifts. In particular no bound is required on the complementary divisor components. This formulation still requires the global lifting step.

#pagebreak()

#head[15   /   CONSEQUENCES AND INPUTS][An index formula and the remaining step]
#set text(size:11.95pt)
The lattice $I_0$ from §9 has a uniformly bounded denominator in $lat_w$. At $q$ this follows from §9. At the other primes, apply $c e_(beta_j)$ to Frobenius using the fixed integer of §10. Comparing determinants in §§8–9 therefore gives
#note[$ [lat_w:c I_0] equalb b_w abs(Tr_H (z))^(d-1). $]
More precisely, the ratio belongs to a fixed finite set of positive rational numbers. In fact the square of the ratio is
$ frac(c^(2d) disc(E),4^h N^(2d-2)) dot frac(Delta_w,delta_w). $
Thus the raw projected Frobenius and its integral coefficient multiples may have large index. A shortest vector removes this issue outside a fixed finite set, by §13. For $d=1$ the lattice is generated by the primitive element $s_w$ of #SCR with $norm(s_w)^2=Delta_w$.

#sub[Scope and dependencies]
The proof requires one of the trace inputs in §§5–6. The published #link(kza+"#page=2")[Kisin–Zhou theorem] suffices away from the residue characteristic. The crystalline assertion uses either their #link(kzb+"#page=38")[semistable compatibility preprint] or the #link(oam)[OpenAI rationality preprint]. We use good reduction throughout. These inputs concern realizations of the proposed residues.

The finite-field and global duality steps use the preceding drafts #OKR, #SPR and #SCR at the indicated sections. Over the number field the classes in §3 lie in cohomology of the endomorphism representation with a twist. Ordinary BSD for the Kuga–Satake variety alone supplies no construction of these classes in this argument. A special-value formula would also require comparison with the real regulator and the integral determinant lines. The estimates above leave those tasks open.

#small[Research draft for independent verification. No priority claim is made.]