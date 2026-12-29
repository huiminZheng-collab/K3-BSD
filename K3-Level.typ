// Typst 0.15. Self-contained. Compile with typst compile K3-Level.typ
#set document(title:"The odd part of the transcendental special value for the Kummer square of X0(11)",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXIX #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) The odd part at level eleven #h(1fr)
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


#let parson="https://math.stanford.edu/~conrad/vigregroup/vigre03/moduli.pdf"
#let sav="https://math.jhu.edu/~savitt/papers/pdfs/cdt_corrected.pdf"
#let wwe="https://arxiv.org/pdf/1707.01894"
#let bloch="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let toric="https://github.com/huiminZheng-collab/K3-BSD/blob/cbb79b3e65f05dd3c7d554ddf896f8f7329d8d79/K3-Toric.pdf"
#let sz="https://arxiv.org/pdf/0911.2261"
#let ellm="https://www.lmfdb.org/EllipticCurve/Q/11/a/2"
#let manin="https://arxiv.org/pdf/1703.02951"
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
#let bbt="https://arxiv.org/pdf/math/0509623"
#let cnet="https://math.stanford.edu/~conrad/mordellsem/Notes/L09.pdf"
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calN=math.cal("N")
#let nr=math.upright("nr")
#let Tam=math.op("Tam")
#let Bock=math.op("Bock")
#let ttors=math.upright("tors")
#let ddt="https://wstein.org/edu/Fall2003/252/references/darmon-diamond-taylor/Darmon-Diamond-Taylor-Fermats_Last_Theorem.pdf"
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
The odd part of the transcendental special \ value for the Kummer square of $X_0 (11)$]
#v(6pt)
#tops[An integral comparison at every odd prime]
#v(7pt)
Let $E=X_0 (11)$ with origin at infinity, $X=Km(E times E)$ over $Q$ and $S=Sym^2 H^1 (E)$, the transcendental summand in degree two. For an odd prime $p$ put
$ W=ad^0 T_p E, quad U=W(1), quad D_L=L ⊗ (Q_p \/ ZZ_p) $
for $L=W,U$. We use the finite conditions of §2.

#note[*Theorem.* For every odd $p$ we have
$ H_f^1 (Q,D_W)=H_f^1 (Q,D_U)=0. $
For either lattice, the propagated Selmer group modulo $p^n$, $n>=1$, is trivial unless $p=5$, when it is cyclic of order five and consists of connecting classes. In the direct compact determinant convention of §§11–15 the intrinsic exponent satisfies
$ E_p=v_p (L_fin (S,2)\/D_infinity)=v_p (1\/22). $
In particular $E_5=2-1-1=0$ and $E_11=-1$.]

At three we detect finite classes using two units of a quartic field. At five we combine the split residual representation with the first-order action at eleven. For the other odd primes we apply the minimal deformation theorem. The factor at eleven comes from a comparison of exponential volumes on a Tate curve. Section 16 evaluates the analytic scalar independently.

#small[This calculation concerns one transcendental summand. The two-primary determinant and a general motivic special-value theorem are outside its scope. The proof does not assume BSD. We make no claim of priority or peer review.]

#pagebreak()

#head[02   /   THE TWO LATTICES][From a K3 surface to self-extensions]
#set text(size:11.93pt)
Take the #link(ellm)[minimal equation]
$ y^2+y=x^3-x^2-10x-20. $
The discriminant is $-11^5$ and the reduction at eleven is split multiplicative. The curve has no complex multiplication since its $j$-invariant is nonintegral. Point counts give $a_3=-1$ and $a_5=1$, hence good ordinary reduction at three and five.

The two factors and the diagonal generate the Néron–Severi group of $E^2$ and have intersection matrix of determinant two. The blowup adds sixteen algebraic directions. After inverting two, pullback from the Kummer surface identifies its degree-two lattice with the invariant lattice on the blowup by the push-pull identities. All degree-two classes there are invariant. In the middle Künneth term the diagonal accounts for the alternating line. Thus the quotient by geometric divisors and the orthogonal complement agree under projection at $p$, and the quotient is the symmetric square. We always use the quotient convention for $Sym^2$.

The Weil pairing identifies $S_p (2)$ on its integral lattice with $Sym^2 T_p E=U$. The trace form is perfect on $W$ since $p$ is odd. Thus $U^∨ (1)=W$ for the linear dual, and the geometric Kummer sequence identifies $D_W$ with $Br(Xb)[p^infinity]$ as a Galois module.

