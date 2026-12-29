// Typst 0.15. Self-contained. Compile with typst compile K3-InertiaOrders.typ
#set document(title:"Selmer orders in abelian extensions of K3 surfaces",author:"Research note",keywords:("K3 surfaces","Galois cohomology","Selmer groups","Poitou–Tate duality"))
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
 K3 surfaces #h(4pt) / #h(4pt) Abelian extensions and Selmer orders #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.5pt,fill:ink)
#set par(leading:0.77em,spacing:0.98em,justify:true)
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

#let cy="https://github.com/huiminZheng-collab/K3-BSD/blob/ff5393810e6b63c0ceabf4aca1823e9747403678/K3-Cyclic.pdf"
#let ab="https://github.com/huiminZheng-collab/K3-BSD/blob/cf9b1fc8eb3c6ce0961c2512ba94f0570bbac6b1/K3-Abelian.pdf"
#let dfg="https://www.numdam.org/article/ASENS_2004_4_37_5_663_0.pdf"
#let red=math.upright("red")
#let Fitt=math.op("Fitt")
#let Tr=math.op("Tr")
#let coker=math.op("coker")
#let Km=math.op("Km")
#let Ad=math.op("Ad")
#let Sym=math.op("Sym")
#let SL=math.op("SL")
#let evv=math.op("ev")
#let evvstar=math.cal("E")
#let dual=math.upright("D")
#let ur=math.upright("ur")
#let tor=math.upright("tors")
#let serre="https://wstein.org/sage_summer/bsd_comp/Serre-properties_galoisiennes_des_points_dordre_fini_des_courbes_elliptiques.pdf"
#let End=math.op("End")

#tag[01   /   RESEARCH DRAFT   •   PROOF FOR REVIEW]
#v(7pt)
#text(size:22pt,weight:"bold")[Selmer orders in abelian extensions \ of K3 surfaces]
#v(6pt)
#lead[An inertia formula at every intermediate field]
#v(9pt)
Let $X\/K$ be a smooth projective K3 surface over a number field. Put $d=22-rank NS(overline(X))$. Let $U subset H^2_(Et) (overline(X),Z_p (2))$ be the annihilator under cup product of the divisor classes in $H^2_(Et) (overline(X),Z_p (1))$ and put $V=U ⊗ Q_p$, $W=V\/U$. Write $DD(F)=H^1_f (F,W)$ with local images from rational cohomology. Assume
$ p-1>2d, quad U\/p " has no composition factor " ff_p " or " mu_p. $
These exclusions hold for every sufficiently large prime for a fixed surface.

#note[*Theorem A.* Suppose $DD(K)[p]=0$. Fix a nontrivial finite abelian $p$-group $G$ and a finite list of nontrivial cyclic subgroups generating $G$. For each entry prescribe a count of at least two places. The places themselves will be chosen in the proof. There are infinitely many $G$-extensions $L\/K$ with the following properties.

Each selected place $v$ is good away from $p$, with decomposition group equal to the prescribed inertia group $I_v$. These are all the ramified places. Any given finite set can be required to split. For every intermediate $F$ put $H=Gal(F\/K)$ and $p^(b_v)=num im(I_v -> H)$. Then $DD(F)$ is finite and
$ v_p (num DD(F))=d sum_v b_v (num H)/p^(b_v). $]

Over a product of two cyclic fields from the construction we also determine the module, including the action on each summand. For positive Selmer rank a single integral index enters the formula. We give a test for this index to vanish. The proofs include characters ramifying through proper quotients of inertia.

#small[*Applications.* Page 13 treats a non-CM Kummer surface of geometric Picard rank 19. Page 14 gives a special-value application at seven for a diagonal CM surface. The arithmetic results do not assume a special-value conjecture. The general global regulator comparison remains open here.]

#pagebreak()

#head[02   /   POSITIVE RANK][The index of integral corestriction]
Let $S$ contain infinity, all bad places, the places over $p$ and any places to split. Let $R$ denote the selected places. Write $M=U\/p$, $U'=Hom(U,Z_p (1))$ and use primes for the rational and discrete modules attached to $U'$. Write
$ s=dim_(ff_p) DD(K)[p], quad delta=(d-1)[K:Q]-sum_(v ∣ infinity) dim V^(G_v). $
Let $P_F=H_f^1 (F,U)$ with local inverse images from $V$. Put $DD(F)_red=DD(F)\/DD(F)_divi$, the quotient by the maximal divisible subgroup.

