// Typst 0.15. Self-contained. Compile with typst compile K3-Dyadic.typ
#set document(title:"The dyadic comparison for the Kummer square of the modular curve of level eleven",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXX #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) The dyadic comparison at level eleven #h(1fr)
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


#let Sym=math.op("Sym")
#let ad=math.op("ad")
#let Km=math.op("Km")
#let SL=math.frak("sl")
#let diag=math.op("diag")
#let rec=math.op("rec")
#let Fil=math.op("Fil")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let calF=math.cal("F")
#let calH=math.cal("H")
#let calP=math.cal("P")
#let calU=math.cal("U")
#let Len=math.op("length")
#let fin=math.upright("fin")
#let sato="https://arxiv.org/pdf/math/0610426"
#let bm="https://arxiv.org/pdf/2202.04818"
#let fkm="https://arxiv.org/pdf/2603.21471"
#let lev="https://github.com/huiminZheng-collab/K3-BSD/blob/d80be18bb083c0eec4575a020c4b5c9958e2a298/K3-Level.pdf"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let bt="https://www.math.purdue.edu/~tongliu/pub/2BT.pdf"
#let fl="https://www.math.purdue.edu/~tongliu/pub/PDp-1.pdf"
#let fon="https://www.math.uchicago.edu/~fcale/papers/SemistableNewWeb.pdf"
#let pt="https://www.imo.universite-paris-saclay.fr/~kestutis.cesnavicius/poitou-tate.pdf"
#let syn=math.upright("syn")
#let rel=math.upright("rel")
#let un=math.upright("ur")
#let flat=math.upright("fl")
#let ttors=math.upright("tors")
#let pp=math.bb("P")
#let Frob=math.op("Frob")
#let Ext=math.op("Ext")
#let ev=math.upright("ev")
#let Picard=math.op("Pic")
#let calM=math.cal("M")
#let calG=math.cal("G")
#let calE=math.cal("E")
#let calT=math.cal("T")
#let calY=math.cal("Y")
#let calB=math.cal("B")
#let calK=math.cal("K")
#let calV=math.cal("V")
#let cd=math.op("cd")
#let SLm=math.frak("sl")
#let Nx=math.op("N")
#let cr=math.upright("cr")
#let Gm=math.bb("G")
#let cm=math.op("coker")
#let cone=math.op("Cone")
#let ng=math.op("Nyg")
#let val=math.op("val")
#let Lie=math.op("Lie")
#let xt=math.upright("x")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
The dyadic comparison for the Kummer \ square of the modular curve of level eleven]
#v(6pt)
#tops[Supersingular reduction and the syntomic logarithm]
#v(7pt)
Let $E=X_0 (11)$, $X=Km(E times E)$ over $Q$ and $S=Sym^2 H^1 (E)$. Write $T=T_2 E$, $U=Sym^2 T$ in the quotient convention, $W=ad^0 T$ and $D_L=L ⊗ (Q_2 \/ ZZ_2)$ for either lattice $L$.

#note[*Theorem.* With the local conventions of §2,
$ H_f^1 (Q,D_W)=H_f^1 (Q,D_U)=0. $
For the transcendental quotient of $X$ the direct compact determinant exponent is $-1$. With the odd-prime calculation and the period in the #link(lev)[companion paper] this gives the full scalar identity
$ L_fin (S,2) = D_infinity product_p p^(E_p) = D_infinity \/22. $]

We first compute the global groups by a cubic field and a ramification bound. For the local volume at two we use the tensor square before passing to the symmetric quotient. A finite flat pairing bounds the integral image in degree three. This permits an application of #link(fkm)[Flach–Krause–Morin, Theorem 1.2.1] to a difference of four surfaces. We use this preprint as a theorem input. We have not independently verified its proof.

#small[The statement concerns the integral realization comparison for one transcendental summand. Section 17 restores the divisor Euler factors. Section 18 gives a local generalization. We do not identify motivic finite groups. The argument uses no general BSD assumption. This is a research draft without a claim of priority or external peer review.]

#pagebreak()

