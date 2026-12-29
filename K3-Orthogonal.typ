// Typst 0.15. Self-contained. Compile with typst compile K3-Orthogonal.typ
#set document(title:"Selmer groups of K3 surfaces of Picard rank nineteen",author:"Research note",keywords:("K3 surfaces","Selmer groups","Picard rank","Galois deformations"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXVI #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Selmer groups in Picard rank nineteen #h(1fr)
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


#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let simeq=$≃$
#let tensor=$⊗$
#let bigoplus=math.op("⨁",limits:true)
#let cp="https://arxiv.org/pdf/1301.6326"
#let blg="https://arxiv.org/pdf/1010.2561"
#let nt="https://arxiv.org/pdf/1912.11265"
#let ah="https://arxiv.org/pdf/2607.11769"
#let lt="https://arxiv.org/pdf/2108.06998"
#let gg="https://arxiv.org/pdf/1912.11942"
#let kum="https://arxiv.org/pdf/1409.3731"
#let bo="https://arxiv.org/pdf/1612.04237"
#let gu="https://arxiv.org/pdf/2512.04732"
#let Ad=math.op("Ad")
#let Cl=math.op("Cl")
#let GL=math.op("GL")
#let Fil=math.op("Fil")
#let Ext=math.op("Ext")
#let PSL=math.op("PSL")
#let PGL=math.op("PGL")
#let cmon="https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf"
#let cht="https://www.numdam.org/article/PMIHES_2008__108__1_0.pdf"
#let adj=math.op("ad")
#let so=math.frak("so")
#let gso=math.frak("go")
#let mm=math.frak("m")
#let calG=math.cal("G")
#let calF=math.cal("F")
#let TT=math.bb("T")
#let eg=math.upright("ét")
#let dR=math.upright("dR")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Selmer groups of K3 surfaces \ of Picard rank nineteen]
#v(5pt)
#tops[An orthogonal summand of a unitary deformation problem]
#v(7pt)
Let $X$ be a projective K3 surface over a totally real number field $K$. Assume its geometric Picard rank is nineteen. In degree two with twist one, let $V_ell$ be the transcendental representation. Write $delta=det V_ell$ and $R_ell=V_ell tensor delta$.

#note[*Theorem A.* For every prime $ell$ we have
$ H^1_f (K,R_ell)=0. $
Moreover the following group is finite.
$ bigoplus_ell H^1_f (K, Br(Xb)[ell^infinity] tensor delta) $]

The subscript denotes the Bloch–Kato condition, propagated from the rational representation for discrete coefficients. If $delta$ is totally even, both statements also hold without the character. The same conclusion then holds for the Tate dual, using the dual lattice. We give a weaker untwisted result for totally odd $delta$ in §6.

The main issue is uniformity in $ell$. We use the minimal deformation theorem of Liu, Tian, Xiao, Zhang and Zhu on a definite unitary group. Semistable Kuga–Satake varieties control residual inertia. A regular unipotent block gives rigidity over arbitrary Artin coefficient rings. A fixed integral Hecke algebra then excludes residual Selmer classes at almost every prime.

#small[This draft concerns Selmer factors in a special-value problem. It gives no equality of leading coefficients or formula for the orders of the finite groups. The extra preprint input for the totally odd case is identified in §6.]

#pagebreak()

#head[02   /   COEFFICIENTS][The geometric Brauer lattice]
#set text(size:12pt)
Put $P=NS(Xb)$, $H_ell=H^2_eg (Xb,ZZ_ell (1))$ and $P_ell=P tensor ZZ_ell$. Here $Xb=X times_K overline(K)$. The group $P$ is free and equals the geometric Picard group. By comparison and the integral $(1,1)$ theorem, $H_ell$ is free with perfect cup product and $P_ell$ is primitive. Its pairing is nondegenerate over $Q_ell$.

Write $V_ell=(P_ell)^perp tensor Q_ell$. Orthogonal projection gives a canonical embedding of the quotient lattice
$ W_ell=H_ell \/ P_ell arrow.r.hook V_ell. $
The Kummer sequence and the vanishing of geometric degree-three cohomology give
$ W_ell \/ell^n W_ell = Br(Xb)[ell^n], quad V_ell \/W_ell = Br(Xb)[ell^infinity]. $
These identifications respect Galois action and transition maps. At primes away from the discriminant of $P$, the orthogonal decomposition is integral and $W_ell$ is self-dual.

At a good place away from $ell$, Frobenius on $H_ell$ has a rational characteristic polynomial independent of $ell$ by smooth proper base change and the Weil conjectures. The same holds on $P_ell$ by its finite integral action. Taking the quotient and using Chebotarev on pairs of primes shows that $det V_ell$ is one fixed character $delta$ with values in $\{±1\}$. The trivial character is allowed.

#sub[Conventions]
Let $L_ell=W_ell tensor delta$ and $A_ell=R_ell \/L_ell$. Use the cyclotomic character $epsilon_ell$ of Hodge–Tate weight $-1$. For the Tate dual use $L_ell^* (1)=dual(L_ell,ZZ_ell (1))$. All cohomology of a field is continuous Galois cohomology. Finite places use the unramified condition away from $ell$ and the crystalline period kernel at $ell$. At infinity the rational condition is zero.