#note[*Theorem B.* Under the same residual exclusions replace $s=0$ by $s=delta$. The same fields work. For each $F$ there is an injection of $Z_p [H]$-modules, with the group action inverted on the source,
$ j_F : P_F^iota -> Z_p [H]^delta $
with finite cokernel. Its $Z_p$-length $c_F$ satisfies
$ length DD(F)_red+c_F = d sum_(v in R) b_v (num H)/p^(b_v). $
Here and below length means $Z_p$-length unless indicated. Moreover $c_F=0$ if and only if $cor:P_F -> P_K$ is onto. It suffices to test this after reduction modulo $p$.]

The construction of $j_F$ uses finitely many evaluations on global cocycles. The length does not depend on those choices. Each character orbit separately has a free Selmer lattice with basis detected by the same evaluations. One must still measure the index of the simultaneous image in the group ring.

#sub[Relation to Theorem A]
The Greenberg–Wiles formula gives $0<=delta<=s$ as recalled on page 7. Thus if $s=0$ there is no free part and no index. No assertion that $s=delta$ always holds is needed or made. Without this equality, the construction on pages 3–6 still preserves $s$ under all the stated character twists.

#small[The residual exclusions on page 1 follow for large $p$ by the Kuga–Satake argument in #link(cy+"#page=2")[the cyclic descent draft, page 2]. They concern composition factors over the ground field. They pass to the required vanishing of global invariants over $F$ by the argument on page 7.]

#pagebreak()

#head[03   /   AUXILIARY PLACES][A separate set for each generator]
Choose a generator $g_j$ of each listed group of order $n_j=p^(a_j)$. First construct a product of independent cyclic extensions with groups $C_j=Z\/n_j$. Send their distinguished generators to $g_j$ and take the corresponding quotient field. All calculations also apply before this last step. We call the places chosen for one factor a block.

Fix $N=max_j n_j$. We use $M_m=U\/m=W[m]$ and $M'_m=U'\/m=W'[m]$ for powers $m$ of $p$. At each stage enlarge $S$ temporarily by all earlier blocks. Choose a finite Galois extension $E$ unramified outside this enlarged set, trivializing $M_N,M'_N,mu_N$ and killing all degree-one classes unramified outside the enlarged set for the modules $M_m,M'_m,mu_m,Z\/m$ with $m ∣ N$. Include all earlier auxiliary cocycles and cyclic fields. All these requirements are finite by finiteness in degree one for finite coefficients.

#sub[Prescribing inertia]
At any $v$ outside the enlarged set split in $E$ fix a generator $t_v$ on pro-$p$ tame inertia and an arithmetic Frobenius lift $f_v$. By #link(milne+"#page=65")[Poitou–Tate] we can prescribe arbitrary inertia values for $M_m,M'_m,Z\/m,mu_m$ by global classes unramified away from $v$ and the enlarged set, locally zero at the enlarged set. The obstruction classes are unramified at $v$ and outside that set, so their restrictions at $v$ vanish. At $v$ all coefficients are trivial and the quotient by the unramified condition is evaluation at $t_v$. Use bases to obtain linear families.

#note[For every place $v_i$ of this block choose $x_i (u),y_i (z),k_i,l_i$ with inertia values $u in M_(n_j),z in M'_(n_j),1 in Z\/n_j,zeta_p in mu_p$ respectively. All classes attached to different blocks vanish at each other's places, including the Frobenius values. Earlier classes vanish by the splitting requirement and later ones by the local zero condition.]

Within one block no such condition is imposed in advance. The next page specifies the required choices.

#pagebreak()

#head[04   /   ONE BLOCK][Making the evaluation matrix invertible]
Reduce $x_i,y_i,k_i$ modulo $p$. Within a block of size $r>=2$ write $X_(i h)u=overline(x)_h (u)(f_i)$ and $S_(i h)=overline(k)_h (f_i)$ with $f_i=f_(v_i)$. We require
$ X_(i h)=0 quad (i!=h), quad S_(i h)=0 quad (i!=h, i,h<r), quad S_(r i) S_(i r)!=0 quad (i<r). $
Here is the construction from #link(cy+"#page=4")[the cyclic descent draft, pages 4–5]. Choose the first $r-1$ places split in $E$ and in all previous class fields within the block, meaning the Galois fields through which the cocycles with their actions factor. Reciprocity for the local cup products of $overline(x)_h$ with $overline(y)_i$ and of $overline(k)_h$ with $l_i$ gives the reverse zeros. Indeed only the two indicated places can contribute. The unramified part at either pairs perfectly with the opposite inertia quotient.