#sub[Local notation]
Write $V_L=L ⊗ Q_p$. Use the unramified condition away from $p$ and the crystalline kernel at $p$ on $V_L$. Take its preimage on $L$ and its image on $D_L$. On $L\/p^n$ take the image from $L$, equivalently the preimage from $D_L$ under $x mapsto p^(-n)x$ as proved in §10. At real places the degree-one groups vanish. A global Selmer class satisfies these local conditions at every place. We denote all these groups by $H_f^1$.

#pagebreak()

#head[03   /   GOOD REDUCTION][The finite condition on inertia]
#set text(size:11.75pt)
Suppose $p!=11$. A class in $H_f^1 (Q_p,W\/p)$ lifts by definition to an integral finite class. Include $W$ into $End(T_p E)$. The resulting self-extension becomes crystalline after inverting $p$ by the definition using $B_cris$. Its weights are those of a Tate module with multiplicities doubled. By Breuil’s theorem for odd primes, including the change-of-lattice argument in #link(sav+"#page=11")[Savitt, §3.1], the lattice comes from a $p$-divisible group. Its reduction modulo $p$ is a finite flat self-extension of $E[p]$. Indeed take the closure of the subobject and the finite flat quotient. Raynaud full faithfulness over $ZZ_p$ for $1<p-1$ identifies the end terms.

Now specialize to $p=3,5$. Pass to the strict henselization $R$ of $ZZ_p$ with fraction field $K$. The #link(cnet+"#page=6")[connected–étale sequence] is exact on our extension. The étale part and the Cartier dual of the connected part are constant of rank two over $FF_p$, since the extension is killed by $p$ and the reduction is ordinary. Thus the whole group is an extension of $(ZZ\/p)^2$ by $mu_p^2$.

In each copy take a connected basis vector first and a lift of an étale generator second. Lift the quotient vectors compatibly to the extension, the first inside the connected part. In order of subobject and quotient the action over $K$ is
$ mat(rho(g),d(g) E_(12);0,rho(g)), quad
rho(g)=mat(chi(g),c(g);0,1), $
where $chi$ is the residual cyclotomic character. Pullback along the second étale coordinate and pushout along the first connected coordinate exhibit $d$ as a Kummer class of an $R$-unit by flat cohomology. The self-extension cocycle is $d E_(12) rho^(-1)=d E_(12)$. Its trace is zero. Projection back to $W\/p$ therefore preserves this description, independently of the original choice of section.

#pagebreak()

#head[04   /   THE PRIME THREE][A quartic Kummer calculation]
#set text(size:11.8pt)
For $p=3$ assign to a traceless endomorphism $Y$ the four coordinates $v ∧ Y v$ for the four lines in $E[3]$. The choice of generator disappears since both signs have square one. The values lie in $mu_3$ by the Weil pairing, written additively. For $Y=mat(a,b;c,-a)$ and vectors $(1,s)$ and $(0,1)$ the values in a fixed orientation are
$ c-2a s-b s^2 quad (s in FF_3), quad -b. $
They sum to zero. The kernel consists of traceless scalars, hence vanishes. The constant vectors split the sum map since $4=1$ in $FF_3$.

The lines correspond to roots of the division polynomial
$ f(x)=3x^4-4x^3-60x^2-237x-21. $
Take $F=Q(alpha)$ with $g(alpha)=0$ for
$ g(x)=x^4-x^3+3x^2+x-1. $
Both polynomials are irreducible modulo two, and $f((-4alpha^3+9alpha^2-15alpha+5)\/3)=0$ by substitution. The target is therefore the representation induced from $mu_3$ over $F$. The splitting, Shapiro and Kummer give an injection
$ H^1 (Q,W\/3) ↪ F^times \/(F^times)^3. $

At eleven the Tate parameter has valuation five. Inertia on $T_3 E$ contains an upper transvection with unit entry in a Tate basis. Its traceless centralizer at every level is the upper elementary line. Arithmetic Frobenius acts on that line by eleven, which is $-1$ modulo three. Thus $D_W$ has no local invariants. There are no rational invariants either and the unramified rational condition is zero. Consequently the propagated condition at eleven is zero. At other primes away from three the class is unramified. Thus every valuation of its Kummer representative away from three is divisible by three.

#pagebreak()