#head[02   /   LATTICES AND LOCAL CONDITIONS][Working with the quotient lattice]
#set text(size:11.78pt)
Use the curve
$ y^2+y=x^3-x^2-10x-20. $
The discriminant is $-11^5$, the reduction at eleven is split multiplicative and the reduction at two is good supersingular with $a_2=-2$. Use the Betti quotient by geometric divisors. By #link(lev+"#page=16")[the companion, §16] and its geometric Kummer argument, the twisted étale quotient at two is $U$. In particular $U(-1)$ realizes the Tate module of the geometric Brauer group. We distinguish this lattice from the Tate dual $W$ of $U$ at two.

In the bases of a free plane the pairing
$ U times W → ZZ_2 (1), quad (x y,Y) ↦ x ∧ Y y $
is integral and perfect. Indeed for $Y=mat(a,b;c,-a)$ its coordinates on the three monomials are $c,-a,-b$. In the local calculation we also use
$ M=T ⊗ T, quad B=End(T), quad C=ZZ_2 (1). $
The sequence $0 → C → M → U → 0$ starts with the alternating tensor. The map dual to that inclusion is trace on $B$ up to sign.

Write $V_L=L ⊗ Q_2$. At a finite place use the Bloch–Kato condition, unramified away from two and the crystalline kernel at two, on $V_L$. Take its preimage on $L$, its image on $D_L$ and propagate to $L\/2^n$. The image from the lattice equals the preimage from the discrete group as in #link(lev+"#page=10")[the companion, §10]. At the real place the rational condition is zero and the same rules apply. In particular the whole integral degree-one group is retained. Use the three places two, eleven and infinity in compact cohomology, with unramified conditions at all other places.

#pagebreak()

#head[03   /   THE RESIDUAL REPRESENTATION][Two different integral lattices]
#set text(size:11.82pt)
The three nonzero points of $E[2]$ have abscissas satisfying
$ 4 x^3-4 x^2-40 x-79=0. $
One root is $(3 alpha^2-7alpha+4)\/2$ with $g(alpha)=0$,
$ g(x)=x^3-x^2+x+1, quad g(t-1)=t^3-4t^2+6t-2. $
The latter is Eisenstein at two. The discriminant of $g$ is $-44$, a nonsquare also over $Q_2$. Thus both the global and the local image at two are $S_3$. The cubic field $F=Q(alpha)$ has a single prime over two with ramification index three. The splitting field locally is tame, with unramified quadratic subfield since $-11 ≡ 5$ modulo eight.

#sub[Trace zero in characteristic two]
Write $A=E[2]$. As $S_3$-modules one has
$ W\/2 ≃ FF_2 ⊕ A, quad mat(a,b;c,a) ↦ (a+b+c,(b,c)^t). $
Check this on a transvection and the interchange matrix. The second summand is also the augmentation kernel on three points, by sending each nonzero vector to the sum of the other two basis symbols. Constant vectors split the sum map. The scalar line in $W\/2$ is the first summand. It is important that trace on endomorphisms does not split by scalar matrices at two.

The dual $U\/2$ likewise has a one-dimensional invariant space, spanned by $x^2+x y+y^2$ for a basis $x,y$. At eleven in a Tate basis inertia contains $x ↦ x$, $y ↦ y+x$ since the parameter has valuation five. Invariance of $a x^2+b x y+c y^2$ modulo four forces $b+c=2c=0$ modulo four. Thus the global invariant cannot lift and $D_U^(G_Q)$ has order two.

#pagebreak()

#head[04   /   TATE UNIFORMIZATION][Two local connecting classes]
#set text(size:11.72pt)
At eleven let $H=diag(1,-1)$ and $N=E_(12)$ in the Tate basis of §3. The centralizer of the inertia generator in $W\/2^n$ has lower entry zero and twice the diagonal zero. Frobenius multiplies $N$ by eleven and changes $H$ by an even multiple of $N$. Consequently
$ D_W^(G_11)=⟨H\/2,N\/2⟩ ≃ (ZZ\/2)^2, quad
"#" D_W^(G_Q)=2, $
the second assertion by §3. The rational unramified condition vanishes. Its integral preimage is the connecting image of these invariants.

For $s$ in the decomposition group write
$ rho(s)=mat(chi(s),b(s);0,1) $
on $T$, with cyclotomic character $chi$. The reductions of the two connecting cocycles are
$ overline(b)(s) N, quad ((chi(s)-1)\/2 " mod " 2) N. $
The first coefficient is the ramified Kummer character of the Tate parameter $q$, and the second is nonzero unramified. The square class of $q$ is that of $-11$. Indeed $q=j^(-1)+O(j^(-2))$, $j=c_4^3 \/Delta$ and $c_4=496 ≡ 1$ modulo eleven.