#sub[Separating the two prescriptions]
Restrict the residual cocycles at the first places to $G_E$. Their joint image is a Galois submodule of a sum of copies of $M,M'_p$ and of $ff_p,mu_p$. The two groups of factors have no common simple constituent by page 1 and duality. Thus the image is the sum of its two projections, since otherwise these would have a common nonzero quotient. The sum of the inertia generators in the scalar image has every coordinate nonzero. Choose the last Frobenius by Chebotarev with that scalar image and zero first image. Reciprocity gives the required reverse values.

Choose units $c_i$ modulo $n_j$ with $c_r=1$ and put $chi_j=sum_i c_i k_i$. Replace $f_i$ by $f_i^0=f_i t_i^(-h_i)$ where $h_i=chi_j (f_i)\/c_i$ modulo $n_j$. The new Frobenius lifts die in every factor. In the residual matrix of the $x$-values at these lifts the diagonal blocks are
$ X_(i i)-overline(h)_i dot 1_M. $
For $i<r$ the scalar is $S_(i i)+S_(i r)\/overline(c)_i$. Choose $c_2,…,c_(r-1)$ avoiding at most $d$ forbidden residues each. The first and last blocks together exclude at most $2d$ choices of $overline(c)_1$ since $S_(r 1)!=0$. This proves invertibility.

#pagebreak()

#head[05   /   PARTIAL RAMIFICATION][Characters of different local and global orders]
The fields cut out by $chi_j$ have the claimed product group since each block gives its own generator on inertia and no other coordinate. Each prescribed place has decomposition equal to inertia by page 4. The infinitely many choices for the last place give infinitely many distinct quotient fields because the corresponding inertia survives in $G$.

Let $psi$ be a nontrivial character of a quotient $H$, of order $p^c$. Put $OO=Z_p [zeta_(p^c)]$, $lambda=zeta_(p^c)-1$, $U_psi=U ⊗ OO(psi)$, with rational and discrete modules $V_psi,W_psi$. Identify $M$ with $W_psi [lambda]$ by $u mapsto u\/lambda$ on lifts. Write $DD_psi=H_f^1 (K,W_psi)$. The global invariants of $W_psi$ vanish by its first layer, so $H^1(K,M)=H^1(K,W_psi)[lambda]$.

#sub[At a place where the character ramifies]
Suppose the restriction to inertia has order $p^l>1$. With $v_lambda (lambda)=1$,
$ m=v_lambda (psi(t_i)-1)=p^(c-l), quad m+1<=p^(c-1)(p-1). $
The untwisted action on the first $m+1$ layers is trivial since $p$ kills them and $M$ is split. Inertia invariants of the discrete twist are exactly the first $m$ layers. They are also fixed by $f_i^0$, where the character is trivial. The rational finite subspace vanishes because there are no rational inertia invariants.

#note[The residual local condition in $H^1(K_(v_i),M)$ is precisely the space of homomorphisms vanishing at $f_i^0$. In fact it is the boundary of $W_psi^(G_(v_i))\/lambda$ for multiplication by $lambda$. Lift a vector from denominator $lambda^m$ to denominator $lambda^(m+1)$. Its boundary is zero at $f_i^0$ and takes the arbitrary value $((psi(t_i)-1)\/lambda^m mod lambda)u$ at $t_i$.]

This also proves that the integral finite condition in degree one has length $d m$ there, since it is the torsion, identified with the discrete invariants. Using length $d$ for every ramified orbit would undercount whenever $l<c$.

#pagebreak()

#head[06   /   RESIDUAL CLASSES][Every character preserves the same group]
At $S$ the twist is locally trivial. The inverse image of the local discrete condition on $M$ is the base condition. Indeed, in the local identification $W_psi=W ⊗ OO$ the map from $M$ uses the primitive vector $p\/lambda$ of the free $Z_p$-module $OO$. Take it as the first basis vector. At a selected place where the character is trivial on inertia it is trivial on the entire decomposition group, by construction.

