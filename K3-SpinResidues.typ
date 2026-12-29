// Typst 0.15. Self-contained. Compile with typst compile K3-SpinResidues.typ
#set document(title:"A Frobenius residue criterion for K3 Selmer groups",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#22634C")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XI #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Frobenius residues on a Kuga–Satake variety #h(1fr)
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

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:24pt,weight:"bold")[A Frobenius residue criterion #linebreak() for K3 Selmer groups]
#v(7pt)
#tops[A prescribed Frobenius residue in each Kuga–Satake realization]
#v(7pt)

Let $X$ be a K3 surface over a number field. Suppose its transcendental Hodge endomorphism field $E$ is totally real and the dimension over $E$ is odd. This holds for any odd geometric Picard number. After a fixed finite extension to a field $J$, put
$ D_p=H^1_f (J,Br(Xb)[p^infinity]), quad D=⨁_p D_p. $
We use a Kuga–Satake abelian variety $A$ over $J$ and a fixed rational idempotent $e$ on $End H^1 (A)$. For a good place $w$ and $p$ different from its residue characteristic, the test asks for a global class in
$ H^1 (J,End H^1_et (A_(overline(J)),Q_p)(1)) $
finite away from $w$, with residue exactly $e(Fr_(A,w))$. The realization maps and the integral test are specified in §§2–4.

#note[*Theorem.* The group $D$ is finite if and only if there is an integer $M>=0$ and a set of good places $w$ of positive upper natural density satisfying both requirements.

+ At each such $w$ the rational test succeeds for every eligible $p$.
+ At each such $w$ the integral test succeeds for all but at most $M$ eligible primes outside a fixed finite set. The exceptions can vary with $w$.]

In the forward direction one may take every good place and a fixed list of exceptional primes. Section 10 recovers orders and elementary divisors at large primes by testing multiples of the same endomorphism. Sections 12–14 interpolate an algebraic operator on the reduction that gives the required target directly if $E=Q$ or $m=3$, at a density-one set of places. The criterion includes no construction of the required global classes. Finiteness in general and the K3 leading-term problem remain open here.

#pagebreak()

#head[02   /   SETUP][The field and the coefficient lattices]
#set text(size:12.1pt)
Fix an embedding into $cc$ and a polarization. Write $P$ for primitive rational $H^2 (X(cc),Q(1))$, of dimension 21, and $T$ for the orthogonal complement to the divisor classes inside full twisted cohomology. Set
$ E=End_Hd (T), quad d=[E:Q], quad m=dim_E T=2n+1 >= 3. $
We use the hypothesis in §1. The trace of an $E$-valued form on $T$ gives the rational pairing. By Zarhin the connected group is $G=Res_(E\/Q) SO_E (T)$ acting trivially on the primitive divisor summand.

Take a totally imaginary finite extension $J$ containing the fields needed in §3 and the field in #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6]. We take the image of $G_J$ on twisted second cohomology inside $G$ and adelically open there, by §2 of #OKR. Shrinking to an open subgroup preserves this property. Good places mean places of simultaneous good reduction of $A$ and $X$.

Write $B_p=Br(Xb)[p^infinity]$, $W_p=T_p Br(Xb)$, $V_p=W_p ⊗ Q_p$ and
$ U_p=Hom_(Z_p)(W_p,Z_p)(1). $
Thus $V_p=T ⊗ Q_p$ by projection, $B_p=V_p\/W_p$ and $U_p (-1)$ is the dual lattice. We use the Kummer quotient lattice for $W_p$ even at the bad coefficient primes. For all sufficiently large $p$, $W_p$ is self-dual and the linear image is
$ P_p=product_(v | p) SO(W_v), quad W_p=⨁_(v | p) W_v, quad W_v ≅ O_v^m $
over the unramified integer rings of the $E_v$. Take a fixed finite set $S$ large enough for these properties, the integral splittings below and the large-prime results of #OKR, §§5–11. The rational test is also imposed at primes in $S$.

#pagebreak()

