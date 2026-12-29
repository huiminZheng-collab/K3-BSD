// Typst 0.15. Self-contained. Compile with typst compile K3-SpinContent.typ
#set document(title:"Artin–Tate and the content of a Kuga–Satake endomorphism",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#22634C")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Artin–Tate and a Kuga–Satake endomorphism #h(1fr)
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

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(7pt)
#text(size:24pt,weight:"bold")[Artin–Tate and the content of a #linebreak() Kuga–Satake endomorphism]
#v(7pt)
#tops[Extracting a primitive integral operator from Frobenius]
#v(6pt)
Let $X$ be a polarized K3 surface over a number field. For its transcendental rational Hodge structure $T$ in $H^2 (1)$ assume
$ E=End_Hd (T) " is totally real", quad d=[E:Q], quad dim_E T=2n+1>=3. $
Put $h=n d$. We pass once to a finite extension $J$ and fix a Kuga–Satake variety $A$ with the lattice of §2. For a good place $w$ write $k_w$ for the residue field, $q$ for its size and
$ Delta_w=abs(disc NS(X_w)), quad B_w=abs(Br(X_w)). $
Both groups refer to the surface over $k_w$. The content of an element of a free abelian group is the largest positive integer dividing it, for a nonzero element.

#note[*Theorem A.* At a set of places of $J$ of natural density one, the parity sum $R_w$ of the distinct Frobenius eigenvalues, interpreted by interpolation as in §3, lies in $cal(E)_w=End_(k_w)(A_w)$ and satisfies
$ cont_(cal(E)_w)(R_w)^2=B_w. $
Writing $s_w=R_w\/sqrt(B_w)$, we have
$ s_w^2=(-1)^h Delta_w dot idn, quad s_w^dagger=(-1)^h s_w, quad cal(E)_w ∩ Q[s_w]=Z[s_w]. $]

The equality of contents includes 2 and the residue characteristic. It depends on the chosen integral model in the isogeny class. The numerical special value comes from the classical Artin–Tate formula. The proof identifies its two factors separately in an endomorphism ring. Theorems B and C compute the density for primitive residue lifting when $E=Q$ and the distribution of the primary Brauer groups for all $E$ above, outside finitely many coefficient primes. The global lifting problem remains open here.

#pagebreak()

#head[02   /   FIXED DATA][An integral Kuga–Satake realization]
#set text(size:11.88pt)
Let $L=H^2 (X(cc),Z(1))$ with its unimodular intersection form, $N=NS(Xb) subset L$, $Tlat=N^perp$ and $P_Z$ the orthogonal complement of the polarization. Put $P=P_Z ⊗ Q$, $T=Tlat ⊗ Q$ and $C=C^+(P)$ with $x^2=(x,x)$. A scalar change of pairing identifies the even algebras by rescaling products of $2j$ vectors by the corresponding $j$th power in the appropriate direction. We fix the intersection pairing for all lattice constructions.

Use the unital realization of Deligne’s Kuga–Satake construction, with $H=H^1 (A(cc),Q)$ and $C ↪ End H$ a Hodge algebra embedding compatible with all étale actions after finite extension. See #link(sz+"#page=16")[Skorobogatov–Zarhin, proof of Lemma 4.3] and #link(spref+"#page=3")[SpinResidues, §3]. Since $dim P=21$, $C$ is central simple. A finite direct sum of copies of $H$ is a free left $C$-module by the classification of modules over a simple Artinian algebra. Take this power of $A$ once and for all.

#note[Choose the integral first cohomology lattice to be a sum of left regular modules $C^+(P_Z)^r$ under a fixed $C$-linear isomorphism $H ≅ C^r$.]

This is possible up to isogeny. Scale the desired lattice by an integer into the old lattice. Its dual is a finite over-lattice of homology, giving a finite subgroup of the complex abelian variety. Quotient by this subgroup and rescale the rational identification. The subgroup is defined over a finite extension since it consists of torsion points. These changes preserve the comparison maps rationally.

Take $J$ totally imaginary, large enough for these choices, for trivial action on $N$ and the commutant of $C$, and for the adelic openness of #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6] as in #OKR, §2. The further finite enlargement in §7 is understood throughout.

#pagebreak()