#head[05   /   THE PRIME THREE][Two independent units]
#set text(size:11.7pt)
The discriminant of $g$ is $-3267$, so $F$ has signature $(2,1)$. The Minkowski bound is at most $(4\/pi)(24\/256)sqrt(3267)<7$. The primes two and five are inert by reduction of $g$. At three,
$ g(t-1)=t^4-5t^3+12t^2-12t+3 $
has a simple root modulo three and a remaining Eisenstein cubic after Hensel factorization. The two primes are principal since $alpha-1$ and $alpha+1$ have norm three and vanish at different primes. This proves class number one.

Write $F ⊗ Q_3=Q_3 times M$, with $M$ totally ramified of degree three and $t=alpha+1$ a uniformizer there. The fixed line is the ordinary connected line. The other three lines remain transitive over the unramified field $K$ of §3. The coordinate of $d E_(12)$ on the first line vanishes and on any other line, with vector $(a,1)$, it is $-d$ in the chosen orientation. By local Shapiro, restriction to $K$ and $M K$ therefore gives zero and the class of an $R$-unit, respectively.

Both remaining valuations are multiples of three, since these base changes are unramified. By class number one we can represent the global class by a unit $y$. Over $M K$ we have $y=r b^3$ with $r in R^times$ and $b$ necessarily a unit. In $overline(FF)_3 [t]\/(t^3)$ both factors are constants modulo three. Hence the image in $calO_M \/3=FF_3 [t]\/(t^3)$ is constant.

The global units
$ -alpha^3+alpha^2-3alpha-1, quad -2alpha^3+alpha^2-5alpha-4 $
have norm $-1$ and images $1+t+t^2,1-t+t^2$. They are distinct of order three with product $1+t^2$. Thus reduction modulo constants is injective on units modulo cubes by Dirichlet’s rank two. This proves $H_f^1 (Q,W\/3)=0$. #endproof

#pagebreak()

#head[06   /   THE PRIME FIVE][First-order action at eleven]
#set text(size:11.7pt)
By the Shimura subgroup and the cusps, #link(parson+"#page=14")[Parson, §8.1], we have $E[5]=mu_5 ⊕ FF_5$. Use this order of basis, with $P=(5,5)$ second. Indeed $2P=(16,-61)$ and $3P=-2P$. At eleven $P$ reduces to the singular point by the partial derivatives. It therefore lies outside the toric line in the local Tate uniformization, whose points have nonsingular reduction.

The representation $rho$ on $T_5 E$ is trivial modulo five locally at eleven. Write $X_s$ for the trace-free part of $(rho(s)-1)\/5$ modulo five. This is additive. Take a generator $tau$ of the pro-five tame inertia quotient and a lift $F$ of $rec_11 (11)$, with reciprocity sending a uniformizer to arithmetic Frobenius. Write
$ N=X_tau=mat(a,b;c,-a), quad A=X_F. $
In a Tate basis the upper inertia entry is five times a tame generator up to a unit. The Frobenius diagonal is $(11,1)$. Thus $N$ is nonzero nilpotent with kernel the toric line, $A$ has eigenvalues $1,-1$ and
$ [A,N]=2N, quad tr(A N)=0, quad b c=-a^2. $
Here $b!=0$, since otherwise $a=0$ and $N P=0$.

Both $D_W$ and $D_U$ have exactly their full first layer fixed locally. Indeed the reduction $Y$ of a primitive fixed vector modulo 25 must commute with $N$, so $Y$ is a nonzero multiple of $N$. Frobenius requires $[A,Y]=0$ for $W$ and $[A,Y]+2Y=0$ for $U$, both impossible. Consequently each local invariant group has order $5^3$. Each global invariant group has order five, by the diagonal line of $W\/5$ and the lower elementary line of $U\/5$.

#pagebreak()

#head[07   /   THE PRIME FIVE][Eliminating the residual classes]
#set text(size:11.55pt)
At eleven the rational finite condition on $W$ vanishes. Integral finite classes are torsion, obtained by connecting from $D_W$ invariants. By §6 these are killed by five. Reducing the connecting classes gives precisely the pairs
$ (x(tau),x(F))=([N,Y],[A,Y]), quad Y in SL_2 (FF_5). $
Here $Y$ runs over traceless matrices. Lift $Y$ integrally, apply $s-1$ by conjugation and divide by five.

