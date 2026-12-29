// Typst 0.15. Self-contained. Compile with typst compile K3-Even.typ
#set document(title:"The dyadic adjoint formula at even squarefree level",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXIV #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) The adjoint formula at even level #h(1fr)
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
#let diag=math.op("diag")
#let Fil=math.op("Fil")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let calF=math.cal("F")
#let calH=math.cal("H")
#let calU=math.cal("U")
#let Len=math.op("length")
#let fin=math.upright("fin")
#let sato="https://arxiv.org/pdf/math/0610426"
#let bm="https://arxiv.org/pdf/2202.04818"
#let fkm="https://arxiv.org/pdf/2603.21471"
#let lev="https://github.com/huiminZheng-collab/K3-BSD/blob/d80be18bb083c0eec4575a020c4b5c9958e2a298/K3-Level.pdf"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let pt="https://www.math.uni-bonn.de/people/kestutis/poitou-tate.pdf"
#let syn=math.upright("syn")
#let rel=math.upright("rel")
#let un=math.upright("ur")
#let Frob=math.op("Frob")

#let allen="https://patrick-allen.github.io/research/watkins.pdf"
#let ars="https://www.math.fsu.edu/~agashe/math/moddeg3.pdf"
#let ddt="https://www.math.mcgill.ca/darmon/pub/Articles/Expository/05.DDT/paper.pdf"
#let dfg="https://www.numdam.org/article/ASENS_2004_4_37_5_663_0.pdf"
#let manin="https://arxiv.org/pdf/1703.02951"
#let forms="https://github.com/huiminZheng-collab/K3-BSD/blob/5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let gp="https://pari.math.u-bordeaux.fr/dochtml/html/Modular_symbols.html"
#let calL=math.cal("L")
#let calS=math.cal("S")
#let RR=math.bb("R")
#let GL=math.op("GL")
#let ur=math.upright("ur")
#let red=math.upright("red")
#let ss=math.upright("ss")
#let loc=math.op("loc")
#let tor=math.upright("tor")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
The dyadic adjoint formula \ at even squarefree level]
#v(6pt)
#tops[Modular degrees, local conditions and K3 surfaces]
#v(6pt)
#set text(size:12.47pt)
Let $E\/Q$ be an optimal semistable elliptic curve of even conductor $N$. Let $m$ be its modular degree, $Delta$ its minimal discriminant, $r$ the number of primes dividing $N$ and $e$ equal to one for positive $Delta$ and zero otherwise. Assume
$ E(Q)[2]=0, quad d_q=v_q (Delta) " is odd for every " q ∣ N. $
Put $T=T_2 E$, $W=ad^0 T$, $U=Sym^2 T$ and $D_L=L ⊗ (Q_2 \/ ZZ_2)$. Use the symmetric quotient, with the local conditions of §2.

#note[*Theorem A.* Both discrete Bloch–Kato groups are finite and
$ Len H_f^1 (Q,D_W) = Len H_f^1 (Q,D_U) = v_2 (m)-r+1-e. $
For $S=Sym^2 H^1 (E)$ the direct compact determinant exponent of §§8–13 is
$ E_2 = v_2 (m)-2 = v_2 (L_fin (S,2)\/D_infinity). $]

The proof uses a single global reciprocity relation among the local quotients at all sufficiently deep finite levels. Its character is the square class of $-Delta$. The real correction in the determinant cancels the dependence on the sign. Sections 14–16 give an all-prime result under further hypotheses and transfer it to full degree two of a class of K3 surfaces over $Q$.

#small[We use #link(allen)[P. B. Allen’s preprint] with the fixed determinant convention specified in §3. The local volume uses #link(fkm)[Flach–Krause–Morin]. We take those results as theorem inputs. We claim neither external peer review nor priority. The equality concerns realizations and does not identify finite motivic groups.]

#pagebreak()

#head[02   /   DUAL LATTICES][Finite conditions at every depth]
#set text(size:12.14pt)
Use the Weil pairing to identify $det T$ with $ZZ_2 (1)$. There is an integral perfect pairing
$ U times W → ZZ_2 (1), quad (x y,Y) ↦ x ∧ Y y. $
Indeed the trace condition gives symmetry and the three coordinates for $Y=mat(a,b;c,-a)$ are $c,-a,-b$. The lattice $U$ realizes $S(2)$. Write $V_L=L ⊗ Q_2$, $L_n=L\/2^n=D_L [2^n]$ for $L=U,W$. Use continuous cohomology and write $G_v$ for a decomposition group.