#head[03   /   THE SPECTRAL SUM][A rational polynomial in Frobenius]
#set text(size:11.97pt)
Let $pi_w$ denote the $q$-power Frobenius endomorphism of $A_w$. Write $Sigma$ for the distinct roots of its characteristic polynomial on first cohomology. Use places satisfying
$ abs(Sigma)=2^h, quad abs({alpha\/beta : alpha,beta in Sigma})=3^h. $
Here and below actions on cohomology are pullbacks, so they agree with geometric Frobenius. For $alpha,beta in Sigma$, define $s=dist(alpha,beta)$ by the rule that the ratio $alpha\/beta$ occurs exactly $2^(h-s)$ times among ordered pairs from $Sigma$. Define the polynomial $P_w$ of degree less than $2^h$ and the operator $R_w$ by
#note[$ P_w (alpha)=sum_(beta in Sigma) (-1)^(dist(alpha,beta)) beta, quad R_w=P_w (pi_w). $]
The ratio count is invariant under Galois permutations, so uniqueness of interpolation gives $P_w in Q[t]$. The notation $P_w$ here denotes an interpolation polynomial, separate from the K3 Weil polynomial.

#sub[Why the distance exists on a density-one set]
We recall the argument from #link(spref+"#page=12")[SpinResidues, §§12–14]. By Zarhin and the choice of $J$ the linear image on $T$ at any auxiliary prime is open in $G=Res_(E\/Q) SO_E (T)$, using the $E$-form with trace the given pairing. On $H$ the Galois operator $z$ is a spin similitude lifting the operator $g$ on $P$. Indeed it commutes with the commutant of $C$ and hence lies in $C^times$. Conjugation on $C$ comes from $g$. For the product $omega$ of an orthogonal basis of $P$, $x omega in C$ for $x in P$ and $omega$ is central in the full algebra. Since $g$ fixes $omega$, conjugating $x omega$ and cancelling $omega$ gives the assertion.

Frobenius on $H$ is semisimple by centrality of $pi_w$ in the semisimple algebra $cal(E)_w ⊗ Q$. So is $g$ by the embedding $x mapsto x omega$.

#pagebreak()

#head[04   /   THE SPIN REPRESENTATION][The highest term in the plane expansion]
#set text(size:11.82pt)
Over an algebraic closure write $T=⨁_i T_i$ along the $d$ embeddings of $E$. In a maximal torus there are $n$ orthogonal planes per block and one fixed line. Use orthonormal pairs $x_j,y_j$ on the $h$ planes. With $J_j=x_j y_j$, $iota^2=-1$ and $N_j=a_j^2+b_j^2 != 0$ we have
$ z=c product_(j=1)^h (a_j+b_j J_j), quad alpha_epsilon=c product_j (a_j+iota epsilon_j b_j), quad epsilon_j=±1. $
These lifts suffice since the kernel of the spin covering with similitudes is scalar. All signs occur since the products of distinct $J_j$ are independent Clifford monomials and the joint sign projectors are therefore nonzero.

The ratios are monomials with exponents $-1,0,1$ in the rotation eigenvalues $t_j=(a_j+iota b_j)\/(a_j-iota b_j)$. On the maximal torus of $G$ these coordinates vary independently. Coincidences of different monomials are a proper closed condition invariant under the Weyl group, hence closed on the torus quotient. Openness and finite Chebotarev approximation exclude this locus with density zero, as in #link(okref+"#page=7")[OddKernel, §7]. This proves the cardinalities in §3. They force the same distinctness in every such realization. A ratio changing $s$ signs has exactly $h-s$ free signs, proving the distance rule. In particular no $t_j$ equals $1$ or $-1$.

The product of opposite vertices is $c^2 product_j N_j=q$. Indeed division of either this product or $q$ by a vertex permutes the spectrum, the latter by polarization. A nontrivial scaling symmetry would give a nonidentity ratio of multiplicity $2^h$. Taking the signed sum in §3 now selects just the term containing every plane. On cohomology,
$ R_w^∗ = P_w (z)=2^h c (product_j b_j) J_1 ⋯ J_h. $
Here $∗$ means pullback. Opposite signs change this term by $(-1)^h$, giving the Rosati assertion since $pi_w^dagger=q pi_w^(-1)$.

#pagebreak()