#head[03   /   KUGA–SATAKE][Why the actual Frobenius is a spin lift]
#set text(size:12pt)
Let $C=C^+(P)$ be the rational even Clifford algebra, using $x^2=(x,x)$ for the pairing of the construction. Use Deligne’s Kuga–Satake realization as stated by #link(sz+"#page=17")[Skorobogatov–Zarhin, pp. 16–17, (a) and (b)]. Over a finite extension it gives an abelian variety $A$, $H=H^1 (A(cc),Q)$ and an algebra embedding
$ C ↪ End_Q (H) $
respecting Hodge structures and equivariant for every $p$ under comparison. We use the unital realization. Equivalently one may first take the image of the idempotent corresponding to the unit, an abelian factor up to isogeny after finite extension.

Since $dim P$ is odd, $C$ is central simple. For its commutant $C'$ the multiplication isomorphism
$ C ⊗ C' ≅ End_Q (H) $
respects Hodge structures. Indeed $C'$ is stable under the Hodge action, and multiplication is equivariant. The summand $∧^2 P$ in $C$ has types $(1,-1)$ and $(-1,1)$ among its types. As the first Hodge index of $End H$ lies between $-1$ and $1$, the tensor product forces $C'$ to have only type $(0,0)$. Rational Hodge endomorphisms of $H^1$ come from rational endomorphisms of the abelian variety by the complex torus description and algebraicity. These descend after finite extension by rigidity of homomorphisms.

Enlarge $J$ as in §2 so all these endomorphisms are defined. For $sigma in G_J$ the operator $z$ on $H_p=H^1_et (A_(overline(J)),Q_p)$ commutes with $C'$ and thus belongs to $(C ⊗ Q_p)^times$. Write $g$ for the action on $P$. The product $omega$ of an orthogonal basis of $P$ is central and invertible in the full Clifford algebra. Since $det g=1$ by §2, $g$ fixes $omega$. For $x in P$ one has $x omega in C$, hence
$ z(x omega)z^(-1)=(g x) omega. $
Cancelling $omega$ gives $z in Spin(P)(Q_p)$ lifting $g$. See #link("https://arxiv.org/pdf/1212.1243#page=4")[Madapusi Pera, §1.2] for the convention. #endproof

#pagebreak()

#head[04   /   PROJECTION][The idempotent and the two tests]
#set text(size:11.98pt)
First project to $C$ by normalized trace on the commutant in §3. Identify $C$ with $∧^"even" P$ by the symbol map, whose inverse is antisymmetrization. Over a splitting field for $E$ write
$ P=P_(NS) ⊕ ⨁_(i=1)^d T_i. $
The $T_i$ are indexed by embeddings of $E$. Project in this exterior decomposition onto
$ L=⨁_(i=1)^d ∧^(m-1) T_i, $
taking degree zero in every other block, including the divisor block. The sum descends to $Q$ by permutation of the embeddings. Reinclusion gives $e in End_Q (End_Q H)$. Each step respects the Galois action because of §§2–3. Fix an $E$-linear volume form on $T$ over $E$. Contraction by volume on each block and the field trace identify $L$ with $T^∨$ equivariantly over $Q$. Thus $L_p (1)$ identifies with $U_p ⊗ Q_p$, writing $L_p=L ⊗ Q_p$.

Outside a fixed finite $S$, all these maps and direct splittings are integral by clearing denominators in fixed Betti bases. We include primes of ramification of $E$ and primes at most 21 in $S$. Over a splitting unramified extension the block projections respect these lattices by the integral idempotents of the étale algebra.

#sub[The test at a pair $(w,p)$]
Take geometric Frobenius $z=Fr_(A,w)$ acting on $H_p$ for $w$ good and $w ∤ p$. Thus this is pullback by the residue-field Frobenius endomorphism of the reduction. The residue of a class for $End(H_p)(1)$ lies in $End(H_p)^(Fr_w=1)$ under conjugation. In particular $e(z)$ is fixed. For the integral test use $End_(Z_p)(H^1_et (A_(overline(J)),Z_p))(1)$, at $p ∉ S$. Use rational Bloch–Kato conditions away from $w$ and their inverse images for lattices. Residue is restriction to tame inertia, with the twist removed.

Projection and inclusion preserve these conditions. Thus both tests are equivalent to lifting the specified vector in the summand with coefficients $U_p$ rationally or integrally as appropriate. Choices of Frobenius lift or local embedding are harmless by unramifiedness and conjugation.

