// Typst 0.15. Self-contained. Compile with typst compile K3-NormIndex.typ
#set document(title:"A norm index over two cyclic extensions",author:"Research note",keywords:("K3 surfaces","Galois cohomology","Selmer groups","Poitou–Tate duality"))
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
 K3 surfaces #h(4pt) / #h(4pt) Two cyclic factors and a norm index #h(1fr)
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

#let ma="https://github.com/huiminZheng-collab/K3-BSD/blob/43d19725e61900b4ca41aaf1cb31fca0755459d0/K3-InertiaOrders.pdf"
#let Ann=math.op("Ann")

#tag[01   /   WORKING ADDENDUM   •   POSITIVE RANK]
#v(6pt)
#text(size:22pt,weight:"bold")[A norm index over two cyclic extensions]
#v(6pt)
#lead[Computing the free defect over a proper subfield]
#v(8pt)
Use the notation, residual exclusions and construction of #link(ma)[_Selmer orders in abelian extensions of K3 surfaces_], hereafter [I]. Take $s=delta$ without assuming $delta=0$. Let $K_i\/K$ be the two cyclic fields in the construction, $C_i=Gal(K_i\/K)$ of order $n_i=p^(a_i)$, $i=1,2$. Write $R_i$ for its block of $r_i$ totally ramified primes and $L=K_1 K_2$. Each block splits in the other field. Write $P_F=H^1_f (F,U)$ for the saturated integral Selmer group. Use $DD(F)$ and $DD'(F)$ for the discrete groups on $W$ and its companion $W'$.

Choose the second block after the first. In addition to [I], require every prime of $R_2$ to split in an auxiliary field killing the localizations of $DD(K_1)[n_2]$ in finite coefficients. This is possible by page 2 below. For $w$ above $R_1$ in $K_2$ define
$ ell : P_(K_2) -> B=⨁_(w ∣ R_1) H^1_ur (K_(2,w),M_(n_1)) $
by reduction and localization. Here $M_m=U\/m$, $M'_m=U'\/m$ and $B ≃ (Z\/n_1)^(d r_1 n_2)$.

#note[*Proposition.* The index $c_L$ in Theorem B of [I] satisfies
$ c_L=length im ell, quad cor_(L\/K_2) P_L=ker ell. $
Use compatible evaluation coordinates as on page 3. With $A=Z_p [C_1 times C_2]$ and $A_2=Z_p [C_2]$, the image of $P_L^iota$ in $A^delta$ is precisely the inverse image of $j_(K_2)(ker ell)$ under the projection to $A_2^delta$. Consequently
$ length DD(L)_red=d(a_1 r_1 n_2+a_2 r_2 n_1)-length im ell. $]

The same map computes the group up to abstract isomorphism,
$ DD(L)_red ≃ (Z\/n_2)^(d r_2 n_1) ⊕ (B\/im ell). $
Page 4 gives the proof. Pages 5–6 give the best possible integral index of a single orbit in the rank-one case of degree $p^2$. Page 7 explains the conditional special-value interpretation. This is a research draft for review.

#pagebreak()

#head[02   /   DESCENT][What is known over the two cyclic fields?]
Write $t_i=d a_i r_i$ and $B_L=t_1 n_2+t_2 n_1$. By [I], pages 7–10, for every intermediate field $F$ the group $DD'(F)$ is finite and has the same order as $DD(F)_red$. Indeed $Y_F$ is finite and Pontryagin dual to $DD'(F)$. Also $DD'(K)=0$. All discrete global invariants vanish on both sides.