#head[05   /   THE DISCRIMINANT][The moving subspace and its determinant]
#set text(size:12pt)
Fix a prime $p$ different from the residue characteristic. Use smooth proper base change and comparison to write $L_p=L ⊗ Z_p$ and put
$ M=L_p^(g=1), quad F=M^perp subset L_p. $
We use $g$ on the full twisted second cohomology. It fixes $N$ and has just one fixed direction on each $T_i$. By the Tate theorem for K3 surfaces over finite fields,
$ M=NS(X_w) ⊗ Z_p, quad rank M=rank N+d, quad rank F=2h. $
Indeed the geometric divisor lattice in cohomology is saturated by Kummer theory, since the Tate module of a torsion group is torsion free. The fixed geometric divisor classes descend by vanishing of the Brauer group of a finite field and $PI^0=0$. Rational Tate then gives integral equality. We omit residue characteristics at most 3 throughout.

Both $M$ and $F$ are primitive and nondegenerate. The map $L_p arrow.r M^∨$ is onto by unimodularity and primitivity. Its kernel is $F$, so
$ M^∨\/M ≅ L_p\/(M ⊕ F) ≅ F^∨\/F, quad v_p (disc F)=v_p (Delta_w). $
The middle quotient accounts for all lattice gluing, including at primes dividing the original discriminant. Moreover $F$ is saturated in $Tlat_p=Tlat ⊗ Z_p$ and in $P_Z ⊗ Z_p$.

#sub[The exterior norm]
The symbol map identifies the element on the last line of §4 with a vector $r$ on $det(F ⊗ Q_p)$, since the moving space is precisely the sum of the rotation planes. Give exterior powers the determinant pairing. Using $det(1-g)$ on one plane equal to $4 b_j^2\/N_j$, we obtain
$ (r,r)=4^h c^2 product_j b_j^2=q det(1-g∣ F ⊗ Q_p), quad (R_w^∗)^2=(-1)^h (r,r) dot idn. $
The sign comes from the $h$ commuting bivectors squaring to $-1$.

#pagebreak()

#head[06   /   ARTIN–TATE][Computing the exact divisibility]
#set text(size:12.05pt)
For our finite-field K3 surface the Artin–Tate formula is
#note[$ q det(1-g∣ F ⊗ Q_p)=Delta_w B_w. $]
See #link(ASref+"#page=6")[Auel–Shaikh, (2.2)]. In their normalization the polynomial is $q det(1-t g)$ on the full twisted cohomology. Removing the factors $1-t$ gives exactly this identity. In particular $B_w$ is finite. Its squareness is known, see also #link(ASref+"#page=8")[loc. cit., p. 8]. We write $b_w=sqrt(B_w)$.

Write $r=lambda eta$ for a generator $eta$ of $det F$ over $Z_p$. Section 5 gives
$ 2 v_p (lambda)=v_p (Delta_w B_w)-v_p ((eta,eta))=2 v_p (b_w). $
Thus $r\/b_w$ generates $det F$ and is primitive in $∧^(2h) Tlat_p$ as well as in $∧^(2h)(P_Z ⊗ Z_p)$. This holds even for $p=2$.

#sub[The integral symbol map]
To see what this means on $H$, let a vector $x$ act on the exterior algebra by wedge with $x$ plus contraction by $(x,-)$. Its square is $(x,x)$, so applying a Clifford element to $1$ gives the symbol map. In an ordered integral basis the products with strictly increasing indices span by the relations, and the resulting symbols have unit triangular transition matrix with respect to exterior monomials ordered by degree. This proves the integral isomorphism, also for the even part, without denominators. On pairwise orthogonal vectors the symbol is simply the wedge.

In the left regular lattice from §2, multiplication by an integral Clifford element is integral and evaluation on the unit detects divisibility. Consequently $s_w^∗$ preserves integral cohomology at $p$, and $1,s_w^∗$ remain linearly independent modulo $p$ by their different symbol degrees. No inversion of $2$ enters this conclusion.

#pagebreak()

#head[07   /   THE RESIDUE CHARACTERISTIC][A Hodge projector on the abelian variety]
#set text(size:11.88pt)
We now restrict to places $w$ of absolute degree one, unramified and outside a fixed finite set, so $q$ is prime and $J_w=Q_q$. These places still have natural density one among primes of $J$. We must prove integrality on crystalline cohomology. Integrality at the other primes alone would leave this question undecided.

On $End H$ project to $C$ using normalized trace on its commutant, then in the symbol decomposition keep exactly $∧^(2h) T$ with no primitive divisor factor, and reinclude. Denote this rational projector by $Pi$. It is a Hodge tensor. Indeed $C$ is a Hodge subalgebra and its commutant has type $(0,0)$, as follows from #link(spref+"#page=3")[SpinResidues, §3]. The exterior decomposition is equivariant for isometries and the splitting into divisors and $T$ respects Hodge structures. For a semisimple lift as in §4 the identity is
$ P_w (z)=2^h Pi(z) $
whenever its spectrum is the one in §3. In fact all terms in the plane expansion have smaller degree except the product of all bivectors.