#pagebreak()

#head[03   /   MONODROMY][Two consequences of the image theorem]
#set text(size:11.9pt)
The transcendental Hodge structure has dimension three. By Zarhin its endomorphism field is totally real or CM. The degree divides three, excluding CM. In the totally real case its dimension over that field is at least three, so the field is $Q$. See #link(dc+"#page=6")[Charles, Theorems 12–13 and Lemma 16]. The Mumford–Tate group in twist one is the special orthogonal group, acting trivially on divisors.

By #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6], after a finite extension the image in the integral adelic Mumford–Tate group is open. We may include the field of $delta$ and any fixed finite extension of $K$ here. We use the following consequences.

#sub[Characteristic zero]
Over every finite extension the connected algebraic monodromy of $R_ell$ is $SO_3$. In particular it acts absolutely irreducibly, also on restriction to the cyclotomic kernel. Indeed the Zariski closure of the image of the commutator subgroup contains the derived group of the connected monodromy, which is the whole special orthogonal group.

#sub[Residual image]
For every fixed finite $J\/K$ and all sufficiently large $ell$, the image over $J$ contains $SO(W_ell)(ZZ_ell)$ on the oriented lattice. Here one identifies $L_ell$ with $W_ell$ as quadratic modules. Indeed the orthogonal splitting is integral there and an open adelic subgroup contains the full factors outside a finite set. The unimodular ternary form is isotropic by reduction and Hensel lifting. Reduction of this smooth group surjects onto $SO_3 (FF_ell) simeq PGL_2 (FF_ell)$.

Over $J(mu_ell)$ the residual image therefore contains $PSL_2 (FF_ell)$, by taking commutators. Its adjoint action on traceless two-by-two matrices is absolutely irreducible for large $ell$. For instance the upper and lower root subgroups force any stable subspace to be a Lie ideal by polynomial interpolation.

#pagebreak()

#head[04   /   AUTOMORPHY][One field and one system]
#set text(size:11.92pt)
Fix a finite totally real extension $E_0\/K$. We will prescribe its local behavior in §8. Consider over this field the system
$ rho_ell=R_ell (-1)=R_ell epsilon_ell^(-1). $
It is rational and weakly compatible. Indeed §2 supplies common unramified polynomials away from a fixed finite set and the residue characteristic. The representations are de Rham and crystalline at good places over $ell$ away from the fixed set by comparison, using also the finite character $delta$. Their Hodge–Tate weights at every embedding are $0,1,2$, each once. They are pure of weight two and absolutely irreducible by §3.

The pairing on $rho_ell$ is symmetric of multiplier $epsilon_ell^(-2)$. It is a totally odd polarization in the orthogonal convention of #link(blg)[Barnet-Lamb, Gee, Geraghty and Taylor (BLGGT), §2.1]. At a real place conjugation interchanges the two extreme Hodge lines. On the resulting plane its eigenvalues are $1,-1$. Since $det R_ell=1$ it acts on the remaining line by $-1$ in $R_ell$.

#note[By #link(blg+"#page=74")[BLGGT, Corollary 5.4.2], over one finite totally real extension $F^+\/E_0$ the entire system $rho_ell$ comes from a regular algebraic polarized cuspidal representation $pi$ of $GL_3 (bb(A)_(F^+))$.]

In #link(blg+"#page=64")[BLGGT, §5.1] the local parameter uses $pi_v |det|_v^(-1)$. At an unramified place of norm $q_v$, geometric Frobenius for $rho_ell$ has eigenvalues $q_v$ times the normalized Satake parameters. The parameters of $pi$ are thus the eigenvalues for $R_ell$. They are reciprocal as a multiset, have product one and are of absolute value one. Strong multiplicity one gives self-duality and trivial central character. The representation is unitary, with highest weight zero.

#pagebreak()

#head[05   /   CHARACTERISTIC ZERO][The orthogonal adjoint]
#set text(size:12pt)
For every $ell$ the image of $rho_ell$ on the kernel of the cyclotomic character over $F^+$ is enormous in the sense of #link(nt+"#page=23")[Newton–Thorne, Lemma 2.28(2)]. Here are the checks including the coefficient field condition.

On this kernel $rho_ell=R_ell$. Its Zariski closure is the special orthogonal group by §3. It acts absolutely irreducibly and contains elements with distinct eigenvalues. Every element of this ternary group has eigenvalue one and the remaining roots lie in an extension of degree at most two. The compositum of the finitely many quadratic extensions of $Q_ell$ suffices to split all characteristic polynomials, also for $ell=2$.

Apply #link(nt+"#page=40")[Newton–Thorne, Theorem 5.3] over the totally real field $F^+$. The Lie algebra of orthogonal similitudes has zero rational Bloch–Kato Selmer group. The scalar twist in $rho_ell$ cancels under conjugation. In characteristic zero the skew endomorphisms are an equivariant direct summand, and
$ so(R_ell) simeq ∧^2 R_ell simeq R_ell. $
The first identification uses the form. The second uses its duality and a choice of volume, invariant since the determinant is one. This proves the vanishing over $F^+$.