For a global finite $x$ the diagonal, upper and lower components have coefficients $FF_5,mu_5,FF_5 (-1)$. At five they are unramified, a unit class and zero, respectively. This follows by taking the finite flat subquotients from §3 in the global splitting and applying #link(wwe+"#page=25")[Wake–Wang-Erickson, Lemma 6.2.1]. All are unramified away from five and eleven.

The diagonal is a character modulo eleven by Kronecker–Weber. The upper class is a multiple of the Kummer class of eleven. Both vanish on $F$, by global reciprocity for the first and because eleven is a norm from $Q_11 (11^(1\/5))$ for the second. Both are detected by $tau$. The lower class too is determined by its value on $tau$. If that value is zero, restriction to $Q(zeta_5)$ is everywhere unramified and hence zero by class number one. Restriction is injective since the degree is four. Thus $x mapsto x(tau)$ is injective and for one common scalar $k$,
$ x(F)_(21)=k x(tau)_(21). $

The global connecting class of $H=diag(1,-1)$ is finite and has pair $([N,H],[A,H])$. Hence $A=mat(d,0;e,-d)$ with $d!=0$ and $e=k c$. Now $0=2a d+b e=a(2d-k a)$, so $d!=k a$. For general $Y=mat(r,s;t,-r)$, the upper entry of $[A,Y]$ forces $s=0$. The lower relation gives $(d-k a)t=0$. Thus $Y=r H$, and $[N,H]_(12)=-2b!=0$ proves the claim. #endproof

#pagebreak()

#head[08   /   MINIMAL DEFORMATIONS][The local test at the coefficient prime]
#set text(size:11.74pt)
Now take $p>=7$. Let $z$ represent a class in $H_f^1 (Q,W\/p)$. Over the dual numbers $FF_p [epsilon]\/(epsilon^2)$ put
$ rho_z (g)=(1+epsilon z(g)) overline(rho)(g), $
where $overline(rho)$ is the action on $E[p]$. This has fixed determinant by tracelessness. It is unramified outside $p$ and eleven. For $p!=11$ it is good at $p$ in the sense of #link(ddt+"#page=63")[Darmon–Diamond–Taylor (DDT), §2.4] by §3, including in the supersingular case. Indeed the underlying module is a finite flat self-extension, and finite subquotients have finite flat models by closure and quotient. Still for $p!=11$, at eleven the proof in §4 applies since $p$ divides neither five nor ten. Thus the localization vanishes and the deformation is locally trivial there.

#sub[When the coefficient prime is eleven]
Use the Tate basis, with parameter $q$ of valuation five. Let $B_0$ be the traceless upper triangular sublattice. There are exact sequences
$ 0 → ZZ_p (1) → B_0 → ZZ_p → 0, quad
0 → B_0 → W → ZZ_p (-1) → 0. $
The first connecting map takes one to $±2[q]$ by conjugating the traceless diagonal. Thus the image of $H^1 (Q_p,ZZ_p (1))$ in $H^1 (Q_p,W)$ is free of rank one and generated by the Kummer unit line. It is saturated since $H^1 (Q_p,ZZ_p)$ and $H^1 (Q_p,ZZ_p (-1))$ are torsion-free. It is finite in the Bloch–Kato sense. The rational finite dimension is one by the tangent dimension and absence of local invariants. This proves equality integrally. The residual cocycle is therefore locally cohomologous to an upper elementary cocycle. Its deformation is ordinary with unchanged diagonal characters.

#pagebreak()

#head[09   /   MINIMAL DEFORMATIONS][The level has only one newform]
#set text(size:11.83pt)
For $p>=7$ the residual representation is irreducible. For $p>7$ use semistability and #link(ddt+"#page=56")[DDT, Theorem 2.9(b)]. For seven, the Frobenius polynomial at two has discriminant $-4$, a nonsquare. Irreducibility implies absolute irreducibility here, since a geometric invariant line must be an eigenspace of complex conjugation and hence rational. Modularity follows from $X_0 (11)$ and the determinant is cyclotomic.

For $p!=11$ the prime-to-$p$ conductor is eleven by the nontrivial tame transvection. The residual representation is good at $p$. For $p=11$ its prime-to-$p$ conductor is one. It is ordinary and fails the good condition because $p$ does not divide $v_p (q)$, by #link(ddt+"#page=58")[DDT, Proposition 2.12]. Thus all the hypotheses at the start of DDT §3.3 hold. In both cases #link(ddt+"#page=94")[Lemma 3.26] bounds the newform level by divisibility by eleven for the empty auxiliary set. Only the normalized form attached to $E$ occurs, since the weight-two cusp space at level one is zero and at eleven has dimension one. Its coefficients are rational.

