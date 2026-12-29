// Typst 0.15. Self-contained. Compile with typst compile K3-Cyclic.typ
#set document(title:"Integral cyclic descent and character twists of K3 surfaces",author:"Research note",keywords:("K3 surfaces","Galois cohomology","Selmer groups","Poitou–Tate duality"))
#let ink=rgb("#192B40")
#let teal=rgb("#266650")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces over number fields #h(1fr) Research draft
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Integral descent and character twists #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.55pt,fill:ink)
#set par(leading:0.75em,spacing:0.98em,justify:true)
#show math.equation.where(block:true): set block(above:1.0em,below:1.0em)
#show math.equation: set text(font:"New Computer Modern Math",size:1em)
#show link: set text(fill:teal)
#let tag(t)=text(size:9.5pt,weight:"bold",fill:teal,tracking:0.07em,t)
#let head(num,title) = {
 tag(num)
 v(3pt)
 text(size:19.6pt,weight:"bold",fill:ink,title)
 v(6pt)
}
#let sub(t) = block(above:1.16em,below:0.72em,sticky:true)[#text(size:14pt,weight:"bold",fill:teal,t)]
#let note(body)=block(above:12pt,below:11pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#ECF6F5"),stroke:(left:2pt+teal),breakable:false)[#body]
#let small(body)=block(above:14pt,below:14pt)[#set text(size:11.5pt,fill:secondary);#set par(leading:0.63em);#body]
#let Q=math.bb("Q")
#let Z=math.bb("Z")
#let endproof=box[#text(fill:teal)[□]]


#let NS=math.op("NS")
#let im=math.op("im")
#let Et=math.upright("ét")
#let CC=math.bb("C")
#let PP=math.bb("P")
#let gm=math.bb("G")
#let Sha=math.upright("Ш")


#let ff=math.bb("F")
#let DD=math.cal("D")
#let KK=math.cal("K")
#let UU=math.cal("U")
#let BB=math.cal("B")
#let QQ=math.cal("Q")
#let NR=math.upright("ur")
#let Gal=math.op("Gal")
#let Fr=math.op("Fr")
#let Hom=math.op("Hom")
#let divi=math.upright("div")
#let rank=math.op("rank")
#let res=math.op("res")
#let cor=math.op("cor")
#let im=math.op("im")
#let br=math.op("Br")
#let ord=math.op("ord")
#let num=math.op("#")
#let length=math.op("length")
#let lead(t)=text(size:14pt,fill:secondary,t)
#let milne="https://www.jmilne.org/math/Books/ADTnot.pdf"

#let loc=math.op("loc")

#let OO=math.cal("O")
#let GL=math.op("GL")
#let Sel=math.op("Sel")
#let Lv=math.op("L")
#let dett=math.op("det")
#let gen="https://github.com/huiminZheng-collab/K3-BSD/blob/a0277bf7821d3bf6ce9495e73cc17132f858f78f/K3-Genus.pdf"
#let sz="https://arxiv.org/pdf/math/0605351"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let bel="https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf"
#let oai="https://github.com/openai/math/tree/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026"

#tag[01   /   RESEARCH DRAFT   •   PROOF FOR REVIEW]
#v(8pt)
#text(size:21pt,weight:"bold")[Integral cyclic descent and character \ twists of K3 surfaces]
#v(6pt)
#lead[An exact arithmetic term under a residual minimality condition]
#v(10pt)
Let $X\/K$ be a smooth projective K3 surface over a number field. Set $d=22-rank NS(overline(X))$. For a prime $p$ take the geometric transcendental lattice $U$ in degree two twisted by two, $V=U ⊗ Q_p$, $W=V\/U$. Write $DD(F)=H^1_f (F,W)$ for the torsion Bloch–Kato Selmer group with local images from $V$. Put
$ s=dim_(ff_p) DD(K)[p], quad delta=(d-1)[K:Q]-sum_(v ∣ infinity) dim_(Q_p) V^(G_v). $

#note[*Main result.* For every sufficiently large $p$, every $n=p^a$ with $a>=1$ and $r>=2$ there are infinitely many cyclic extensions $L\/K$ of degree $n$, totally ramified at exactly $r$ good primes and unramified elsewhere, with the following properties. Write $G=Gal(L\/K)$.

+ There is a $G$-equivariant decomposition $DD(L)=B ⊕ J$ with $B ≃ (Z\/n)^(d r)$ fixed pointwise, everywhere locally trivial, and $dim J[p] <= n s$.
+ For every nontrivial character of $G$, the corresponding twisted Selmer group has residual dimension exactly $s$ over the residue field of the character.
+ If $s=delta$, then $J ≃ (Q_p\/Z_p)[G]^delta$. The finite quotient of $DD(L)$ has order exactly $p^(a d r)$. Each nontrivial character twist has zero finite quotient.]

These results hold simultaneously at all intermediate levels. The first two require no minimality assumption. The third computes the entire torsion contribution to the Selmer determinant for this lattice. It does not identify the regulator or the complex special value.

#small[The same construction allows any prescribed finite set of places to split completely. We do not prove $s=delta$ for all sufficiently large primes on a general K3 surface. Page 2 gives the other conditions on $p$. Pages 15–17 verify all hypotheses for a diagonal surface at seven.]

#pagebreak()