#sub[Returning to the ground field]
Restriction preserves the local finite conditions, by the inertia description away from $ell$ and functoriality of crystalline periods at $ell$. On global cohomology it is injective over $Q_ell$, since corestriction after restriction multiplies by the degree. Thus
$ H^1_f (K,R_ell)=0 quad "for every" ell. $
No lower bound on $ell$ is used here. Passing from this assertion to uniform control of torsion requires a separate argument beginning in §8.

#pagebreak()

#head[06   /   SIGNS][Removing the determinant character]
#set text(size:11.97pt)
At each real embedding write $c_v$ for a conjugation. We call the character totally even if $delta(c_v)=1$ for every $v$, totally odd if all values are $-1$. These signs concern the determinant in twist one.

#sub[Totally even]
The field $K_delta$ cut out by $delta$ is totally real. Apply §5 to $X$ over this field. There $R_ell=V_ell$. Restricting from $K$ shows that $H^1_f (K,V_ell)=0$. The same descent works for the residual vanishing proved below, with the finitely many primes dividing the extension degree excluded.

#sub[Totally odd]
Here we also get $H^1_f (K,V_ell)=0$ for every $ell$, using one additional theorem. The compositum $M=K_delta F^+$ is CM quadratic over $F^+$. The cyclic base change $Pi_M$ of $pi$ to $M$ is cuspidal by Arthur–Clozel, Chapter 3. Indeed a quadratic self-twist of a representation of degree three would change its central character. The base change is regular algebraic and conjugate self-dual, and its compatible representations are the restrictions of $rho_ell$ by compatibility at split and inert unramified places and Chebotarev.

For the CM polarization take the character of $M\/F^+$. Its pullback by the norm is trivial and its sign at every real place is negative, as required in #link(blg+"#page=32")[BLGGT, §2.1]. The argument of §5 verifies enormous image over $M$. By #link(ah+"#page=30")[A’Campo, Hevesi, Thorne and Whitmore, Corollary 5.3 (preprint)], the full endomorphism representation over $M$ has vanishing rational finite Selmer group. Its skew summand is $R_ell|_(G_M)=V_ell|_(G_M)$. Restriction proves the assertion.

#note[In this case §7 implies finiteness at each individual prime for the untwisted discrete group. The argument below for almost all primes concerns the oriented summand. For mixed signs we make only the oriented assertion.]

#pagebreak()

#head[07   /   PROPAGATION][From rational vanishing to finiteness]
#set text(size:11.78pt)
Write $B$ for a rational representation here, $T$ for its lattice, $D=B\/T$. Locally put $H^1_f (T)$ equal to the preimage of $H^1_f (B)$ and $H^1_f (D)$ equal to its image. For $T\/ell^n$ the image of $H^1_f (T)$ equals the preimage from $D$ under $t mapsto t\/ell^n$. Indeed a finite rational class whose image is killed by $ell^n$ becomes integral after multiplication by $ell^n$. The difference of two lifts comes from $H^0 (D)\/ell^n$, hence from the reduction of a connecting class in $H^1 (T)$, which is rationally zero.

Take a finite set $S$ containing infinity, places over $ell$ and all ramification. Outside $S$ the propagated condition on $D$ is unramified, since unramified classes are Frobenius coinvariants and $B arrow.r D$ is onto. Thus the global discrete Selmer group lies in $H^1 (G_(K,S),D)$, where $G_(K,S)$ allows ramification only in $S$. Its $ell$-torsion is finite by the coefficient sequence and finiteness for finite modules.

If the group is infinite, it contains a nonzero compatible tower $x_n$ killed at level $n$ by $ell^n$ with $ell x_(n+1)=x_n$. Indeed finite layers force unbounded exponent and the tree of chains starting in order $ell$ is finitely branching. Lift to $H^1 (G_(K,S),T\/ell^n)$ compatibly by the same finite choice argument. By continuous cohomology these lifts give a class in $H^1 (G_(K,S),T)$. Locally it lies in $H^1_f (T)$, since it does so modulo every $ell^n$ by the first paragraph and the local lattice cohomology is finitely generated.

If $H^1_f (K,B)=0$ this integral class is torsion. Its image in the Tate module of the discrete group is then zero, a contradiction. Hence each primary group in Theorem A is finite. The same reasoning applies to §6 and to the dual representations below.

#pagebreak()

#head[08   /   FIXING THE LOCAL DATA][Preparing a totally real extension]
#set text(size:11.85pt)
Fix a primitive ample class $h$ over a finite extension. Write $C_ell=h^perp subset H_ell$, of rank twenty-one. Away from a fixed finite set of rational primes, the following integral form of the Kuga–Satake construction is available over one finite extension. There is an abelian variety $A$ for which $H^1_eg (overline(A),ZZ_ell)$ identifies, as a graded right module, with the full Clifford algebra $Cl(C_ell)$ with the negative cup convention of #link(cp+"#page=9")[Madapusi Pera, §2.3]. In the standard trivialization by the Betti lattice, Galois acts by even left multiplications. Conjugation on left multiplication by vectors induces the given action on $C_ell$.

For this description see #link(cp+"#page=13")[Madapusi Pera, §3] and #link(cp+"#page=17")[Proposition 4.6]. Choose a lift of the period point to the spin cover with fixed sufficiently small level over a finite extension. The full regular Clifford representation on this cover provides both the right action and the grading. The integral comparison with primitive cohomology is made on the oriented cover. Primes dividing twice the polarization degree or the fixed level may be discarded.