#sub[Generators of the finite groups]
For each $i$ the $y$-classes of [I], page 3, restricted from $K$ to $K_i$ give an injection of $(M'_(n_i))^(r_i)$ into $DD'(K_i)$. The proof on page 11 of [I] needs only the prescribed inertia values, the local zero conditions at $S$ and the vanishing of global invariants for this injection. By Theorem B the upper bound on the length is already $t_i$. Thus $c_(K_i)=0$, $j_(K_i)$ is an isomorphism and these classes exhaust $DD'(K_i)$.

On the original side the $x$-classes give a subgroup of $DD(K_i)$ of the same order, with zero intersection with the divisible subgroup. To see the latter, $P_(K_i)$ is free over $Z_p [C_i]$ by the preceding equality. Hence
$ (DD(K_i)_divi)^(C_i)=res DD(K)_divi. $
In fact restriction identifies $P_K$ with the invariant lattice by inflation–restriction and the local conditions. At $S$ the places split and elsewhere the rational condition is unramified, detected on a finite-index subgroup of inertia. Taking invariants commutes with tensoring this regular lattice by $Q_p\/Z_p$, by the sum of the regular basis vectors as generator of the fixed lattice. The $x$-classes are fixed and their downstairs inertia distinguishes them from restrictions. This proves the assertion, so they complement the entire divisible group by the length count.

#note[The finite lifts of $DD(K_1)[n_2]$ are unique globally and unramified outside $S$ over $K_1$. Take the normal closure over $K$ of a common splitting field of the coefficients and cocycles. This field is unramified outside $S union R_1$. It is an allowed enlargement of $E$ when choosing the second block in [I].]

Similarly the finite lifts of the $x$-summand over $K_2$ are zero at $R_1$, by the local zero condition in the construction, using the layer maps in [I], page 11.

#pagebreak()

#head[03   /   THE TWO BOUNDS][Inertia, localization and corestriction]
Take $i!=j$. At all places of $K_j$ over $R_i$, relax the finite conditions on $M'_(n_i)$ defined by the images of the saturated integral subgroups for $U'$. By #link(milne+"#page=65")[finite Poitou–Tate] as in [I], pages 11–12, the attainable inertia tuples are exactly the annihilator of the localization of $DD(K_j)[n_i]$ under the perfect local pairings of inertia quotients with unramified groups. This uses the inverse image from $W$ on the dual side, by local Tate duality. Write $e_i$ for the length of the localization image. Page 2 gives
$ e_2=0, quad e_1=length im ell. $
Indeed the entire $n_1$-torsion in the divisible summand over $K_2$ comes from $P_(K_2)\/n_1$ since the discrete global invariants vanish. The complementary summand localizes to zero in finite coefficients.

#sub[Lower bound for the dual group]
In $DD'(L)^(C_i)$ we have restrictions from $DD'(K_j)$ and the images of the relaxed classes. The latter belong to this group because their inertia values die after restriction. Modulo the former they contribute length $n_j t_i-e_i$. Indeed restriction on $H^1(K_j,W')$ is injective, the prescribed inertia embeds in the discrete group of inertia homomorphisms, and zero inertia is the unrelaxed condition. Moreover
$ length DD'(L)^(C_1 times C_2) <= t_1+t_2. $
Every fixed class descends uniquely on $W'$ to $K$. It satisfies the base conditions at $S$ since these places split and is unramified outside $S union R_1 union R_2$. Its inertia values in block $i$ lie in $M'_(n_i)$ and jointly detect it since $DD'(K)=0$. Adding the two fixed subgroups and subtracting their intersection gives
$ length DD'(L) >= B_L-e_1, quad c_L<=e_1. $

#sub[The opposite bound]
At the first block, restriction is an isomorphism on unramified integral degree one, since Frobenius is unchanged. Corestriction is therefore multiplication by $n_1$ under these identifications. Thus $cor_(L\/K_2) P_L subset ker ell$. Choose the evaluations in [I], page 10, once over $A$ and reduce the same rows to $A_2$. Shapiro identifies projection with corestriction. Hence the image lattice is contained in the proposed inverse image, of index exponent $e_1$ since $j_(K_2)$ is an isomorphism. This gives $c_L>=e_1$, and equality proves both claims. #endproof

#pagebreak()

#head[04   /   FINITE STRUCTURE][Lifting the elementary divisors]
We compute the abstract group on page 1 by first computing its Pontryagin dual $DD'(L)$. Lift the inertia data in block two over $K_1$ as on page 3. There is no obstruction since $e_2=0$. For each place choose one prime in $K_1$, lift basis data at that prime with zero values at the other primes and translate by $C_1$. Restriction to $L$ gives an embedded module
$ D_2 ≃ ((Z\/n_2)[C_1])^(d r_2) subset DD'(L)^(C_2). $
Detection uses inertia before restriction. Its $C_1$-fixed subgroup is exactly $res DD'(K_2)$. Indeed sums of translates come from corestrictions to $K$. There the only possible ramification outside $S$ is in block two. The finite conditions at $S$ are preserved under corestriction. Restriction to $K_2$ therefore gives finite classes. Equality follows since both groups have length $t_2$.

#sub[Using the exact order in block one]
For block one over $K_2$ the attainable tuples form the annihilator $D$ of $im ell$, hence are dual to $B\/im ell$. A tuple of order $m ∣ n_1$ can be lifted using $M'_m$. To see this, its pairing at level $n_1$ factors through reduction on the opposite side to $M_m$. The localized group at level $m$ is exactly the reduction of the localized group at level $n_1$. Indeed the divisible part is supplied by the same $P_(K_2)$ and the complementary $x$-classes vanish locally at both levels. Apply finite Poitou–Tate at $m$.

Choose elementary divisor generators of $D$. Lift each at its own order and restrict to $L$. Their span $D_1$ is fixed by $C_1$ and maps isomorphically to the tuple group by inertia before restriction. In particular it has zero intersection with $res DD'(K_2)$.

#note[It follows that $D_1 inter D_2=0$, since any common element belongs to $D_2^(C_1)$. The lengths add to $B_L-e_1$ by page 3. This proves the abstract decomposition by duality. A splitting compatible with both group actions is not asserted.]

In particular the exponent divides $max(n_1,n_2)$, and the reduced group is elementary abelian for $n_1=n_2=p$ in every rank covered here.

#pagebreak()

#head[05   /   ONE REGULATOR COLUMN][An elementary divisor test]
Take $delta=s=1$ and $n_1=n_2=p$. Suppose the other hypotheses of page 1 hold. Choose a generator $sigma$ of $C_2$, write $u=sigma-1$ and take an integral $Z_p [C_2]$-basis element $z$ of $P_(K_2)$. Via transported coordinates over the split primes of the first block, $ell(z)$ is a column of $d r_1$ polynomials in
$ R=ff_p [C_2]=ff_p [u]\/(u^p). $
Use the natural action on these coordinates. The inversion in [I] is immaterial for powers of the augmentation ideal since $sigma^(-1)-1$ is a unit times $u$.

#note[Let $k$ be the smallest $u$-adic order of any entry, taking the order of zero to be $p$. Then
$ 1<=k<=p, quad c_L=p-k, quad
 length DD(L)_red=d p (r_1+r_2)-(p-k). $
In particular the error in replacing the length by the full inertia sum is at most $p-1$, independently of the number of places.]

Indeed $sum_(g in C_2) g z$ is a restriction from $P_K$. Its reduction vanishes at the first block, since the auxiliary field kills the base finite classes. The norm in $R$ is $u^(p-1)$, so all entries are in $(u)$. A column with minimum order $k$ has annihilator $(u^(p-k))$ and image of dimension $p-k$. Apply page 3.

#sub[More than one column]
For any $n_1,n_2$ the norm submodule of $(Z\/n_1)[C_2]^delta$ has length $a_1 delta$ and maps to zero by the same argument. Hence
$ c_L<=a_1 delta(n_2-1). $
For $n_1=p$ one may use the Smith form of the localization matrix over $ff_p [u]\/(u^(n_2))$. With $delta$ diagonal orders $k_j$ and zeros padded with order $n_2$, the same norm argument gives
$ 1<=k_j<=n_2, quad c_L=sum_j (n_2-k_j). $
Indeed the norm is $u^(n_2-1)$ and elementary row and column operations preserve the property of being killed by this element. The image of multiplication by $u^(k_j)$ has the indicated dimension.

#small[*Limits.* The formula uses a basis of an integral Selmer group over the second cyclic field. It neither constructs the basis geometrically nor proves that any nonzero defect occurs.]

#pagebreak()

#head[06   /   AN ORBIT OF CLASSES][The least possible index of a single orbit]
Keep the rank-one hypotheses of page 5 and put $c=c_L$. Take $sigma_i$ generating $C_i$, $u_i=sigma_i-1$ and $A=Z_p [C_1 times C_2]$. By pages 1–5 and the description of the annihilator in $R$,
$ j_L (P_L^iota)=J, quad J=(p,u_1,u_2^c) subset A. $
This description is independent of the basis over $A_2$ since a different generator changes the coordinates by a unit. If $c=0$ a single orbit generates $P_L$. If $c>0$, the possible corestrictions down to $K$ give exactly $p P_K$ by augmentation.

#note[*Integral orbit minimum.* For $c>0$, among $z in P_L$ whose conjugates span over $Q_p$,
$ min_z length(P_L\/A z)=1+p+max(2,c)-c. $]