Under §3 the vector $N$ corresponds to $(1,x)$. The vector component $overline(b)x$ is the coboundary of $y$. Thus for any propagated global class the $A$ component is unramified at eleven. If that component vanishes, the scalar character at eleven belongs to the span of $[-11]$. Indeed an unramified character times $x$ is nonzero in cohomology if the character is nonzero. A possible coboundary vanishing on inertia must come from an inertia-fixed vector, hence from the fixed line $FF_2 x$.

#pagebreak()

#head[05   /   THE GLOBAL ARGUMENT][A unit with too much ramification]
#set text(size:11.55pt)
At two lift a finite class for $W\/2$ to $W$ and form the corresponding self-extension of $T$ via endomorphisms. It is crystalline rationally. The integral lattice comes from a two-divisible group by #link(bt+"#page=5")[Liu, Theorem 2.2.1], including at two. Modulo two the finite flat group therefore has trivial action by upper ramification groups $G^u$ for $u>1$, by #link(fon+"#page=6")[Fontaine’s bound in Serre numbering]. On these groups the residual action on $A$ is trivial, so the self-extension cocycle itself is zero. This argument requires no injectivity on cohomology from trace zero to endomorphisms.

By §3 and Shapiro, the $A$ component gives a square class in $F$ of square norm. Away from two all valuations are even by §4 and unramifiedness. The remaining valuation is even by the norm. The Minkowski bound is at most $(4\/pi)(6\/27)sqrt(44)<2$, hence the representative can be taken to be a unit. Dirichlet’s theorem and the norm of $-1$ leave at most one nontrivial class.

That candidate is $-alpha=1-t$ of norm one. In the cubic completion the element $z=sqrt(1-t)-1$ satisfies $z^2+2z+t=0$, Eisenstein. The derivative $2(z+1)$ has normalized valuation six upstairs. Thus the unique upper break of this quadratic extension is five. The tame cubic base change multiplies positive upper indices by three, so the bound above allows at most three. This eliminates the candidate.

The remaining scalar class is supported at two and eleven. An odd valuation at two would give break two by the Eisenstein square-root equation. Of the classes generated by $-1$ and $11$, only $1,-11$ satisfy §4. The connecting class of the global invariant $H\/2$ is nonzero at eleven and satisfies every condition. Hence the residual group has order two, and propagation gives $H_f^1 (Q,D_W)=0$.

#pagebreak()

#head[06   /   DUALITY AT TWO][The real condition and the exponent]
#set text(size:11.5pt)
Complex conjugation acts by a transposition modulo two since $g$ has one real root. Choose $x$ with $x,c x$ independent modulo two. In this integral basis $U$ is the sum of the regular and trivial modules, $W$ the sum of the regular and sign modules. Thus $H^1 (RR,U)=0$, $H^1 (RR,W)=ZZ\/2$ and $H^1 (RR,D_W)=H^2 (RR,W)=0$. Modulo two the propagated condition is zero on $U$ and the full one-dimensional group on $W$. These are exact annihilators.

At finite places apply the dimension and orthogonality argument of #link(lev+"#page=10")[the companion, §10]. The global residual invariant dimensions cancel. The local excess for $W$ at two is one, and at infinity it is $1-2=-1$. The Greenberg–Wiles formula gives residual order two also on $U$. Both discrete groups vanish by propagation. At every finite level the two Selmer groups are connecting groups of order two. Each integral global finite group has order two as well, by finite generation and reduction at every level.

Use the direct compact determinant of #link(lev+"#page=11")[the companion, §§11–12], with ordinary real cochains in the compact fiber. At two this fiber is perfect. For finite coefficients the restriction in degrees at least three is an isomorphism to the real terms by #link(pt+"#page=21")[Česnavičius, Corollary 4.11], and one passes to limits by finiteness. Compact duality in degrees two and three is unchanged by replacing Tate real cochains by ordinary cochains.

The Selmer fiber for $U$ has first and third groups of order two, middle group zero by §5 and $H^1 (RR,D_W)=0$. There is no degree-one real correction. With $u_v$ measured relative to the integral inverse local determinant we obtain
$ E_2=u_2+u_11-1-1. $

#pagebreak()