#pagebreak()

#head[05   /   COMPUTATION][The norm of the projected Frobenius]
Use the determinant pairing on exterior powers. Write $u_i$ for the component of $e(z)$ in $∧^(m-1) T_i$, $g_i$ for the action of $g$ on $T_i$, and $f_i (t)=det(t-g_i)$. Put $nu(z)=z^∗ z$ with $∗$ denoting reversal in the Clifford algebra.

#note[*Norm identity.* For every spin similitude above an element of $G$ acting trivially on the primitive divisor block,
$ (u_i,u_i)=4^(-n d) nu(z) f'_i (1) product_(j != i) frac(det(1+g_j),2). $]

*Proof.* Extend scalars to an algebraically closed field of characteristic zero. On a dense set each block is a sum of $n$ orthogonal rotation planes and a line fixed pointwise. More precisely we can conjugate a maximal torus into this form. Choose orthonormal pairs $x,y$ on these planes. A plane lift has form $s=a+b x y$ with $N=a^2+b^2 != 0$. Its norm is $N$. If $R$ is the corresponding rotation, conjugation on $x,y$ gives
$ det(1-R)=4 b^2\/N, quad det(1+R)=4 a^2\/N. $
Write $z=c product_(j,r) s_(j r)$ with $c$ scalar. Plane lifts suffice, since the kernel of the Clifford covering is scalar. The degree $m-1$ term confined to $T_i$ takes the bivector from every plane of $T_i$ and the constant from every other plane. Distinct orthogonal basis vectors multiply as their exterior product under the symbol. Its squared norm is
$ c^2 product_r b_(i r)^2 product_(j != i,r) a_(j r)^2. $
Now $nu(z)=c^2 product_(j,r) N_(j r)$. Substitution proves the identity including the factor two for each fixed line in $det(1+g_j)$. The inverse image of the dense regular semisimple locus is dense under the smooth covering. Both sides are regular, so the equality extends everywhere. #endproof

#pagebreak()

#head[06   /   GENERATION][From one vector to all invariant directions]
Call $g$ regular for the test if in every block the eigenvalue $1$ is simple and $-1$ is absent. This condition is a nonempty Zariski open condition in $G$. For every fixed $p$, openness of the image and the Haar argument in #link(okref+"#page=7")[OddKernel, §7] show that it holds at a density-one set of $w$.

For such $g$, the invariant space $L_p^(g=1)$ is free of rank one over $E ⊗ Q_p$. Indeed on each geometric component the representation is dual to the standard one. The formula of §5 shows that every component of $e(z)$ is nonzero. Hence
$ L_p^(g=1)=(E ⊗ Q_p) e(z). $
The global residue image on this summand is stable under the displayed coefficient algebra by functoriality of the local conditions. Consequently the rational test is equivalent to surjectivity of the rational residue map on the $U_p$ summand at every such $w$.

#sub[Integral generation]
For $p ∉ S$, suppose now that $g$ is regular for the test even after reduction modulo $p$. The actual $z$ and its inverse preserve the cohomology lattice of $A$. The projection onto $C$ of §4 is integral and fixes both. Reversal respects the integral Clifford lattice. Thus both $nu(z)$ and $nu(z)^(-1)$ are integral scalars, so $nu(z)$ is a unit.

The norm formula implies that each $u_i$ is nonzero after reduction. Here the exterior pairing is integral, enlarging $S$ once for all rational pairings. The invariant lattice in each $v$-block is saturated and free of rank one over $O_v$. The projected vector therefore generates the full invariant lattice over $O_E ⊗ Z_p$. Since the residue image is stable under this ring, integral lifting of this single vector is equivalent to integral surjectivity on the $U_p$ summand.

#note[Using only one copy of $∧^(m d-1) T$ in place of the separate high exterior powers in §4 could miss the Frobenius. For $d>1$ the products of even plane terms in §5 have total degree at most $m d-d$. If $d$ is even, degree $m d-1$ is odd and is already absent from $C$.]

#pagebreak()