#sub[Putting crystalline Frobenius in the same group]
The Mumford–Tate group $MT(H)$ is contained in the subgroup of $C^times$ of spin lifts of $G$ acting trivially on the primitive divisor block downstairs. To see this, use the Hodge homomorphism on $H$ and $P$ simultaneously. On $P$ its image lies in $G$ by Zarhin. On $H$ it commutes with the commutant and induces on $C$ the action from $P$. The argument with $x omega$ in §3 applies. This subgroup is defined over $Q$ and closed in $GL(H)$, so contains $MT(H)$.

Choose a finite list of rational Hodge tensors in mixed tensor powers of $H$ and its dual cutting out $MT(H)$ as joint stabilizer, and include $Pi$. This uses the tensor description of the Mumford–Tate group of a polarizable Hodge structure and Noetherianity.

#pagebreak()

#head[08   /   CRYSTALLINE COHOMOLOGY][Removing the last denominator]
#set text(size:11.83pt)
By the absolute Hodge and absolute Tate properties for abelian varieties, after a fixed finite enlargement of $J$ the de Rham tensors of §7 are defined over $J$ and fixed by crystalline Frobenius outside finitely many places. See Deligne, Ogus and Blasius as summarized in #link("https://arxiv.org/pdf/1510.01357#page=5")[Tang, Theorem 2.1.6]. For mixed tensors one can use polarization, Künneth and Tate twists to phrase the assertion on powers of $A$. We use only this direction of the absolute Tate statement.

There is an identification over $overline(Q)_q$ of the Betti and de Rham spaces matching this finite list. The scheme of such identifications is defined over $J$ and has a complex point by comparison, hence a point over an algebraic closure of $J$. Under it the linear crystalline Frobenius $Phi$ belongs to $MT(H)$. It acts semisimply by the separable polynomial of $pi_w$ in $cal(E)_w ⊗ Q$, and has the same characteristic polynomial as in §3 by Katz–Messing, _Invent. Math._ 23 (1974), Theorem 1. Therefore
$ P_w (Phi)=2^h Pi_(dR)(Phi). $
The identity descends to $Q_q$. It requires no integral identification with the Betti lattice.

The de Rham tensor $Pi_(dR)$ is integral away from a fixed finite set by spreading out in the vector bundle of first de Rham cohomology of the abelian scheme. At the places considered, crystalline–de Rham comparison for the smooth proper lift over $Z_q$ identifies this lattice with $H^1_cris (A_w\/Z_q)$. Since $Phi$ preserves that lattice, so does $R_w^∗$.

Finally the Weil bounds on the $2h$ moving eigenvalues give
$ 0<Delta_w b_w^2<=4^h q < q^2 $
after discarding $q<=4^h$. Hence $q ∤ b_w$ and $v_q (Delta_w)<=1$. This proves crystalline integrality for $s_w^∗$ as well.

#pagebreak()

#head[09   /   THE ENDOMORPHISM RING][A saturated quadratic order]
#set text(size:12.06pt)
Here is the descent from lattices to endomorphisms. Suppose $a s_w$ belongs to $cal(E)_w$ for a minimal positive integer $a$. If a prime $p$ divides $a$, the action of $a s_w$ on the corresponding integral realization is divisible by $p$. For $p != q$ this kills $A_w [p]$ by duality with the Tate module. For $p=q$ use the contravariant Dieudonné module of $A_w [q^infinity]$, identified functorially with first crystalline cohomology. See #link("https://arxiv.org/pdf/math/0302161#page=1")[Andreatta–Barbieri-Viale, Theorems A–B in the introduction] for the comparison. Reduction modulo $q$ gives the module of $A_w [q]$. By Dieudonné theory over a perfect field the restriction is zero as a morphism of group schemes.

In either case $a s_w$ factors over $k_w$ through multiplication by $p$, contradicting minimality. Thus $s_w$ is an actual endomorphism. The quadratic identity of §5 holds in rational endomorphisms by faithfulness on first étale cohomology and gives
$ s_w^2=(-1)^h Delta_w dot idn. $
Both parities occur in §4 and the eigenvalues are nonzero. Consequently the subalgebra generated by $s_w$ is quadratic étale.