#head[07   /   THE LOCAL PROBLEM][The exponent required at two]
#set text(size:11.75pt)
At eleven the conditions on $a x^2+b x y+c y^2$ in $D_U$ from inertia are $b=-c$ and $2c=0$. Arithmetic Frobenius sends $x$ to $11x$ and $y$ to $y+h x$. Its extra contribution to the first coefficient is $c(h^2-11h)=0$ and it fixes the last two coefficients. Hence
$ Len D_U^(G_11)=v_2 (11^2-1)+1=4. $
The geometric Euler determinant is $1-11^(-2)$. Thus $u_11=4-3=1$ and $E_2=u_2-1$.

#sub[Volume conventions]
For $L=M,U,C$ at two put $P_L=det(1-phi | D_cris (V_L))$. These are nonzero. Use the tangent lattice induced by integral de Rham cohomology of the smooth model, twisted by the standard Tate generator. For $U$ this gives $omega theta,theta^2$ with $omega$ minimal and $omega ∧ theta$ of cup product one, using an integral complementary class. Write $m_L$ for the valuation of the determinant of the free finite lattice in inverse exponential coordinates, minus the length of integral finite torsion.

Under identity cancellation in the rational two-term complex, the inverse determinant generator is the exponential volume times $P_L^(-1)$. Hence $u_2 (L)=-v_2 (P_L)-m_L$. The Frobenius polynomial on untwisted degree one is $z^2+2z+2$ and we obtain
$ P_U=(1-1\/2)(1+1\/4), quad P_C=1-1\/2, quad P_M=P_C P_U. $
Thus $m_M=4$ is the desired tensor volume. The issue is to reach the full integral finite group from a comparison theorem for complexes of a smooth proper model.

#pagebreak()

#head[08   /   A DIFFERENCE OF SURFACES][Extracting the tensor square integrally]
#set text(size:11.78pt)
Write $R=ZZ_2$, $K=Q_2$, $k=FF_2$ and $P=pp_R^1$. In §§8–15 use $E$ also for the smooth elliptic model over $R$. There is a finite flat map $f:E → P$ of degree three given by $y$. Indeed the pole divisor is $3O$ on both fibers. The morphism is proper and quasi-finite, and flat by regularity of the target and the Cohen–Macaulay criterion.

For any contravariant complex $A$ on these models let $A^times$ denote the total cofiber of the pullback square on the products
$ P P, quad E P, quad P E, quad E E $
in this order. Juxtaposition denotes the fiber product. First take cofibers in the first variable and then in the second. Its determinant is the product for $E E$ and $P P$ divided by those for $E P$ and $P E$. Use the same notation after base change or completion. We call this the cross term.

For geometric étale cochains the cofiber of $f^*$ has only degree one, since the maps in degrees zero and two multiply by one and three. Künneth and Galois descent thus give for $r>=1$
$ R Gamma_et ( -_K, ZZ\/2^r (2))^times ≃ R Gamma(K,M\/2^r)[-2] . $
The same holds with $ZZ_2$ coefficients. Integral de Rham cohomology has the analogous cross term with its tensor filtration, by Künneth and Hodge degeneration for curves. In particular the complex modulo $Fil^2$ has cross cohomology only in degree two, the rank-three tangent lattice $t_M$.

The odd degree of $f$ is useful here. No division by the order of the transposition of the factors, or integral decomposition of $M$ into symmetric and alternating summands, is required.

#pagebreak()

#head[09   /   ABSOLUTE SYNTOMIC COHOMOLOGY][Restriction to the generic fiber]
#set text(size:11.48pt)
Write $calT_r (n)$ for Sato’s étale twist modulo $2^r$. All four surfaces are smooth proper over the henselian discrete valuation ring $R$. By #link(bm+"#page=25")[Bhatt–Mathew, Theorem 5.8] these twists agree multiplicatively with syntomic twists. The pullbacks agree by uniqueness in #link(sato+"#page=5")[Sato, T6]. By proper base change and #link(bm+"#page=2")[Bhatt–Mathew, Example 1.4], cohomology is the syntomic cohomology of the formal completion. The generic restriction is the étale comparison, via the gluing description of the twist.

