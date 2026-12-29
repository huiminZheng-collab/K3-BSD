// Typst 0.15. Self-contained. Compile with typst compile K3-Fifteen.typ
#set document(title:"The leading coefficient of the Kummer square of X0(15)",author:"Research note",keywords:("K3 surfaces","syntomic cohomology","Selmer groups","Kummer surfaces"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XLII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) The Kummer square of X₀(15) #h(1fr)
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
#let Br=math.op("Br")
#let im=math.op("im")
#let Xb=math.overline("X")
#let dual=math.op("Hom")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]
#let an=math.upright("an")
#let rank=math.op("rank")
#let ZZ=math.bb("Z")
#let FF=math.bb("F")
#let CH=math.op("CH")
#let Pic=math.op("Pic")
#let End=math.op("End")
#let old=math.upright("old")
#let calX=math.cal("X")
#let calO=math.cal("O")
#let at="https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf"
#let Sp=math.op("Spec")
#let deg=math.op("deg")
#let RR=math.bb("R")

#let calE=math.cal("E")
#let Km=math.op("Km")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let Len=math.op("length")
#let fin=math.upright("fin")
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let Frob=math.op("Frob")

#let forms="https://github.com/huiminZheng-collab/K3-BSD/blob/5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let calS=math.cal("S")

#let even="https://github.com/huiminZheng-collab/K3-BSD/blob/3a4f7ae7bc71164946701d1ee0d63b2cf17f432b/K3-Even.pdf"
#let sz="https://arxiv.org/pdf/0911.2261"
#let sst="https://ems.press/content/book-chapter-files/27505"
#let nnz="https://arxiv.org/pdf/1309.7620"
#let calP=math.cal("P")
#let calF=math.cal("F")
#let coker=math.op("coker")

#let pt="https://www.math.uni-bonn.de/people/kestutis/poitou-tate.pdf"
#let tor=math.upright("tors")
#let calA=math.cal("A")
#let calG=math.cal("G")
#let calU=math.cal("U")
#let Tr=math.op("Tr")
#let bm="https://arxiv.org/pdf/1807.04725"
#let ct=math.op("Cotor")
#let calT=math.cal("T")
#let Div=math.upright("div")
#let Hom=math.op("Hom")
#let ch=math.op("cl")

#let urlzc="https://github.com/huiminZheng-collab/K3-BSD/blob/a314c92cc03992c556b49260ed62064cf1a7253a/K3-ZeroCycles.pdf"
#let urlur="https://github.com/huiminZheng-collab/K3-BSD/blob/a314c92cc03992c556b49260ed62064cf1a7253a/K3-Unramified.pdf"
#let diag=math.op("diag")
#let Nm=math.op("Nm")
#let sato="https://arxiv.org/pdf/math/0610426"
#let bhm="https://arxiv.org/pdf/2202.04818"
#let fkm="https://arxiv.org/pdf/2603.21471"
#let bhl="https://arxiv.org/pdf/2201.06120"
#let li="https://arxiv.org/pdf/1403.2538"
#let pag="https://arxiv.org/pdf/2102.08022"
#let bk86="https://www.numdam.org/article/PMIHES_1986__63__107_0.pdf"
#let cp="https://arxiv.org/pdf/1301.6326"
#let och="https://www.ochiai.math.sci.titech.ac.jp/lind.pdf"
#let ci="https://www.math.u-bordeaux.fr/~obrinon/publications/pst.pdf"
#let syn=math.upright("syn")
#let fib=math.upright("fib")
#let gr=math.upright("gr")
#let rel=math.upright("rel")
#let Fil=math.upright("Fil")
#let fr=math.upright("fr")
#let corank=math.upright("corank")
#let vee=math.op("∨")
#let katz="https://static1.squarespace.com/static/60d92f4398f4bb6a7b5a99c6/t/67a98f65b067ca1169a4750d/1739165541844/Katz%2B-%2BSerre-Tate%2Blocal%2Bmoduli.pdf"
#let ort="https://github.com/huiminZheng-collab/K3-BSD/blob/a314c92cc03992c556b49260ed62064cf1a7253a/K3-Orthogonal.pdf"
#let fm="https://arxiv.org/pdf/1605.01277"
#let bw="https://www.math.ens.psl.eu/~benoist/articles/hodgereel1.pdf"
#let sat=math.upright("sat")
#let dsh=math.op("♯")
#let per=math.upright("per")

#let bt="https://www.math.purdue.edu/~tongliu/pub/2BT.pdf"
#let fon="https://www.math.uchicago.edu/~fcale/papers/SemistableNewWeb.pdf"
#let sav="https://math.jhu.edu/~savitt/papers/pdfs/cdt_corrected.pdf"
#let ddt="https://wstein.org/edu/Fall2003/252/references/darmon-diamond-taylor/Darmon-Diamond-Taylor-Fermats_Last_Theorem.pdf"
#let db="https://www.lmfdb.org/EllipticCurve/Q/15a1/"
#let chou="https://msp.org/pjm/2019/302-2/pjm-v302-n2-p05-p.pdf"
#let Sym=math.op("Sym")
#let ad=math.op("ad")
#let pp=math.bb("P")
#let NS=math.op("NS")
#let cc=math.bb("C")
#let dd=math.upright("d")
#let Mat=math.op("Mat")
#let calB=math.cal("B")
#let calM=math.cal("M")
#let ur=math.upright("ur")
#let Gal=math.op("Gal")
#let lcm=math.op("lcm")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:23pt,weight:"bold",hyphenate:false)[#set par(justify:false)
The leading coefficient of the \ Kummer square of $X_0 (15)$]
#v(7pt)
#tops[A scalar determinant calculation at every prime]
#v(6pt)
#set text(size:12.12pt)
Let $E$ be the elliptic curve
$ y^2+x y+y=x^3+x^2-10x-10 $
over $Q$, and let $X=Km(E times E)$ be the minimal resolution of the quotient by simultaneous inversion. Put $calA=(i\/2) integral_(E(cc)) omega ∧ overline(omega)$ with $omega=dd x\/(2y+x+1)$. Use the finite Hasse–Weil function with all bad factors included.

#note[*Theorem.* The pole at two has order nineteen. In the rational coordinates of §§2–6 the real comparison determinant is $D_infinity=2 pi calA$. The valuations of the specified rational generator against the direct integral compact determinant satisfy
$ E_p=cases(-1 quad & "if " p=3 " or " 5, 0 quad & "otherwise".) $
Consequently
$ lim_(s→2) (s-2)^19 L_fin (H^2 (X),s)
= D_infinity product_p p^(E_p) = frac(2 pi calA,15). $]