#sub[Local choices only]
Fix a finite set $S_0$ of finite places of $K$ outside which $X$ has good reduction. At each $v in S_0$ choose a finite local extension over which these data and $P$ are defined and $A$ has semistable reduction. Take it Galois to accommodate all conjugate choices.

Choose the totally real field $E_0$ of §4 to contain these extensions locally at every place above $S_0$. To see existence, enlarge the local degrees to one common multiple by unramified extensions. Approximate the respective monic separable irreducible polynomials and polynomials with simple real roots at infinity by weak approximation, imposing Eisenstein at an auxiliary place. Krasner’s lemma gives the claim. The construction only prescribes completions. A global spin lift over a totally real field is unnecessary.

#pagebreak()

#head[09   /   INERTIA][The regular unipotent alternative]
#set text(size:11.82pt)
Work at a fixed completion $J$ of $F^+$ over $S_0$, with residue characteristic $p$. All assertions here are for sufficiently large $ell != p$. By §8, inertia acts unipotently on the degree-one cohomology of $A$ and hence by conjugation on $C_ell$. It fixes $P_ell$. The integral splitting of primitive cohomology into primitive divisors and the transcendental lattice holds after our fixed exclusions. In particular $delta$ is unramified here.

If $A$ has good reduction over $J$, inertia acts trivially. Frobenius ratios on $rho_ell$ are taken from a fixed finite list of algebraic numbers of complex absolute value one. Indeed the action on the primitive part embeds in endomorphisms of good abelian cohomology. A scalar twist does not change ratios. The same ratio assertion and trivial inertia hold at places of good reduction of $X$ by purity.

#sub[Positive toric rank]
Let $g=dim A$ and let $t>0$ be the toric rank. Exclude primes dividing the geometric component group of the Néron model. Inertia invariants on $A[ell]$ inject by reduction into the geometric $ell$-torsion of the connected special fibre. The formal kernel has no such torsion, and the latter torsion has dimension $2g-t$. Thus residual inertia acts nontrivially, also on the dual degree-one module.

If an element acted trivially on the primitive vectors modulo $ell$, its even left multiplier would commute with the algebra generators. The even part of the centre of a nonsingular odd-dimensional Clifford algebra in odd characteristic is scalar, as follows in an orthogonal monomial basis. A unipotent scalar is the identity. Hence inertia acts nontrivially on the residual transcendental part. A nontrivial unipotent in $SO_3$ has one Jordan block of size three, by the adjoint description in §3. The same holds for a generator of the unipotent image, since tame pro-$ell$ inertia is procyclic and wild inertia has trivial image.

#pagebreak()

#head[10   /   FIXED AUTOMORPHIC DATA][A compact unitary group]
#set text(size:11.78pt)
After choosing $F^+$ in §§4 and 8, choose a CM quadratic extension $F\/F^+$ split at all places over $S_0$, by prescribing a negative element that is a square at those places. Write $eta$ for the quadratic character. As in §6, the base change $Pi$ of $pi$ is cuspidal, conjugate self-dual and has trivial central character. Its infinity type is the base change of the trivial representation of the compact unitary group of rank three.

#sub[Sign and packet]
By #link(kum+"#page=67")[Kaletha, Mínguez, Shin and White (KMSW), Proposition 1.3.1], this simple parameter comes from a unitary group via a sign $kappa$. At an unramified inert place the determinant after base change is $kappa^3$. Indeed squaring a Frobenius lift in the #link(kum+"#page=53")[display for the simple embedding] gives on the first factor the product of a matrix with its inverse transpose up to conjugation of the second matrix and the scalar $kappa$. Trivial central character forces the positive sign. Use the standard embedding with trivial auxiliary character.

Take the standard definite ternary hermitian space. Its unitary group $U$ is quasi-split at every finite place, since odd-dimensional local hermitian spaces are similar. Choose a packet member at each finite place, spherical wherever the data are unramified, and the trivial representation at all real places. The local parameters are tempered by #link(lt+"#page=7")[LTXZZ, Proposition 2.3.3(1)] and the quasi-split packets are nonempty. The simple generic parameter has trivial global component group modulo the invariant centre, so the product occurs automorphically.

Here we use the generic pure-inner-twist case of #link(kum+"#page=89")[KMSW, Theorem 1.7.1], within the range proved there. Equivalently see #link(gg+"#page=170")[Liu–Tian–Xiao–Zhang–Zhu, Appendix C, Proposition C.3.1(1),(3),(4)] for multiplicity and the archimedean choice. Denote the resulting representation by $pi_U$.

#pagebreak()

#head[11   /   DEFORMATION PROBLEM][The polarized extension and its tangent]
#set text(size:11.82pt)
Use the notation of #link(lt)[Liu–Tian–Xiao–Zhang–Zhu, _Deformation of rigid conjugate self-dual Galois representations_] (LTXZZ). Fix a neat product level $C$ with $pi_U^C != 0$, hyperspecial off a fixed finite set. Neatness can be imposed by shrinking at a further fixed split place. Put all exceptions, the places over $S_0$, the ramification of our data and every place above a rational prime ramified anywhere in $F\/Q$ into $Sigma_"min"^+$. Set $Sigma_"lr"^+=emptyset$ and $Sigma^+=Sigma_"min"^+ union Sigma_ell^+$. We take $ell>8$ away from this fixed exceptional set of residue characteristics.