On $V_L$ take the unramified condition at odd places, the kernel of restriction of coefficients to crystalline periods at two and zero at infinity. On $L$ take the inverse image and on $D_L$ the image. On $L_n$ let $F_v$ be the image from $L$. This equals the inverse image from $D_L$. Indeed a rational finite lift of the discrete image of a finite-level class has $2^n$ times that lift coming from integral finite cohomology. After subtraction of its reduction, the remaining class connects from $D_L^(G_v)$ under multiplication by $2^n$. This connecting class itself lifts to integral torsion via $V_L → D_L$.

Take $Sigma$ to consist of infinity and the primes dividing $N$. On global cohomology unramified outside $Sigma$ impose the indicated local conditions. At any omitted place the finite-level condition is unramified by the procyclic cohomology description. We have
#note[$ 0 → D_L^(G_Q) \/2^n → H_F^1 (Q,L_n) → H_f^1 (Q,D_L)[2^n] → 0. $]
Indeed the same multiplication sequence works globally, with the inverse-image description ensuring the local conditions. Under reduction from level $n$ to one the left map of systems is the quotient map and the right one is multiplication by $2^(n-1)$.

#pagebreak()

#head[03   /   THE DEFORMATION INPUT][The optimal augmentation]
#set text(size:12.14pt)
At each $q ∣ N$, up to a common unramified sign, the local Tate action is
$ g ↦ mat(chi(g),b(g);0,1), quad [b]=[t_q] in H^1 (Q_q,ZZ_2 (1)), $
where $chi$ is cyclotomic and $t_q$ is the Tate parameter of valuation $d_q$. Thus inertia acts nontrivially modulo two. The local residual image has order two, with the very ramified case at two since the Kummer parameter has odd valuation. The global image is $GL_2 (FF_2)$ by irreducibility and the transvection. The prime-to-two residual conductor is $N\/2$.

Use #link(allen+"#page=11")[Allen, §4], with both sets of places equal to $Sigma$, coefficient ring $ZZ_2$ and level $N$. The unramified traces and the values $U_q ≡ 1 mod 2$ specify the maximal ideal. At each finite place in $Sigma$ a lift must have a stable free summand of rank one lifting the residual line, with unramified quotient. At infinity require characteristic polynomial $X^2-1$ on conjugation.

#small[*Convention on Allen.* The tuple in §4 writes the cyclotomic character in its fifth slot. In the notation of §2.7, where the determinant is $psi chi$, we read this as fixing the determinant to $chi$, thus $psi=1$. This is required by complex conjugation, the Hecke representation in Proposition 4.2 and the elliptic specialization in §5. Our use of Theorem 4.3 explicitly assumes this interpretation.]

The representation on $T$ gives the optimal augmentation by the good traces and absolute residual irreducibility. For its kernel $I$ in the deformation ring,
$ Len(I\/I^2)=v_2 (m). $
Here #link(allen+"#page=12")[Theorem 4.3 and Corollary 4.4] identify the length with the congruence length. The last step is the modular degree comparison in #link(allen+"#page=21")[the proof of Theorem 1.2], using the full Hecke algebra at squarefree level. See also #link(ars)[Agashe–Ribet–Stein, Theorem 2.1].

#pagebreak()

#head[04   /   THE COTANGENT GROUP][Keeping the trace boundary]
#set text(size:12.14pt)
Let $R_n=ZZ_2 ⊕ epsilon ZZ\/2^n$ with $epsilon^2=0$. Fix the representation $rho$ on $T$. Define $L_v$ on $W_n$ by asking that $(1+epsilon z) rho$ satisfy the local conditions in §3 for a representative cocycle $z$. The conditions are stable under strict equivalence. They are additive, as also follows from §§5–6. Write $H_L^1$ for the resulting Selmer group.

#note[*Lemma.* For every $n≥1$ there is an exact sequence
$ 0 → ZZ\/2 → H_L^1 (Q,W_n) → dual(I\/I^2,ZZ\/2^n) → 0. $
Its left term lies in $H_F^1 (Q,W_n)$.]

A map to $R_n$ reducing to the fixed augmentation is a derivation at that augmentation, hence an element of the displayed Hom group. By representability these maps classify lifts reducing up to strict equivalence to $rho$. Lift a change of basis to arrange the prescribed projection exactly. Fixed determinant then says $tr z=0$. The remaining changes of basis project to the centralizer of $rho$, which consists of scalars. Removing a scalar leaves $1+epsilon A$ with arbitrary $A in End(T_n)$. This gives all endomorphism coboundaries and proves surjectivity and additivity.