The finite calculation is independent of the Rankin–Selberg evaluation. At two the residual representation of the elliptic curve is trivial. The discrete dual Selmer group still vanishes, and the local volume acquires a factor of two. We detect it by evaluating a cup product on the good integral model of the square.

This is the scalar, rank-zero comparison for full middle cohomology in the specified determinant convention. We use the syntomic comparison and volume theorems of #link(fkm)[Flach, Krause and Morin] as preprint inputs. We make no assertion about integral equivariant refinements, injectivity of a motivic realization, or priority.

#pagebreak()

#head[02   /   THE SURFACE][A rational splitting at every place]
#set text(size:12.55pt)
The displayed equation is the #link(db)[optimal model of level fifteen, 15.a5]. It has $Delta=15^4$, $j=111284641\/50625$ and $a_2=-1$. The reductions at three and five are multiplicative, respectively nonsplit and split. Completion of the square gives
$ (y+(x+1)\/2)^2=(x-3)(x+1)(x+13\/4). $
In particular all two-torsion is rational and the nonintegral $j$ excludes complex multiplication.

Blow up the sixteen fixed points. Pullback along the degree-two quotient identifies the rational cohomology of $X$ with the invariant part. In degree two, all classes are invariant. Künneth and the blowup formula give compatible rational decompositions in Betti, de Rham and étale realizations,
$ H^2 (X) ≃ Q(-1)^18 ⊕ (H^1 (E) ⊗ H^1 (E)). $
Take the two factor divisors and sixteen exceptional classes upstairs as coordinates for the first summand. In the tensor summand the normalized diagonal $Delta_E-E times 0-0 times E$ supplies the remaining algebraic class. Indeed the two axes and $End(E_(overline(Q)))=ZZ$ describe the divisor group of the square modulo algebraic equivalence up to isogeny. All nineteen algebraic lines are rational over $Q$.

#sub[The lattice for the calculation]
Write $T=T_p E$ and $chi$ for the cyclotomic character. The second summand at twist two has lattice
$ M=T⊗T ≃ B(1), quad B=End(T)=M^* (1), $
using the principal polarization and trace duality. Its distinguished invariant in $B$ is $c=1_T$ up to sign. The $18$ other lattices are $ZZ_p (1)$. Transport the dual coordinates contragrediently. These are rational coordinates on $X$. At two the transported Betti and dual divisor bases need not be integral bases on $X$. See §3. No integral splitting of the Kummer lattice at two is assumed.

#pagebreak()

#head[03   /   CONVENTIONS][The integral line]
#set text(size:12.55pt)
Let $S$ consist of infinity and the distinct primes among $2,3,5,p$. For a lattice $N$ unramified outside $S$ use ordinary cochains everywhere and put
$ C_c (N)=fib(R Gamma(G_(Q,S),N)→ ⨁_(v in S) R Gamma(Q_v,N)). $
We take its direct determinant, with signs $(-1)^i$ on cohomology. The valuation of a rational basis against a lattice means $v_p (x)$ when the basis is $x$ times an integral generator.

For a finite $p$-group of coefficients the compact complex has cohomology only in degrees one through three, by #link(pt+"#page=21")[Poitou–Tate, including the high-degree restriction theorem]. Its Euler length is zero. Indeed, for odd $p$, subtract from the global Euler length $-ell(N^-)$ the local lengths $-ell(N)$ at $p$ and $ell(N^+)$ at infinity. For $p=2$ apply the truncated global Euler formula through degree two, subtracting the corresponding ordinary real truncation. Here $ell$ means length over $ZZ_p$. We spell out the dyadic normalization below.

#sub[The real term at two]
For a finite module $J$ the global Euler length through degree two is $-ell(J)+ell H^0 (RR,J)$ in #link("https://www.jmilne.org/math/Books/ADTnot.pdf#page=75")[Milne, Arithmetic Duality Theorems I.5.1]. At the real place the first and second cohomology have equal orders by periodicity and the Herbrand quotient of a finite module. Hence the ordinary real truncation contributes $ell H^0 (RR,J)$. Subtracting the real and finite contributions gives zero.

Thus in a rational identification the compact lattice does not change on replacing an integral representation by a commensurable one. The finite calculation applies to their quotient, using a common sublattice. Passing to compact coefficients uses inverse limits of finite groups. The rational bases of the other realizations must be transported in the same identification.

#pagebreak()

#head[04   /   THE ARITHMETIC SIDE][Compact and discrete conditions]
#set text(size:12.55pt)
For $N=M,B$ put $V_N=N⊗Q_p$ and $D_N=V_N\/N$. Use Bloch–Kato finite conditions on vector spaces, the preimage on lattices and the image on discrete modules. At infinity these give all integral $H^1$ and zero on the discrete side. Write $L_v (N)$ for the integral local condition. On $N\/p^r$ take its reduction.

#sub[Propagation]
The finite-level condition is also the preimage from $D_N$. Indeed if a finite-level image in $H^1 (D_N)$ lifts to a finite rational class $x$, then $p^r x$ lifts to $L_v (N)$. Subtract that reduction. The remaining kernel comes from $H^0 (D_N)\/p^r$ and is the reduction of integral torsion. In particular, with $G=G_(Q,S)$, the global group fits into
$ 0 → D_N^G \/ p^r → H_f^1 (Q,N\/p^r) → H_f^1 (Q,D_N)[p^r] → 0. $
Thus it suffices to exhaust the residual Selmer group by connecting classes to prove the vanishing of the discrete group.

#sub[The rational dimensions]
We prove $H_f^1 (Q,D_B)=0$ in §§8–10 and 13–15. This implies $H_f^1 (Q,V_B)=0$ since the kernel of passage to discrete cohomology is the image of a finitely generated lattice. For $V_M$ the dimension is zero as well. Indeed the global duality dimension formula for $V_M$ minus $V_B$ gives
$ h^0 (V_M)-h^0 (V_B)+dim t_M-dim V_M^+=0-1+3-2=0. $
Here $t_M=D_dR (V_M)\/Fil^0$. We used the finite-condition dimensions and orthogonality of #link(bk)[Bloch–Kato, §§3–4]. The invariant line for $B$ follows from the endomorphism theorem or the calculations below. Vanishing for $V_M$ follows already at a good prime away from $p$ by weights.

#pagebreak()