Write $Q_0$ for a Gram matrix of the oriented lattice, unimodular after the exclusions of §2. Use $calG_3=(GL_3 times bb(G)_m) ⋊ ⟨j⟩$ where $j(g,a)j^(-1)=(a (g^t)^(-1),a)$ and the multiplier sends $j$ to $-1$. Define
$ J=(Q_0^(-1),1)j, quad
 r(s)=(rho_ell (s),epsilon_ell (s)^(-2))J^((1-eta(s))\/2). $
Indeed $J^2=1$ and $J$ centralizes the displayed pair by the similitude equation. Thus $r$ is a homomorphism with multiplier $eta epsilon_ell^(-2)$, and its connected-component restriction has linear representation $rho_ell|_(G_F)$.

On the fixed-multiplier adjoint module, $J$ acts by $Z mapsto -Q_0^(-1) Z^t Q_0$. Its fixed submodule is the skew part. Since two is invertible, the two eigenspaces split integrally. The skew part has the usual conjugation action on all of $G_(F^+)$, with the scalar twist cancelled. The volume identification of §5 thus gives
$ L_ell \/ell arrow.r.hook adj overline(r) $
as a direct summand after restriction to $F^+$ and extension of residue scalars. Here $overline(r)$ denotes reduction of $r$.

#pagebreak()

#head[12   /   MINIMALITY][Inertia over Artin rings]
#set text(size:11.9pt)
Fix $v in Sigma_"min"^+$ and $w|v$ in $F$. Put $q=|k_w|$, with $k_w$ the residue field. Consider any lift with the given multiplier over an Artin local coefficient ring with finite residue field of characteristic $ell$. Restrict to $G_(F_w)$ and take the linear component. Inertia has residual image an $ell$-group by §9 and the kernel of reduction is an $ell$-group. Thus inertia factors through its tame pro-$ell$ quotient. Write $1+Y$ for the action of a generator and $B$ for an arithmetic Frobenius. Then
$ B Y B^(-1) = (1+Y)^q - 1. $

#sub[Trivial residual inertia]
In this case $Ad(overline(B))-q$ is invertible for all sufficiently large $ell$. Indeed §9 gives a fixed list of possible ratios of absolute value one. Their differences from $q$ are nonzero and stay so away from finitely many primes. If $Y$ has entries in the $i$th power of the maximal ideal, the displayed equation modulo its $(i+1)$st power now puts $Y$ in that next power for $i>=1$. Thus $Y=0$.

#sub[Regular residual inertia]
This case occurs only at split places by §10. Write $s_i$ for the elementary characteristic coefficients of $Y$ (elementary symmetric functions), $1<=i<=3$. They generate an ideal $I$ in the maximal ideal. Taking elementary coefficients in the equation gives
$ s_i ≡ q^i s_i + sum_(j>i) a_(i j) s_j quad ("mod" I^2). $
Indeed the symmetric polynomial of the transformed roots has lowest total degree $i$ with term $q^i s_i$. Each $s_j$ has degree $j$, proving triangularity over the integers. This polynomial identity holds on all matrices by checking a generic matrix. Exclude the divisors of $product_(i=1)^3 (q^i-1)$. Then $I=I^2$ and Nakayama gives $I=0$.

#pagebreak()

#head[13   /   LOCAL CONDITIONS][Verifying rigidity]
#set text(size:11.85pt)
In the regular case Cayley–Hamilton now gives $Y^3=0$. Lift a cyclic vector for $overline(Y)$. Together with its first and second images under $Y$ it gives a basis by reduction. Thus $Y$ is a single nilpotent block over the coefficient ring. Its powers have split kernels of the prescribed ranks, compatible with reduction. Equivalently the tame logarithm $Y-Y^2\/2$ has the same property.

At split places this proves minimal ramification in the sense of #link(cht)[Clozel–Harris–Taylor, Definition 2.4.14], including the case $Y=0$. At nonsplit places the restriction to $G_(F_w)$ is unramified for every lift. In #link(lt+"#page=25")[LTXZZ, Definitions 3.4.8 and 3.4.11], only the trivial prime-to-$ell$ inertia type on that subgroup occurs. Its tame logarithm is zero, the minimal lift of zero, both for the unramified quadratic case and in the classical group of the ramified quadratic case. The component character on $G_(F_v^+)$ is retained. The Artin argument passes to complete Noetherian local rings by taking quotients. In the regular case one can use the same lifted cyclic vector throughout.

#sub[At the coefficient prime]
At $w|ell$ the field is unramified over $Q_ell$ and $rho_ell$ is crystalline with weights $0,1,2$. Fontaine–Laffaille theory gives a regular residual representation in this interval, after unramified scalar extension to separate embeddings. Indeed reduction of the filtered lattice preserves the ranks of the graded pieces. The weights have width two and $ell>8$.