#sub[Primitivity modulo scalars]
At $p != q$, §6 proves independence of $1,s_w^∗$ modulo $p$. At $q$, if $s_w^∗$ were scalar modulo $q$, that scalar would be zero because the trace is zero and $q>dim H$ after finitely many exclusions. Indeed conjugating the product in §4 by $x_1 omega$ negates $J_1$ alone, giving trace zero. Thus the square would be divisible by $q^2$, contrary to §8. Thus $1,s_w$ are independent modulo every prime in $cal(E)_w$. This proves saturation, and the content formula follows from $R_w=b_w s_w$. #endproof

In particular $cal(E)_w ∩ Q[s_w]$ has signed discriminant $4(-1)^h Delta_w$. We make no maximal-order assertion.

#pagebreak()

#head[10   /   SEVERAL ORTHOGONAL FACTORS][An exact index for the block projection]
#set text(size:11.97pt)
Theorem A measures the determinant of all new directions together. To compare with the projection used in #SPR, let
$ u_i in ∧^(2n) T_i $
be the symbol component of $z$ of degree $2n$ in block $i$ and degree zero elsewhere. Write $u=⨁_i u_i$ and $a=Tr(z)\/dim H$. In §4 the scalar component of $z$ is $a=c product_j a_j != 0$. Indeed nonempty products of the $J_j$ have trace zero in the regular representation, since conjugation by a suitable even product of two vectors reverses their sign. One vector can be taken on a selected plane and one on a fixed line.

Let $F_i$ be the moving part of $T_i$ over the splitting field. Selecting all bivectors in one block and the constants elsewhere gives
$ u_1 ∧ ⋯ ∧ u_d=2^(-h) a^(d-1) r in det(F ⊗ overline(Q)_p). $
The even degrees remove any sign ambiguity from the block order.

#sub[The integral comparison]
Exclude a fixed finite set $S$ of primes, including 2, containing the ramified primes of $E$, primes dividing $dim H$ or $disc N$, and all denominators needed for the splittings in #link(spref+"#page=4")[SpinResidues, §4]. For $p ∉ S$, $p != q$, form the invariant lattice $I$ of the integral block sum $⨁_i ∧^(2n) T_i$ using $Tlat_p$ and unramified splitting. With $O_p=O_E ⊗ Z_p$ one has
#note[$ "length"_(Z_p)(I\/O_p u)=v_p (b_w)+(d-1)v_p (a). $]
Indeed after unramified splitting the invariant lines are the determinant lattices of the saturated moving spaces, by simple eigenvalue one and primitivity. Their tensor product is $det F$ after scalar extension. The wedge above measures the index in their product by §6. Length with respect to uniformizer $p$ is unchanged by this extension. For $d>1$ this computes the total index without assigning it separately to the primes of $E$.

#pagebreak()

#head[11   /   THE SINGLE FACTOR][A primitive target for the residue map]
#set text(size:11.8pt)
Assume $E=Q$ in §§11–12. Write $W_p=T_p Br(Xb)$ and $U_p=Hom_(Z_p)(W_p,Z_p)(1)$. Kummer theory and unimodularity identify $W_p=L_p\/N_p=Tlat_p^∨$, so $U_p (-1)=Tlat_p$. Choose a generator of $det Tlat$ once. Via wedge against this volume, §6 gives a primitive element
$ r\/b_w in ∧^(2n) Tlat_p ≅ Tlat_p^∨. $
It spans the invariant dual line integrally, since it is primitive in the ambient lattice and the rational invariant dimension is one. For $p ∉ S$ the intersection form identifies this dual with $Tlat_p$. At the excluded primes the identification is only used rationally. The corresponding integral line in $Tlat_p$ can always be obtained by intersecting the rational line with $Tlat_p$.

Set $D_p=H^1_f (J,Br(Xb)[p^infinity])$, with the discrete conditions induced from $W_p ⊗ Q_p$. For $w$ as in Theorem A, $p != q$, the integral lifting test for $s_w$ asks for a class in
$ H^1 (J,End_(Z_p)(H^1_et (A_(overline(J)),Z_p))(1)) $
with tame residue $s_w^∗$ and finite at every other place. The integral conditions are inverse images of Bloch–Kato finite conditions. Enlarge $S$ as in #SPR. Then the integral test at $p ∉ S$ is equivalent to that on the $U_p$ summand by the projector $Pi$ and §6. At all primes there is a rational version.