#head[05   /   THE ARITHMETIC SIDE][The exponent and the real place]
#set text(size:11.66pt)
In the rational identification
$ det C_c (V_M) ≃ det H^0 (Q,V_B) ⊗ det^(-1) V_M^+ ⊗ det t_M $
let $E_p$ be the valuation of $c⊗b^(-1)⊗t$ relative to $det C_c (M)$. Here $b$ is a Betti plus wedge and $t$ a tangent wedge, specified in §6. The $18$ Tate lines have exponent zero as checked below. This is the direct convention of #link(fm+"#page=56")[Flach–Morin, §§5.22–5.25].

At each place use the local complex $F_v$ truncated through degree one with $L_v (M)$ retained there. Take $R_f$ to be the fiber of global cochains plus the $F_v$ mapping by differences to local cochains. Thus
$ C_c (M) → R_f → ⨁_(v in S) F_v → C_c (M)[1]. $
Its global Selmer cohomology in degrees one, two, three is respectively $H_f^1 (Q,M)=D_M^G$, the Pontryagin dual of $H_f^1 (Q,D_B)$ and the dual of $D_B^G$. This follows by Poitou–Tate and local orthogonality. The ordinary real comparison with Tate cochains is onto in degree zero and bijective in positive degrees. Also $H^1 (RR,M)$ annihilates precisely zero on the discrete side. There is no other cohomology.

The divisible subgroup of $D_B^G$ is $Q_p c\/ZZ_p c$ by the coefficient sequence. Its dual accounts for the positive invariant wedge after taking the inverse determinant in degree three. A finite group of length $a$ in degree $i$ contributes $(-1)^i a$ to the valuation of the unit basis. Hence, writing $u_(p,q)$ for the inverse local determinant contribution,
#note[$ E_p=sum_(q in S_"fin")u_(p,q)+ell H^1 (RR,M)+ell H_f^1 (Q,D_B) $
$ -ell(D_B^G \/ (D_B^G)_Div)-ell D_M^G. $]
On $ZZ_p (1)$ the last term cancels the real correction. Its dual discrete Selmer group vanishes by the class number one of $Q$. The finite local exponents are zero by §7.

#pagebreak()

#head[06   /   THE REAL COMPARISON][The full tensor period]
#set text(size:12.55pt)
Take an integral symplectic eigenbasis $x,y$ in Betti $H^1 (E)$, of signs $+,-$. It exists since conjugation acts trivially modulo two, making the two rational projectors integral. Choose $eta$ with de Rham cup product $⟨omega,eta⟩=1$, integral at every good prime. Indeed $omega$ generates the Hodge line and the de Rham pairing is perfect over $ZZ[1\/15]$.

Write $omega=a x+b_0 y$, $eta=c_0 x+d y$. The comparison and conjugation give
$ abs(a d-b_0 c_0)=2 pi, quad calA=abs(a b_0). $
Take $b$ from $x x,y y$ with twist two, and $t$ from $omega eta,eta omega,eta eta$ modulo $omega omega$, where juxtaposition denotes tensor product. For the real determinant, project the two plus columns to this quotient and append a vector lifting the dual functional on the invariant $c$. Its sign is immaterial. Under the alternating pairings, contraction against the normalized diagonal takes the difference of the first two coordinates, up to sign. Thus a lift is $(1\/2,-1\/2,0)$. It lies in the alternating line.

#sub[Computing the determinant]
Inverting the comparison matrix introduces the denominator $(a d-b_0 c_0)^2=(2 pi i)^2$ which cancels the Betti twist. Hence
$ D_infinity=abs(det mat(-b_0 d,-a c_0,1\/2; -b_0 d,-a c_0,-1\/2; b_0^2,a^2,0))=2 pi calA. $
Each other Tate summand contributes one with mutually dual rational generators. The calculation uses the dual of the primitive tensor invariant. Using the diagonal itself for its dual would change the result by two.

Rescaling the wedges $(c,b,t)$ by $(u,v,w)$ adds $v_p (u w\/v)$ to the compact exponent. The real determinant is multiplied by $abs(v\/(u w))$. This verifies coordinate independence of the stated product by the rational product formula.

#pagebreak()

#head[07   /   LOCAL FACTORS][Logarithms and Euler determinants]
#set text(size:12.55pt)
Rationally identify the local finite complex at $q!=p$ with $1-F$ acting on $V_M^I$, with $F$ geometric Frobenius and $I$ inertia. At $p$ take the two-term map $(1-phi,"can")$ from $D_cris (V_M)$ to itself plus $t_M$. Cancel identical vector spaces using the identity. All Euler determinants here are nonzero. Equivalently the rational finite group away from $p$ is zero, and at $p$ the exponential is an isomorphism.

At $q!=p$ all integral finite classes are torsion. Thus
$ u_(p,q)=ell D_M^(G_q)-v_p det(1-F ∣ V_M^I). $
At an unramified place the two terms agree by elementary divisors. For the coefficient place set
$ P_M=det(1-phi ∣ D_cris (V_M)), quad L=L_p (M), $
$ det(exp^(-1) L_fr)=p^h ZZ_p t, quad m=h-ell L_tor. $
Then $u_(p,p)=-m-v_p (P_M)$. Indeed the inverse local determinant takes the inverse of the lattice in exponential coordinates and divides by the Euler determinant. This gives the same sign for the Euler term at both sorts of places. At the real place the integral plus lattice has wedge $b$, leaving the positive degree-one torsion correction of §5.

#sub[The elementary line]
For $C_1=ZZ_p (1)$, take the standard tangent coordinate. The exponential inverse on the completed unit group is the ordinary logarithm by #link(bk+"#page=27")[Bloch–Kato, Example 3.10.1]. Its free image is $p ZZ_p$ at odd primes and $4 ZZ_2$ at two, where the torsion also has length one. Thus $m=1$ in both cases, cancelling $v_p (1-p^(-1))$. All other finite places are unramified. This finishes the Tate line calculation.

#pagebreak()

#head[08   /   ODD COEFFICIENTS][Irreducibility and local conditions]
#set text(size:12.55pt)
Suppose $p$ odd. Trace gives integral splittings
$ B=ZZ_p ⊕ W, quad W=ad^0 T, quad M=ZZ_p (1) ⊕ U, quad U=Sym^2 T. $
The residual representation $overline(rho)$ on $E[p]$ is absolutely irreducible. For three and five, the Frobenius polynomial at two has discriminant $-7$, a nonsquare in both fields. For $p≥7$ note that $(-2,3)$ doubles to $(3,-2)$, so a rational invariant line would give a cyclic isogeny of degree $4p$. The #link(chou+"#page=6")[classification of cyclic isogenies over the rationals] excludes this. A geometric invariant line would be an eigenspace for complex conjugation and hence rational.