#note[The representation is unramified off the stated sets. This proves all of #link(lt+"#page=29")[LTXZZ, Definition 3.6.1], including its quantifier over every lift at $Sigma_"min"^+$. No supercuspidal place is assumed. The theorem used below is their Theorem 3.6.3.]

#pagebreak()

#head[14   /   THE HECKE ALGEBRA][Controlling all large primes at once]
#set text(size:11.85pt)
The complex Shimura set for $U$ at level $C$ is a finite double coset set $Z$ as all real factors are compact. For highest weight $xi=0$ its degree-zero cohomology is the module of functions on $Z$. Let $TT_0$ be the image on $ZZ^Z$ of the integral spherical Hecke algebra away from $Sigma_"min"^+$. This image is a finite free abelian group. Its rational algebra is a product of number fields. Indeed the commuting operators are normal over $cc$ by the mass pairing, since adjunction is induced by inversion of double cosets. Simultaneous diagonalization gives reducedness.

Choose finitely many elements spanning $TT_0$ integrally, with preimages supported at finitely many places. Removing the places above $ell$ leaves the same image whenever $ell$ is outside these residue characteristics. Excluding also the discriminant of the order, the resulting image after tensoring with $ZZ_ell$ is finite étale. Over a sufficiently large finite unramified coefficient ring $calO$ with residue field $k$ it is a product of copies of $calO$.

#sub[The maximal ideal]
Take the eigensystem of $pi_U$ and reduce it at a place over $ell$. At a place $v$ outside $Sigma^+$, denote its abstract unitary Satake parameters by $alpha_(w,i)$ for $w|v$. By §§4 and 10, the eigenvalues of geometric Frobenius on $rho_ell$ at $w$ are
$ q_w alpha_(w,i), quad q_w=q_v " at split places and " q_v^2 " at inert places". $
This agrees with #link(lt+"#page=30")[LTXZZ, the homomorphism preceding Theorem 3.6.3] for $N=3$. Thus the maximal ideal $mm$ specified by $overline(r)$ occurs on the Shimura set. We may enlarge the unramified coefficients to contain all needed residue eigenvalues. We localize $TT_0 ⊗ calO$ at the specified $k$-valued system. This factor is exactly $calO$. In fact the target eigenvalues are rational integers. The Satake transform in #link(lt+"#page=6")[LTXZZ, §2.2] uses integral powers of the norm in rank three. Evaluation is rational by the rational Frobenius polynomials and Weyl invariance, and the operators are integral.

#pagebreak()

#head[15   /   PATCHING INPUT][A zero relative tangent space]
#set text(size:11.95pt)
Apply #link(lt+"#page=30")[LTXZZ, Theorem 3.6.3] over $F^+$ with the CM extension $F$, hermitian space of §10 and level of §11. The multiplier is $eta epsilon_ell^(-2)$ with exponent $mu=1$ in their notation. The residual linear representation over $F$ is absolutely irreducible. In particular the fixed-multiplier deformation problem is representable.

#sub[Hypotheses of the theorem]
The weight $xi=0$ has $a_xi=0$ and $b_xi=2$. Its coefficient system is trivial. The coefficient prime is unramified in $F$ and greater than eight, giving (D0) and (D1). For (D2), apply §3 with $J=F$. Passing to $F(mu_ell)$ leaves an absolutely irreducible action and the scalar twist has no effect on irreducibility. Sections 12–13 give (D3). At every smaller neat level the Shimura variety is still a finite set of complex points. Thus cohomology is concentrated in degree zero even before localization, giving (D4). Nonzero localization follows from §14.

Write $calD$ for the global deformation problem of LTXZZ §3.6. It allows all lifts at the minimal places, imposes the Fontaine–Laffaille condition over $ell$ and is unramified elsewhere. There are no level raising places. The theorem and §14 give
$ R_calD^"univ" simeq TT_mm simeq calO. $
Consequently there is just one deformation class with values in $k[u]\/(u^2)$ as a $calO$-algebra, the constant class. There is also just one class over $calO\/ell^2$, represented by $r$ modulo $ell^2$. The appendix gives this second test and specifies the coefficient convention.

#note[Equivalently, every $adj overline(r)$-valued global cocycle satisfying these tangent conditions is a coboundary. Indeed multiplication of the constant lift by $1+u c(s)$ in the linear factor gives a lift precisely for a cocycle $c$, and strict equivalence changes it by a coboundary.]

#pagebreak()

#head[16   /   THE COMPARISON][From a residual class to a deformation]
#set text(size:11.77pt)
Let $calF$ denote the propagated local conditions of §7. Take
$ x in H^1_calF (K,L_ell \/ell). $
Restrict to $F^+$, extend residue scalars to $k$ and use the skew inclusion in §11. Outside $Sigma^+$ the resulting class is unramified by propagation. At $Sigma_"min"^+$ the local deformation problem is unrestricted. It remains to verify the condition above $ell$.

Let $w|v|ell$ in $F\/F^+$. By §7 the local class over $F_w$ lifts to a class in $H^1_f (F_w,L_ell)$. The integral skew inclusion into the endomorphisms of the lattice of $rho_ell$ sends it to an integral self-extension. Rationally it splits over the crystalline period ring by the definition of the finite condition. As $rho_ell$ is crystalline, this extension is crystalline too, with all Hodge–Tate weights still in $[0,2]$.