#head[07   /   COUNTING][A uniform bound for failed generation]
We count the places excluded by the sufficient condition for integral generation. For $p ∉ S$ let $Omega_p$ be the good places $w ∤ p$ where $g$ is regular for the test modulo $p$. Then
#note[$ vol(Omega_p)>=1-2 d(m-1)\/p. $]
Enlarge $S$ to ensure a positive lower bound. By finite Chebotarev and §2 it suffices to count elements in each special orthogonal factor over a residue field $k$ of size $q$. Reduction is onto: isometries over the finite field are generated by reflections in nonsingular vectors, each lifting to a unit reflection, with even products for determinant one.

#sub[One Cayley chart]
Set $N=m(m-1)\/2$. For a skew adjoint matrix $Y$ put
$ h(Y)=det(1+Y) dot [t] det(t+Y), $
where $[t]$ extracts the linear coefficient. This polynomial on affine $N$-space has degree at most $2(m-1)$ since $det Y=0$. It is nonzero as a polynomial by considering $n$ nonsingular skew blocks on orthogonal planes and one zero line over the algebraic closure. The elementary polynomial zero bound gives at least $q^N-2(m-1) q^(N-1)$ points with $h!=0$. On these points $Y mapsto (1-Y)(1+Y)^(-1)$ is injective with image regular for the test. The simple zero eigenvalue becomes a simple one and minus one is excluded.

Finally $abs(SO_m (k))=q^N product_(j=1)^n (1-q^(-2 j))<=q^N$. Indeed in odd dimension $2 j+1$ the number of nonzero isotropic vectors is $q^(2 j)-1$ by counting in hyperbolic coordinates with one extra line. Each has $q^(2 j-1)$ isotropic partners with prescribed pairing one, by solving for one coordinate. The special orthogonal group is transitive on these pairs by extension of isometries and a determinant correction on the complement. Induction gives the order. Summing the failure bounds over $v | p$ proves the claim. #endproof

#pagebreak()

#head[08   /   DUALITY][The residue obstruction at every prime]
#set text(size:11.95pt)
We include the small-prime argument since a density test restricted to large primes alone cannot prove finiteness of the whole group. In §2 use $D_p$ with discrete conditions given by the images of the rational finite conditions on $V_p$. These are unramified at finite places away from $p$ and crystalline above $p$ in the sense of #link(bk+"#page=22")[Bloch–Kato, §3], namely the kernel after extension to $B_"cris"$ coefficients. Here $V_p$ is de Rham as a direct summand of smooth projective cohomology, even at bad reduction. Let $P^w_p$ be the group of integral classes for $U_p$ finite away from $w$. For every $p$ and good $w ∤ p$ we have
$ partial_w : P^w_p arrow.r U_p (-1)^(Fr_w=1), quad (coker partial_w)^dualP ≅ loc_w D_p, $
where the superscript denotes Pontryagin duality. Tensoring the map with $Q_p$ gives the rational map on the $U_p$ summand. Indeed a rational cocycle has bounded image and denominators can be cleared in the lattice.

*Proof.* Apply #link(mil+"#page=65")[Poitou–Tate duality, Milne I.4.10] with finite coefficients, propagating the finite lattice conditions by image in $U_p\/p^a U_p$. Their exact annihilators for $B_p [p^a]$ are the preimages of the discrete conditions by local duality. Thus the global dual group is the preimage $tilde(D)_a$ of $D_p$ in $H^1 (J,B_p [p^a])$. Its localization at $w$ is dual to the cokernel of the finite relaxed residue map. There are no real places. We can work throughout with ramification allowed only at $w$, the bad places and those above $p$, because unramified coinvariants lift elsewhere.

At $w$, tame inertia gives the finite quotient $(U_p (-1)\/p^a U_p (-1))^(Fr_w=1)$. Taking inverse limits gives the stated target. The compact-side groups are finite at each level, so inverse limits are exact. Closedness of the local conditions recovers $P^w_p$ in the limit as in #link(okref+"#page=13")[OddKernel, §13]. On the discrete side, filtered colimits are exact and give $D_p$ and its actual local image. In detail,
$ 0 arrow.r B_p^(G_J)\/p^a B_p^(G_J) arrow.r tilde(D)_a arrow.r D_p [p^a] arrow.r 0, $
with multiplication by $p$ on the left under inclusion of layers. Its colimit there is zero. This proves the formula without requiring zero invariants. #endproof