#head[02   /   THE RESIDUAL REPRESENTATION][What is assumed at the chosen prime?]
Let $U$ be the orthogonal complement to all $c_1(D) in H^2_(Et) (overline(X),Z_p (1))$ under cup product on $H^2_(Et) (overline(X),Z_p (2))$. Set $M=W[p] ≃ U\/p$ and $M^D=Hom(M,mu_p)$. The conditions for the construction are
$ p-1>2d, quad M " has no composition factor " ff_p " or " mu_p. $
The last condition excludes both one-dimensional characters from $M^D$ as well. We use composition factors, so no semisimplicity assumption at this step is implicit. Write $U'=Hom(U,Z_p (1))$, $V'=U' ⊗ Q_p$, $W'=V'\/U'$. Both $W$ and $W'$ have zero global invariants by passage to $p$-torsion.

#sub[Why the exclusions are finite]
Over a fixed finite Galois extension, Kuga–Satake gives an embedding of the even Clifford algebra of the rank-21 polarized primitive lattice $P$ of degree two twisted by one into endomorphisms of abelian degree one. It is injective modulo almost all $p$ by the fixed integral comparison in #link(sz+"#page=17")[Skorobogatov–Zarhin, proof of Lemma 4.3]. The endomorphism module is semisimple for almost all $p$ by #link("https://arxiv.org/pdf/1403.0849#page=5")[their Theorem 2.6(ii)]. Thus so is the Clifford filtration subquotient
$ ⋀^20 (P\/p) ≃ (P\/p)^∨ ⊗ det(P\/p). $
This gives semisimplicity of $P\/p$ and its submodule $M(-1)$ there. Averaging splittings over the finite quotient descends it to $K$ away from divisors of the extension degree. Off the divisor discriminant $M(-1) ≃ br(overline(X))[p]$ by Kummer. Its invariants vanish for large $p$ by #link(sz)[Skorobogatov–Zarhin, Theorem 1.2]. This excludes $mu_p$ in $M$.

Fix a good finite place $v$. For $p$ away from its residue characteristic the Frobenius polynomial on full degree two twisted by two is rational and independent of $p$. Its value at one is nonzero by purity. Excluding the primes dividing that rational value or its denominators excludes the eigenvalue one modulo $p$ and thus the trivial constituent of $M$.

#note[*Standing set.* Take a finite $S$ containing infinity, the primes above $p$, bad places and all places required to split. For $v ∉ S$ every positive power of arithmetic Frobenius minus one is invertible on $V$ by purity. Thus unramified degree-one cohomology of $W$ vanishes there. We use this also over extension fields.]

#pagebreak()

#head[03   /   AUXILIARY CLASSES][Four prescriptions at one prime]
Put $M_n=W[n]$. For each of
$ C=M_n, quad Z\/n, quad M^D, quad mu_p $
fix a common finite Galois extension $E\/K$ unramified outside $S$, trivializing $C$, $mu_n$ and all degree-one $S$-classes for the dual of $C$. Here $S$-classes mean cohomology of $G_(K,S)$, allowing ramification only at $S$. Also require $E$ to trivialize $W[n q]$ with $q$ from page 7 and kill all $S$-classes for $W[p^b]$, $1<=b<=a$. This requires only finitely many conditions, by finiteness in degree one for finite modules.

#sub[Inertia prescription]
For any $v ∉ S$ splitting in $E$, fix a lift $t_v$ of a generator of pro-$p$ tame inertia and a Frobenius lift $phi_v$. Any value in $C$ can be prescribed on $t_v$ by a global class locally zero at $S$ and unramified elsewhere outside $v$. Indeed evaluation is the local quotient by unramified classes since $E$ contains $mu_n$. Apply #link(milne+"#page=65")[Poitou–Tate, Milne I.4.10(b)] allowing the unramified part at $v$ to vary. The only obstructions are dual classes unramified at $v$ and outside $S$. They vanish at $v$ by the choice of $E$.

#note[*Choices at $v_i$.* Using a basis of each module, choose families of classes $x_i(u)$, $k_i$, $y_i(z)$ and $l_i$, in the four modules in order, whose values on $t_i=t_(v_i)$ are respectively
$ u in M_n, quad 1, quad z in M^D, quad zeta_p in mu_p. $
Here $zeta_p$ is fixed primitive. Take linear combinations on the two vector parameters. For $x_i$ the linearity is over $Z\/n$. Write $bar(x)_i$ for its reduction by multiplication by $n\/p$ into $M$, now with input indexed by $M$, and $bar(k)_i$ for reduction modulo $p$.]

At any selected prime all actions on these modules are trivial, so values of cocycles there are independent of the choice of representative. The proof uses the unspecified Frobenius values at the ramified primes themselves. They need not vanish.

#pagebreak()

#head[04   /   CROSS TERMS][Making two sets of Frobenius values differ]
Write $X_(i j) u=bar(x)_j (u)(phi_i)$ and $S_(i j)=bar(k)_j (phi_i)$ where $phi_i=phi_(v_i)$. These are respectively endomorphisms of $M$ and scalars in $ff_p$. We choose primes and classes so that
$ X_(i j)=0 quad (i!=j), quad S_(i j)=0 quad (i!=j, i,j<r), $
$ S_(r i) S_(i r) != 0 quad (i<r). $

#sub[Reversing the direction]
For $i!=j$ pair $bar(x)_j (u)$ with $y_i(z)$ by cup product. Outside $v_i,v_j$ all contributions to the sum of invariants vanish, by the zero conditions at $S$ and unramifiedness elsewhere. At either selected place the unramified subgroup pairs perfectly with the opposite inertia quotient. The values on inertia in the two families range over their entire modules. Consequently $X_(i j)=0$ if all $y_i(z)$ vanish at $phi_j$. Equally $S_(i j)$ vanishes if and only if $l_i$ vanishes at $phi_j$, by the scalar pairing. We write the cyclotomic module additively for vanishing statements.