#sub[The cross term on cohomology]
The pullbacks split via one third of the finite trace by #link(sato+"#page=34")[Sato, T7]. These splittings commute across the two variables. For the square with arrows $a:E E → P E$, $b:E E → E P$, $c:P E → P P$ and $d:E P → P P$, one has $a_* b^*=c^* d_*$ by finite base change and uniqueness. Indeed the two maps from $c^* R d_* calT_r (n)$ to $calT_r (n)$ agree generically. The source has degrees at most $n$ by finiteness and T2, while the support complex starts at $n+1$ by T3. The same reasoning proves the degree identity. Thus the cohomology of the total cofiber is the simultaneous complementary summand in the cohomology of $E E$.

For $r=1,n=2$, write $Y$ for the special fiber at any vertex. By T3 the support groups vanish below degree three and in degree three equal $H^0 (Y,Omega^1_"log")=0$. Indeed the global forms are pulled back from supersingular elliptic factors and killed by Cartier, whereas logarithmic forms are fixed. Thus restriction to the generic fiber is injective through degree three, also on cross terms.

#pagebreak()

#head[10   /   TWO EXTREMES][Purity and the special fiber]
#set text(size:11.67pt)
All four models have absolute dimension three. The #link(sato+"#page=52")[local duality theorem of Sato, 10.1.1] pairs $H^i (calT_1 (2))$ perfectly with $H_Y^(7-i) (calT_1 (1))$. The latter is zero for $i>5$ and equals $H^0 (Y,FF_2)$ for $i=5$, by T3. Each fifth group has dimension one, so the split pullbacks there are isomorphisms. The mod-two cross term vanishes above degree four. By §§8–9 it also vanishes below degree two.

#sub[Removing the special fiber]
The special-fiber syntomic twist modulo two is $Omega^2_"log" [-2]$ by #link(bm+"#page=1")[Bhatt–Mathew, Example 1.3]. On these smooth surfaces the top-degree #link("https://www.lcv.ne.jp/~smaki/articles/duality_JSZ-final-2017July24.pdf#page=7")[Cartier sequence] on the étale site is
$ 0 → Omega^2_"log" → Omega^2 →^(1-C) Omega^2 → 0. $
Indeed every top form is closed. Künneth gives cross cohomology of $Omega^2$ only in degree zero, generated by the exterior product of the two invariant differentials. Pullback on $H^1 (Omega^1)$ on the curves is multiplication by three in characteristic two. The invariant differential reduces to $d x$ on the affine model. Hence the exterior product is exact at the generic point and killed by Cartier. Thus $1-C$ is invertible on the cross term.

By derived completeness the integral special-fiber syntomic cross term vanishes. Consequently relative syntomic cohomology, defined by the fiber of restriction to the special fiber, agrees on the cross term with absolute syntomic cohomology. Denote their common $ZZ_2$-complex by $Z$.

#pagebreak()

#head[11   /   THE SYNTOMIC INPUT][The relative determinant]
#set text(size:11.58pt)
Apply #link(fkm+"#page=4")[Flach–Krause–Morin (FKM), Theorem 1.2.1(a),(c),(d)] to the four formal completions with $n=2$. They are smooth proper, hence have finite Tor amplitude and perfect cotangent complexes. The factorial terms are one. We use the determinant statement in (c) without any small-weight assumption. By (a) and §8 the perfect complex $Z$ has rational cohomology only in degree three, of dimension three.

The absolute derived de Rham complex of the special fiber modulo $Fil^2$ has graded contributions
$ calO_Y, quad L_(Y\/ZZ_2)[-1]. $
Transitivity for the cotangent complex contributes $calO_Y [1]$ and $Omega^1_(Y\/k)$ to the second piece before the shift. Thus on cross terms the lengths are one, one and two, all in degree two after shifting, by coherent Künneth. This calculation needs no splitting of the cotangent triangle.

In the rational identification with absolute de Rham cohomology, the determinant of the relative truncated complex on the cross term is $2^4 det t_M$. Indeed the removed finite complex in even degree has determinant $2^(-4) ZZ_2$. Taking the alternating product of the four equalities in FKM (c) therefore gives
#note[$ det("log") (det Z)=2^(-4) det^(-1) t_M. $]

By FKM (d) the rational restriction in degree three is the logarithm followed by the Bloch–Kato exponential. Here one can take compatible rational Galois decompositions on the curves using the origin and infinity for the degree-two classes, since $f^*(infinity)=3O$, and tensor them. Project the rational comparison square to the cross term. Since $P_M!=0$, the restriction identifies $H^3 (Z) ⊗ Q_2$ with $H_f^1 (K,V_M)$. The integral image remains to be checked.