#pagebreak()

#head[09   /   THE DIVISIBLE PART][A rational zero–one law including 2]
#set text(size:11.94pt)
Fix any $p$. If $D_p$ is finite, §8 implies rational surjectivity at all good $w ∤ p$. Suppose it is infinite. Finite layers have finite cohomology with the ramification restriction of §8 by Hermite–Minkowski. Hence there is a compatible sequence $x_a in D_p [p^a]$ of exact order $p^a$ with $p x_(a+1)=x_a$, by the finite branching argument in #OKR, §4.

Lift the sequence to compatible classes in $tilde(D)_a$ using multiplication by $p$ on the coefficients and then to compatible cocycles. This uses compactness of the finite sets of choices, since any finite initial segment can be lifted from its highest level. The result is a cocycle $c:G_J arrow.r W_p$ with $x_a$ represented by $p^(-a)c$ modulo $W_p$. Its rational class is nonzero. Otherwise multiplying by a fixed power of $p$ would kill the entire tower.

Let $N$ be the kernel of the action on $V_p$. By semisimplicity of the Lie algebra and Whitehead’s lemma as in #OKR, §4, $c(N)$ is nonzero. Its rational span contains a whole $E_v$-block. Indeed it is stable under the open image, hence under the connected algebraic group. Over an algebraic closure the standard summands are simple and pairwise inequivalent, and the embeddings at each $v$ form one orbit.

At a good $w ∤ p$ with Frobenius lift $sigma$ and linear part $g$, all $x_a$ localize to zero precisely when
$ c(sigma) in ⋂_(a>=1) ((g-1)V_p+p^a W_p)=(g-1)V_p. $
In the compact joint image of $(c,g)$, Haar measure over a given $g$ is uniform on a translate of $c(N)$. For $g$ regular as in §6 the projection of $c(N)$ to the rational coinvariants is infinite by the full block above. The displayed condition therefore has measure zero on this fiber. It is closed on the open regular locus by fixed rank. Its closure has measure zero, since the complementary locus is null. Conjugacy invariance and finite Chebotarev approximation give upper density zero. Rational surjectivity forces this condition by §8, since a finite image kills the divisible tower. Now apply §6. #endproof

#pagebreak()

#head[10   /   THE INTEGRAL TEST][An exact density on the regular locus]
#set text(size:12.1pt)
Take $p ∉ S$. For each $v | p$ let $D_v$ denote the corresponding $O_v$-summand of $D_p$. Put $b=(p^(a_v))_(v | p)$ in $O_E ⊗ Z_p$ for any nonnegative integers $a_v$. Let $I_p (b)$ be the places in $Omega_p$ where the integral test with target $b e(z)$ succeeds, using the coefficient action on the summand of §4. Then
#note[$ frac(vol(I_p (b)),vol(Omega_p))=cases(1\/abs(b D_p) & "if " D_p " is finite", 0 & "otherwise"). $]
Here $b D_p=⨁_(v | p) p^(a_v) D_v$. On $Omega_p$ the target before multiplication generates the invariant lattice. By §8 the test after multiplication is equivalent to $loc_w (b D_p)=0$, with the action on the dual by precomposition.

For a finite coefficient-stable subgroup $C_0$ of $D_p$, the proof of #link(okref+"#page=9")[OddKernel, §§9–10] gives conditional probability $1\/abs(C_0)$ for simultaneous vanishing over almost every linear coordinate. Indeed the translation image of cyclic generators on the kernel of the linear action is their full product of coefficient modules. Each free coinvariant has rank one in its block. Conditioning on $Omega_p$ restricts only the linear coordinate, and the boundary-null argument of §7 of that paper still applies. This proves the formula for finite $D_p$. Otherwise $b D_p$ has arbitrarily large finite layers and the upper density is zero.

#sub[Reading off the order]
For $b=1$ the relative density is the reciprocal order, with value zero for an infinite group. In the finite case, the ratio of densities when $a_v$ increases from $a$ to $a+1$ is $abs(p^a D_v \/ p^(a+1) D_v)$. These successive orders recover every elementary divisor. For primes in $S$ the rational zero–one law still applies. No order formula at those primes is asserted.