#sub[The first primes]
Choose $v_1,…,v_(r-1)$ recursively, each split in $E$ and in the finite Galois extensions through which all earlier cocycles and actions factor. After each selection construct its four families on page 3. Chebotarev permits these choices, since a cocycle with finite coefficients factors through a finite quotient via a semidirect product. Earlier classes now vanish on later Frobenius elements. The preceding reciprocity argument gives the reverse direction.

#note[*Last prime required.* We need a place $v_r$ split in $E$ where $bar(x)_i$ and $y_i$ have zero Frobenius values on every basis vector, but every $bar(k)_i$ and $l_i$ has nonzero Frobenius value, for $i<r$. Once it is chosen we can make the four local prescriptions at $v_r$. The reverse values then follow by reciprocity without imposing any further condition on the new classes.]

#pagebreak()

#head[05   /   SEPARATION][A Frobenius element with the prescribed values]
Restrict the earlier residual cocycles to $G_E$. They are now homomorphisms. Write $I ⊂ T ⊕ C$ for their joint image where
$ T=(M^d ⊕ (M^D)^d)^(r-1), quad C=(ff_p ⊕ mu_p)^(r-1). $
Here $M^d$ denotes $d$ copies recording the values of $bar(x)_i$ on a chosen basis, and similarly for its dual. The image is a Galois submodule, since a cocycle $z$ restricted to the kernel of its coefficient action satisfies $z(g h g^(-1))=g z(h)$ for $h in G_E$.

Let $C_0$ be the projection of $I$ to $C$. Then $C_0\/(I ∩ C)$ is also a quotient of the projection to $T$ by the elementary subdirect product argument. All composition factors on the scalar side are excluded on the other side by page 2. Hence $0 ⊕ C_0 ⊂ I$. The sum of the scalar projections of $t_i$ for $i<r$ belongs to $C_0$ and has every coordinate nonzero. This remains true when the two scalar characters coincide. Chebotarev applied to the finite joint quotient gives the desired last prime, choosing the place above it to fix a representative. This proves the assertions on page 4.

#sub[Choosing the character after the primes]
Take $c_r=1$ and seek units $c_i in Z\/n$ for $i<r$. Write their reductions by the same letters. We want all the blocks
$ X_(i i) - (sum_j S_(i j) c_j)/c_i dot 1_M $
invertible. For $i<r$ the scalar is $S_(i i)+S_(i r)\/c_i$. At most $d$ choices of each $c_i$ are forbidden by the characteristic polynomial. First choose $c_2,…,c_(r-1)$. The scalar in the final block depends affinely on $c_1$ with nonzero slope $S_(r 1)$. Thus at most $2d$ values of $c_1$ are forbidden by the first and last blocks together. The size assumption suffices.

#note[Lift the choices to units modulo $n$. The character $chi=sum_i c_i k_i$ cuts out $L\/K$ cyclic of degree $n$, totally ramified at all selected primes, split at $S$, and unramified elsewhere. The last prime alone has infinitely many choices.]

#pagebreak()

#head[06   /   LOCAL EVALUATION][An invertible matrix over the full ring]
Put $R={v_1,…,v_r}$ and $G=Gal(L\/K)$. Define $UU(F)=H^1 (G_(F,S),W)$ for $F=K,L$ with ramification allowed only above $S$. Let $x=sum_j x_j (u_j)$ with $u_j in M_n$. The class $x$ is generally ramified at $R$ over $K$. Over $L$ its restriction is unramified everywhere outside $S$ since the ramification index at every selected prime is $n$. Its image in $W$ is therefore everywhere locally zero over $L$, since it is locally zero over $S$ and page 2 applies elsewhere.

#sub[Evaluation after restriction]
Choose an integer $b_i$ equal to $chi(phi_i)\/c_i$ modulo $n$. Then $phi_i t_i^(-b_i)$ lies in the local subgroup over $L$ and is still a Frobenius lift, as the residue degree is one. On $M_n$ the local action is trivial. Thus in finite coefficients the unramified value upstairs is
$ x(phi_i t_i^(-b_i))=sum_j x_j (u_j)(phi_i) - b_i u_i. $
This defines an endomorphism of $M_n^r$. Modulo $p$ its off-diagonal blocks vanish and its diagonal blocks are exactly those of page 5. Thus the matrix is invertible modulo $n$. We denote it by $D$. Its reductions are invertible at every lower level.

#note[*Two different local statements.* The class in $W$ is locally zero. In $M_n$ it can have an arbitrary unramified local value at the selected places. The discrepancy between the two statements will provide a retraction. It also controls the local conditions of ramified character twists.]

#sub[Global invariants]
At any selected prime inertia acts trivially on $W,W'$ and maps onto $G$. Thus $W^(G_L)=W^(G_K)=0$ and likewise for $W'$. In particular the exact sequence of multiplication by $n$ identifies $H^1 (L,M_n)$ with $H^1 (L,W)[n]$. The evaluation calculation proves that the images of the restricted classes form a subgroup $B ≃ (Z\/n)^(d r)$, fixed pointwise by $G$.

#pagebreak()