By §8 the deformation has type $emptyset$ as in #link(ddt+"#page=76")[DDT, §2.7]. The minimal Hecke algebra is $ZZ_p$. Thus #link(ddt+"#page=100")[Theorem 3.42] gives
$ R_emptyset = ZZ_p. $
The universal property leaves only the constant deformation up to strict equivalence. Therefore $z$ is a coboundary in endomorphisms and hence in $W\/p$ by the trace splitting. This proves
$ H_f^1 (Q,W\/p)=0 quad (p>=7). $

The same reasoning works at three, using the same discriminant at two. Sections 4–5 give an independent calculation there without deformation theory.

#pagebreak()

#head[10   /   PROPAGATION AND DUALITY][The groups at every finite level]
#set text(size:11.55pt)
The two local definitions in §2 agree. If a rational finite class maps to a discrete class killed by $p^n$, its multiple by $p^n$ lifts integrally and is finite. The difference between two residual lifts is the reduction of a connecting class from discrete invariants, hence finite. The reverse inclusion is immediate. The global coefficient sequence now gives
$ 0 → D_L^(G_Q) \/p^n → H_f^1 (Q,L\/p^n)
→ H_f^1 (Q,D_L)[p^n] → 0. $

At three both global invariant groups vanish. For $W$ use §4 at eleven. For $U\/3$ the extra twist makes the coefficients on the four lines trivial, so transitivity and the augmentation condition give zero. At five both have order five. For $p>=7$ use absolute irreducibility for $W$. An invariant for $U\/p$ would give an isomorphism $E[p] ≃ E[p](1)$, impossible by determinants. The results thus far give $H_f^1 (Q,D_W)=0$, as a primary group with zero $p$-torsion.

The residual local conditions on $W$ and $U$ are exact annihilators. They pair to zero by #link(bloch)[Bloch–Kato local duality] and integral lifting. For either lattice the dimension of its residual condition equals
$ h^0 (Q_v,L\/p)+dim H_f^1 (Q_v,V_L)-h^0 (Q_v,V_L), $
by saturation and the connecting sequence. The difference of the last two terms is zero away from $p$ at finite places and the tangent dimension at $p$. Thus the two dimensions sum to the ambient dimension by local Euler characteristic.

The finite Greenberg–Wiles formula gives equal global residual dimensions. Indeed the global invariant terms cancel and the local excess for $W$ is one at $p$, offset by minus one at infinity since complex conjugation fixes a traceless diagonal. Therefore the same sequence gives $H_f^1 (Q,D_U)=0$ and all the finite-level assertions. Moreover the integral global finite groups consist exactly of connecting torsion. Their free ranks vanish by reduction at every level and finite generation of cohomology unramified outside $p,11,infinity$.

#pagebreak()

#head[11   /   DETERMINANT CONVENTIONS][The exponent to be compared]
#set text(size:11.55pt)
Use $G$ unramified outside $p,11,infinity$. Write $C_c$ for the fiber of global to local cochains of $U$ at these places. At each place put $F_v$ equal to the local complex truncated through degree one, with degree-one cohomology restricted to the integral finite condition. Let $calH$ be the fiber of global cochains plus $⊕ F_v$ mapping by the difference to local cochains. Thus
$ C_c → calH → ⨁_v F_v → C_c [1]. $
The maps in local degree zero are isomorphisms. In degrees one through three the cohomology of $calH$ is
$ H_f^1 (Q,U), quad H_f^1 (Q,D_W)^*, quad (D_W^(G_Q))^*, $
with $*$ the Pontryagin dual. Indeed Poitou–Tate identifies the dual of $"coker" (⊕_v H_f^1 (Q_v,U) → H^2 (C_c))$ with the kernel cut out by the local annihilators. These are the images of the rational dual finite spaces by local duality and saturation, since the lattice conditions contain all torsion. The outer terms follow from the fiber sequence and compact duality. Ordinary real cochains affect no compact duality term in degrees two and three at odd primes. There is no other cohomology.