The difference from dividing by trace-zero coboundaries is the connecting image for trace. The centralizer on $T_n$ also consists of scalars by reduction modulo two and induction after scalar subtraction. Its trace image is $2(ZZ\/2^n)$, giving the claimed kernel. Each trace boundary lifts to an integral boundary class by lifting $A$ to $End(T)$. The rational trace splits by half the identity, so these classes are integral torsion. This applies locally as well. #endproof

#small[The argument works before taking any direct limit. The residual inclusion of Allen, Lemma 5.9, alone would not compute these lengths.]

#pagebreak()

#head[05   /   MULTIPLICATIVE PLACES][The missing unramified direction]
#set text(size:12.14pt)
At $q ∣ N$ put $P=ZZ_2 E_(12) ≃ ZZ_2 (1)$ inside $W$, with $H=diag(1,-1)$ and $Y=E_(21)$. We claim
$ F_q (W_n)=im(H^1 (Q_q,P_n) → H^1 (Q_q,W_n)). $
Modulo $P$ the action fixes $H$ and sends $Y$ to $chi^(-1)(Y+b H)$. An inertia element with odd $b$ forces the lower coefficient of every discrete invariant to vanish. Hence all discrete invariants of this quotient lift rationally. Thus $H^1 (W\/P)$ is torsion-free and the image from $H^1 (P)$ is saturated.

The kernel on $H^1 (P)$ is generated by $2[b]$ up to sign, by connecting $H$. At an odd place the rational image is zero, the unramified space since $V_W^I$ is the cyclotomic line. At two the rational image is generated by units, since $d_2≠0$. By Kummer theory and functoriality it lies in the Bloch–Kato finite subspace and exhausts it since the latter has dimension one by the Bloch–Kato formula. Finally $H^2 (P)=ZZ_2$, so every finite-level class of $P_n$ lifts. This proves the claim.

Any stable line in §3 projects over $ZZ_2$ to the toric line, the unique rational stable line since the Tate class is nonzero. Move it back by $1+epsilon A$. By §4 this changes the class by an element of $F_q$. The cocycle is now upper triangular with unramified diagonal $w H$. Its lifting obstruction in $H^2 (P_n)$ is $±2w ∪ [b]$, by conjugating $H$. Local reciprocity evaluates this as $±2 d_q w(Fr_q)$. Thus $2w=0$.

Conversely all strict upper classes are allowed and the remaining possibility is represented by $2^(n-1) nu_q I_2$, with $nu_q$ the unramified quadratic character in additive notation and $I_2$ the identity. Consequently $F_q ⊆ L_q$ with quotient of order at most two. Section 7 detects the nonzero coset.

#pagebreak()

#head[06   /   FINITE DUALITY][Complex conjugation and global balance]
#set text(size:12.14pt)
The real lift condition is automatic by Cayley–Hamilton since $c^2=1$ and $det rho(c)=-1$. For $Delta<0$, $c$ is a transposition modulo two. Choose a basis $x,c x$ of $T$. Then $W$ is a regular module plus a sign line, $U$ a regular module plus a trivial line. At every level $F_infinity (W_n)$ is the full group of order two and $F_infinity (U_n)=0$.

For $Delta>0$, $c ≡ 1 mod 2$ so $(1±c)\/2$ are integral projectors. Now $W$ has one trivial and two sign lines, $U$ two trivial and one sign. Each line contributes order two to finite-level first cohomology. Only the sign lines contribute to propagation from the integral lattice. The quotient on $W_n$ has order two with generator sending $c$ to $2^(n-1) I_2$. In both cases the finite conditions are exact annihilators by the pairing of §2.

At finite places orthogonality follows by lifting and rational Bloch–Kato duality, since $H^2 (Q_v,ZZ_2 (1))$ has no torsion. At each such place,
$ Len F_v (L_n) - Len H^0 (Q_v,L_n) = n dim t_v (V_L), $
where $t_v$ is the tangent space at two and zero elsewhere. Indeed the saturated integral group has rank $dim H^0 (V_L)+dim t_v (V_L)$ and contains all torsion. The torsion killed by $2^n$ has the same length as that torsion modulo $2^n$. The two tangent dimensions at two are one and two for $W,U$. The local Euler formula therefore gives complementary orders.

In the #link(ddt+"#page=61")[Greenberg–Wiles formula, Theorem 2.18] the excess for $W_n$ is $n$ at two and $-n$ at infinity. At infinity this follows by counting invariants in the above decompositions. Once the global invariant orders agree (§7), we have
$ Len H_F^1 (Q,W_n)=Len H_F^1 (Q,U_n). $