#head[07   /   FIXED CLASSES][Descent and an equivariant retraction]
By inflation–restriction and vanishing of $W^(G_L)$, all invariant classes over $L$ descend uniquely in $H^1 (K,W)$. If the class upstairs belongs to $UU(L)$, the descended class is unramified outside $S union R$. At $v_i$ it restricts on inertia to a homomorphism factoring through $G$, hence has value in $M_n$ on $t_i$. Subtracting the corresponding $x_i$ classes eliminates these values. Thus
$ UU(L)^G=res UU(K) ⊕ B, quad DD(L)^G=res DD(K) ⊕ B $
since $S$ splits and $B$ consists of strict classes.

#sub[The larger group]
We show that $B$ injects into $UU(L)\/((sigma-1)UU(L)+res UU(K))$ with $sigma$ a generator of $G$. This quotient is killed by $n$ since the norm differs from $n$ by a multiple of $sigma-1$. Corestriction takes $UU(L)$ into $UU(K)$ by restriction to inertia and the double coset formula. Suppose
$ c=res x=(sigma-1) beta+res z, quad beta in UU(L), quad z in UU(K). $
Taking the norm gives $n z=0$. Put $u=c-res z$, fixed and killed by $n$. Then $sigma^j beta=beta+j u$. As $n$ is odd, the norm of $beta$ equals $n beta$.

Choose a power $q$ of $p$ divisible by $n$ killing the finite group $UU(K)\/UU(K)_divi$ and require $E$ on page 3 to split $W[n q]$ in advance. Finiteness follows from finite $p$-torsion. Subtract a restriction of a divisible class from $beta$ so $q cor beta=0$ using $cor res=n$. Then $n q beta=0$.

Lift $beta,z$ to coefficients $W[n q],M_n$. The lifts are unique globally, unramified outside $S$ by injectivity on inertia, and the displayed relation holds in $W[n q]$ by page 6. At $R$ the lift of $z$ is locally zero by $E$. Inertia lifts $sigma$ and acts trivially on local unramified classes in $W[n q]$. Hence $D(u_j)_j=0$ and $c=0$.

#small[Retract this quotient onto $B$ by self-injectivity of $Z\/n$. The resulting equivariant retraction on $UU(L)$ kills $res UU(K)$ and restricts to $DD(L)$. This is the argument of #link(gen)[Cyclic descent, page 11] with the full evaluation matrix.]

#pagebreak()

#head[08   /   CHARACTER TWISTS][The local line of a ramified character]
Fix a character $psi$ of $G$ of order $m=p^b>1$. Put $OO=Z_p [zeta_m]$, $lambda=zeta_m-1$. Use $U_psi=U ⊗_(Z_p) OO(psi)$ and its rational and discrete versions $V_psi,W_psi$. Identify $W_psi [lambda]$ with $M$ via $u mapsto u\/lambda$ in the quotient, for $u in U$ modulo $p$. This is equivariant because the twist is trivial modulo $lambda$. There are no global invariants in $W_psi$ since there are none in $M$. Therefore
$ H^1 (K,M) ≃ H^1 (K,W_psi)[lambda]. $

#sub[At the split places and ordinary good places]
At $S$ the twist is trivial locally. The residual local condition is exactly that for $W[p]$. Indeed the rational finite condition commutes with a direct sum, and $M -> W_psi$ uses the vector $p\/lambda$ in the free $Z_p$-module $OO$ under $W_psi=W ⊗ OO$. This vector is primitive, so we may take it as the first basis vector. Outside $S union R$ the condition is unramified, by purity and injectivity on homomorphisms from inertia.

#sub[At a selected place]
At $v_i$ the full character image occurs on inertia. Thus $V_psi$ has no inertia invariants and the local finite condition on $W_psi$ is zero. Its invariants are precisely $W_psi [lambda]=M$, since Frobenius acts trivially on this layer. The boundary for multiplication by $lambda$ is computed by lifting a vector to the layer killed by $lambda^2$. The untwisted action there is trivial since $p$ is divisible by $lambda^2$ and $U\/p$ is split at $v_i$. Consequently its image is
$ { g mapsto ((psi(g)-1)\/lambda mod lambda) u : u in M }. $
The scalar character here is a fixed nonzero multiple of $chi mod p$.

#note[Equivalently, a residual cocycle at $v_i$ is allowed exactly when it vanishes on restriction to the local subgroup over $L$. Indeed local coefficients $M$ are trivial and the quotient is the cyclic group cut out by $chi$.]

#pagebreak()

#head[09   /   RESIDUAL EQUALITY][No change in any nontrivial twist]
Let $DD_psi=H^1_f (K,W_psi)$ with the same local image convention. Inside $H^1 (K,M)$ one has
$ DD_psi [lambda] = DD(K)[p]. $

#sub[Eliminating new ramification]
Take an allowed residual class for the twist. Subtract $sum_j bar(x)_j (u_j)$ matching the inertia values at all selected places. This is possible because the local action is trivial, so the only inertia quotient contributing to $H^1$ is pro-$p$ tame inertia. The remainder is unramified outside $S$, hence is locally zero at $R$ by the choice of $E$. Page 8 shows that the original class also vanishes there upon restriction to the local subgroups over $L$. Thus the reduced matrix on page 6 kills the vector of $u_j$. All are zero.

We are left with an unramified-outside-$S$ class satisfying the base conditions at $S$. Conversely every such class is already locally zero at $R$ in finite coefficients. This proves the equality. #endproof

#sub[The complementary summand]
Let $J$ be the kernel on $DD(L)$ of the retraction on page 7. The fixed subgroup $J^G$ is exactly $res DD(K)$. On $J[p]$ the operator $sigma-1$ is nilpotent of index at most $n$ and the number of its Jordan blocks is $s$. Therefore
$ dim_(ff_p) J[p] <= n s. $
The fixed classes in $B$ are of exact prescribed elementary divisor type, and no part of $B$ is absorbed into the divisible subgroup since a retraction to a finite group kills every divisible element belonging to a divisible subgroup.