#pagebreak()

#head[11   /   ALL PRIMES][A uniform bound on the number of exceptions]
Suppose $D$ is finite. At every good $w$ and every $p$ away from the residue characteristic, §8 gives surjectivity over $Q_p$. If $p ∉ S$ and $D_p=0$, it gives integral surjectivity as well. This implication works even at places outside $Omega_p$, where the projected Frobenius might fail to generate the target.

Conversely let $Y$ be a set as in the theorem of §1 and write $alpha>0$ for its upper natural density. For each fixed $p$ deleting the places over $p$ costs no density. By §§6 and 9 every $D_p$ is finite. For $p ∉ S$ with $D_p != 0$, the set of all good places away from $p$ where integral lifting succeeds has upper density at most
$ frac(2 d (m-1),p)+frac(1,p)=frac(c,p), quad c=2 d (m-1)+1, $
by §§7 and 10, counting every place outside $Omega_p$ as a possible success.

Take any finite set $R$ of such primes outside the fixed exceptions. Away from the finitely many places over $R$, every $w in Y$ must pass at least $abs(R)-M$ of these tests. Summing their indicators and taking upper densities, when $abs(R)>M$ we obtain
#note[$ alpha (abs(R)-M) <= c sum_(p in R) 1\/p. $]
If all primes in $R$ exceed $2 c\/alpha$, this forces $abs(R)<=2 M$. Thus only finitely many $D_p$ can be nonzero, proving the theorem. #endproof

#sub[Why the quantifiers matter]
The proof uses only finite sums of indicators. The exceptional primes may have unbounded size and no independence between primes is needed. Requiring merely a finite exceptional set for each individual $w$, with no uniform bound on its cardinality, would not give this argument.

#pagebreak()

#head[12   /   COMPATIBILITY][An algebraic operator on the reduction]
#set text(size:12.12pt)
We now give an additional result that identifies a rational endomorphism before imposing local conditions. Define $e_"tot"$ as in §4, retaining the entire $∧^(m-1) T$ in the symbol of $C$, with degree zero on the divisor block. We always have $e e_"tot"=e$. Write $F_w$ for the Frobenius endomorphism of $A_w$ over its residue field $k_w$.

#note[*Proposition.* At a set of good places of natural density one there is a polynomial $R_w in Q[t]$ such that the pullback action of
$ r_w=R_w (F_w) in End_(k_w)(A_w) ⊗ Q $
on $H_p$ equals $e_"tot"(z)$ for every $p$ away from the residue characteristic. If $d=1$ or $n=1$, this equals $e(z)$. There is a fixed integer $B>0$ such that $B r_w$ is integral away from the residue characteristic for all these places.]

Put $h=n d$. Let $Sigma_w$ be the set of distinct roots in $overline(Q)$ of the characteristic polynomial of $F_w$ on first cohomology. This polynomial has rational integer coefficients independent of $p$, and $F_w$ acts semisimply. For example, Frobenius is central in the semisimple algebra $End_(k_w)(A_w) ⊗ Q$, so its minimal polynomial is separable. We use smooth proper base change. See also #link("https://www.jmilne.org/math/CourseNotes/AV110.pdf#page=49")[Milne, _Abelian Varieties_, §9 and §14]. We claim that for density one,
$ abs(Sigma_w)=2^h, quad abs({alpha\/beta : alpha,beta in Sigma_w})=3^h. $

To prove this, fix one auxiliary prime. At the regular elements of §6 with the nontrivial eigenvalues of the $h$ planes all distinct, $g$ is semisimple. Such elements have full measure. Over an algebraic closure use §5 on the $h$ planes and index the pairs by $j$. Write $J_j=x_j y_j$ and choose $iota^2=-1$. The operators $J_j$ commute, each squaring to $-1$. Their joint eigenvalues on $H_p$ are all tuples $(epsilon_j iota)_j$ with $epsilon_j=±1$.

#pagebreak()