#note[For $p ∉ S$ and $j>=0$, integral lifting of $p^j s_w^∗$ is equivalent to $loc_w (p^j D_p)=0$.]
Indeed the dual of the cokernel of the integral residue map on $U_p$ is $loc_w D_p$ by #link(spref+"#page=8")[SpinResidues, §8]. The target has rank one and $s_w^∗$ gives a generator. This uses characteristic-zero regularity only. There is no regularity assumption on reduction modulo $p$.

#pagebreak()

#head[12   /   CONDITIONAL DENSITIES][What division by the content changes]
#set text(size:11.84pt)
Fix $p ∉ S$ and omit the places above $p$. Use $vol$ for natural density among places of $J$. Write $Y_t$ for the places of Theorem A where $v_p (b_w)=t$, and $L_j$ for those passing the integral test with $p^j s_w^∗$. With the convention $1\/infinity=0$, we have
#note[*Theorem B.* For $j,t>=0$,
$ vol(L_j ∩ Y_t)=frac(vol(Y_t),abs(p^j D_p)), quad vol(L_j)=frac(1,abs(p^j D_p)). $
The density for the unnormalized $R_w^∗$ is $sum_(t>=0) vol(Y_t)\/abs(p^t D_p)$.]

*Proof.* First $2v_p (b_w)$ is a function of the linear coordinate $g$ alone. In fact
$ 2v_p (b_w)="length"_(Z_p) ((coker(g-1∣Tlat_p))_tors). $
To check it use $L_p$ in place of $Tlat_p$, since $L_p=N_p ⊕ Tlat_p$ at these primes. Projection of $L_p$ along $M$ to the moving space gives precisely $F^∨$ by §5. Thus the torsion quotient is $F\/(g-1)F^∨$, of length $v_p (det(1-g∣F))-v_p (Delta_w)$. Apply §6. At maximal rank the length is locally constant by the maximal minors. The complement of that rank has Haar measure zero.

For a finite subgroup of $p^j D_p$, joint localization vanishes with conditional probability the reciprocal of its order over almost every linear coordinate by #link(okref+"#page=9")[OddKernel, §§9–10]. Restriction to the length stratum preserves the calculation. The boundary argument of §7 there gives natural density. Apply §11, using arbitrarily large finite subgroups for the infinite case. The length strata have total density one by the Haar calculation, so their tails have density tending to zero. Since $R_w=b_w s_w$, summing gives the last assertion. #endproof

#pagebreak()

#head[13   /   THE FINITE BRAUER GROUP][From group structure to a probability law]
#set text(size:11.9pt)
In §§13–15 we allow every $E$ of §1. We can compute the distribution of the entire group $Br(X_w)[p^infinity]$ for a fixed $p ∉ S$, enlarging $S$ once as needed for the full linear images in #OKR. For each $v | p$ write $O_v$ for the unramified local integer ring and $k_v$ for its residue field.

#note[*Theorem C.* For places ordered by norm, the distribution of $Br(X_w)[p^infinity]$ is the direct sum of the underlying abelian groups of the following independent modules, one for each $v | p$.
+ Choose $k$ with the distribution of the dimension of the fixed space of a uniform element of $SO_(2n+1)(k_v)$. Thus $k$ is odd.
+ Take an independent Haar random alternating $k times k$ matrix $Y$ over $O_v$. Return the torsion submodule of $coker(p Y)$.
]
This holds jointly for any fixed finite collection of distinct primes outside $S$, with independence across primes. Distribution means the natural density for each given list of isomorphism types.

#sub[Proof of the cohomological assertion]
For $w ∤ p$, the finite field has $p$-cohomological dimension one and geometric $H^1$ with $mu_(p^a)$ coefficients vanishes. Geometric $H^3$ with $Z_p (1)$ coefficients also vanishes by comparison at good reduction. Hochschild–Serre and Kummer therefore give
$ Br(X_w)[p^a] ≅ (L_p\/p^a L_p)^(g=1) \/ (M\/p^a M). $
Here $M$ is as in §5. Apply the snake lemma to multiplication by $p^a$ and $g-1$ on $L_p$. The right side identifies with $coker(g-1∣L_p)[p^a]$. Thus $Br(X_w)[p^infinity]$ is isomorphic to the torsion subgroup of $coker(g-1∣L_p)$. See also #link("https://arxiv.org/pdf/1802.01776#page=2")[Zarhin, Lemma 1]. For $p ∉ S$ the old divisor summand contributes no torsion, leaving just the blocks of $Tlat_p$.