#note[*Intermediate fields.* Replace $n$ by $p^b$ and reduce $chi$ and the $x_i$ classes accordingly. The same calculation works because the detection matrix reduces to the same invertible matrix modulo $p$. For page 7 at all lower levels include the $S$-classes for $W[p^b]$ in the initial choice of $E$ for $1<=b<=a$. All such requirements are finite and precede the choice of primes.]

#pagebreak()

#head[10   /   THE MINIMAL CASE][The dimension forcing equality]
Use the integral Selmer complex of #link(gen)[Cyclic descent, pages 13–15]. Write $P_F=H^1_f (F,U)$ with inverse-image local conditions and $Y_F$ for degree two. Its degree-one group is torsion free because $W^(G_F)=0$ for the fields considered. Its compact degree three vanishes since $W'$ has no invariants. There are identifications
$ P_F ⊗ Q_p\/Z_p = DD(F)_divi, quad (Y_F)_"tors" ≃ DD(F)\/DD(F)_divi. $
Indeed derived reduction at $p^j$ gives the residual conditions as the images of the saturated local groups. The outer terms of the coefficient sequence are $P_F\/p^j$ and $Y_F [p^j]$. Passing to the direct limit gives the assertions.

#sub[The rational lower bound]
By #link(bel+"#page=31")[the Greenberg–Wiles dimension formula] and #link(bk+"#page=22")[Bloch–Kato local orthogonality],
$ dim H^1_f (F,V)-dim H^1_f (F,V')=[F:K] delta. $
Both global invariant terms vanish. The local difference from the dimension of invariants is zero at finite places away from $p$. Above $p$ it is the de Rham quotient dimension, contributing $(d-1)[F:Q]$ in total since the top Hodge filtration has dimension one at each embedding. The archimedean terms scale by the extension degree since all such places split. Duality identifies the second dimension with $rank Y_F$.

#note[Suppose $s=delta$. Taking $F=L$ forces equality throughout
$ n delta <= rank P_L = "corank" J <= dim J[p] <= n s. $
Hence $J$ is divisible and $Y_L$ is finite, isomorphic to $B$. Every Jordan block of $J[p]$ has full length $n$. Consequently $P_L\/p ≃ J[p] ≃ ff_p [G]^delta$. Lifting the generators and comparing $Z_p$-ranks gives $P_L ≃ Z_p [G]^delta$ by Nakayama.]

This applies over the ground field as well, with $B=0$ there. Thus minimality tests both rational dual vanishing and triviality of the base finite quotient at the chosen prime.

#pagebreak()

#head[11   /   TWISTED GROUPS][Minimality for every character]
For the character $psi$ of order $p^b$ let $P_psi$ and $Y_psi$ denote the same integral finite cohomology groups computed over $K$ for $U_psi$. Use $S union R$ for all coefficient systems below. Adding good places with their finite conditions does not alter the groups on page 10. Indeed an integral class mapping to an unramified rational class there is unramified by torsion-freeness of the inertia homomorphisms. For $W$ we use page 2. The analogous assertions for $W'$ use surjectivity from rational to discrete Frobenius coinvariants on unramified classes.

#sub[The rational dimension calculation]
For nontrivial $psi$, divide the dimensions in the Greenberg–Wiles formula by $[Q_p (zeta_(p^b)):Q_p]$. The result over the coefficient field is again $delta$. The global invariant terms vanish by nontrivial scalar inertia at $R$, and the archimedean and $p$-adic places split. The finite places in $R$ contribute zero to the dimension difference. Thus
$ delta <= rank_OO P_psi <= dim_(ff_p) DD_psi [lambda] = s. $
The exact sequence of page 10 applies with the uniformizer $lambda$. The dual twisted module has no global invariants since its first uniformizer layer is $M^D$. One may use the trace dual of $OO$ here, which is free of rank one over $OO$. Therefore degree three vanishes.

#note[When $s=delta$, the twisted discrete group is divisible, $P_psi$ is free of rank $delta$ over $OO$ and $Y_psi=0$. For the trivial character the same result is the base case on page 10. In contrast $Y_L ≃ (Z\/n)^(d r)$ with trivial action.]

#sub[What is measured]
Over $L$ the inverse determinant relative to the free cohomology lattices has torsion exponent $a d r$ by the two-term resolution in degrees one and two. For the direct sum of the character systems the exponent is zero. We now check both the free lattice and the local conditions under the comparison. A torsion exponent alone is not a special-value formula.

#pagebreak()

#head[12   /   FOURIER COMPARISON][The index on free cohomology]
Let $G$ have generator $sigma$, take $OO_b=Z_p [zeta_(p^b)]$ for $0<=b<=a$, and evaluate $sigma$ at $zeta_(p^b)$ under $psi_b$. Use the forward map with no averaging,
$ Z_p [G] -> ⨁_(b=0)^a OO_b. $
Its cokernel has $Z_p$-length $h=(n-1)\/(p-1)$. In fact at level $b$ splitting $X^(p^b)-1$ into $X^(p^(b-1))-1$ and $Phi_(p^b)$ introduces the common quotient $ff_p [X]\/(X^(p^(b-1))-1)$, of dimension $p^(b-1)$. This follows from the two-ideal exact sequence, since the cyclotomic polynomial reduces to $p$ modulo the first factor over $Z_p$. Sum the lengths.