#head[13   /   THE FROBENIUS SPECTRUM][Recovering the graph from ratios]
#set text(size:12.05pt)
Indeed the products of distinct $J_j$ are linearly independent Clifford monomials acting faithfully, so the $2^h$ joint sign projectors are nonzero. The eigenvalues of $z$ are consequently
$ alpha_epsilon = c product_(j=1)^h (a_j +epsilon_j iota b_j). $
They differ by products of
$ t_j=(a_j+iota b_j)\/(a_j-iota b_j), $
or their inverses. These $t_j$ are the rotation eigenvalues, up to interchanging each pair by inversion. In a maximal torus of $G$ they run independently. The products $product_j t_j^(r_j)$ for $r_j in {-1,0,1}$ are distinct off a finite union of proper closed subtori or their translates. The excluded conditions are invariant as a family under permutations and inversions of the coordinates. Thus they exclude only a proper closed locus in the regular torus quotient, by the finite Weyl group quotient. The Haar and Chebotarev argument of §6 proves the cardinality assertions of §12.

#sub[Why one auxiliary prime suffices]
Fix a place with these cardinalities. At any other eligible prime $z$ acts semisimply. So does $g$, since $x mapsto x omega$ embeds $P$ into the conjugation representation of §3. The plane description over an algebraic closure still applies to every semisimple element, including any repeated eigenvalues, by conjugacy into a maximal torus. The two cardinalities now force all the sign eigenvalues and all the indicated ratio monomials to be distinct at this prime as well.

For distinct $alpha,beta in Sigma_w$, count the ordered pairs of distinct spectral values giving the ratio $alpha\/beta$. If the corresponding signs differ in $s$ positions, this count is exactly $2^(h-s)$. Indeed the changed coordinates and their directions are fixed, and every unchanged sign is free. Draw an edge when the count is $2^(h-1)$. This constructs a graph over the spectral set without any choice of eigenbasis. In every realization it is the $h$-dimensional cube, and its graph distance is Hamming distance. The Galois permutations of $Sigma_w$ preserve the graph.

#pagebreak()

#head[14   /   INTERPOLATION][One polynomial for every coefficient prime]
#set text(size:12pt)
For $0 <= s <= h$ put
$ K_n (s)=[t^n](1-t)^s (1+t)^(h-s). $
Define $R_w$ by interpolation in degree less than $2^h$ with values
$ R_w (alpha)=2^(-h) sum_(beta in Sigma_w) K_n ("dist"(alpha,beta)) beta. $
The polynomials $K_n$ are the binary Krawtchouk polynomials in the distance variable. These data are equivariant under the Galois group by §13. Uniqueness gives rational coefficients.

On the sign cube the orthogonal projection of a function to the span of the characters $epsilon mapsto product_(j in I) epsilon_j$ with $abs(I)=n$ has exactly this kernel. Indeed the sum of products of the two character values is the coefficient defining $K_n (s)$, with one minus sign available for each changed coordinate. The normalization is the reciprocal size of the cube. Expanding the product for $alpha_epsilon$ in §13, these characters select exactly the terms with $n$ plane bivectors, hence symbol degree $2 n=m-1$. This proves
$ R_w (z)=e_"tot"(z). $
For $d=1$ all terms of this degree belong to the sole block. For $n=1$ each selected term lies in just one block. In these cases we obtain $e(z)$ itself. In general the formula still gives $e(R_w (z))=e(z)$, without identifying the remaining block projection with an algebraic correspondence.

#sub[Denominators in the endomorphism ring]
Choose $B>0$ clearing the matrix denominators of $e_"tot"$ on the endomorphisms of integral Betti cohomology. Since $z$ preserves integral cohomology, $B r_w$ acts integrally at every eligible $p$. This implies integrality in the endomorphism ring localized at $p$. Indeed if a denominator $p^a$ were needed, clearing it and any prime-to-$p$ factors would give an endomorphism divisible by $p^a$ on the Tate module by duality, hence killing $A_w [p^a]$. It factors over $k_w$ through multiplication by $p^a$, removing that denominator. This proves the proposition. #endproof

#pagebreak()