#pagebreak()

#head[14   /   THE LOCAL LAW][Why alternating matrices occur]
#set text(size:11.82pt)
Fix one $v$, write $R=O_v$ and use a Haar element $g$ of the full special orthogonal group on the unimodular rank $2 n+1$ lattice over $R$. Condition on its reduction $g_0$. Split off the generalized $1$-eigenspace of $g_0$. The two residual summands are orthogonal and nondegenerate by reciprocal pairing of eigenvalues. The second has even dimension by determinant one, since its $-1$ multiplicity is even. On the first, the Cayley transform is skew adjoint and has kernel of dimension $k=dim ker(g_0-1)$. Hence $k$ is odd.

#sub[Uniformity after lifting]
Work modulo $p^a$. Each lift has a unique stable decomposition lifting the residual one by coprime factorization of the characteristic polynomial and the resulting idempotents. It is orthogonal by reciprocal pairing, or uniqueness applied to the orthogonal complements. For any fixed such splitting the allowable endomorphisms are precisely independent lifts of the two residual isometries in the respective orthogonal groups. Their determinants are one since this holds residually and $p$ is odd. Haar measure gives uniform counting at each level by smoothness. The second summand has $g-1$ invertible.

On the first summand the Cayley transform $(1-g)(1+g)^(-1)$ bijects the lifts with all skew adjoint lifts of its reduction, preserving the cokernel up to isomorphism. Multiplication by the Gram matrix gives alternating matrices. In a basis adapted to the residual radical the leading block $A$ is invertible and the remaining blocks have form
$ mat(A,B;-B^t,D), quad B,D equiv 0 mod p. $
Eliminate $A$. The remaining alternating matrix $D+B^t A^(-1) B$ is uniform among multiples of $p$, even conditional on $A,B$, by translation. For an empty leading block use $D$ alone. This proves the law modulo each power, independently of the chosen splitting, hence for the inverse limit.

The rank of $Y$ is $k-1$ almost surely by nonvanishing of a maximal minor off a null set. Its nonzero elementary divisors occur in pairs by alternating elimination over a discrete valuation ring.

#pagebreak()

#head[15   /   EXACT PROBABILITIES][Finite moments and an elementary recursion]
#set text(size:11.75pt)
At maximal rational rank the torsion type is locally constant by minors. The complement is null, so finite Chebotarev approximation transfers §14 to natural densities. Adelic openness gives the simultaneous full product after enlarging $S$, proving the asserted independence for each finite collection. #endproof

For explicit computation put $Q_0=abs(k_v)$ and let $pi_k$ be the first-step probabilities in §13. They are determined by $n+1$ equations, for $0<=r<=n$,
$ sum_(k in {1,3,dots,2n+1}) pi_k product_(i=0)^(r-1) (Q_0^k-Q_0^i)=Q_0^(r(r+1)\/2). $
Indeed Burnside’s lemma counts the orbits on ordered independent $r$-tuples. Every symmetric Gram matrix $B$ occurs, using the columns of the graph of $B\/2$ in $r$ hyperbolic planes. Equal Gram matrices give the same orbit by Witt extension and a determinant correction by reflection in a nonsingular vector orthogonal to the tuple. Such a vector exists since $2n+1>2r$. The polynomials on the left are monic of successive degrees evaluated at distinct points.

#sub[All elementary divisors]
Given $k$, reduce the alternating matrix $Y$ of §13. The probability of nullity $j$ is
$ c_(k j)=frac(binom(k,j)_(Q_0) abs(GL_(k-j)(k_v)),Q_0^(k(k-1)\/2) abs("Sp"_(k-j)(k_v))), quad j=1,3,...,k, $
by choosing its radical and a nondegenerate alternating form on the quotient. The binomial is Gaussian. Record $k-j$ elementary divisors of exponent one for $p Y$. On the radical the remaining matrix is $p^2$ times a fresh alternating matrix of size $j$ by §14. Repeat, incrementing the exponent, and stop at size one. At any larger size the probability of no decrease is strictly less than one.

For $E=Q$ the event $p | B_w$ has density $sum_(k>=3) pi_k$. It is at most $2p^6\/((p^3-1)(p^3-p)(p^3-p^2))$ by counting independent triples. Each Gram matrix gives at most two special orthogonal orbits, even for $n<3$.