#pagebreak()

#head[07   /   THE GLOBAL RELATION][Why the character is minus the discriminant]
#set text(size:11.88pt)
Modulo two the global invariants of $W,U$ are generated respectively by $I_2$ and $h=x^2+x y+y^2$ in any basis. This follows by applying the swap and a transvection. Neither lifts to invariants modulo four. Indeed there is an odd prime of $N$ by #link(allen+"#page=11")[Tate’s theorem as used in Allen, §4]. In a Tate basis inertia there contains a transvection with unit upper entry. Commutation in $W$ forces the lower entry and twice the diagonal to vanish. Invariance in $U$ forces twice the last coefficient to vanish. Thus each discrete invariant group has order two, proving the balance in §6.

Lift $h$ integrally to $tilde(h)$ and reduce the torsion cocycle $beta(g)=(g tilde(h)-tilde(h))\/2$ at each level. The coefficient of $x y$ in its reduction modulo two is the character $[-Delta]$. The coefficient is independent of the lift since the residual $x y$ functional is invariant. For $g=mat(a,b;c,d)$ this coefficient is
$ (det g-1)\/2 + a c+b d+b c mod 2. $
The first term is $[-1]$ and the remaining expression on the six residual matrices is the sign character $[Delta]$ of the two-division cubic.

Pair the scalar directions of §§5–6 with $beta$ under local duality. They see precisely this coefficient. At each $q ∣ N$ the unramified character pairs nontrivially with $-Delta$ by odd valuation. At the real place it is the nontrivial sign of $-Delta$ when $e=1$ that gives a nonzero pairing. Thus the sum of the local quotients has dimension $r+e$ over $FF_2$.

By §§3–4 the $W_n$ finite Selmer orders are bounded, hence so are the $U_n$ orders. Both discrete groups are finite by §2, since their $2^n$-torsion orders are bounded. The rational groups vanish as their integral lattices can have no positive rank, by injection modulo $2^n$ into the propagated groups. Hence for all large $n$ the reduction of $H_F^1 (Q,U_n)$ at level one consists exactly of the connecting line generated by $beta mod 2$, by §2.

#pagebreak()

#head[08   /   GLOBAL LENGTHS][The image of localization]
#set text(size:12.14pt)
By finite Poitou–Tate duality the image of
$ H_L^1 (Q,W_n) → ⨁_(v in Sigma) L_v (W_n)\/F_v (W_n) $
is the annihilator of $H_F^1 (Q,U_n)$ under the sum of local pairings. Indeed the localization image with unrestricted conditions is orthogonal exactly to the dual localization image. Passing to the quotient by $F$ and restricting to $L\/F$ gives the assertion. At real places use Tate cohomology, unchanged in degree one.

Every local generator is supported on the scalar subgroup killed by two. Thus only reduction of the dual classes modulo two is tested. By §7, for all sufficiently large $n$ the image is precisely
#note[$ { (a_v) in FF_2^(r+e) : sum_v a_v=0 }. $]
The kernel is $H_F^1 (Q,W_n)$. For such $n$, §4 gives length $v_2 (m)+1$ before localization, and §2 subtracts one further connecting length in passing from the kernel to the discrete group. Hence
$ Len H_f^1 (Q,D_W)=v_2 (m)+1-(r+e-1)-1. $
The dual length is the same by §6. This proves the group assertion of Theorem A. #endproof

#sub[The comparison line]
Define $B^+$ using the integral plus lattice of $Sym^2 H_B^1 (E)$, with the double Tate twist in comparison. Put $t=S_dR \/ Fil^2$. Use $omega theta,theta^2$ in $t$, where $omega$ is a minimal differential and the cup product of $omega,theta$ is one. Changing $theta$ preserves this determinant. Denote the basis of $det^(-1) B^+ ⊗ det t$ by $z_E$, up to sign. Write $D_infinity$ for the absolute determinant from the plus basis after twisting to the tangent basis.

#pagebreak()

#head[09   /   COMPACT COHOMOLOGY][The integral real correction]
#set text(size:12.14pt)
For a coefficient prime $p$, use $U,W$ with $T_p E$ and include $p$ in $Sigma$. For this section take $p=2$. Write $C_c$ for the fiber of global to local cochains on $U$, using ordinary real cochains. At each place let $F_v$ also denote the integral complex truncated through degree one with degree-one cohomology restricted to the finite condition. Form the Selmer fiber $calH$ of global cochains plus the local finite complexes mapping by difference to the local cochains. We have
$ C_c → calH → ⨁_v F_v → C_c [1]. $
High-degree localization is an isomorphism from degree three on, by #link(pt+"#page=21")[Česnavičius, Corollary 4.11] and inverse limits. Thus the compact complex is perfect. Ordinary and Tate real cochains agree in positive cohomological degrees, so compact duality in degrees two and three is unchanged.