#pagebreak()

#head[12   /   FINITE FLAT EXTENSIONS][Producing two independent classes]
#set text(size:11.8pt)
Recall $B=End(T)$, $A=T\/2$, $K=Q_2$ and $R=ZZ_2$. The integral group $H_f^1 (K,B)$ has rank two. Indeed the rational invariants have dimension one and the tangent dimension is one. The invariants are scalar at every finite level. Modulo two this follows from the full $S_3$ image, and inductively one subtracts a scalar and divides by two. Thus the group is torsion-free. It is saturated by definition, so the reductions of a basis give independent classes
$ e_1,e_2 in H^1 (K,End(A)). $

Each is represented by the generic fiber of a finite flat self-extension of $calG=E[2]$ over $R$, killed by two. Indeed an integral finite class on $B$ gives a lattice in a crystalline self-extension, just as in §5. Take the two-torsion of its divisible group. Take the schematic closure of the marked subobject and the finite flat quotient.

#sub[Why the two end terms are the prescribed models]
Any finite flat model of $A$ is connected with connected dual. Otherwise a nonzero étale quotient gives an unramified quotient of this irreducible ramified representation or of its dual. The model is killed by two by flatness. Apply #link("https://msp.org/ant/2018/12-5/ant-v12-n5-p02-s.pdf#page=7")[Fontaine’s connected Honda classification, Brumer–Kramer, Theorem 2.4(ii)].

The Dieudonné space has dimension two over $k$. Both $F,V$ are nilpotent with $F V=V F=0$. The Honda subspace maps isomorphically to the quotient by $F$ and $V$ is injective on it. Thus both operators have rank one and, in a basis $x,y$ with $x$ in the Honda line, $F x=V x=y$, $F y=V y=0$. This determines the model. There is no marking ambiguity since $"Aut"_(G_K)(A)$ is trivial.

#pagebreak()

#head[13   /   INTEGRAL ORTHOGONALITY][A bound in degree three]
#set text(size:11.52pt)
Use fppf cohomology on $E E$ and the two classes $xi_i in H^1 (E E,calG)$ of the multiplication-by-two torsors pulled back from the factors. For either extension $e$ of §12 write $partial_e$ for its connecting map and $lambda$ for the Weil pairing. Form
$ c_e=lambda_* (partial_e xi_1 ∪ xi_2) in H^3_flat (E E, mu_2). $
This group equals $H^3 (E E,calT_1 (1))$ by #link(bm+"#page=2")[Bhatt–Mathew, Example 1.5] and #link(sato+"#page=25")[Sato, Proposition 4.5.1].

On the generic fiber the boundary is the Yoneda product by the Galois extension class. The geometric component of the multiplication torsor is the identity on $A$, by the action of the geometric fundamental group on division points. Its restriction at the origin is zero. Hence the cross component of $c_e$ is induced by
$ End(A) → dual(A ⊗ A, mu_2), quad Z ↦ ((v,w) ↦ lambda(Z v,w)). $
This is an isomorphism. In the Hochschild–Serre filtration the two geometric degree-one classes are identities and the extension is in base degree one. In the cross term only geometric degree two remains, so this calculation on the graded piece determines the class. The two generic cross classes are independent.

The cup product with a degree-three twist-two class from the model has generic trace zero. Indeed the #link(sato+"#page=5")[Sato product and proper trace] land in $H^2 (R,calT_1 (1))=0$ by Kummer, since $Pic(R)=Br(R)=0$. The two generic complementary projections are self-adjoint for the trace pairing by the projection formula. Thus the cross image is orthogonal to both classes.

The ambient $H^1 (K,M\/2)$ has dimension six by local Euler characteristic and the invariant dimensions one on both sides. The cross pairing is perfect by local duality. By §9 we conclude
$ dim H^3 (Z ⊗^L FF_2) <= 6-2=4. $

#pagebreak()

#head[14   /   SATURATION][Recovering the entire integral group]
#set text(size:11.65pt)
Write $bar(Z)=Z ⊗^L FF_2$. By §§8–9, $H^2 (bar(Z))$ injects into $(M\/2)^(G_K)$, a line. It hits that line. On $E E$ take the first Chern class of the diagonal in twist one and multiply by the section $-1$ of $mu_2$, in degree zero of twist one. Its geometric cross component is nonzero since the diagonal induces the identity on degree one. The section is taken on the integral model and restricts to the nontrivial root of unity in characteristic zero.