Schur's lemma gives $D_W^G=0$. A nonzero invariant modulo $p$ in $M=B(1)$ would give an isomorphism with the cyclotomic twist. At two the traces would satisfy $-1=2(-1)$ modulo $p$, which is impossible. Thus $D_M^G=0$ as well.

#sub[The minimal conditions away from p]
Represent a class in $H_f^1 (Q,W\/p)$ by a cocycle $z$. The representation
$ (1+epsilon z) overline(rho) quad "over" quad FF_p [epsilon]\/(epsilon^2) $
has fixed determinant. At good places away from $p$ it is unramified by propagation from the lattice. At $q=3,5$ different from $p$, Tate inertia contains a shear of parameter four, a unit. The traceless inertia centralizer modulo $p$ is the strictly upper line and arithmetic Frobenius acts there by $q$. Since $p$ does not divide $q-1$, there are no local invariants in $D_W$. The rational unramified condition is zero as well. Thus the integral and propagated conditions are zero. Locally the deformation is strictly equivalent to the original one.

#pagebreak()

#head[09   /   ODD COEFFICIENTS][Deformations at the coefficient prime]
#set text(size:12.55pt)
At good $p$ lift the class to $L_p (W)$ and include in endomorphisms. The corresponding integral self-extension of $T$ is crystalline rationally by the definition of the finite condition. Its Hodge–Tate weights are those of a Tate module, each repeated twice. By the integral Barsotti–Tate theorem, for example #link(bt+"#page=5")[Liu, Theorem 2.2.1], its lattice comes from a $p$-divisible group. Reduction modulo $p$ therefore gives a finite flat realization of the deformation. For the action by $epsilon$ use full faithfulness over $ZZ_p$ for odd $p$, or the integral endomorphism of the $p$-divisible group induced by the projection and inclusion. This gives the good condition.

#sub[Three and five]
At $p=3,5$ the Tate parameter $q_E$ has valuation four. The unramified quadratic sign cancels on endomorphisms. Write $C_i=ZZ_p (i)$ and let $W^+$ denote the upper triangular submodule in a Tate basis. There are exact sequences
$ 0→C_1→W^+→C_0→0, quad 0→W^+→W→C_(-1)→0. $
The connecting class of one in the first projects in Kummer notation to $±2[q_E]$. Its valuation $±8$ is a unit. Hence $H^1 (C_1)$ modulo this connecting class identifies with the completed units. Its image in $H^1 (W^+)$ has torsion-free quotient since the quotient embeds in $H^1 (C_0)$. The image remains saturated in $H^1 (W)$ since $H^0 (C_(-1))=0$ and $H^1 (C_(-1))$ is torsion-free by residual nontriviality.

The unit line is finite by functoriality and exhausts the one-dimensional rational finite condition. Its saturation gives the entire lattice. Thus the residual deformation at $p$ may be represented by a strictly upper cocycle. It preserves the ordinary line and both diagonal characters.

#pagebreak()

#head[10   /   ODD COEFFICIENTS][The minimal Hecke algebra]
#set text(size:12.55pt)
We apply #link(ddt+"#page=93")[Darmon–Diamond–Taylor (DDT), §3.3]. The residual representation is irreducible, modular and has cyclotomic determinant. At $p$ it is good for $p≥7$. For three and five it is ordinary and fails the good condition by the Tate valuation four and #link(ddt+"#page=58")[DDT, Proposition 2.12]. At every other prime the inertia image has order dividing $p$. In particular, the nontrivial transvection at each bad prime away from $p$ gives conductor exponent one. These are the hypotheses of §3.3, including at three. The restriction condition over the auxiliary quadratic field follows from their Lemma 3.24.

By §§8–9 our deformation has the empty auxiliary type of #link(ddt+"#page=76")[DDT, §2.7]. The prime-to-$p$ conductor is $15$ if $p≥7$ and $15\/p$ otherwise. Thus the level in #link(ddt+"#page=94")[Lemma 3.26] divides fifteen, including the extra factor at the ordinary nongood prime. The weight-two cusp space for $Gamma_0 (15)$ has dimension one by the genus formula and its proper divisor levels have dimension zero. The form attached to $E$ has rational coefficients.

#note[It follows from #link(ddt+"#page=100")[DDT, Theorem 3.42] that $R_emptyset ≃ bb(T)_emptyset = ZZ_p$.]
There is only the constant deformation up to strict equivalence. Thus $z$ is a coboundary in endomorphisms and hence in $W\/p$ by trace splitting. Section 4 now implies $H_f^1 (Q,D_W)=0$. For the scalar summand the discrete finite condition is everywhere unramified, using the crystalline condition for the trivial character at $p$. Its group vanishes by global class field theory.

Consequently $H_f^1 (Q,D_B)=0$ at every odd prime. The divisible invariants in $D_B$ are the entire scalar line and there is no real correction.

#pagebreak()

#head[11   /   ODD COEFFICIENTS][The inverse local determinants]
#set text(size:12.55pt)
At $q=3,5$ with $q!=p$ the inertia invariants of $D_M$ are the divisible span of the identity and the strictly upper elementary matrix in $B(1)$, by the unit shear. Arithmetic Frobenius is triangular on these two lines with eigenvalues $q,q^2$. Thus the invariant length is $v_p ((q-1)(q^2-1))$, cancelling the Euler valuation even at $p=3,q=5$.

For $p≥7$ the good crystalline lattice has filtration in $[-2,0]$ and is the tensor of the integral realizations of the good model by #link("https://arxiv.org/pdf/2012.04013#page=2")[Fontaine–Messing comparison] on the square, projecting to the cross term and twisting by two. Therefore #link(bk)[Bloch–Kato, Theorem 4.1(iii)] with $i=-2,j=1$ gives $u_(p,p)=0$ in the tangent volume of §6. There are no rational local invariants or Euler zeros by good weights.

#sub[The line of twist two]
We record a calculation covering $p=3$ as well. For $C_2=ZZ_p (2)$ and odd $p$, all of $H^1 (Q_p,C_2)$ is finite in the Bloch–Kato sense and $H^2 (Q_p,C_2)=0$. Use the tangent dimension, Euler characteristic and nontriviality modulo $p$ of the dual twist $C_(-1)$. The degree-one lattice may have torsion.