The nonzero possible groups of $calH$, in degrees one through three, are
$ H_f^1 (Q,U), quad H_f^1 (Q,D_W)^*, quad (D_W^(G_Q))^*, $
with Pontryagin duals. Indeed local degree zero is retained in full. In degree two dualize the cokernel of the local finite first groups mapping into compact degree two. The annihilators are the images of the rational dual finite groups by saturation and local duality. At infinity full integral degree one has zero annihilator. The outer groups follow from the triangle. Their lengths are both one by §7 and rational vanishing.

Rational acyclicity of $calH$ identifies $det C_c$ with the product of inverse finite determinants. Use the inverse plus determinant at infinity. The integral real first group on $U$ has length $e$. A finite group of length $a$ in odd degree yields $2^a ZZ_2$ in the rational direct determinant. Thus the exponent of the image of $z_E$ relative to $det C_c$ is
$ E_2 = sum_(q ∣ N) u_(2,q) + e + Len H_f^1 (Q,D_W) -2, $
with $u$ the finite local comparisons of §10.

#pagebreak()

#head[10   /   LOCAL DETERMINANTS][Keeping the full finite product]
#set text(size:12.14pt)
Put $V=V_U$. For $q≠p$ use the rational local finite complex on $V^I$ with differential $1-Fr$, where $Fr$ is geometric Frobenius. At $p$ put $D=D_cris (V)$, and take
$ D → D ⊕ t_(Q_p), quad x ↦ ((1-phi)x,x mod Fil^0). $
In the inverse determinant cancel the repeated spaces by the identity. This sends a unit away from $p$ and the tangent basis at $p$ to elements of the inverse rational determinants. Their exponents relative to the integral inverse determinants are denoted by $u_(p,q)$. Extra unramified places contribute zero by the elementary divisors of $1-Fr$.

At an odd $q ∣ N$ for $p=2$ the first complex is acyclic. Cancellation gives the scalar $(1-q^(-2))^(-1)$. The integral finite first group is connecting torsion. In the local Tate basis, inertia invariance of $a x^2+b x y+c y^2$ in $D_U$ requires $b=-c, 2c=0$ since the upper parameters run through $ZZ_2$. Arithmetic Frobenius sends $x$ to $q x$, $y$ to $y+h x$, up to a common sign. The term $c(h^2-q h)$ vanishes, so
$ u_(2,q)=Len D_U^(G_q)-v_2 (1-q^(-2))=1. $

At $p ∣ N$ the crystalline part for $V$ is the square of the toric line, by the monodromy kernel. Write $P_U=det(1-phi)=1-p^(-2)$. In exponential coordinates let $m_L$ be the valuation of the free integral finite determinant, minus the length of finite torsion, using the indicated tangent bases. Here and below the relevant rational invariants are zero. Elimination of $1-phi$ in the displayed complex gives
#note[$ u_(p,p)=-v_p (P_U)-m_U. $]
Indeed the comparison element is the exponential volume multiplied by $P_U^(-1)$. We now compute $m_U$ integrally.

#pagebreak()

#head[11   /   THE TWO TATE LINES][A point calculation at the coefficient prime]
#set text(size:12.14pt)
For $C_i=ZZ_p (i)$ use the standard Tate tangent generators. The logarithm on the completed units and their torsion give $m_(C_1)=1$ for every $p$. At two the logarithm has image $4 ZZ_2$ and the torsion has order two. For odd $p$ the image is $p ZZ_p$ and there is no $p$-torsion.

#note[*Lemma.* $m_(C_2)=2-a_p$ where $a_p=Len H^2 (Q_p,C_2)$ is one for $p=2$ and zero otherwise.]

The assertion about $H^2$ follows by duality with the discrete inverse cyclotomic line. All first cohomology is finite in the Bloch–Kato sense by the rational dimension formula and the local Euler characteristic.