Its reduction is an extension in the Fontaine–Laffaille category. Indeed the torsion comparison is exact and fully faithful with image closed under subquotients in this weight interval, and applies to reductions of crystalline lattices. See #link(bo+"#page=14")[Booher, Fact 4.10] and #link(bk)[Bloch–Kato, §4]. The inclusions and projections lift, with their relations, by full faithfulness and exactness. Unramified coefficient extension preserves this assertion.

For split $v$ this is the tangent criterion. For inert $v$ take the invariant subspace under $Gal(F_w\/F_v^+)$, as in the #link(lt+"#page=13")[proof of LTXZZ, Lemma 3.2.6]. Invariance holds because the class came from $F_v^+$ with its polarized action. We use the $Ext^1$ criterion on the two regular constituents. The six-dimensional extension has repeated weights. See the appendix for the filtration argument.

Section 15 now kills the class. The skew inclusion splits, scalar extension is faithful and restriction is injective for $ell$ prime to $[F^+:K]$. Hence $x=0$ for all sufficiently large $ell$. #endproof

#pagebreak()

#head[17   /   DUALITY][Finiteness and the complementary twist]
#set text(size:11.9pt)
By the coefficient sequence, every element of $H^1_f (K,A_ell)[ell]$ lifts globally to $H^1 (K,L_ell \/ell)$. All such lifts satisfy the propagated conditions by §7. Thus §16 implies $H^1_f (K,A_ell)=0$ for all sufficiently large $ell$, since the group is $ell$-primary. Section 7 completes Theorem A. The totally even descent of §6 also applies to the integral conditions by restriction. #endproof

#sub[The Tate dual]
Let $B=R_ell$ or $V_ell$, and put $U_ell=B^* (1)$. Let $e$ be the number of real places where the determinant of $B$ is negative. The rational Greenberg–Wiles formula gives
$ dim H^1_f (K,U_ell)-dim H^1_f (K,B)=e. $
Both global invariant spaces vanish by §3. At finite places away from $ell$ the unramified dimension equals the local invariant dimension. At $v|ell$ the excess of the finite dimension over invariants is
$ dim_(Q_ell) (D_dR (U_ell)\/Fil^0)=2[K_v:Q_ell] $
by the weights $-2,-1,0$. At infinity $R_ell$ has eigenvalues $1,-1,-1$. Hence the invariant dimension for $U_ell$ is two at positive determinant and one at negative determinant. The local conditions are dual by #link(bk)[Bloch–Kato, §3]. Taking ranks in Poitou–Tate and the Euler characteristic formulas gives the stated difference also at two, where the real-place torsion corrections have rank zero.

Consequently the oriented dual has zero rational finite Selmer group at every prime. This also holds for $V_ell^* (1)$ if $delta$ is totally even. When $delta$ is totally odd, §6 yields dimension $[K:Q]$ for $V_ell^* (1)$ instead. For mixed signs the difference formula still holds.

#pagebreak()

#head[18   /   FINITE DUALITY][The two integral conditions]
#set text(size:11.88pt)
Take $B=R_ell$, or $B=V_ell$ when $delta$ is totally even. Use the corresponding lattice $T$ and put $T'=T^* (1)$ and $U_ell=B^* (1)$. For all sufficiently large $ell$,
$ H^1_calF (K,T'\/ell)=0, quad H^1_f (K,U_ell \/ T')=0. $

Here are details of the finite duality step. At a finite place let $M$ denote either lattice and $M_Q$ its rationalization. The preimage $H^1_f (M)$ is saturated in the local lattice cohomology and contains all torsion. Its reduction modulo $ell$ injects into residual cohomology. The coefficient sequence identifies the extra residual invariant dimension with the dimension of $H^1 (M)[ell]$. Hence
$ dim calF_v (M\/ell) - dim H^0 (K_v,M\/ell)
= dim H^1_f (K_v,M_Q)-dim H^0 (K_v,M_Q). $

The two residual conditions annihilate each other because their integral pairings vanish rationally and $H^2 (K_v,ZZ_ell (1))$ is torsion free. Their dimensions sum to the ambient dimension by the displayed formula, rational local duality and the local Euler characteristics. They are thus exact annihilators. At real places $ell$ is odd and the invariant ranks reduce unchanged.