Apply #link(fkm+"#page=4")[FKM, Theorem 1.2.1(a),(c),(d)] to $Sp ZZ_p$ at weight two. Sato's twist is the generic complex since the residue logarithmic one-forms vanish and the strict local generic field has $p$-cohomological dimension one. The special syntomic complex vanishes. The absolute truncated derived de Rham complex of $FF_p$ has Euler length two from $FF_p$ and $L_(FF_p\/ZZ_p) [-1]=FF_p$. Thus the relative logarithmic determinant is $p^(-2)$ in the inverse standard tangent line. This gives $m=2$, including torsion, and $u=0$ for $C_2$. The factorial correction is one.

#pagebreak()

#head[12   /   ODD COEFFICIENTS][The missing Euler factor]
#set text(size:12.55pt)
At $p=3,5$ remove the possible unramified quadratic sign by using the split Tate twist. Squaring removes the twist. The filtration of $U$ has the form
$ 0→C_2→U^+→C_1→0, quad 0→U^+→U→C_0→0, $
where $U^+$ is multiplication by the toric line. The first is exact on integral finite groups. Indeed $H^2 (C_2)=0$, every class for $C_2$ is finite, and the rational finite dimensions are one, two and one. Consequently any integral lift of a finite class is finite.

In the second sequence the connecting class of one projects to $2[q_E]$ in $H^1 (C_1)$, of valuation eight. It has zero intersection with the finite subgroup in the sense that no nonzero multiple is finite. Thus $L_p (U^+)→L_p (U)$ is injective. Both rational dimensions are two by the tangent dimensions and absence of invariants. Every finite class for $U$ therefore maps to zero in the torsion-free $H^1 (C_0)$. Lift integrally to $U^+$ and adjust by the connecting class until its projection has valuation zero in Kummer coordinates. This is possible because eight is a unit. The adjusted lift is finite.

In de Rham coordinates the image $a_0$ of the standard toric generator pairs to a unit with $omega$ by Tate uniformization, since the minimal differential pulls back to a unit times $dd z\/z$ on the split twist. The identification with the tangent map follows by Kummer functoriality and #link(bk+"#page=27")[Bloch–Kato, Examples 3.10.1 and 3.11]. Thus $a_0^2,a_0 omega$ give the quotient volume up to a unit. Adding a multiple of $omega$ to $eta$ does not change it. The alternating splitting costs only a power of two.

The exponential volumes multiply by exactness. Only $C_2$ survives in the crystalline module of $U$ by the kernel of monodromy. Hence §§7 and 11 give
$ u_(p,p)=v_p ((1-p^(-2))(1-p^(-1))\/(1-p^(-2)))=-1. $

#pagebreak()

#head[13   /   DYADIC COEFFICIENTS][The two Tate lines]
#set text(size:12.09pt)
Take $p=2$. Denote the points of order two at $3,-13\/4,-1$ by $e,f,g=e+f$, in that order. The positive differences of the three roots are $4,25\/4,9\/4$. Thus
$ Q(E[4])=Q(i). $
Indeed the classical halving formulas use square roots of the differences from a given root to the other two. In completed-square coordinates, for root $r$ and square roots $a,b$ of these two differences, a half has coordinates $r+a b, ±a b (a+b)$, as is checked by the tangent rule. The other inclusion follows from the Weil pairing.

Complex conjugation acts diagonally by $(1,-1)$ in an integral basis of $T$ reducing to $e,f$. The projectors are integral as in §6. The real identity component contains the point at the largest root. The negative line comes from the real identity component on the negative quadratic twist, corresponding to the smallest root. Thus in this basis all Galois matrices are diagonal modulo four and are either the identity or conjugation there. In what follows $e,f$ also label these basis directions.

#sub[Local bases]
At three the nonsingular two-torsion point on the reduced cubic is $e$, and at five it is $g$. These are exactly the reductions modulo two of the toric directions in Tate bases, by the subgroup of nonsingular reduction. In the corresponding bases inertia contains $1+4N$, where $N$ is the strictly upper elementary matrix, and is topologically generated in the representation by this shear.

Arithmetic Frobenius can be made $diag(q,1)$ up to scalar sign by an integral upper unipotent change of basis. The upper entry is divisible by $q-1$, by rational two-torsion at three and triviality on four-torsion at five. At three its two eigenlines reduce respectively to $e,f$ since modulo four the action is complex conjugation. The sign at three is negative, so the toric eigenvalue is $-3$ and the other is $-1$.

#pagebreak()

#head[14   /   DYADIC COEFFICIENTS][The residual local restrictions]
#set text(size:11.91pt)
As $B\/2$ is trivial, a global class unramified outside $S$ is uniquely a sum of quadratic characters with matrix coefficients in $Mat_2 (FF_2)$,
$ (-1) A + (2) D + (-3) H + (5) J. $
Here $(d)$ denotes the Kummer character of $d$, with addition in $FF_2$. We impose the propagated local conditions of §4.

#sub[The coefficient prime]
At two lift to a finite integral self-extension class in $B$. As in §9 its associated lattice is crystalline rationally, hence comes from a two-divisible group by #link(bt+"#page=5")[Liu, Theorem 2.2.1]. Its reduction is the generic module of a finite flat group killed by two. By #link(fon+"#page=6")[Fontaine's ramification bound] in Serre upper numbering, $G^u$ acts trivially for $u>1$. Since $E[2]$ is trivial, the cocycle itself vanishes there. An odd valuation square class has break two by the Eisenstein square-root equation and different exponent three. Unit classes have break at most one, as the discriminant of the square-root order divides four. Thus $D=0$. This uses only the whole finite flat group, without an assertion of exactness for integral models of the subquotients.

#sub[The bad primes]
At $q=3,5$ the rational finite space in $B$ is the unramified scalar line, by the centralizer of the shear. A finite integral cocycle therefore has the form
$ h "Id" + (sigma X sigma^(-1)-X), quad X=mat(a,b;c_1,d) in Mat_2 (Q_2), $
where $h$ is an unramified additive character. In the local basis of §13 the coboundary on arithmetic Frobenius has off-diagonal entries $(q-1)b,(q^(-1)-1)c_1$ and diagonal zero. Hence $h$ is integral. On the shear the coboundary is
$ mat(4c_1,4(d-a)-16c_1;0,-4c_1). $

#pagebreak()