Apply #link(fkm+"#page=4")[Flach–Krause–Morin, Theorem 1.2.1(a),(c),(d)] to the formal point over $ZZ_p$ with twist two. The special point has zero syntomic twist two by #link(bm+"#page=1")[Bhatt–Mathew, Example 1.3] and passage from mod $p$ to higher levels. Thus relative and absolute syntomic cohomology coincide. The latter identifies by restriction with $R Gamma(Q_p,C_2)$ by #link(bm+"#page=25")[their Theorem 5.8] and #link(sato+"#page=5")[Sato’s twist]. Indeed the residue sheaf of logarithmic one-forms on the perfect residue field vanishes. The restriction here is the étale comparison in (d), by #link(bm+"#page=2")[Bhatt–Mathew, Example 1.4 and the gluing square]. The strict local generic field has $p$-cohomological dimension one, so the truncation through degree two loses nothing.

The removed derived de Rham complex modulo $Fil^2$ on the special point has pieces $FF_p$ and $L_(FF_p \/ZZ_p)[-1] ≃ FF_p$, both in degree zero. The relative determinant is therefore $p^2 ZZ_p$. The factorial correction is one. By (c),(d) the direct syntomic determinant in logarithm coordinates is $p^(-2) ZZ_p$. Its exponent is $-m_(C_2)-a_p$, including all first torsion and the even-degree second group. This proves the lemma. #endproof

#pagebreak()

#head[12   /   TWO INDICES][The Tate filtration at a bad coefficient prime]
#set text(size:11.88pt)
Let $p ∣ N$ with $p ∤ d_p$. Remove the unramified quadratic sign by twisting, which preserves the symmetric square. For the resulting Tate module $T'$ use
$ 0 → C_2 → U^+=T'(1) → C_1 → 0, quad
0 → U^+ → U → C_0 → 0. $
In the first sequence the integral finite group projects to the kernel on completed units of cup product with $[t_p]$, with kernel $H^1 (C_2)$. Rationally this follows by functoriality, injectivity on the first line and finite dimensions one, two and one. Hence all integral lifts of finite units are finite. At two the obstruction surjects onto $H^2 (C_2)$, since reduction modulo two is the Hilbert symbol and the unramified quadratic class of $5$ pairs nontrivially with $t_2$. At odd $p$ the obstruction vanishes. Thus
$ m_(U^+)=m_(C_1)+m_(C_2)+a_p. $

In the second sequence the connecting class of one projects to $2[t_p]$ by squaring the Tate action. Its nonzero valuation gives injectivity on finite groups. Rationally both finite dimensions are two, so integral finite classes project to zero in the torsion-free $H^1 (C_0)$. Lift them to $H^1 (U^+)$. Conversely every such lift maps to a finite class since rational multiples of the connecting class adjust the valuation to zero. Every valuation occurs on lifts by the unit adjustment above. The cokernel on finite groups is thus $ZZ_p \/ 2 d_p ZZ_p$ by valuation. Consequently $m_U=3-a_p$.

For the tangent determinant the toric generator $a$ pairs with $omega$ to a unit by #link(bk+"#page=27")[Bloch–Kato, Examples 3.10.1 and 3.11] and Tate uniformization, which pulls a minimal differential back to a unit times $d z\/z$. This can be checked after unramified splitting. Thus $a^2,a omega$ have the volume of §8. No division by two occurs in the symmetric quotient. Hence $u_(2,2)=0$ and $u_(p,p)=-1$ for odd $p$.

#pagebreak()

#head[13   /   THE ANALYTIC NORMALIZATION][Modular degree and the period]
#set text(size:12.14pt)
For an integral symplectic Betti basis $x,y$ with complex conjugation $x ↦ x$, $y ↦ k x-y$, write the period column of $omega$ as $a x+b y$. Then $overline(b)=-b$, $overline(a)=a+k b$ and a plus basis is $x^2,y^2-k x y$. Adjoin the square of the period column and divide by the determinant of symmetric square comparison as in #link(lev+"#page=16")[the level-eleven calculation, §16]. This gives
$ D_infinity=2 pi |2a b+k b^2|=2 pi abs(integral_(E(cc)) omega ∧ overline(omega)). $
For the normalized weight-two newform $g$ let $J=integral_(Gamma_0 (N) ∖ calU) |g(z)|^2 d x d y$ on the upper half-plane. By #link(manin)[Česnavičius on the semistable Manin constant] the minimal differential pulls back to $±2 pi i g(z)d z$. Thus $m D_infinity=16 pi^3 J$.

Unfold the width-one Eisenstein series at infinity against $y^2 |g(z)|^2$. The integral is
$ frac(Gamma(s+1),(4 pi)^(s+1)) frac(zeta(s) L_fin (S,s+1),zeta(2s) product_(q ∣ N) (1+q^(-s))). $
Indeed the Dirichlet series is $sum_n |a_n (g)|^2 n^(-1-s)$ and the bad factor is $(1-q^(-1-s))^(-1)$. The residue at one is $3J\/(pi N product_(q ∣ N) (1+q^(-1)))$. Therefore
#note[$ L_fin (S,2)=8 pi^3 J\/N = D_infinity m\/(2N). $]
On the finite side §§8–12 give
$ E_2=(r-1)+e+v_2 (m)-r+1-e-2=v_2 (m)-2. $
Since $v_2 (N)=1$ this proves Theorem A. #endproof