At all good places outside $S$ where the character is unramified, the discrete finite condition is zero. The rational unramified group vanishes and the discrete unramified group vanishes as well, by purity for the double twist and surjectivity of Frobenius minus one on the discrete module. The residual preimage is the unramified subgroup by injectivity on inertia homomorphisms.

#note[*Residual equality.* Under the global identifications inside $H^1 (K,M)$,
$ DD_psi [lambda]=DD(K)[p]. $]

Take a class in the left side. At the selected places where the character ramifies, subtract $overline(x)_i (u_i)$ to remove each inertia value. The remainder is unramified outside the original $S$. Its localization at every selected place is zero, since the field used at every stage already kills all such classes. By page 5 the original class is zero at each of the adjusted Frobenius lifts in this subset. Thus the corresponding principal block submatrix of the evaluation matrix kills $(u_i)_i$. The matrix is block diagonal with invertible diagonal blocks by pages 3–4. All values vanish. The converse follows since every class in the right side vanishes locally at all selected places.

#sub[What is being compared]
The equality compares a single uniformizer layer in each character. In particular it holds for characters of mixed orders on distinct inertia groups. It does not identify the upstairs integral lattice with the product of the character lattices. The latter isomorphism holds after inverting $p$. Pages 8–10 compute the difference integrally.

#small[For the trivial character set $OO=Z_p$, $lambda=p$ and use the original modules throughout. The unramified condition at good places uses the geometric transcendental summand of the entire lattice, without any assumption that divisors split off integrally.]

#pagebreak()

#head[07   /   THE SELMER COMPLEX][Ranks, torsion and the two lattices]
Use the finite set $S union R$. At finite places use the integral degree-one preimage of the rational finite condition. At infinity take the full degree-one group, zero for $p$ odd. Use the local subcomplex in the derived sense with the usual degree zero, this degree one and nothing higher. It is obtained from truncation in degrees at most one by taking the fibre of projection onto the quotient in degree one. Write $C_f$ for the fibre of global cochains plus these subcomplexes mapping to local cochains by the difference of restrictions.

For $U$ over $F$ the only possible nonzero cohomology groups are $P_F$ in degree one and $Y_F$ in degree two. Indeed $W,W'$ have no global invariants over $F$, since any nonzero invariant on a first layer would give one over $K$ by the fixed vector property for $p$-groups. Apply compact support duality for degree three. The same statements hold for $U_psi$ over $K$ using its first layer and that of its integral Tate dual. The trace-dual lattice of $OO$ is free of rank one over $OO$.

#note[The groups $P$ are torsion free. There is an exact sequence
$ 0 -> P_F ⊗ Q_p\/Z_p -> DD(F) -> (Y_F)_tor -> 0. $
There is the analogous sequence for a twist. The two outside terms identify the maximal divisible subgroup and the reduced quotient.]

Indeed derived reduction modulo $p^j$ has local degree zero unchanged from finite coefficients and degree one the image of the chosen local condition, by saturation and inclusion of all torsion. The coefficient sequence gives outer terms $P_F\/p^j$ and $Y_F [p^j]$. Take the direct limit, with multiplication by $p$ on the left and inclusions on the right. See #link(gen+"#page=13")[the descent draft, pages 13–14] for the argument and the dual identification $Y_F^∨=H_f^1(F,W')$ with Pontryagin duality.

By #link(bel+"#page=31")[Greenberg–Wiles] and #link(bk+"#page=22")[local orthogonality], $rank_(OO) P_psi-rank_(OO) Y_psi=delta$. The local excess over invariants is the tangent dimension at $p$, zero at the other finite places. All archimedean places split. In particular $0<=delta<=s$, using injectivity of the real Betti map to the tangent quotient by the Hodge types $(0,-2),(-1,-1),(-2,0)$. By page 6 and divisibility of the left term above, $s=rank_(OO) P_psi+dim_(ff_p) Y_psi [lambda]$. Thus if $s=delta$, $P_psi$ is free of rank $delta$ and $Y_psi=0$ for every orbit.

#pagebreak()

#head[08   /   INTEGRAL FOURIER MAP][Comparing the full determinants]
For $H=Gal(F\/K)$ put $A=Z_p [H]$. Choose one representative per $p$-adic character orbit and consider the injection
$ Phi:A -> A'=⨁_psi OO_psi, quad [g] mapsto (psi(g))_psi. $
It is an isomorphism rationally. Write $h=length coker Phi$. Tensor with $U$ with diagonal Galois action and compare the complexes of page 7. By Shapiro the source computes the groups upstairs, with inverted $H$-action when using the unit coordinate. The local conditions match by rational Shapiro and saturation. At $S$ this is a split sum. Elsewhere the rational finite groups on both sides are zero by purity or nontrivial inertia. The maps preserve the local subcomplexes.