The group $H^2 (Z)$ has rank zero and no two-torsion by §§10–11 and the coefficient sequence in degree one. Hence it vanishes, and
$ H^2 (bar(Z)) ≃ H^3 (Z)[2]. $
Now $H^3 (Z)$ has rank three with one cyclic torsion summand. Its reduction already accounts for dimension four in §13. Thus $H^4 (Z)[2]=0$ and $H^4 (Z)=0$ by rational vanishing. All other degrees vanish by perfection and §10.

Write $A'=H^3 (Z)$ and $B'=H^1 (K,M)$. Restriction is rationally injective by §11. It is an isomorphism on two-torsion by naturality of connecting maps, since $B'[2] ≃ (M\/2)^(G_K)$ by $M^(G_K)=0$. Thus it is injective. The map $A'\/2 → B'\/2$ is injective by §9 and the natural injections into cohomology with reduced coefficients. Exactness of
$ A'[2] → B'[2] → (B'\/A')[2] → A'\/2 → B'\/2 $
now gives a torsion-free cokernel.

#note[It follows that $H^3 (Z)$ maps isomorphically to $H_f^1 (K,M)$, the full preimage of the rational finite space. In degree three the determinant is inverse. Thus §11 gives $m_M=4$, equivalently volume $2^(-4)$ including torsion, and $u_2 (M)=0$.]

#pagebreak()

#head[15   /   THE TRACE MAP][A primitive unramified class]
#set text(size:11.8pt)
One cannot project onto the alternating summand of $M$ integrally by the usual idempotent at two. We instead prove exactness of the integral finite groups in the sequence of §2.

First, the trace map
$ H_f^1 (K,B) → H_f^1 (K,ZZ_2) $
is onto. The target is generated by the unramified additive character $h$ sending arithmetic Frobenius to one. Let $R_3$ be a lift to $B$ of a three-cycle matrix acting on $A$. Its residual square equals itself plus the identity. Conjugation by a transposition interchanges these two matrices. The sign character is the reduction of $h$ by §3. Consequently
$ g ↦ frac(h(g) I+g dot R_3-R_3,2) $
is an integral endomorphism cocycle. Here the action on $B$ is conjugation. Rationally the class is half the scalar unramified class, hence finite. Its trace is $h$.

#sub[Adjusting an integral lift]
Every class $z in H_f^1 (K,U)$ lifts to $y in H^1 (K,M)$ since $H^2 (K,C) → H^2 (K,M)$ is injective. Indeed composing with the exterior map gives multiplication by two on $ZZ_2$. By rational splitting, $y$ is a rational finite lift of $z$ plus the image of some $a in H^1 (K,Q_2 (1))$.

Pair $y$ with the integral finite class above. The finite lift contributes zero by Bloch–Kato orthogonality. The remaining pairing is, up to sign, that of $a$ with $h$. It is integral since both original classes are integral. Thus the Kummer valuation of $a$ is integral. Subtract an integral class from $H^1 (K,C)$ of that valuation. The result is finite and still lifts $z$.

#pagebreak()

#head[16   /   THE RESULT][The remaining factor of two]
#set text(size:11.85pt)
There are no rational invariants on $U$ by §7, so $H^1 (K,C)$ injects into $H^1 (K,M)$. The rational splitting also shows that its intersection with the finite condition is its own finite condition. Thus §15 gives
$ 0 → H_f^1 (K,C) → H_f^1 (K,M) → H_f^1 (K,U) → 0. $
On tangent lattices the alternating tensor $omega ⊗ theta-theta ⊗ omega$ is primitive modulo $omega ⊗ omega$. It generates the line for $C$ by the cup pairing, up to sign, and the quotient has basis $omega theta,theta^2$. The determinant comparison is therefore multiplicative by naturality of the exponential and exactness, including torsion.

For $C$ the integral finite group is the completed unit group and the inverse exponential is the ordinary logarithm by #link(bk+"#page=27")[Bloch–Kato, Example 3.10.1]. Its free image is $4 ZZ_2$ and its torsion has order two. Hence $m_C=2-1=1$.
#note[$ m_U=m_M-m_C=3, quad u_2 (U)=-v_2 (P_U)-3=0.
  $ $ E_2=0+1-1-1=-1. $]