#pagebreak()

#head[14   /   THE ODD PRIMES][A sufficient set of hypotheses]
#set text(size:12.14pt)
#note[*Theorem B.* In addition to Theorem A assume that $E[p]$ is irreducible for $p=3,5,7$, and
$ gcd_(q ∣ N) d_q =1, quad gcd(N,product_(q ∣ N) d_q)=1. $
Then for the basis $z_E$ of §8 the direct compact exponents satisfy
$ E_p=v_p (m\/(2N)) quad "for every prime " p. $
In particular $L_fin (S,2)=D_infinity product_p p^(E_p)$.]

By #link(ddt+"#page=56")[Darmon–Diamond–Taylor (DDT), Theorem 2.9(b)] we have irreducibility at every odd $p$. Absolute irreducibility follows from complex conjugation with distinct rational eigenvalues. For $p ∤ N$, some $d_q$ is prime to $p$. Hence residual inertia at $q$ supplies a transvection of order $p$. It lies in the subgroup for the quadratic field of discriminant $(-1)^((p-1)\/2) p$. Any invariant line there would be the unique transvection line, so by normality would be globally invariant.

These are the weight-two conditions of #link(dfg+"#page=33")[Diamond–Flach–Guo, (31)]. The form has minimal twist conductor since an unramified twist of Steinberg retains exponent one and a ramified twist raises it. Apply their Theorem 2.7 for rational vanishing and #link(dfg+"#page=47")[Theorem 2.15] to the adjoint twist $B_g$, which is $S(2)$ since the determinant in degree one is the inverse Tate character. Their §§2.4 and (58)–(59) use the line of §8 and the full finite function with identity cancellation. Indeed the basis for omission of a finite Euler factor is multiplied by that factor, the change to the acyclic convention on the inverse determinant away from $p$. Positive real cohomology at odd primes is zero. Thus the basis scaled by $D_infinity \/L_fin (S,2)$ generates the compact determinant, giving the stated valuation by §13.

It remains to consider odd $p ∣ N$. At such a prime all Tate valuations are units by hypothesis.

#pagebreak()

#head[15   /   THE ODD BAD PRIMES][Matching the minimal adjoint condition]
#set text(size:11.88pt)
Fix an odd $p ∣ N$ and use §2 with $p$ throughout. #link(ddt+"#page=105")[DDT, Theorem 3.53] computes the order of the discrete minimal adjoint Selmer group on $D_W$. Its length is $v_p (2N L_fin (S,2)\/D_infinity)=v_p (m)$ by §13. We verify the conditions on pp. 66–67 and 76–77 of DDT.

At $q ∣ N$ away from $p$ the minimal condition is unramified. In $W_n$ the inertia invariants form the strict upper line since the Tate transvection is primitive and two is invertible. They lift to the integral invariants. Thus the unramified condition is propagated, and it vanishes in the discrete limit since Frobenius acts on that divisible line by $q$. At good places away from $p$ the unramified comparison is immediate.

By #link(ddt+"#page=58")[DDT, Proposition 2.12(d)] the residual module at $p$ is not finite flat, since $p ∤ d_p$. The same valuation test excludes goodness at each higher layer by #link(ddt+"#page=65")[DDT, Lemma 2.25(c)]. Their finite condition is thus semistable, the kernel of
$ H^1 (Q_p,W_n) → H^1 (I_p,W_n \/P_n) $
by #link(ddt+"#page=67")[the ordinary calculation on p. 67], with $P$ as in §5. The inertia invariants of $W_n \/P_n$ are exactly the diagonal line, since $chi$ acts nontrivially modulo $p$ on inertia. By inflation–restriction any surviving quotient class is unramified diagonal. The obstruction of §5 is $±2 d_p w(Fr_p)$, forcing zero. Hence the kernel equals the upper image, which is the propagated condition by the proof of §5. Taking direct limits proves the asserted match.

On $W$ the global residual invariants vanish by absolute irreducibility. On $U ≃ W(1)$ a nonzero invariant would produce an isomorphism with a cyclotomic twist. Determinants exclude it unless $p=3$. Then restriction to the cyclotomic quadratic field remains absolutely irreducible by the transvection at two, again excluding it.