#sub[Identifying the integral cohomology map]
Use Shapiro with the regular action on the second factor of $U ⊗ Z_p [G]$. Use the unit coordinate for Shapiro. Writing $iota(g)=g^(-1)$, multiplication by $g$ on the group ring then acts as $g^(-1)$ on the natural cohomology over $L$. Denote this module by $P_L^iota$. The trivial projection is corestriction. Local conditions at split places are direct sums. At the selected places they are the torsion in integral degree one, so all coefficient maps preserve them. Rationally the comparison is an isomorphism.

Suppose $s=delta$. For every $b$ the induced map
$ P_L^iota ⊗_(Z_p [G],psi_b) OO_b -> P_(psi_b) $
is an isomorphism. Both sides are free of rank $delta$. Modulo the uniformizer, coefficient evaluation is the same augmentation as for $b=0$ followed by reduction. The target modulo its uniformizer embeds into $H^1 (K,M)$ with image $DD(K)[p]$ by pages 9–11. Corestriction from $P_L$ onto $P_K$ is surjective. Indeed restriction identifies $P_K$ with $P_L^G$ by inflation–restriction and the local conditions, and the norm on a free group-ring module surjects onto its invariants. Nakayama now proves the claim.

#note[Consequently the free index has length $h delta$. Under the forward map the inverse determinant over $L$ is $p^(h delta+a d r)$ times the product lattice for the character orbits. All determinants here are over $Z_p$. No perfectness of the saturated Selmer complex over $Z_p [G]$ is assumed.]

#pagebreak()

#head[13   /   LOCAL TORSION][Which part comes from the ramified places?]
Take $psi=psi_b$, $b>0$. At $v in R$ one has $H^1 (K_v,V_psi)=0$ by the local Euler characteristic and vanishing of invariants on both the representation and its Tate dual. Thus
$ H^1_f (K_v,U_psi)=H^1 (K_v,U_psi)=W_psi^(G_v)=M. $
On the other hand the integral unramified complex is zero since the lattice has no inertia invariants. The difference has $Z_p$-length $d$ per place and per nontrivial orbit. This is independent of the orbit degree since $OO_b\/lambda=ff_p$.

#sub[The global change of condition]
Let the subscript $0$ denote replacing the saturated condition by zero at $R$ for this twist, keeping the other conditions unchanged. Even without minimality the localization of $P_psi$ in $M^r$ is zero. Indeed $P_psi\/lambda$ maps into the residual group of page 9. These classes are locally zero at $R$ by the original choice of $E$. Local reduction into $H^1 (K_v,M)$ is injective on the whole local group since it is killed by $lambda$. Hence the triangle changing the local conditions gives
$ P_(0,psi)=P_psi, quad 0 -> M^r -> Y_(0,psi) -> Y_psi -> 0. $
The torsion lengths differ by $d r$ since the kernel is finite. On the induced side the saturated condition at $v$ is unramified by Shapiro. It maps to zero in a nontrivial orbit since the sum of all group elements generates regular inertia invariants and evaluates to zero. Summing over $a$ nontrivial orbits gives $a d r$.

#note[*Under minimality.* With the integral unramified condition on the ramified twists, their total degree-two length is now exactly the large-field length. Only the free index $h delta$ remains in the ordinary inverse determinant comparison. With saturated conditions the local groups above account for the extra $a d r$ on page 12.]

This distinction is relevant to any leading-term calculation. Decomposing rationally and discarding all local connecting groups at ramified places would erase a factor of $n^(d r)$. The next page checks the sign by an independent Euler characteristic calculation.

#pagebreak()

#head[14   /   THE FULL LATTICE][A determinant identity without minimality]
Apply the forward coefficient injection of page 12 tensored with $U$. Its finite cokernel $C$ has length $d h$. On every split decomposition group it is the tensor product of $U$ with a trivial module of length $h$. For each comparison let $chi$ denote the alternating sum of the lengths of the cohomology of its cone. For the forward map the exponent on the inverse determinant, measuring the image relative to the target lattice, is $-chi$ by the elementary two-term resolution.

#sub[Complete cochains]
Put $b_infinity=sum_(v ∣ infinity) dim V^(G_v)$ and $t=(d-1)[K:Q]$. The global Euler characteristic of $C$ is $-h(d[K:Q]-b_infinity)$ by the finite global Euler formula. The sum over ordinary local complexes is exactly the same. Indeed it is $-h d [K:Q]$ above $p$, zero at finite places away from $p$ and $h b_infinity$ at infinity. Thus the compact support comparison has exponent zero.

#sub[Adding the finite conditions]
At places over $S$ the coefficient maps act by the same Fourier matrix between copies of the local complex. The cone characteristic is $h$ times its rational Euler rank by elementary divisors, including when the integral cohomology has torsion. Summing gives $h(b_infinity-t)$ by the local finite dimension formula. At each $v in R$ the source is, by Shapiro, the local complex over the totally ramified extension. Its finite degree-one group has the same length as for the trivial character downstairs. Both are invariants in $W$ with the same Frobenius and residue field. Degree zero is zero. The extra twisted terms therefore give $-a d$ per place by page 13.

#note[*Conclusion.* For the ordinary inverse determinant lattice of the saturated Selmer complex the forward exponent is
$ -chi=h delta+a d r. $
The calculation uses only the specified splitting and ramification and the residual conditions. The compact support lattice has no index under the same rational comparison. In particular none of these index computations assumes a comparison of analytic values with arithmetic determinants.]

#pagebreak()