Combining with the odd product $1\/11$ in the #link(lev)[companion] proves the asserted scalar identity in the same Betti quotient and rational tangent basis. Replacing $theta$ by another complement of cup product one changes these tangent determinants by one. #endproof

#small[The local tensor calculation uses good reduction at two of the elliptic curve. It does not require a smooth Kummer model at two. The use of quotient lattices throughout is essential for matching the real period. The proof leaves open comparisons for general K3 surfaces, including those needing higher Chow regulator columns.]

#pagebreak()

#head[17   /   RETURN TO THE SURFACE][The pole and the complete finite product]
#set text(size:11.87pt)
Let $F$ be the cubic field in §3, $J$ its Galois closure and $r_L$ the residue of the Dedekind zeta function of $L$ at one. We now restore the algebraic Euler factors.

#sub[The divisor orbits]
The elliptic curve has no complex multiplication by its nonintegral $j$-invariant. Its square contributes the two factors and the diagonal, all defined over $Q$. The other sixteen geometric divisor classes come from the exceptional curves indexed by $A times A$. These classes and the first three give the rational divisor representation by the Kummer construction. Each exceptional class is fixed, after twist one, by the stabilizer of its indexing point.

The simultaneous $S_3$ action has the five orbits represented by
$ (0,0), quad (0,x), quad (x,0), quad (x,x), quad (x,y) $
for distinct nonzero $x,y$. The last stabilizer is trivial since the two vectors form a basis. The orbit fields are $Q,F,F,F,J$ up to isomorphism. Thus the invariant divisor rank is eight.

The rational decomposition respects inertia and Frobenius at every finite place, by choosing a coefficient prime different from its residue characteristic. Artin formalism, also at ramified places, gives
$ L_fin (H^2 (X),s) = zeta_Q (s-1)^4 zeta_F (s-1)^3 zeta_J (s-1) L_fin (S,s). $
The value for $S$ is nonzero. Hence the order of the pole at two is eight and
#note[$ lim_(s→2) (s-2)^8 L_fin (H^2 (X),s)
= r_F^3 r_J D_infinity product_p p^(E_p)
= frac(r_F^3 r_J D_infinity,22). $]
Each residue may equivalently be written by the analytic class number formula. This restores the divisor contribution analytically. The integral assertions of §1 refer to the transcendental quotient.

#pagebreak()

#head[18   /   LOCAL SCOPE][Two supersingular elliptic curves]
#set text(size:11.6pt)
*Corollary.* For any two elliptic curves $E_1,E_2$ over $Q_2$ with good supersingular reduction, the tensor $M'=T_2 E_1 ⊗ T_2 E_2$ has $u_2 (M')=0$ for the good integral tangent volume. For a single such curve the same holds for its symmetric quotient.

*Proof.* For each curve the residual local image is $S_3$. Indeed all two-torsion reduces to the origin. In the formal group, multiplication by two has linear coefficient two and its first unit coefficient in degree four by height two. Every nonzero two-torsion parameter therefore has valuation $1\/3$. The image is transitive and cannot be cyclic of order three since a totally ramified cyclic cubic extension of $Q_2$ is impossible by tame inertia. The wild image is a normal two-subgroup, hence trivial. Inertia has order three and the sign character is unramified.

By the Honda argument in §12 both finite flat two-torsion schemes are isomorphic to $calG$. Apply the same four-surface construction, using the degree-three coordinate maps on minimal Weierstrass models. The special Cartier calculation persists since Cartier kills invariant differentials. The two classes of §13 can use the very same extensions of $calG$ from §12, identifying the torsor coefficients by the two isomorphisms. In §14 replace the diagonal class in twist one by the Weil cup product of the two multiplication torsors. Its geometric cross component is the perfect pairing on the two identified planes. Again multiply by $-1$ in twist one.

All the dimension bounds and the saturation argument now hold unchanged. The tensor crystalline slopes are all $-1$, hence $v_2 (P_(M'))=-4$. This gives the tensor assertion. For a self-product the trace argument of §§15–16 applies because the sign character is unramified, giving the symmetric assertion. #endproof

#small[This corollary concerns local volume alone. The global ramification argument of §§3–6 and the divisor orbit calculation of §17 are specific to the level-eleven example.]