#pagebreak()

#head[16   /   THE FULL SURFACE][Transport through rational correspondences]
#set text(size:12.14pt)
Finish Theorem B by the finite balance of §6 at odd $p$, where the real excess is $-n$ on $W_n$ and the dual conditions at infinity are zero. Both rational groups vanish. At $q ∣ N$, $q≠p$, inertia on $U$ fixes only the square toric line even at finite level. Hence the two terms of the local calculation in §10 cancel. Now §§9 and 12 give $E_p=v_p (m)-1$ as required. #endproof

#note[*Corollary.* Under Theorem B let $Y\/Q$ be a projective K3 surface whose transcendental quotient is isomorphic to $S$ by rational algebraic correspondences over $Q$. Put $A=NS(overline(Y))_Q$, $rho=dim A^(G_Q)$. Then
$ lim_(s→2) (s-2)^rho L_fin (H^2 (Y),s) = C(A) D_infinity m\/(2N) $
$ = D(z) product_p p^(E_p (z)). $
Here $z$ is any rational determinant basis in the convention of #link(forms+"#page=4")[K3-Forms, §§4–9] and the finite determinants use the full $H^2_et (overline(Y),ZZ_p (2))$.]

Indeed rationally $H^2 (Y)(2) ≃ S(2) ⊕ A(1)$. For a finite splitting group write $b[A]=sum_j n_j [Q[G\/G_j]]$ by Artin induction with $b>0$. For the fixed fields $K_j$ set
$ C(A)=(product_j ("Res"_(s=1) zeta_(K_j)(s))^(n_j))^(1\/b). $
The divisor calculation of #link(forms+"#page=6")[K3-Forms, §§6–9] uses the class number formula and is independent of $E$. The compact Euler length of every finite coefficient module is zero by §4 there, also at two with ordinary real cochains. This permits replacing the full lattice by a split one. Multiply the two identities and use the product formula for a change of basis. #endproof

#small[The Kummer surface $Km(E times E)$ qualifies by Künneth and the Kummer correspondence. The curve has no complex multiplication because of multiplicative reduction.]

#pagebreak()

#head[17   /   EXAMPLES][Three exact modular-symbol computations]
#set text(size:11.85pt)
Use standard Weierstrass coefficients in the order $a_1,a_2,a_3,a_4,a_6$. Each discriminant is squarefree and $N=|Delta|$. The two-division polynomials are irreducible. In row order $a_t=-1,0,1$. In the column $B$ the three entries are good primes where the Frobenius discriminant is a nonsquare modulo $3,5,7$, respectively. Thus every residual representation is irreducible by §14. In particular the curves are optimal, since a nontrivial rational cyclic isogeny would give an invariant line.

#table(columns:(1.8fr,0.78fr,1.3fr,0.38fr,0.44fr,0.52fr,0.5fr),inset:5pt,stroke:(x,y)=>(bottom: if y==0 {0.9pt+teal} else {0.4pt+linecol}),align:center+horizon,
 th[Coefficients],th[$Delta$],th[$B$],th[$t$],th[$m$],th[$ell$],th[$E_2$],
 [$1,1,0,-1,-1$],[$142$],[$5,7,3$],[3],[4],[0],[0],
 [$1,-1,1,-1,-1$],[$-334$],[$17,3,5$],[3],[8],[2],[1],
 [$1,0,1,-3,0$],[$934$],[$5,19,3$],[5],[32],[3],[3])

For each row the $a_t$-eigenspace of $T_t$ on the full weight-two modular symbols has dimension two. Hence it is exactly the pullback from the optimal quotient. Its integral cohomology lattice is the pullback lattice since the kernel of the quotient of Jacobians is connected. Intersection on this lattice is the unimodular pairing scaled by the degree. The following #link(gp)[PARI/GP] code computes that degree with exact arithmetic.

#block(fill:rgb("#F1F5F7"),inset:9pt,width:100%)[#set text(size:9.7pt)
```
test(v,t)={
  my(E=ellinit(v),M=msinit(abs(E.disc),2));
  my(A=matker(mshecke(M,t)-ellap(E,t)));
  if(matsize(A)[2]!=2,error("dimension"));
  abs(mspetersson(M,mslattice(M,A))[1,2])
}
[test([1,1,0,-1,-1],3),test([1,-1,1,-1,-1],3),test([1,0,1,-3,0],5)]
```
]
Here $ell$ is the length of either discrete dyadic group. The last two columns are consequences of Theorem A. The modular-symbol computation does not independently compute the Selmer groups.