#sub[Computing an alternating length]
Use the alternating sum $chi$ of lengths of cohomology of the comparison cone, target minus source. For compact supports $chi=0$. Indeed the finite coefficient cokernel has length $d h$. At infinity and above $p$ it uses a trivial multiplicity module of length $h$ tensored with $U$. Write $b=sum_(v ∣ infinity) dim V^(G_v)$. The #link(milne+"#page=75")[global Euler characteristic] is $h(b-d[K:Q])$. Local characteristics above $p$ sum to $-h d[K:Q]$, those at infinity to $h b$ and the remaining ones vanish.

At $S$ the maps on finite local conditions act by $Phi$ on copies of a single complex. Elementary divisors show that the cone characteristic is $h$ times its Euler rank, also for torsion cohomology. The sum is $h(b-(d-1)[K:Q])=-h delta$.

#note[At $v in R$ there are $(num H)\/p^(b_v)$ places upstairs and the same number of individual characters trivial on inertia. Each such character is trivial locally. Over each upstairs place the unramified representation has the same Frobenius and the same degree-one torsion as downstairs. Thus these terms cancel, counting coefficient degrees. All remaining terms are the lengths on page 5, in degree one.]

This calculation uses the compact support triangle with the local finite subcomplexes. It does not require those subcomplexes to be perfect over $A$. All lengths are over $Z_p$.

#pagebreak()

#head[09   /   COUNTING THE CHARACTERS][A local sum independent of the exponent]
Fix a place with inertia image of order $p^b$. At each order of restriction $p^l$, $1<=l<=b$, there are
$ (num H)/p^b dot φ(p^l) $
individual characters, since every character of a subgroup of a finite abelian group extends. Here $φ$ denotes Euler's totient. A character of order $p^c$ belongs to an orbit of size $φ(p^c)$. Its orbit contributes length $d p^(c-l)$ at this place by page 5. Per individual character the weight is therefore $d\/φ(p^l)$. The total length over ramified orbits is $d b (num H)\/p^b$.

#note[Define $B_H=d sum_(v in R) b_v (num H)\/p^(b_v)$. The comparison cone for $C_f$ has
$ chi=-h delta-B_H. $
This identity does not require $s=delta$.]

#sub[Impose the equality of residual dimensions]
Suppose now $s=delta$. Rational Fourier decomposition and page 7 imply that $Y_F$ is finite and $P_F$ has $Z_p$-rank $(num H) delta$. Let $i_F$ denote the length of the cokernel of the injective map
$ P_F^iota -> ⨁_psi P_psi. $
The comparison cone has only degree one, an extension of $Y_F$ by this cokernel. Indeed the target has zero degree two, while the degree-one map is rationally invertible between torsion-free modules. Consequently
$ i_F+length DD(F)_red=h delta+B_H. $

#sub[The rank-zero conclusion]
When $s=0$, all degree-one lattices are zero. This proves Theorem A, including the trivial field and all intermediate fields. For positive $delta$ the equation alone does not say which part of the total index lies in the map on the free cohomology. We now extract exactly $h delta$ from that map before measuring any remaining defect.

#small[*Sign check.* A finite index in degree one and a finite group in degree two of the source both contribute negatively to the alternating length of this cone. Treating the latter as a group of the target would reverse the sign of the predicted Selmer order.]

#pagebreak()

#head[10   /   THE FREE INDEX][Integral coordinates for all the orbits at once]
Write $Gamma=G_(K,S union R)$. For $T_A=U ⊗ A$ with diagonal action, $T_A$ reduced modulo the maximal ideal of the local ring $A$ is $M$. There are finitely many elements of $Gamma$ such that simultaneous evaluation on them distinguishes all residual cocycles. Indeed $Z^1(Gamma,M)$ has finite dimension, and evaluation on all elements is injective. Choose this finite set and coordinates on $U$.