The residual global invariants on both sides vanish by §3. The finite Greenberg–Wiles formula (#link("https://www.jstor.org/stable/2118559")[Wiles, Proposition 1.6]) gives the same difference as §17, here zero. Sections 6 and 16 give the vanishing for $T\/ell$, hence for its dual. Lifting discrete $ell$-torsion as in §17 gives the second assertion.

#note[Combining §§7 and 17, $bigoplus_ell H^1_f (K,U_ell \/ T')$ is finite. This is the dual assertion made on page one.]

#pagebreak()

#head[19   /   GLOBAL DESCENT][Prescribing local cohomology classes]
#set text(size:11.84pt)
Keep the two cases of §18. For a finite set $D$ of finite places write $H^1_(f^D)$ for classes satisfying the finite condition outside $D$, with no condition in $D$. For each $ell$ the rational localization map is an isomorphism
$ H^1_(f^D) (K,U_ell) arrow.r.long
 bigoplus_(v in D) H^1 (K_v,U_ell)\/H^1_f (K_v,U_ell). $
For all sufficiently large $ell$ there is also an isomorphism
$ H^1_(f^D) (K,T') arrow.r.long
 bigoplus_(v in D) H^1 (K_v,T')\/H^1_f (K_v,T'). $
The exclusions are independent of $D$, which may include places over $ell$.

Indeed the kernel is the ordinary finite Selmer group. Rationally it vanishes by §17. Integrally it is torsion for this reason and is zero at large primes by the absence of residual global invariants. The comparison sequence of Poitou–Tate for nested local conditions embeds the cokernel into the dual of the ordinary finite Selmer group on the opposite side, rationally for $B$ and integrally for $B\/T$. These groups vanish by §§5–6 and 17 in the indicated ranges. Rational comparison also follows by tensoring lattice comparison with $Q_ell$. At two the finite real-place corrections vanish under this operation.

For the integral comparison one can take inverse limits of the finite comparison sequences. At each finite level the propagated conditions are orthogonal complements, by the same length argument as in §18 with $ell^n$ in place of $ell$. The compact conditions are their inverse limits by saturation, and the discrete conditions their direct limits by §7. Use a fixed set containing $D$, infinity, ramified places and those over $ell$. Outside it the conditions are unramified, and the finite global groups give exact inverse limits.

#note[This supplies Galois cohomology classes with prescribed local images. Representing them by higher Chow cycles would require an additional regulator argument.]

#pagebreak()

#head[20   /   SCOPE AND SOURCES][What the result measures]
#set text(size:11.95pt)
The untwisted case of §§17–19 with totally even determinant concerns the transcendental part of $H^2 (Xb)(2)$ and its Tate dual. For example the determinant in twist one is trivial for the Kummer surface of the self-product of a non-CM elliptic curve. Indeed the two factors and the diagonal give the three algebraic directions on the square, the sixteen exceptional curves are algebraic, and the remaining representation is the symmetric square of degree one with twist one. Its determinant is trivial by the Weil pairing.

The proofs require no presentation of the surface as a Kummer surface and no modularity of a particular elliptic curve. Related potential automorphy for rank nineteen appears in #link(gu)[Gu, Theorem 1.1]. We make no priority claim. The direct use of the minimal deformation theorem depends on the checks in §§8–16, especially the reduction of the inertial action and the fixed integral Hecke algebra.

#sub[Reference guide]
The links throughout point to the versions used for numbering. For cyclic base change see J. Arthur and L. Clozel, _Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula_, Annals of Mathematics Studies 120, Chapter 3, Theorems 4.2 and 5.1. For the duality comparison see B. Mazur and K. Rubin, _Kolyvagin Systems_, Theorem 2.3.4, or the Poitou–Tate sequence with the indicated local conditions.

#sub[Remaining arithmetic]
The discrete groups here are Selmer groups of geometric Galois modules. Neither the arithmetic Brauer group of $X$ nor a quotient by all constant classes is substituted for them. Finiteness gives no valuation at an exceptional prime. Comparing the two Selmer orders, integral periods, local factors and the normalized analytic value still requires a special-value theorem. In particular a BSD theorem for the degree-one motive of the Kuga–Satake variety alone does not make this comparison.

#pagebreak()

#head[21   /   APPENDIX TO §16][Coefficients in the local deformation]
#set text(size:11.8pt)
There is a wording issue in #link(lt+"#page=11")[LTXZZ, §3.2]. On a torsion object their regularity criterion counts generators over $calO$. For a family over a coefficient ring $R$ we use the relative condition on the graded pieces, as in the proofs of Lemma 3.2.6 and Proposition 3.2.7. A literal count over $calO$ on the entire family would exclude even a constant lift to the dual numbers. The residual criterion is unambiguous.

Write the filtered extension in §16 as
$ 0 arrow.r M arrow.r^i P arrow.r^q M arrow.r 0. $
Set $u=i q$. The sequence is strict on filtrations, hence exact on each graded piece at each embedding. On every nonzero piece of $P$, the kernel and image of $u$ agree and have dimension one. That piece is therefore free of rank one over $k[u]\/(u^2)$. Successive splitting of free quotients gives the required split filtration. Full faithfulness identifies the action of $u$ with the extension endomorphism on Galois modules.

#sub[A check over a cyclic coefficient module]
One can test the same cocycle $c$ from §16 using only $calO\/ell^2$. Put $r_2=r "mod" ell^2$ and compare it with $(1+ell c)r_2$ in the fixed-multiplier problem. This expression uses the canonical identification $k simeq ell calO\/ell^2$. Locally over $F_w$ the second linear representation, viewed as an extension of the residual module by itself, is the Baer sum of the first extension and that of §16. This follows by adding the off-diagonal cocycle in the pullback and pushout description of the sum.

Both extensions are Fontaine–Laffaille, so their Baer sum is too. Multiplication by $ell$ from quotient to subobject is the identity for the first and zero for the added extension. On the sum it is the identity, also on each graded piece. Thus each nonzero piece is free of rank one over $calO\/ell^2$, cyclic even over $calO$. Both lifts satisfy the local condition. Uniqueness in §15 gives a strict conjugacy, whose reduction to first order says exactly that $c$ is a coboundary.