Use the direct compact determinant and the full finite Euler product. Compare a basis of the tangent determinant with the product of inverse local determinants at finite places as in §12. Write $u_(p,v)$ for the exponent relative to each integral inverse determinant. At infinity use an integral Betti plus basis. There is no real degree-one correction at odd primes. Hence the comparison exponent relative to $det C_c$ is
#note[$ E_p=sum_(v in {p,11}) u_(p,v) -Len D_U^(G_Q) -Len D_W^(G_Q). $]
Here and below lengths are over $ZZ_p$. Indeed a finite module of length $a$ in odd degree contributes $p^a$ to the integral determinant inside its rational trivialization. The two outer global terms occur in odd degrees and we measure the comparison element relative to that lattice.

#pagebreak()

#head[12   /   LOCAL VOLUMES][Retaining the full Euler factor]
#set text(size:11.77pt)
For $V=V_U$ at eleven, assuming $p!=11$, use the rational finite complex
$ [V^I →^(1-Fr) V^I], $
where $Fr$ is geometric Frobenius. Cancel the equal terms by the identity in the determinant. In the acyclic trivialization this gives $P^(-1)$ on the inverse determinant, with $P=1-11^(-2)$ by the Tate basis. The integral degree-one group is connecting torsion, so
$ u_(p,11)=Len D_U^(G_11)-v_p (P). $
For $p!=5,11$ the centralizer calculation in §4, now twisted, gives the full upper line at each inertia-invariant level with Frobenius acting by $11^(-2)$. Hence $u_(p,11)=0$. At five we obtain $u_(5,11)=3-1=2$ by §6. Adding an unramified auxiliary place has zero effect by the elementary divisors of $1-Fr$.

At the coefficient prime write $D=D_cris (V)$ and $t=D_dR (V)\/Fil^0$. With $iota:D → t$ the de Rham comparison followed by projection, use
$ [D → D ⊕ t], quad x ↦ ((1-phi)x,iota(x)). $
Again use identity cancellation, identifying $det t$ with the rational inverse determinant. For the semistable case in §15 the dimensions of $D$ and $t$ are one and two. For $P=det(1-phi)!=0$ the image of a tangent volume is, up to sign, $P^(-1)$ times its exponential volume. The integral inverse determinant uses the free finite lattice multiplied by $p$ to the negative length of its torsion, in the absence of rational invariants.

Consequently $u=0$ precisely when the volume of integral finite cohomology in exponential coordinates, counting torsion and assigning volume one to the tangent lattice, equals $|P|_p^(-1)$. Equivalently the normalized local Tamagawa number is a unit, in the convention of #link(bbt+"#page=11")[Benois–Berger, Definition 1.4.2].

#pagebreak()

#head[13   /   THE COEFFICIENT PRIME][Separating the extreme weight]
#set text(size:11.35pt)
Choose the minimal differential $omega$ and a rational complementary class $theta$ of cup product one, integral at every good odd prime. Such a choice exists by freeness and perfect duality over $ZZ[1\/22]$. The tangent basis for $S(2)$ is the image of $omega theta,theta^2$. The usual Tate generator in the crystalline realization is understood. We check the volume of this specific lattice.

For $p>=7$, $p!=11$, use #link(bloch+"#page=30")[Bloch–Kato, Theorem 4.1(iii)] on the good symmetric square in filtration range $[-2,0]$, with $3<p$. The integral realization is obtained by tensoring the good elliptic Dieudonné lattice and applying the symmetric projector, in the Fontaine–Laffaille tensor range. Its tangent volume above gives $u_(p,p)=0$. The Euler determinant is nonzero by purity.

Now suppose $p=3,5$. Write $T=T_p E$, $eta$ for the unramified quotient character with arithmetic Frobenius the unit root $alpha$ of $x^2-a_p x+p$, and $T^+=ZZ_p (1) eta^(-1)$. The ordinary filtration gives
$ 0 → A=(T^+)^(⊗2) → U → B=T ⊗ eta → 0, $
where the quotient takes $x y$ to $(x ⊗ overline(y)+y ⊗ overline(x))\/2$. All three rational representations have no fixed vector, since $alpha^2!=1$. The Euler factors at argument one are
$ P_A=1-alpha^2 \/p^2, quad P_B=(1-p^(-1))(1-alpha^(-2)). $

By local duality $H^2 (Q_p,A)=0$, since the residual character of $A^∨ (1)$ is nontrivial on inertia. Local Euler characteristic gives $H_f^1 (V_A)=H^1 (V_A)$, both of dimension one. For $V_U,V_B$ the finite dimensions are two and one. Functoriality and these dimensions give rational exactness on finite groups. Integrally every class for $B$ lifts by the degree-two vanishing. Any lift of a finite class is finite by rational exactness and the full condition on $V_A$. Thus
$ 0 → H_f^1 (Q_p,A) → H_f^1 (Q_p,U) → H_f^1 (Q_p,B) → 0 $
is exact, torsion included. The crystalline complexes are rationally exact in this sequence by strictness. Hence inverse determinant comparisons multiply for compatible tangent volumes.