#sub[Removing the coboundaries]
The evaluation matrix of the coboundary operator on $T_A$ has a unit $d$-row minor because $M^Gamma=0$. Subtract the unique coboundary giving the same values in those rows. This is an $A$-linear operation and commutes with every specialization $A -> OO_psi$. The remaining evaluations modulo the maximal ideal now detect every residual cohomology class.

Choose $delta$ rows giving independent coordinates on the common subspace $DD(K)[p]$ of page 6. Call the resulting map on cohomology $j$. For every character, reduction of $P_psi$ modulo its uniformizer maps isomorphically to this subspace. Indeed the reduction in cohomology is injective since the integral finite condition is saturated. In discrete cohomology this reduction sends a lift $z$ to the image of $z\/lambda$, giving precisely the residual identification of pages 5–7.

#note[Thus the specialized map $P_psi -> OO_psi^delta$ is an isomorphism by Nakayama. Via Shapiro the map before specialization gives $j_F:P_F^iota -> A^delta$. It is rationally invertible by simultaneous specialization. The Fourier map on free cohomology in these coordinates is
$ P_F^iota ->^(j_F) A^delta ->^(Phi^delta) (A')^delta. $]

Hence $i_F=c_F+h delta$. Substitution on page 9 proves the length formula of Theorem B. The augmentation of $j_F$ is the corresponding coordinate isomorphism on $P_K$ after corestriction. This is the trivial component of Shapiro, with no division by $num H$. Since the maximal ideal of $A$ is generated by $p$ and the augmentation ideal, Nakayama over $A$ and over $Z_p$ proves the asserted test. #endproof

#pagebreak()

#head[11   /   TWO CYCLIC FACTORS][Lifting the inertia values at every prime]
Suppose $s=0$. Take two blocks with $r_1,r_2>=2$ and use the full product $G=C_1 times C_2$ of page 3. Let $K_j$ be the cyclic field of degree $n_j$ and $L=K_1 K_2$. The degrees may be different.

#note[*Theorem C.* As a $G$-module with the natural action,
$ DD(L) ≃ ((Z\/n_1)[C_2])^(d r_1) ⊕ ((Z\/n_2)[C_1])^(d r_2). $
The missing factor acts trivially in each summand.]