#head[15   /   AN EXAMPLE AT SEVEN][Minimality for a diagonal double plane]
Take $K=Q$ or $F=Q(zeta)$ with $zeta=zeta_3$, and
$ X: w^2=3(x^6+y^6)-z^6, quad p=7, quad E:Y^2=4X^3-3. $
Here $d=2$, and $delta=0$ since conjugation interchanges the two outer Hodge lines. We show $s=0$ by a finite calculation. No CM special-value theorem is used.

#sub[The two lines]
Use the rational isometry on pages 2–3 of #link("https://github.com/huiminZheng-collab/K3-BSD/blob/558e10ac46796d9f1a48ceb1f2e0ad9e2494f667/K3-Strict-v2.pdf")[Everywhere locally trivial classes on diagonal K3 surfaces]. It is integral in both directions at seven. Indeed the maps from the product of curves there have degrees six and twenty-four, and the remaining CM scaling is an isomorphism. The multiplication coordinate has lattice $sqrt(-3) Z[zeta]$ on the tensor intersection, a unit multiple of the full ring at seven. Poincaré duality for the double twist identifies the two lines over $F$ with the squares of the covariant elliptic Tate characters at $pi=2-zeta$ and $overline(pi)$, the primes over seven.

For $0!=P in E[pi]$, one has $2P=[zeta]P$, with $[zeta](x,y)=(zeta x,y)$. Duplication gives
$ x(2P)=x(P) (x(P)^3+6)\/(4x(P)^3-3), quad x(P)^3=3\/(1+3zeta). $
Put $u=(1+2 zeta)\/x(P)$. Then $u^3=5+zeta$. The field $T=F(u)$ is the kernel field of the squared residual character $theta$ on the $pi$ line. Indeed the abscissa forgets exactly the signs and squaring on $ff_7^×$ has the same kernel. This is a cubic extension since $5+zeta$ has valuation one at $pi$.

#note[At the prime over three, $5+zeta$ also has valuation one, by its norm 21. Thus $theta$ and its conjugate have nontrivial inertia there. This excludes both forbidden factors over $F$ and over $Q$. The size condition is $6>4$.]

#pagebreak()

#head[16   /   RAMIFICATION][A ray class calculation over a sextic field]
Use $F$ as base field first. For the $pi$ line, a residual Selmer class is unramified away from the places over three and seven by good reduction and purity. At two the integral equation $y^2+y=X^3-1$ for $E$ has discriminant $-243$. At three the rational finite condition is zero by nontrivial inertia. The discrete line has no local invariants by the same residual test, so its residual Selmer classes vanish locally.

At $overline(pi)$ the endomorphism $[pi]$ has unit derivative, hence its kernels over the good model are étale. The corresponding line is unramified. Its residual character is nontrivial since $5+zeta equiv 2 mod overline(pi)$ is a noncube in $ff_7$. The rational finite subspace is zero here. The representation is unramified of Hodge–Tate weight zero with Frobenius different from one, so use the crystalline finite dimension formula. Again there are no discrete invariants.

#sub[Restricting to the cubic extension]
Restriction into $H^1 (T,ff_7)$ is injective for this line since the degree is three. Its image before forgetting coefficients must transform according to a nontrivial character on the scalar homomorphisms. It suffices to show the absence of this character. The homomorphisms are unramified away from the unique prime $P$ above $pi$. The local ramification index there is three. The logarithm identifies principal units with $P$ locally since $3<7-1$, and seventh powers of principal units are precisely the units of depth four. Class field theory therefore reduces the test to the ray modulus $P^4$.

#note[Page 17 proves that the ordinary class group has no seven-part and gives a unit $eta=4+(1-zeta)(u+u^2)$ of relative norm one. Modulo $P^3$ the coefficients of $u,u^2$ in $log(eta^6)\/6$ and its conjugate under $u mapsto zeta u$ are $(5,3)$ and $(3,5)$. Their determinant is two modulo seven. Thus units kill both directions of depths one and two. The remaining layer of depth three has trivial action since $zeta^3=1$. The residue units have order six.]

Only the trivial character can remain. This proves the required vanishing. Conjugation treats the other line. Restriction of degree two gives the result over $Q$ as well.

#pagebreak()

#head[17   /   EXACT ARITHMETIC][Verifying the class group input]
The defining polynomial of $u$ is $X^6-9X^3+21$ and its discriminant is $-3^9 dot 21^2$. The field is totally imaginary of degree six. The Minkowski bound using this polynomial discriminant is less than 94. At two the residue of $5+zeta$ is a noncube in $ff_4$ and the prime stays inert and principal. At five the residue is $zeta$, a noncube in $ff_25$, and the norm exceeds the bound. At three and at $pi$ the primes are totally ramified over the principal primes in $F$ and their classes have order dividing three. The prime $overline(pi)$ is inert over $F$.