#pagebreak()

#head[16   /   SIMULTANEOUS LIFTING][The effect of allowing Brauer denominators]
#set text(size:11.94pt)
Return to $E=Q$. Write $D^S=⨁_(p ∉ S) D_p$. At $w$ of Theorem A, require the integral lifting of $s_w^∗$ for all $p ∉ S$ with $p != q$. Denote this event by $L$. Let $L'$ be the weaker event that for each such $p$ one can lift $b_w^a s_w^∗$ for some integer $a>=0$ which can depend on both $p$ and $w$. In particular the latter event allows arbitrary powers of the entire Brauer order to clear denominators.

#note[*Corollary.* Both densities exist. One has
$ vol(L)=1\/abs(D^S), quad vol(L')=product_(p ∉ S) (delta_p+(1-delta_p)\/abs(D_p)), $
where $delta_p=vol{w : p | B_w}$, except that *if any $D_p$ outside $S$ is infinite, $vol(L')=0$*. The first formula uses $1\/infinity=0$.]

*Proof.* At each fixed $p$ with $D_p$ finite, the weaker test succeeds automatically on $p | B_w$ and elsewhere reduces to §11. If $D_p$ is infinite it fails at density one by the rational zero–one law in #link(spref+"#page=9")[SpinResidues, §9], since multiplying by a nonzero integer does not affect rational lifting.

For any fixed finite list of primes with finite groups the probabilities multiply. Indeed #link(okref+"#page=11")[OddKernel, §11] gives the full product of the translation modules over the joint linear image. The additional linear factors have no effect on the inflation argument because the acting factor has zero invariants. Surjectivity onto each primary translation group suffices by coprimality. Thus conditioning on the respective linear coordinates as in Theorem B gives independence.

For finite $D^S$ only finitely many factors matter. If infinitely many are nonzero, each corresponding success probability is at most $delta_p+1\/p$, tending to zero by §15. A single arbitrarily large such prime bounds the upper density by an arbitrarily small number. #endproof

#pagebreak()

#head[17   /   APPLICATION AND LIMITS][The global class still needed]
#set text(size:12.02pt)
For $E=Q$ the direct sum $⨁_p D_p$ is finite if and only if the following two tests both succeed.

+ The event $L'$ in §16 has positive upper density.
+ For each prime in the fixed set $S$, rational lifting of $s_w^∗$ succeeds on a set of positive upper density, possibly depending on the prime.

This follows from §16 and the rational criterion of #SPR, since $s_w^∗$ is nonzero on the invariant line. In the forward direction the tests hold simultaneously on a positive-density set. For the stronger event $L$, conditioning on positive-density Brauer types for any fixed finite set of distinct primes outside $S$ as in §13 leaves its probability unchanged by §§12 and 16.

#sub[What the endomorphism provides]
For example, if $rank N=1$ and $E=Q$, then $n=10$ and $s_w$ is Rosati symmetric, with square $Delta_w$. Composing with a polarization and pulling back the Poincaré bundle gives a line bundle on $A_w times A_w$. Under the polarization its mixed class represents the endomorphism, up to the choice of order of the two factors and the corresponding adjoint. This identifies an actual special-fiber class. One must still produce a global class satisfying the local conditions of §11. The calculation supplies neither that lift nor a regulator comparison with a number-field special value.

#sub[Literature and computation]
For an earlier alternating recursion in even orthogonal rank see #link("https://arxiv.org/pdf/2003.07517#page=35")[Feng–Landesman–Rains, Theorem 5.4]. The odd-rank extension at odd primes is noted by #link("https://arxiv.org/pdf/2310.16286#page=71")[Ellenberg–Landesman, proof of Lemma 9.1.5]. Related results include #link("https://arxiv.org/abs/1505.06383")[Fulman–Stanton, Theorem 2.4 on fixed spaces] and #link("https://arxiv.org/abs/1304.3971")[Bhargava–Kane–Lenstra–Poonen–Rains on alternating matrix cokernels]. We use a finite-dimensional conditional distribution and give the argument in §§13–15. No priority claim is made.

#small[The accompanying #raw("verify_spin_content.py") checks the finite formulas by exact arithmetic and enumeration of 52,320 orthogonal elements, 59,544 alternating matrices and 2,046 sign vertices. It does not test the global lifting conjecture. This manuscript is a research draft for independent verification.]