#pagebreak()

#head[14   /   LOCAL COMPARISON][The two factors have unit comparison]
#set text(size:11.49pt)
Use the ordinary connected–étale filtration of the elliptic $p$-divisible group. Its integral Dieudonné realization on $T$ is the crystalline lattice of $H^1 (E)(1)$ by the Weil pairing. Its sequence is exact with strict Hodge filtration by the connected and étale descriptions, or by Fontaine–Laffaille in weights $[-1,0]$. Choose a generator $a$ on the connected line and a generator $w$ of $Fil^0$ lifting the étale generator. The latter corresponds to $omega$ up to a unit and $a$ is a unit multiple of $theta$ modulo $w$.

Consequently $a^2,a w$ give the tangent volume of §13 up to a unit. The first is the square of the connected generator. The second maps to one half of the generator of the tangent lattice of $B$. The unramified twist here uses the unit Dieudonné lattice of the étale quotient. The twist preserves strong divisibility and the associated integral representation, as is also seen over the completed maximal unramified extension. The period of $eta$ can be chosen in $W(overline(FF)_p)^times$ with Frobenius multiplier $alpha^(-1)$, using Witt vectors here.

For $B$ apply #link(bloch+"#page=30")[Bloch–Kato, Theorem 4.1(iii)] in filtration range $[-1,0]$, of width $2<p$. This gives $u(B)=0$. Applying that strict bound directly to the full symmetric square at three would fail.

For $A=ZZ_p (2)eta^(-2)$ use #link(bbt+"#page=5")[Benois–Berger, Theorem A] with both fields $Q_p$, in the #link(bbt+"#page=24")[form (2.5.3)]. The discriminant and the gamma factor $Gamma^* (2)$ are one. The Weil representation is unramified, with unit epsilon factor. After removing the Tate period the comparison of $a^2$ with the étale basis is an unramified unit by the unit lattice above. The dual $A^∨ (1)$ has zero tangent space and no residual invariants. Its finite group is zero and its crystalline factor $1-p alpha^(-2)$ is a unit. Thus the ratio formula gives $u(A)=0$. We conclude $u_(p,p)=0$. #endproof

#pagebreak()

#head[15   /   MULTIPLICATIVE REDUCTION][Why one factor of eleven survives]
#set text(size:11.4pt)
Take $p=11$ and write $C_i=ZZ_p (i)$. The Tate filtration on $T=T_p E$ gives
$ 0 → C_2 → U^+ = T(1) → C_1 → 0, quad
0 → U^+ → U → C_0 → 0. $
Here $U^+$ is the image of multiplication by the toric line. The first sequence is exact on integral finite groups by the argument of §13. Indeed $H^2 (C_2)=0$ locally, all of $H^1 (C_2)$ is finite in the Bloch–Kato sense and the finite dimensions are one, two and one. The integral finite groups of the two lines are torsion-free.

In the second sequence the connecting image of one projects to $2[q]$ in $H^1 (C_1)$ by squaring the Tate action. Its valuation ten is a unit. Hence $H_f^1 (U^+)$ injects into $H_f^1 (U)$. Both rational dimensions are two since there are no invariants and the tangent dimensions are two. Any integral finite class for $U$ thus maps to zero in the torsion-free $H^1 (C_0)$. Lift it integrally and adjust by the connecting class to make its projection to $H^1 (C_1)$ a unit class. The adjusted lift is finite. This proves integral bijectivity.

By #link(bloch+"#page=27")[Bloch–Kato, Examples 3.10.1 and 3.11] and Kummer functoriality, the tangent map from $C_1$ to $T$ is the differential of Tate uniformization. It is primitive since the minimal differential pulls back to a unit times $d z\/z$. Thus for the toric period generator $a$ and $w=omega$ in the twisted realization, $a^2,a w$ give the volume of §13. Indeed $a$ pairs with $w$ to a unit, so $w$ projects to a unit on the Tate quotient. Changing $theta$ by any multiple of $omega$, even with denominators, acts with determinant one on the tangent basis.