Indeed take $x=j_L (z) in J$. The length of $A\/A x$ is the valuation of the determinant of multiplication by $x$. Rationally the regular representation consists of the trivial component and $p+1$ fields $Q_p (zeta_p)$ indexed by projective lines of characters. Every nontrivial component contributes the valuation for $lambda=zeta_p-1$ since the residue degree is one. Subtract $length(A\/J)=c$ to obtain the desired index.

The trivial component contributes at least one. Each of the $p$ lines nontrivial on the first generator contributes at least one. The remaining line contributes at least $c$ since $c<=p-1$. If $c=1$ one extra unit of length is necessary. Modulo $lambda^2$ the nontrivial character values are $lambda$ times a linear form in the two character coordinates, since $p>=7$. This form vanishes on at least one projective line.

#sub[Attaining all the lower bounds together]
Put $b=max(2,c)$ and take $x=p+u_1+a u_2^b$ with $a=1$ if $b<p-1$ and $a=2$ otherwise. This element belongs to $J$. On the $p$ lines the first-order term is nonzero. On the remaining line use the representative sending $sigma_2$ to $zeta_p$. For $b=p-1$, the identity $p\/lambda^(p-1) equiv -1 mod lambda$ from the cyclotomic polynomial prevents cancellation. The valuation on that line is exactly $b$ and the trivial value is $p$. This proves the minimum. #endproof