#head[15   /   DYADIC COEFFICIENTS][Exhaustion by connecting classes]
#set text(size:12.55pt)
At infinity $A+H$ is off diagonal, since both $-1$ and $-3$ are negative. Indeed the integral cohomology is torsion from the two sign directions. At three the integrality of the lower Frobenius entry forces $2 c_1$ integral. Hence $H=h_3 N_e$ with $N_e$ the upper elementary matrix in the global basis. Hence $A$ too is off diagonal. At five we have
$ J=j N_g+k "Id", quad N_g=mat(1,1;1,1), $
since the nonzero square-zero upper matrix in a basis starting with $g$ is $N_g$ in the global basis. In particular all the coefficients have trace zero.

The scalar unramified direction is allowed in §14. To avoid any parity assumption on that scalar, use the lower entry at five. In the local basis beginning with $g$ it equals $k$, since $(5^(-1)-1)c_1$ reduces to $4 c_1$ modulo two. Here $-1$ is a square and $-3$ a nonsquare unit at five. The lower entry of $N_e$ in such a basis is one, and $J$ has lower entry zero. Hence $k=h_3$.

To determine $j$ we use the ordinary condition at two in §16. It gives $j=h_3$. This leaves at most three parameters, the two off-diagonal entries of $A$ and the value of $h_3$.

#sub[The connecting subgroup]
In $D_B$ the two off-diagonal entries of an invariant are killed by two by conjugation at infinity. The diagonal difference is killed by four by the shear at five, whose direction is $g$. Conversely these restrictions suffice by the mod-four action. The common scalar is divisible. Hence the quotient by the divisible part has elementary divisors $2,2,4$. Its reduction supplies three independent connecting classes by §4. With §16 this proves $H_f^1 (Q,D_B)=0$.

#pagebreak()

#head[16   /   DYADIC COEFFICIENTS][The missing local equation]
#set text(size:12.55pt)
Since $a_2=-1$, the good reduction at two is ordinary. The connected direction of the Tate module reduces modulo two to $f$. Indeed its two-torsion point has nonintegral $x$ and reduces to the origin. In a basis starting in the connected direction the quotient of $B$ by its upper triangular part is
$ R=ZZ_2 (chi^(-1) alpha^2), $
where $alpha$ is the unramified character on the étale quotient of $T$. This follows from the ordinary filtration and determinant $chi$. Modulo four the action on $R$ is $chi$ since an odd square is one modulo eight.

The rational finite group for this line vanishes. Both its invariant and tangent dimensions are zero. Its discrete invariants have order two, since the character is trivial modulo two and takes a value congruent to $-1$ modulo four. Thus the lower entry of a propagated class belongs to the reduction of $H^1 (Q_2,R)_tor$. The generator is represented by
$ sigma ↦ (chi^(-1) (sigma) alpha^2 (sigma)-1)\/2, $
whose reduction is exactly the character $(-1)$ by the action on $mu_4$.

#note[The lower coordinate relative to the line $f$ is the upper-right entry in the original basis. It has no component along the unramified quadratic character at two.]

Indeed $5$ is an unramified nonsquare in $Q_2$ and $-3$ has the same square class as five. The characters $(-1)$ and $(5)$ are independent. By §14, $D=0$. Thus the upper-right entry of $H+J$ must vanish. This is $h_3+j=0$ as required in §15.

The argument uses only projection to the quotient line. In particular we have no need to lift arbitrary pairs of unramified characters to integral ordinary extensions.

#pagebreak()

#head[17   /   DYADIC COEFFICIENTS][Global and bad local invariants]
#set text(size:11.9pt)
Work in $M=B(1)$, using matrix entries in the twisted endomorphism basis. At infinity the diagonal entries have sign minus and the off-diagonal entries sign plus. Thus $ell H^1 (RR,M)=2$ and global invariant diagonal entries are killed by two.

In a local Tate basis the shear fixes a discrete matrix $X=mat(x,y;z,w)$ precisely when
$ 4z=4(w-x)=0. $
Indeed $16z=0$ already follows from the first condition. Thus $4X$ lies in the span of the identity and the corresponding nilpotent in each Tate basis. The two nilpotent directions reduce to $N_e,N_g$. These are independent together with the identity modulo two. Hence the two spans intersect only in scalars also over $Q_2\/ZZ_2$, by extending the three vectors to an integral basis. Since the diagonal of $4X$ in the global basis is zero, $4X=0$. Conversely the mod-four action from §13 suffices for invariance of every matrix with diagonal killed by two and off-diagonal killed by four, using also $chi=det rho$. Thus
$ ell D_M^G=1+1+2+2=6. $

#sub[The two bad local terms]
Arithmetic Frobenius in each local basis requires
$ (q-1)x=(q-1)w=(q^2-1)y=0. $
Set $r=v_2 (q-1)$ and $s=v_2 (q^2-1)$. Since $r≤2$, the second shear relation is automatic. The invariant length is $2r+s+2$. The Euler valuation on the rational inertia invariants is $r+s$, so $u_(2,3)=3$ and $u_(2,5)=4$.

Using §§5, 15 and 16 we obtain
#note[$ E_2=u_(2,2)+3+4+2-4-6=u_(2,2)-1. $]
This leaves one local factor. Good reduction of the elliptic curve alone does not permit a short-filtration argument at two.

#pagebreak()

#head[18   /   THE ORDINARY SQUARE][Isolating the tensor integrally]
#set text(size:12.55pt)
For §§18–22 let $R=ZZ_2$, $K=Q_2$, $k=FF_2$ and $P=pp_R^1$. Write $E$ also for the good model. The function $y$ induces a finite flat map $h:E→P$ of degree three. Its pole divisor is $3O$ on both fibers. Use properness, quasi-finiteness and the flatness criterion over a regular target.

For any contravariant complex on the four surfaces $P P,E P,P E,E E$ take the total cofiber of their pullback square, written with superscript $times$. Products here are over the base. Its determinant is the product for $E E,P P$ divided by those for $E P,P E$. On geometric étale cochains the single cofiber has only degree one, since pullback in degrees zero and two multiplies by one and three. Thus
$ R Gamma_et (-_K,ZZ\/2^r (2))^times ≃ R Gamma(K,M\/2^r)[-2]. $
The same holds integrally and at twist one with $B$. For de Rham cohomology modulo $Fil^2$ only the tangent lattice in degree two remains by filtered Künneth.