By naturality the exponential volumes multiply. Each line has unit comparison by Bloch–Kato 4.1(iii). But $D_cris (V_U)$ consists only of the square of the toric line, by the kernel of monodromy. Dividing the product $(1-p^(-2))(1-p^(-1))$ by the retained $1-p^(-2)$ gives $u_(11,11)=v_11 (1-11^(-1))=-1$.

#pagebreak()

#head[16   /   THE ANALYTIC SCALAR][The period of the modular curve]
#set text(size:11.56pt)
Use the quotient Betti lattice and the tangent basis of §13. Pullback identifies this quotient integrally with $Sym^2 H_B^1 (E)$, including at two, by #link(sz+"#page=5")[Skorobogatov–Zarhin, Proposition 1.3] on geometric Brauer groups, the geometric Kummer sequence at every prime and Betti comparison. Let $D_infinity$ be the absolute determinant of the two plus columns after multiplication by $(2 pi i)^2$ and projection to the tangent quotient.

Choose a symplectic Betti basis $x,y$ with conjugation $x ↦ x$, $y ↦ k x-y$. Write the period column of $omega$ as $a x+b y$. Then $overline(b)=-b$ and $overline(a)=a+k b$. A plus basis is $x^2,y^2-k x y$. Adjoining the square of the period column and dividing by the determinant of symmetric square comparison gives
$ D_infinity=2 pi |2a b+k b^2|=2 pi abs(integral_(E(cc)) omega ∧ overline(omega)). $
For the normalized newform $g$ let $J=integral_(Gamma_0 (11) ∖ calU) |g(z)|^2 d x d y$ on the upper half-plane. The parametrization has degree one and #link(manin)[Manin constant of absolute value one], so $D_infinity=16 pi^3 J$.

Unfolding the width-one Eisenstein series at infinity against $y^2 |g(z)|^2$ gives
$ frac(Gamma(s+1),(4 pi)^(s+1)) frac(zeta(s) L_fin (S,s+1),zeta(2s)(1+11^(-s))). $
Indeed the Dirichlet coefficients before factorization are $|a_n (g)|^2 \/n$. At eleven the series factor is $(1-11^(-s-1))^(-1)$. Equating residues at one to $J\/(4 pi)$ gives $L_fin (S,2)=8 pi^3 J\/11$. Thus the ratio is $1\/22$. By §§10–15 the odd product is $1\/11$, agreeing with the ratio up to a power of two. #endproof

#pagebreak()

#head[17   /   CONTEXT AND LIMITS][What the comparison establishes]
#set text(size:11.88pt)
The product of the odd comparison factors is $1\/11$. Thus the scalar comparison in the specified bases holds over $ZZ[1\/2]$, including the primes of residual reducibility and multiplicative reduction in this odd range. The test is an equality of valuations against integral Galois cohomology. It leaves a separate question about the two-primary determinant.

#sub[Earlier calculations]
#link("https://doi.org/10.1080/10586458.2002.10504697")[Dummigan, _Symmetric squares of elliptic curves: rational points and Selmer groups_, §6.1] includes this curve as 11A1 in a table at five. The table concerns orders predicted by the special-value formula. Sections 6–7 above give a direct calculation of the residual classes. In particular the surviving class is the reduction of integral torsion. Discarding it at the outset would give the wrong residual dimension.

#link("https://doi.org/10.4310/MRL.2003.v10.n6.a3")[Dummigan, _Tamagawa factors for symmetric squares of Tate curves_, Proposition 8.2] already covers the eleven-part. The conductor is squarefree, $E[11]$ is irreducible as a $G_Q$-module and eleven does not divide twice the discriminant valuation. The curve is split at eleven. See also the #link("https://neil-dummigan.sites.sheffield.ac.uk/publications")[author’s notes and corrections]. Section 15 provides an alternative check using the two integral finite groups.

For broader results on adjoint values see #link(ddt+"#page=106")[Darmon–Diamond–Taylor, §3] and #link("https://www.numdam.org/item/ASENS_2004_4_37_5_663_0/")[Diamond–Flach–Guo]. The analytic calculation in §16 is repeated from the #link(toric)[companion study of toric periods, §§15 and 18]. Only the elementary level-eleven calculation is needed here.

#small[The degree-two divisor representation, its zeta residues, and comparisons over larger number fields are separate from this assertion. No identification of the arithmetic Brauer group of the surface with a Tate–Shafarevich group is used.]