#pagebreak()

#head[07   /   APPLICATION TO THE FORMULA][How the two integral corrections cancel]
Return to any abelian extension $F\/K$ of [I], Theorem B, under $s=delta$. Write $H=Gal(F\/K)$, $m=num H$ and $A=Z_p [H]$. Let $Z_F subset P_F$ be any full $Z_p$-sublattice. The notation $Z_F^iota$ means this same lattice in $P_F^iota$, with no stability requirement. Define the marked integral contribution
$ E_F (Z_F)=length DD(F)_red - length(P_F\/Z_F). $
The sign comes from the inverse exterior power of the degree-one marks. The integral determinant of the finite complex has exponent $-length Y_F$ relative to the free degree-one inverse wedge, by a two-term resolution in degrees one and two. The marks have exponent $-length(P_F\/Z_F)$ in that basis.

#note[*Exact arithmetic identity.* For $B_H$ as on page 9 of [I],
$ E_F (Z_F) = B_H-length(A^delta \/j_F (Z_F^iota)). $
Indeed the first term in the definition is $B_H-c_F$ while the second is $length(A^delta \/j_F (Z_F^iota))-c_F$. This argument does not require $c_F=0$.]

For the two factors of page 6, if $c>0$ the largest possible value of $E_L (A z)$ for one orbit is $B_L-1-p-max(2,c)$. This optimizes over integral Selmer elements only. It does not assert that the optimum is achieved by a motivic class.

#sub[Conditional analytic interpretation]
Suppose motivic classes give the required real bases and their $p$-adic images form integral bases of $Z_F$ and $Z_K$. Write $D_F$ for the absolute real determinant of the Betti plus columns completed by these real regulator columns, in a rational basis of the tangent space. Here $T$ denotes the untwisted transcendental part. Use a basis over $K$ expanded by integral field bases for both fields, and compatible integral Betti bases. Assume regular nonzero values at two with all finite factors included. The relative scalar determinant prediction at $p$ reads
$ v_p ((Lv_F (T,2)\/D_F) / (Lv_K (T,2)\/D_K)^m) = E_F (Z_F)-m E_K (Z_K), $
where rationality of the argument is also required. The places over $p$, the bad places and infinity split. At other places the representation is unramified and the local torsion length cancels the Euler valuation by purity and elementary divisors. Global torsion invariants vanish on both sides. This specifies the remaining analytic comparison, without claiming it.