For the other primes of norm below 94 it suffices to consider rational primes $l$ split in $F$ and roots $z$ of $z^2+z+1=0$ modulo $l$ with $5+z$ a cube. Inert rational primes larger than seven have square exceeding the bound. The following table gives one generator in each orbit above $(l,zeta-z)$. Its conjugates under $T\/F$ suffice.
#v(5pt)
#let rr=(i,j)=>(bottom:if j==0 {0.8pt+teal} else {0.3pt+linecol})
#table(columns:(0.75fr,0.75fr,2.6fr,0.75fr,0.75fr,3.7fr),stroke:rr,inset:5pt,
[$l$],[$z$],[*Element*],[$l$],[$z$],[*Element*],
[13],[3],[$2zeta-u$],[43],[6],[$3+zeta+2u+u^2$],
[13],[9],[$u-1$],[43],[36],[$3+zeta+u+u^2$],
[19],[7],[$1+u-u^2$],[61],[47],[$4+zeta+(2+zeta)u+u^2$],
[31],[25],[$1+u$],[67],[37],[$1+(1-zeta)u+u^2$],
[37],[26],[$2+u+u^2$],[],[],[])
#v(5pt)
With $w=5+zeta$ check relative norms by $a^3+w b^3+w^2 c^3-3w a b c$ for $a+b u+c u^2$. The norm in $F$ vanishes at the indicated root and has absolute norm $l$. The same formula checks the unit on page 16. For its logarithm factor out four and expand to order two using $zeta equiv 2 mod P^3$. The constant logarithm has depth at least three and $j-3v_7 (j)>=3$ for $j>=3$.

#note[*Result.* For every $a>=1$, $r>=2$, over either base there are infinitely many such extensions in which the full discrete Selmer group is $(Z\/7^a)^(2r)$ and every nontrivial twist has zero Selmer group. The smallest parameters give order $7^4=2401$. The script #raw("verify_cyclic.py") checks the finite arithmetic of this example.]

#pagebreak()

#head[18   /   THE ANALYTIC QUESTION][What survives passage to characters?]
Let $T$ denote the untwisted transcendental motive in the notation of the preceding example or of page 1. Use cohomological normalization. The Artin identity for incomplete Euler products is
$ Lv_L^S (T,s)=Lv_K^S (T,s) product_(b=1)^a product_(psi " of order " p^b) Lv_K^S (T ⊗ psi,s). $
Here one can include $R$ in the omitted set. The inner product is over the individual complex characters. On the arithmetic side one takes a single $p$-adic orbit of each order with the determinant over $Z_p$, already accounting for the coefficient degree. There is no second multiplication by that degree.

#sub[Analytic input and its scope]
If one uses #link(oai)[the OpenAI BSD preprint, Theorem 9.2 and Corollary 9.5], the incomplete transcendental factors are regular and nonzero at $s=2$. Indeed apply the pole theorem in weight two to cohomological duals with arithmetic Frobenius. The transcendental part has no Tate constituent even over a field splitting the character, by semisimplicity and the characteristic-zero Tate theorem for K3 divisors. Thus the analytic identity specializes at two under that input. For full second cohomology the divisor contribution instead gives a pole of order the rank of the invariant divisor lattice. The functional-equation midpoint for weight two is $3\/2$.

#note[*Consequence for the comparison problem.* The compact support calculation on page 14 identifies the two integral lattices under the rational Fourier map. If compatible rational determinant elements have already been supplied by a regulator construction and correspond under this map, the $p$-integrality equality for their product transfers in either direction. This statement concerns the product, and gives no control over individual cancellations among orbit valuations.]

#sub[Outstanding step]
An abelian BSD formula supplies a determinant for degree one. The Kuga–Satake map on page 2 uses endomorphisms of degree one. Passing from a formula for the abelian variety to a normalized special-value element on that tensor coefficient, with its regulator comparison, requires a further theorem. Neither the determinant indices nor the order of the pole supply such an element.

#pagebreak()

#head[19   /   REFERENCES][Inputs and related results]
#sub[Geometry and duality]
A. Skorobogatov and Y. Zarhin, #link(sz+"#page=17")[_A finiteness theorem for the Brauer group of abelian varieties and K3 surfaces_], proof of Lemma 4.3. For semisimplicity use #link("https://arxiv.org/pdf/1403.0849#page=5")[Theorem 2.6(ii) in the same authors’ subsequent preprint], valid over fields finitely generated over the prime subfield.

J. S. Milne, #link(milne)[_Arithmetic Duality Theorems_], I.2, I.4 and I.5, for finite local and global Euler characteristics and Poitou–Tate. M. F. Lim, #link("https://arxiv.org/pdf/1104.1484#page=32")[_Poitou–Tate duality over extensions of global fields_], Theorem 4.2.6, for duality of compact support triangles.

S. Bloch and K. Kato, #link(bk+"#page=22")[_L-functions and Tamagawa numbers of motives_], Proposition 3.8 and Corollary 3.8.4. J. Bellaïche, #link(bel+"#page=31")[_An introduction to the conjecture of Bloch and Kato_], Theorem 2.2. For the local length when inertia invariants vanish see J. Nekovář, #link("https://www.numdam.org/item/AST_2006__310__R1_0.pdf#page=188")[_Selmer complexes_, §7.6.10.12].

#sub[Prior descent arguments]
B. Mazur and K. Rubin, #link("https://arxiv.org/pdf/1503.04642#page=16")[_Diophantine stability_], especially Proposition 7.8 and §9, for the local restriction kernel and relative Selmer conditions in abelian twists. K. Česnavičius, #link("https://arxiv.org/abs/1408.1151")[_p-Selmer growth in extensions of degree p_], §§4–5. Y. Ouyang and J. Xie, #link("https://doi.org/10.1112/S0010437X22007734")[_The growth of Tate–Shafarevich groups in cyclic extensions_]. These provide precedents for growth and the use of auxiliary ramification.

#note[*Status.* This is a proof for review. It builds on the companion #link(gen)[cyclic descent draft] and uses the geometric comparison cited on page 15. The analytic discussion on page 18 is conditional on the stated preprint input. The arithmetic arguments on pages 2–17 do not use that input or Han’s theorem. No priority claim is made.]