#sub[Which dual classes can obstruct the lift?]
For $i!=j$ all primes in block $i$ split completely in $K_j$. By pages 7 and 9, $H_f^1(K_j,W')$ is the dual of $Y_(K_j)$, of order $n_j^(d r_j)$. All of it is obtained by restricting the $y$-classes of block $j$ from page 3 and then mapping to $W'$. Indeed they are zero at $S$ and unramified everywhere else after restriction. Unramified discrete classes there are images of unramified rational classes by right exactness of Frobenius coinvariants. The classes are independent by their inertia values downstairs and injectivity of restriction for $W'$ since $W'^(G_(K_j))=0$.

Consequently $H_f^1(K_j,W')[n_i]$, viewed in $H^1(K_j,M'_(n_i))$, is locally zero in these finite coefficients at every prime over block $i$. For $n_i<n_j$ reduce $[u]_(n_j)$ to $[u]_(n_i)$, corresponding to multiplication by $n_j\/n_i$ in $W'$. For $n_i>=n_j$ include it as $[(n_i\/n_j)u]_(n_i)$. In either case local vanishing follows from page 3. The finite lifts are unique globally since there are no global discrete invariants.

#small[*Finite orthogonality.* On $M_m$ use the image of the integral finite condition. Its orthogonal condition on $M'_m$ is the inverse image of the discrete finite condition on $W'$, by functoriality of local Tate duality and rational orthogonality. Indeed the annihilator of the saturated integral condition in discrete cohomology is the image of the rational orthogonal space, by lifting functionals on the free quotient. At good places away from $p$ these conditions are unramified on finite coefficients.]

#pagebreak()

#head[12   /   THE MODULE STRUCTURE][Why the two images are independent]
Apply finite Poitou–Tate over $K_j$ with $M_(n_i)$, relaxing the unramified condition at all primes over block $i$. The obstruction to prescribing all inertia values is the localization of the dual finite Selmer group at those primes. This group identifies with $H_f^1(K_j,W')[n_i]$ by page 11 and the absence of global invariants. Its localization is zero. Thus every tuple is realized subject to the integral image conditions everywhere else.

#sub[Equivariant lifts]
For each place in block $i$ choose one prime over it in $K_j$. Lift basis values at that prime with zero inertia at all other primes of this block above $K$. Translate by $C_j$ and extend linearly. This gives a section from $((Z\/n_i)[C_j])^(d r_i)$ because the primes are freely permuted. Transport the inertia coordinates and the coefficient bases along with the prime. Restrict the resulting classes to $L$ and map them to $W$.

The classes now satisfy all local conditions. At the relaxed primes the inertia values die by total ramification of index $n_i$. At other primes restriction preserves the finite condition. The map is injective since the classes over $K_j$ are detected by inertia and restriction in $W$ is injective. Its image $B_i$ is fixed by $C_i$ because it comes from $K_j$.

#note[*Independence.* If $B_1 inter B_2$ were nonzero it would contain a nonzero $G$-fixed element. Each $B_i^G$ is generated by sums of translates of its chosen lifts. These are restrictions of corestrictions from $K_j$ to $K$. Downstairs the corestricted classes have arbitrary independent inertia values in block $i$ and zero inertia values in the other block.]

In fact at a split prime the corestriction is a sum of local maps, with just the single prescribed term, so no degree multiplier occurs. At the other block the original classes are unramified and corestriction preserves this condition by the inertia double coset formula. Since restriction from $K$ to $L$ is injective on $H^1(K,W)$, the two fixed images intersect trivially. The product of the orders of $B_1,B_2$ is already the entire order from Theorem A. This proves Theorem C. #endproof

#small[No assertion about the full module structure for three or more factors follows from the order calculation alone.]

#pagebreak()

#head[13   /   BEYOND CM][A Kummer surface of Picard rank nineteen]
Take $E=X_0 (11)$ with #link("https://www.lmfdb.org/EllipticCurve/Q/11a1")[equation]
$ y^2+y=x^3-x^2-10x-20, quad X=Km(E times E) " over " Q. $
Multiplicative reduction at eleven excludes CM. Since $End(overline(E))=Z$, the product has geometric Picard rank three. The two factors, the diagonal and sixteen exceptional curves span the rational Néron–Severi space of the Kummer surface. We have $d=3$. At odd $p$ the double cover from the blowup and the symmetric projector split integrally, as the product divisor lattice has discriminant of absolute value two. Künneth identifies $U$ with $Sym^2 T_p E$, the twist by one of the trace-free adjoint lattice. Its Tate dual is the untwisted adjoint by the trace pairing.

#sub[The hypotheses for every prime at least thirteen]
By #link(serre+"#page=51")[Serre, §5.5.2] the image on $E[p]$ is $GL_2 (ff_p)$ for these primes. The symmetric square is irreducible on $SL_2 (ff_p)$ by the three distinct diagonal weights and the two unipotent subgroups. In particular the residual exclusions hold, and $p-1>6$. The image over $Q(mu_p)$ contains $SL_2$, giving absolute irreducibility over the quadratic subfield as well.

Apply #link(dfg+"#page=61")[Diamond–Flach–Guo, Theorem 3.7] with $Sigma=emptyset$. The discriminant $-11^5$ gives nontrivial residual transvection inertia at eleven and minimal ramification by Tate uniformization. Thus $p$ lies outside the exceptional set (31). For the lattice comparison, absolute residual irreducibility makes every stable lattice in the two-dimensional representation homothetic, by reduction and Nakayama. Its endomorphism lattice is unchanged. The weight-two parabolic lattice at level eleven is the full eigenform lattice as the cusp space has dimension one. Its pairing is perfect by #link(dfg+"#page=19")[Lemma 1.2 and §§1.5–1.7], using $U_1 (11)$ of index ten in $U_0 (11)$ and the integral Fricke isomorphism. Thus the congruence ideal is a unit and the relaxed adjoint Selmer group is zero. It contains the discrete finite adjoint Selmer group by §2.1. Now #link(dfg+"#page=46")[Theorem 2.7 and (55)–(56)] give $DD(Q)=0$ by duality.

#note[For $p=13$, two blocks of two places each and $C_1=C_2=Z\/13$, Theorem C gives order $13^156$. The two coordinate fields have orders $13^6$ each. Each of the twelve other degree-thirteen fields has order $13^12$. These are arithmetic computations only.]

#pagebreak()

#head[14   /   A SPECIAL VALUE][A seven-part in every intermediate field]
Take $K=Q$, $p=7$, $X:w^2=3(x^6+y^6)-z^6$. Let $T$ be its untwisted transcendental plane. Here $d=2$ and all the hypotheses of Theorem A hold by #link(cy+"#page=15")[the cyclic descent draft, pages 15–17]. That computation uses the two residual CM characters over $Q(sqrt(-3))$, a ray class calculation and the unit in a sextic field. It is independent of the special-value comparison.

Require two, three and seven to split, avoid the primes up to $3N+1$ with $N$ as on page 3, and include $Q(sqrt(-3))$ in the auxiliary splitting field. Then all the selected places are one modulo three. Every intermediate field $F$ is totally real abelian and satisfies the hypotheses of #link(ab+"#page=1")[Theorem A of the companion diagonal comparison]. Use the full finite Euler products. Put $m=[F:Q]$.

#note[*Using the companion global comparison,* the rational ratio satisfies
$ v_7 ((Lv_F (T,2))/(Lv_Q (T,2)^m))=2 sum_(v in R) b_v m/7^(b_v). $
Indeed that comparison gives the quotient of full Selmer orders divided by $Delta_F^(3\/2)$, where $Delta_F$ is the discriminant. The discriminant is a square by odd Galois degree and a unit at seven. The base seven-part is trivial.]

#sub[Two types of inertia in one character]
Take $C_1=Z\/49$, $C_2=Z\/7$ and two primes in each block. The full group has order $343$. The seven-primary Selmer group over the top field is
$ (Z\/49)^28 ⊕ (Z\/7)^196 $
by Theorem C. Its length is $252$. A cyclic quotient of order $49$ taking the second generator to seven times the image of the first has length $36$. The order-$49$ characters see only order-seven inertia in the second block. At each such place this orbit contributes fourteen, and the order-seven orbit is unramified there. The two first-block places each contribute four.

#small[Thus the latter ratio has valuation $36$. The statement gives an infinite collection by prescribed local conditions. No conductors have been enumerated. The analytic implication depends on the companion proof draft. The present calculation supplies its seven-primary arithmetic input.]

#pagebreak()

#head[15   /   REFERENCES][Scope and verification]
#sub[Arithmetic inputs]
J. S. Milne, #link(milne)[_Arithmetic Duality Theorems_], I.2, I.4 and I.5. See also M. F. Lim, #link("https://arxiv.org/pdf/1104.1484#page=32")[_Poitou–Tate duality over extensions of global fields_], Theorem 4.2.6.

S. Bloch and K. Kato, #link(bk+"#page=22")[_L-functions and Tamagawa numbers of motives_], Proposition 3.8 and Corollary 3.8.4. J. Bellaïche, #link(bel+"#page=31")[_An introduction to the conjecture of Bloch and Kato_], Theorem 2.2.

F. Diamond, M. Flach and L. Guo, #link(dfg)[_The Tamagawa number conjecture of adjoint motives of modular forms_], Ann. Sci. ENS 37 (2004), 663–727. J.-P. Serre, #link(serre)[_Propriétés galoisiennes des points d’ordre fini des courbes elliptiques_], Invent. Math. 15 (1972), 259–331, p. 309.

#sub[Related arguments]
For local conditions and cyclic twists see B. Mazur and K. Rubin, #link("https://arxiv.org/pdf/1503.04642#page=16")[_Diophantine stability_], Proposition 7.8 and §9. For a different approach to growth see Y. Ouyang and J. Xie, #link("https://doi.org/10.1112/S0010437X22007734")[_The growth of Tate–Shafarevich groups in cyclic extensions_].

The proof uses the integral conditions in #link(gen)[_Cyclic descent for the transcendental representation of a K3 surface_] and develops the prime construction in #link(cy)[_Integral cyclic descent and character twists of K3 surfaces_]. The partial inertia calculation, the simultaneous integral coordinates and the lift over the opposite cyclic field are given here. The only use of #link(ab)[_Exact leading terms of diagonal K3 surfaces over real abelian fields_] is on page 14.

#note[*Reproducibility.* Run #raw("python verify_inertia_orders.py") with Python 3.9 or later. It tests 833 possible inertia generators in nine groups, computes seven integral Fourier determinants independently of the discriminant calculation and checks both numerical examples. It does not compute global Selmer groups independently.]

#small[*Status.* Research draft for independent review. There is no priority claim. A leading coefficient formula for a general K3 surface still requires a real regulator and an integral comparison with the analytic value. A bound for a free index alone cannot supply either.]