#head[15   /   A QUADRATIC RELATION][The case of rational Hodge endomorphisms]
#set text(size:12.14pt)
At a place as in §12 put $q=abs(k_w)$. Opposite vertices of the spectral cube correspond to $epsilon$ and $-epsilon$. Their product is always $nu(z)$ by the plane formula in §13. Consequently $alpha mapsto nu(z)\/alpha$ permutes $Sigma_w$. So does $alpha mapsto q\/alpha$ by the Weil pairing for the polarized abelian variety over $k_w$. Thus multiplication by $nu(z)\/q$ preserves the spectrum. A nontrivial such scalar would be a ratio of multiplicity $2^h$, contradicting §13. We have proved $nu(z)=q$ in every realization.

Since the degree-$n$ sign characters change by $(-1)^n$ at the opposite vertex,
$ R_w (q\/alpha)=(-1)^n R_w (alpha). $
For Rosati involution $dagger$ from a polarization over the residue field we obtain $r_w^dagger=(-1)^n r_w$, using $F_w^dagger=q F_w^(-1)$ and faithfulness on first cohomology.

#sub[One orthogonal factor]
If $E=Q$, put $f_w (t)=det(t-g∣T)$ in the twisted realization, independent of $p$ by smooth proper base change, the Weil conjectures and triviality of the divisor action. The projected operator $r_w$ then satisfies the identity in rational endomorphisms
#note[$ r_w^2=(-1)^n 4^(-n) q f'_w (1) dot idn_(A_w). $]
Indeed the term selected in §14 is the product of all $n$ commuting plane bivectors times its scalar coefficient. Its square is $(-1)^n$ times its exterior norm in §5. The simple eigenvalue condition follows from the ratio count.

The two eigenvalues of $r_w$ are nonzero and opposite, each occurring since both parities occur. Thus $Q[r_w]$ is a quadratic étale algebra. For $E=Q$ and $m=3$, for instance, the formula reduces to
$ r_w=(F_w-q F_w^(-1))\/2. $
This identifies a specific endomorphism on the special fiber. Its existence alone does not lift its associated residue over the number field.

#pagebreak()

#head[16   /   SCOPE AND INPUTS][What must still be constructed]
#set text(size:12.1pt)
The criterion asks for a class at each tested pair with one specified residue and the finite local condition everywhere else. The class may depend on both the place and the coefficient prime. A stronger sufficient input would prescribe the entire Frobenius operator, or that operator plus terms killed by $e$, with the same integrality control. Applying $e$ would give exactly the classes needed here.

#sub[An interpretation on the abelian variety]
A polarization identifies $End(H_p)(1)$ rationally with $H_p ⊗ H_p (2)$ and integrally away from its degree. This is the middle Künneth component of $H^2 (A times A)(2)$. In particular the test concerns a tensor of two degree-one realizations. A theorem supplying classes in a single degree-one realization would require a further construction to produce these residues.

The idempotent in §4 is defined on realizations. Section 14 identifies certain individual values of that operator algebraically. The proof does not assume that the correspondence identifying the K3 transcendental structure with the chosen summand is algebraic. No regulator identity, special-value comparison or unconditional finiteness of $D$ is claimed. Even finiteness of $D$ only addresses part of the conjectural leading term.

#sub[Sources for verification]
- #link(cmon+"#page=15")[Cadoret and Moonen, _Integral and adelic aspects of the Mumford–Tate conjecture_], Proposition 6.2 and Theorem 6.6.
- #link(sz+"#page=16")[Skorobogatov and Zarhin, _A finiteness theorem for the Brauer group of abelian varieties and K3 surfaces_], proof of Lemma 4.3. The quoted input is the realization of Deligne’s construction.
- #link(bk+"#page=22")[Bloch and Kato, _L-functions and Tamagawa numbers of motives_], Proposition 3.8, and #link(mil)[Milne, _Arithmetic Duality Theorems_], I.4.10.
- #link(okref)[_A finite localization kernel for the geometric Brauer module of a K3 surface_], preceding draft. We use in particular its large-prime calculation of the joint translation image.

#small[The companion script #raw("verify_spin_residues.py") checks 1,100 instances of the norm identity over prime fields, including 292 zero norms. Run with Python 3.9 or later. These are finite checks of the linear algebra only. Research draft for independent verification.]