#sub[Integral projectors]
For Sato's twists $calT_r (n)$ use the commuting projectors $1-h^* h_*\/3$ in the two variables, with product $e_h$. They compute the total cofiber on cohomology. Indeed by #link(sato+"#page=5")[Sato, T2, T3, T6 and T7], trace after pullback is multiplication by three and finite base change across the two variables holds. For the latter, compare the two maps from the pullback of the finite pushforward of the twist to the target twist. They agree generically. The source lies in degrees $≤ n$ by finiteness, whereas the support complex starts in degree $n+1$. This proves uniqueness, also giving compatibility with changes of coefficients.

The split pullbacks give the same description on support by localization. For upper bounds one can replace the projections onto the old parts by pullbacks under the constant maps to $O$. If $e_0$ is the product of their complements, then $e_h e_0=e_h$ since the constants factor through $P$. Thus $e_0$ is injective on the image of $e_h$.

#pagebreak()

#head[19   /   THE ORDINARY SQUARE][The integral lattice on the model]
#set text(size:12.55pt)
Let $S(Z)=R Gamma_syn (Z,ZZ_2 (2))$ and use formal completions for models. At finite level the étale twists of Sato compute the corresponding groups by #link(bhm+"#page=25")[Bhatt–Mathew, Theorem 5.8 and Example 1.4], proper base change and compatibility on the generic fiber. Write $Y$ for the special fiber at each vertex and $Z=S("model")^times$. The finite-level groups are finite and we take inverse limits.

#sub[The generic image]
For twist two, purity T3 identifies the degree-three support group with $H^0 (Y,W_r Omega^1_"log")$ and gives zero below. Its cross term is zero. At level one all global one-forms on the product are sums from the factors by Künneth. Hence $e_0$ kills logarithmic sections. For higher levels apply the exact logarithmic Witt coefficient sequences and induction to the idempotent $e_0$. Now use §18.

Thus $H^3 (Z)$ injects into $H^1 (K,M)$ and is saturated there. Restriction is an isomorphism in degree two with mod-two coefficients by the support vanishing through degree three. Both integral degree-two groups vanish since $M^(G_K)=0$ by weights, as do all lower groups. The two Bocksteins thus identify $H^3 (Z)[2]$ with $H^1 (K,M)[2]$. Since reduction of the degree-three map modulo two is injective, the multiplication-by-two snake lemma gives a torsion-free cokernel. Rationally the image is the finite subspace by #link(fkm+"#page=5")[FKM, Theorem 1.2.1(a),(d)] applied to the relative complexes of §22. The special cross term is torsion by §22. For the comparison, the rational curve splittings using $O$ and infinity are compatible since $h^*(infinity)=3O$. Thus $H^3 (Z)=L_2 (M)$.

#sub[The remaining group]
By #link(sato+"#page=52")[Sato, Theorem 10.1.1] the model groups at twist two are dual to support at twist one in complementary degree seven. By T3 this gives zero above degree five and a cyclic group of order $2^r$ in degree five at each vertex. The split pullbacks are isomorphisms there. Hence $H^4 (Z)$ is the only other possible group, finite by rational comparison. Set $a=ell H^4 (Z)$.

#pagebreak()

#head[20   /   THE ORDINARY SQUARE][The upper bound on the correction]
#set text(size:12.55pt)
Put $D_r=H^3_Y ("model",calT_r (1))$ at each vertex. By §19 and the vanishing in degree five, $D_r^times$ has the same elementary divisors as $H^4 (Z)\/2^r$. Indeed duality identifies the elementary divisors at each vertex. The pullbacks split on both sides and subtraction of the three other vertices gives the assertion for each multiplicity.

Let $i,j$ be the special and generic immersions. By the truncation of Sato's twist in degree one and purity in degree two there is an exact sequence
$ 0→H^1 (Y,ZZ\/2^r)→D_r→H^0 (Y,i^* R^2 j_* mu_(2^r)). $
The first term is killed by $e_0$ by the product formula for geometric fundamental groups and the origin sections. In particular the $e_0$ part of $D_r$ injects into nearby-cycle sections.

#sub[The logarithmic projection]
Identify twists one and two modulo two. By #link(bk86+"#page=7")[Bloch–Kato, Corollary 1.4.1] the positive unit filtration here has a single graded piece $Omega^1_Y$ since $p=2,e=1$. Its global sections are killed by $e_0$. In degree zero the two pieces are logarithmic two-forms and one-forms after choosing a uniformizer. Thus the $e_0$ summand injects into $H^0 (Y,Omega^2_"log")$, of dimension at most one over $k$. This proves $dim D_1^times≤1$.

No nonzero such component lifts to $D_2$. Over $K(iota)$ with $iota^2=-1$, twist a putative lift by $iota$ and project to $W_2 Omega^2_"log"$ by #link(sato+"#page=15")[Sato, Theorem 3.3.7(2)]. Reduction recovers the original two-form. Indeed the projection kills symbols involving the chosen uniformizer. A base uniformizer becomes a power of the new one times a base unit with zero residual logarithmic differential. This also gives equivariance under change by inertia.

#pagebreak()

#head[21   /   THE ORDINARY SQUARE][A nonzero support class]
#set text(size:12.55pt)
In the totally ramified quadratic extension of §20 inertia fixes the residue sheaf and negates the twisting root. Thus twice the projected Witt section vanishes. Multiplication by two factors as reduction followed by an injection by the logarithmic Witt coefficient sequence, so the original projected section was zero. Applying $e_0$ and using §18, reduction $D_2^times→D_1^times$ is zero. Since multiplication by two factors through reduction, §20 gives $a≤1$.

#sub[The lower bound]
On $E_K$ the function $x-3$ has divisor $2(3,-2)-2O$ and defines a Kummer class in $H^1 (E_K,mu_2)$ by purity. Take the cup of its two pullbacks and identify $mu_2^(⊗2)$ with $mu_2$. This gives $z$ on the generic square. Map it by the localization boundary to $D_1$ and then to nearby cycles. The composite is the usual restriction on sections up to sign, by the truncation triangle.

At the special generic point both functions are units. Their image under the logarithmic two-form projection is
$ dd "log"(x_1+1) ∧ dd "log"(x_2+1)
=frac(dd x_1, x_1+1) ∧ frac(dd x_2,x_2+1) !=0. $
Indeed these are the two invariant differentials of the smooth reduction, by the Weierstrass equation. Every class pulled from one of the other three vertices has zero projection, since a product containing $pp^1$ has no global regular two-forms. The projection is functorial for pullback by the symbol description. Therefore the boundary survives $e_h$.

#note[We have proved $D_1^times≃ZZ\/2$ and $H^4 (Z)≃ZZ\/2$. The ordinary square contributes one unit of length.]
This argument uses the actual good model of the square. It does not assume good reduction of its Kummer resolution at two.

#pagebreak()

#head[22   /   THE ORDINARY SQUARE][The relative volume at two]
#set text(size:12.55pt)
On each special fiber use #link(bhm+"#page=1")[the logarithmic de Rham–Witt description] and #link(sato+"#page=12")[finite-field duality, Sato, Theorem 2.2.4]. The degree $i$ group of $S(Y)$ is dual to $H^(5-i)_et (Y,Q_2\/ZZ_2)$. For constant integral coefficients compute by the fiber of $1-F$ on crystalline cohomology, by #link(bhl+"#page=191")[Bhatt–Lurie, Theorem 8.1.9] in weight zero. The cross crystalline part is free in degree two only, by Künneth and pullback of degree three. The eigenvalues are
$ alpha^2,2,2,beta^2, quad alpha+beta=-1, quad alpha beta=2. $
The determinant of $1-F$ is eight. Hence the constant integral cross cohomology has length three in degree three only. Passing to divisible coefficients shifts this down one. Thus $S(Y)^times$ has length three in degree three only. Here the cross calculation can be taken on the dual side by subtracting split vertex contributions, using #link(sato+"#page=12")[Sato, Remark 2.2.6(3)]. For the top logarithmic sheaves the trace identities hold on the dense étale open and hence everywhere by injection into generic stalks and exactness of finite pushforward.

#sub[Relative determinant]
Apply #link(fkm+"#page=4")[FKM, Theorem 1.2.1(a),(c),(d)] to the four smooth proper completions at weight two. The factorial term is one. In absolute derived de Rham cohomology modulo $Fil^2$ of the special fibers, transitivity gives $calO_Y$, another $calO_Y$ from the base cotangent complex and $Omega^1_(Y\/k) [-1]$. Their cross lengths are one, one and two, all in degree two by coherent Künneth. Thus the relative de Rham determinant has exponent four in $det t_M$. After the shift, the relative syntomic determinant has exponent $-4$ in inverse exponential coordinates. By §§19–21,
$ -m-a-3=-4, quad a=1, quad m=0. $
The crystalline eigenvalues for $M$ are the reciprocals of the four above as a multiset. Thus $v_2 (P_M)=3-4=-1$ and $u_(2,2)=1$. This proves $E_2=0$.

#pagebreak()

#head[23   /   THE ANALYTIC SIDE][The residue at level fifteen]
#set text(size:12.55pt)
Let $g=sum_(n≥1) a_n exp(2 pi i n z)$ be the normalized weight-two form of level fifteen. Put $J=integral_(Gamma_0 (15)∖calU) abs(g(z))^2 dd x dd y$ on the upper half-plane, $z=x+i y$. The modular parametrization has #link(db)[degree one] and #link("https://arxiv.org/pdf/1703.02951")[Manin constant of absolute value one]. Pulling back the differential gives $calA=4 pi^2 J$.

Write $S_2=Sym^2 H^1 (E)$. Unfold the width-one Eisenstein series at infinity against $y^2 abs(g)^2$ with hyperbolic measure. For $Re(s)>1$ the result is
$ frac(Gamma(s+1),(4 pi)^(s+1)) sum_(n≥1) frac(abs(a_n)^2,n^(s+1))
=frac(Gamma(s+1),(4 pi)^(s+1))
frac(zeta(s)L_fin (S_2,s+1),zeta(2s)(1+3^(-s))(1+5^(-s))). $
The good identity follows by summing the Hecke recursion at prime powers. At a multiplicative prime $q$ the left series has factor $(1-q^(-s-1))^(-1)$ since $a_q^2=1$. This is also the symmetric-square factor there by Tate monodromy, explaining both corrections on the right.

The Eisenstein residue is reciprocal hyperbolic area. The index of $Gamma_0 (15)$ is $24$, so the residue of the integral is $3 J\/(24 pi)$. Unfolding and continuation near one thus give
$ L_fin (S_2,2) = 16 pi^2 zeta(2)(1+1\/3)(1+1\/5) frac(J,8 pi)
=frac(8 pi^3 J,15). $

Finally §2 gives $L_fin (H^2 (X),s)=zeta(s-1)^19 L_fin (S_2,s)$, including ramified factors by rational compatibility. The residue of $zeta$ is one. Thus the pole has order nineteen and the leading coefficient is $2 pi calA\/15$.

#pagebreak()

#head[24   /   CONCLUSION][Matching the two calculations]
#set text(size:12.01pt)
With all entries in the coordinates of §§2–6, the arithmetic calculation is as follows. The column for global torsion includes both negative terms of §5. The discrete dual Selmer term is zero throughout.

#table(columns:(1fr,1.2fr,1.25fr,1fr,1.4fr,0.8fr),inset:7pt,stroke:thin,align:center+horizon,
table.header(th[Prime],th[At $p$],th[Other finite],th[Real],th[Global torsion],th[Total]),
[$2$],[$1$],[$7$],[$2$],[$-10$],[$0$],
[$3,5$],[$-1$],[$0$],[$0$],[$0$],[$-1$],
[$p≥7$],[$0$],[$0$],[$0$],[$0$],[$0$])
The eighteen separate Tate lines have total exponent zero each. The table records the full tensor. Hence
#note[$ frac(lim_(s→2) (s-2)^19 L_fin (H^2 (X),s),D_infinity)
=frac(1,15)=product_p p^(E_p). $]
This proves the theorem. #endproof

#sub[What carries over]
The compact lattice calculation of §3 works without the rational two-torsion assumption. In the present case rationality also makes each exceptional line a rational Tate summand. The argument of §§18–22 uses a good ordinary elliptic model, an odd degree map and a nonzero logarithmic symbol. Its essential extra input at two is an integral calculation of the cross cohomology.

For a general K3 surface a Kuga–Satake embedding places primitive degree two in an endomorphism representation. The scalar calculation here uses the specific tensor representation, its global finite conditions and its analytic convolution. A formula for the degree-one representation of the auxiliary abelian variety alone does not supply these three inputs for an arbitrary summand. The general leading-coefficient problem remains open in this approach.

#small[The accompanying script checks finite matrix calculations and the normalization constants. Its output is independent of the comparison theorems used in the proof.]