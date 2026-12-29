// Typst 0.15. Self-contained. Compile with typst compile K3-Abelian.typ
#set document(title:"Exact leading terms of diagonal K3 surfaces over real abelian fields",author:"Research note",keywords:("K3 surfaces","Tamagawa numbers","complex multiplication","special values"))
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
 K3 surfaces #h(4pt) / #h(4pt) Abelian fields and leading terms #h(1fr)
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

#let gln="https://arxiv.org/pdf/1910.06257"
#let cor="https://arxiv.org/pdf/1710.11116"

#let Tr=math.op("Tr")
#let OO=math.cal("O")
#let Sel=math.op("Sel")
#let ord=math.op("ord")
#let Ind=math.op("Ind")
#let NN=math.op("N")
#let wp=math.op("℘")
#let hh="https://arxiv.org/pdf/math/9707236"
#let bg="https://perso.ens-lyon.fr/laurent.berger/autrestextes/tamagawa.pdf"
#let sc="https://arxiv.org/pdf/math/0511228"

#let tiny(body)=block(above:6pt,below:6pt)[#set text(size:11.3pt,fill:secondary);#set par(leading:0.56em);#body]
#let tb = (x,y)=>(bottom:if y==0 {0.8pt+teal} else {0.35pt+linecol})
#let lead(t) = text(size:14pt,fill:secondary,t)

#let fin="https://www.numdam.org/item/AST_1994__223__59_0.pdf"
#let brc="https://math.stanford.edu/~conrad/papers/notes.pdf"

#let vP=math.op("v")
#let lenp=math.op("length")
#let tor=math.op("tors")
#let Fil=math.op("Fil")
#let cris=math.op("cris")
#let dR=math.op("dR")
#let Cl=math.op("Cl")
#let inv=math.op("inv")
#let loc=math.op("loc")
#let ff=math.bb("F")
#let num=math.op("#")
#let jet=math.op("jet")
#let HL=math.op("H")
#let tf=math.op("tf")
#let PD=math.op("PD")
#let kerp=math.op("ker")
#let rad=math.op("rad")
#let Vp=math.op("V")

#let ddf=math.upright("d")

#let AS=math.op("AS")
#let bk="https://arxiv.org/pdf/1607.00523"
#let win="https://www.numdam.org/item/10.24033/asens.1440.pdf"
#let rec=math.op("rec")
#let Gal=math.op("Gal")
#let Hom=math.op("Hom")
#let Fr=math.op("Fr")
#let Ainf=$A_infinity$
#let red=math.op("red")
#let ai=math.op("A")

#let bf="https://arxiv.org/pdf/2206.09874"
#let kat="https://www.numdam.org/article/AST_2004__295__117_0.pdf"
#let adt="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let ttate="https://math.stanford.edu/~conrad/BSDseminar/refs/TateICM.pdf"
#let SS=math.cal("S")
#let DD=math.cal("D")
#let LL=math.cal("L")
#let RR=math.bb("R")
#let VV=math.cal("V")
#let RG=math.op("RΓ")
#let fib=math.op("fib")
#let coker=math.op("coker")
#let dd=math.op("det")
#let ar=math.upright("ar")
#let length=math.op("length")
#let reci=math.op("rec")
#let Reg=math.op("Reg")
#let per=math.op("per")
#let rank=math.op("rank")
#let TNC=math.upright("TNC")
#let base=math.upright("B")
#let Lt=math.op("L")
#let AA=math.bb("A")
#let vol=math.op("vol")
#let Frob=math.op("Frob")
#let ordp=math.op("ord")
#let Art=math.op("Art")
#let Col=math.op("col")
#let src=math.upright("src")
#let ind=math.op("ind")

#let sgn=math.op("sgn")
#let nr=math.op("nr")
#let ex=math.op("exc")
#let hecke="https://math.berkeley.edu/~apaulin/NumberTheoryNotes.pdf"

#let cy="https://github.com/huiminZheng-collab/K3-BSD/blob/ff5393810e6b63c0ceabf4aca1823e9747403678/K3-Cyclic.pdf"
#let jl="https://arxiv.org/pdf/0804.2828"
#let tk=math.cal("T")
#let ov=math.op("ord")
#let disc=math.op("disc")
#let res=math.op("res")
#let co=math.op("cor")
#let eps=math.epsilon
#let ii=math.frak("i")
#let RRp=math.cal("R")
#let A0=math.cal("A")
#let Rg=math.cal("G")

#tag[01   /   RESEARCH DRAFT   •   PROOF FOR REVIEW]
#v(8pt)
#text(size:21pt,weight:"bold")[Exact leading terms of diagonal K3 surfaces \ over real abelian fields]
#v(8pt)
#lead[An integral comparison, a tame exponential and a discriminant]
#v(10pt)
Let $m$ be a squarefree positive integer prime to six, $D=3m$, and $r$ the number of prime factors of $m$ congruent to one modulo three. Consider
$ X_D: w^2=D(x^6+y^6)-z^6, quad E_D:Y^2=4X^3-D. $
Let $L\/Q$ be totally real abelian of degree $n$, with absolute discriminant $Delta_L$. Assume all primes dividing $6m$ split completely in $L$. Every ramified prime $p$ of $L$ is tamely ramified and congruent to one modulo three. Its full ramification index $h$ satisfies $p>3h+1$. Put $T=H^2_"tr" (X_D)$ and let $S(L)$ be the discrete Selmer group for $T(2)$ on page 2. Euler products include all finite places.

#note[*Theorem A. Relative formula.* The groups $S(L)$ and $S(Q)$ are finite and
$ (L_L (T,2))/(L_Q (T,2)^n)= (num S(L))/(num S(Q)^n Delta_L^(3\/2)). $
This includes primes dividing $n$. It requires no evaluation of the local exponential at two, three or the prime divisors of $m$.]

#note[*Theorem B. Absolute formula.* Assume in addition that each prime dividing $m$ is one modulo three and at least thirteen. This includes $m=1$. Write $Omega$ for the least positive real period of $ddf X\/Y$ on $E_D$. Then
$ L_L (T,2)= ((Omega^2 3^r)/(9m))^n (num S(L))/Delta_L^(3\/2). $
For the full degree-two leading coefficient multiply by the explicit divisor residue on page 32. The pole has order three.]

#small[The base fields and arithmetic forms both vary. All the surfaces have geometric Picard rank twenty. The result concerns this CM family, with no assertion for general K3 surfaces or of priority. Pages 20–22 give applications and independent checks.]

#pagebreak()

#head[02   /   DEFINITIONS][The Selmer group and local coordinates]
Write $F=Q(tau)$ with $tau=sqrt(-3)$, $OO=Z[zeta_3]$, $OO_p=OO ⊗ Z_p$. For each $p$ let $U$ be the orthogonal complement to geometric divisors in $H^2_ (Et)(overline(X)_D,Z_p (2))$ and $V=U ⊗ Q_p$. In the coordinates on pages 3–5 the lattice is $U=6 B$, $B=OO_p$. Use $W=V\/B$, identified with $V\/U$ by multiplication by six. Define
$ S_p (L)=ker (H^1 (L,W) -> product_v H^1 (L_v,W)\/ im H^1_f (L_v,V)), $
$ S(L)=⨁_p S_p (L). $
The local images are taken from rational cohomology. They are zero away from $p$ by purity or absence of inertia invariants, and at real places by rational cohomology. At $p$ use the crystalline finite condition. These groups concern the double twist. They are distinct from Brauer groups of the surface.

#sub[Integral measurements]
Let $O=OO_L ⊗ Z_p$ and $K=L ⊗ Q_p$. Write $e$ for the tangent generator dual to $omega ⊗ omega$ with $omega=ddf X\/Y$. The finite exponential is an isomorphism on $K e$ since $1-phi$ on $D_cris (V)$ is invertible at every completion. Put
$ M=exp^(-1) (im H^1 (K,B) ∩ H^1_f (K,V)), quad det M=p^(-a) det(O e), $
$ b=sum_(v ∣ p) length_(Z_p) W^(G_v), quad P=det_(Q_p) (1-phi ∣ D_cris (V|_K)). $
Use products of local complexes and direct sums of period spaces over the factors of $K$. Dependence of $a,b,P$ on $L,p$ is implicit.

#note[Let $R$ be the set of primes ramified in $L$. Use the omitted set $Sigma$ consisting of the primes dividing $3m$, the prime $p$ and $R$. Define $d$ by the same sum as $b$ at primes over $Sigma$ away from $p$. The global comparison on page 13 uses $a+b+d$ and the trace discriminant. Page 19 restores the omitted Euler factors.]

#pagebreak()

#head[03   /   GEOMETRY][An isometry from two maps]
Write $E=E_D$. For $E_c:Y^2=4X^3-c$ write $omega_c=ddf X\/Y$. Consider the smooth projective models $C$ of $D(x^6+y^6)=1$ and $A$ of $t^2=s^6-1$. The rational map
$ f:C times A ⇢ X, quad (x,y,s,t) mapsto (s x,s y,t) $
on the chart $z=1$ has degree six. There are six choices of $s$ generically. Put $a=x y$, $b=D(x^6-y^6)$ so $b^2=1-4D^2 a^6$. The two maps
$ (x,y) mapsto (a^(-2),2 b a^(-3)), quad (s,t) mapsto (s^2,2 t) $
give $h:C times A -> E_(16D^2) times E_4$ of degree $6 dot 2 dot 2=24$. The first step recovers $x^6$ and then $y=a\/x$. Differentiating on $C$ gives $ddf a\/b=x ddf y-y ddf x$. For $sigma=ddf x' ∧ ddf y'\/w$,
$ f^∗ sigma = (s\/t) ddf s ∧ (x ddf y-y ddf x)=h^∗(omega_(16D^2) ∧ omega_4). $

Take on the target of $h$ the plane $P$ in the tensor component invariant under $([zeta_3],[zeta_3^(-1)])$. Its two Hodge types are $(2,0)$ and $(0,2)$. On resolving $f$ the added classes are algebraic. The rational image $f_* h^∗ P$ is a plane by the differential identity and conjugation. Its orthogonal complement is algebraic by the Lefschetz theorem, giving geometric Picard rank twenty. Hence $f^∗T=h^∗P$ and $I=h_* f^∗\/24$ on $T$ has inverse $f_*h^∗\/6$. The intersection forms satisfy $24 (I x,I y)=6(x,y)$.

#note[Take $lambda^6=16D$, $mu=2\/lambda$. Coordinate scaling on each elliptic factor gives $k:E^2 -> E_(16D^2) times E_4$. Galois conjugates differ by opposite sixth roots and agree on $P$. Thus $2 k^∗ I$ is an isometry taking $sigma$ to $omega ⊗ omega$. The two graph constructions and their inverses are integral away from six. Averaging over $F(lambda)$ costs only powers of two and three.]

#pagebreak()

#head[04   /   INTEGRAL COMPARISON][The geometric lattice inside the CM plane]
Put $F=Q(zeta_3)$, $OO=Z[zeta_3]$, $tau=sqrt(-3)$. Identify the period lattice of $E_D$ with $Omega OO$ using the real cycle. Indeed $g_2 (OO)=0$ and $g_3 (OO)>0$. The sum of inverse sixth powers over the nonzero elements is six times an absolutely convergent Euler product over ideals, positive by pairing conjugate ideals. Scaling to $g_3=D$ thus uses a positive real factor. On homology the equal-character plane is the first summand of
$ F ⊗_Q F -> F ⊕ F, quad a ⊗ b mapsto (a b,a overline(b)). $
The intersection with $OO ⊗ OO$ maps to $tau OO$. Indeed the kernel of the second projection on the tensor lattice is generated over the left copy of $OO$ by $1 ⊗ zeta_3-overline(zeta_3) ⊗ 1$. This vector has square two by the alternating product with the Künneth sign. Invariance under the left CM rotation gives the metric $Tr(x overline(y))\/3$ on the plane.

#sub[Transport from the surface]
The rational isometry on page 3 carries $ddf x ∧ ddf y\/w$ on $z=1$ to $omega_D ⊗ omega_D$. It uses a pair of maps of degrees six and twenty-four from the same product of curves. The factor two makes the resulting map an isometry. Both directions are integral after inverting six. By Poincaré duality we can use the homology coordinates above for the twist by two.

By #link(gln+"#page=44")[Gvirtz–Loughran–Nakahara, Lemma 8.4 and the computation before Definition 8.5], the underlying geometric plane has Gram matrix $mat(24,12;12,24)$, hence metric $12 Tr(x overline(y))$ on $OO$. All twists here are isomorphic over $overline(Q)$. A rational similarity of imaginary quadratic norm planes is multiplication by a scalar, possibly after conjugation. This follows by dividing by the image of one and considering its perpendicular line. The scalar has norm 36. Its ideal away from six is trivial by integrality in both directions. Two is inert and three ramified, so the ideal must be $6 OO$.

#note[*Conclusion.* The actual lattice is $6 OO ⊂ tau OO$ of index twelve. Conjugation acts by the ordinary involution. The positive real lattice gives $6 Omega^2$. The module $OO$ has a basis $zeta_3,overline(zeta_3)$ exchanged by conjugation, so there is no real Tate cohomology correction.]

#pagebreak()

#head[05   /   THE CHARACTER][A line and its dual]
Write $eta=psi_E^2$ over $F$, in the convention of #link(kat+"#page=141")[Kato, §15.8], so the type is $(-2,0)$ and $eta((a))=a^2$ for $a$ congruent to one modulo the conductor. Its ideal values lie in $F$. Let $eta_p$ act on the multiplication coordinate of page 4. It is the square of the action on the covariant Tate module. Its value on arithmetic Frobenius away from the conductor and $p$ is $eta(frak(q))$. On $G_Q$ extend this action by ordinary conjugation at the real place.

#sub[Ramification and Euler factors]
On $G_F$ the square for $E_1$ is the primary generator squared at primes away from six. Indeed its three-torsion abscissae are $0,1,zeta_3,zeta_3^2$, hence the CM scalar modulo three is $±1$. Scaling to $E$ contributes the inverse cubic character of $D$. At two the square is unramified as a compatible system, since $-D$ is a local unit cube and $E_(-1)$ has the good model $y^2+y=X^3$. At every prime dividing $m$ the twist is tamely cubic. At three compare to $E_4$, whose square is crystalline over $F_3$ by the good model on page 26, which also gives good reduction up to quadratic twist for the conductor calculation. The ratio $D\/4$ has valuation two in $F_3$, so the twist has break three there, since the uniformizer $root(3,(D\/4)^2)\/tau$ has conjugate ratio a primitive cube root, whose difference from one has valuation three upstairs. Thus the conductor is $(9m)$.

With $epsilon$ cyclotomic, let $C_0$ be $OO_p$ with character $epsilon eta_p^(-1)$ on $G_F$, and complex conjugation acting by minus the ordinary involution. It is the trace-pairing sublattice of $C=B^∨ (1)$, which equals $tau^(-1) OO_p$ with that same action.

#note[By induction $L_L (T,s)=L_(F L) (overline(eta) ∘ NN_(F L\/F),s)$. Here $F L$ is the compositum. The two conjugate choices give the same series. At three, crystalline invariants on $V$ vanish by the nontrivial cubic inertial type. At a good prime the local Euler polynomial at $s=2$ is $det(1-phi)$ on the double twist, since by Poincaré duality the multiset of Frobenius roots is stable under $alpha mapsto (num k_v)^2\/alpha$, with $k_v$ the residue field.]

#pagebreak()

#head[06   /   ANALYTIC INPUT][Nonvanishing and the common modulus]
Let $H=F L$ and $G=Gal(H\/F)=Gal(L\/Q)$. For $chi in hat(G)$ view $chi$ also as a finite character over $F$ by restriction from $Q$. Choose a common ray modulus $frak(f)$ over $F$ divisible by $(9m)$ and the conductors of all $chi$, with support away from $p$ exactly the primes over $Sigma$ away from $p$. This is possible by the ramification hypothesis. We may increase its $p$-part. Use a subscript $Sigma$ for omission of Euler factors there.

For a character over $F$ put $nu=overline(eta) chi\/NN$. Both $nu$ and $nu^2$ have nonconstant angular part at infinity. Their Hecke functions are holomorphic at one by #link(hecke+"#page=95")[the continuation theorem for Hecke characters]. For real $t>1$,
$ zeta_(F,Sigma) (t)^3 abs(L_(F,Sigma) (nu,t))^4 abs(L_(F,Sigma) (nu^2,t)) >= 1. $
The logarithm has nonnegative terms by $3+4 cos x+cos(2x)=2(1+cos x)^2$. A zero at one of the middle factor would outweigh the triple pole. Thus all character values at the point under study are nonzero.

#note[Artin formalism gives the positive number
$ Z_Sigma=(L_(L,Sigma) (T,2))/Omega^(2n)= product_(chi in hat(G)) (L_(F,Sigma) (overline(eta) chi,2))/Omega^2. $
Indeed we can apply induction to the plane and then use the abelian extension $H\/F$. Complex conjugation pairs the factors for $chi$ and $chi^(-1)$ since conjugation exchanges the two CM types. The factors for real characters are positive on the real ray to the right of two by pairing ideals and stay positive at two.]

#sub[Normalization]
For a basis $u_1,…,u_n$ of $OO_L$ choose the row order of the real embeddings so that the determinant of $(sigma u_i)$ is $sqrt(Delta_L)$, changing the basis sign if needed. The number whose rationality follows on page 7 is $Z_Sigma\/sqrt(Delta_L)$. This distinction matters even for quadratic fields.

#pagebreak()

#head[07   /   RECIPROCITY][One class and all the resolvents]
Use #link(kat+"#page=143")[Kato, Proposition 15.9, printed p. 258] with exponent two, character $eta$, fields $F,H$ and modulus $frak(f)$. Its coefficient is the inverse of the covariant character before twisting by one. Take the Betti vector $gamma$ specified below. Restrict the resulting elliptic-unit class $z$ over $H$ to the open scheme omitting $Sigma$. The proposition puts its dual exponential in the algebraic differential space. In the coordinate $omega ⊗ omega$ this gives an $A in H$ satisfying
$ sum_(g in G) chi(g) g A = (L_(F,Sigma) (overline(eta) chi,2))/Omega^2 $
for every $chi$. This is a sum with no division by $n$.

#sub[The common period]
Enlarge the auxiliary modulus for the Betti comparison by the conductor of $psi_E$. The transition isogenies in §15.8 transport realizations and periods together. This does not change the modulus of the elliptic units. The marked torsion point of page 34 is rational over the auxiliary ray field by CM theory. The canonical isogeny for an ideal $frak(a)$ prime to that modulus is multiplication by $psi_E (frak(a))$, by its kernel and action on the marked point. Thus the descent on the square of the differential cancels the character factor.

Identify elliptic cycles with $x in F$ by the periods $Omega x$. Let $gamma$ be the tensor square over $F$ of $x mapsto Tr(x)$. Its coefficient at the identity embedding is one. Hence $per_eta (omega ⊗ omega)=Omega^2 gamma$. Page 34 identifies its coefficient span with $C_0$.

#note[*Taking the determinant.* Up to sign $det(sigma g A)_(sigma,g)=Z_Sigma$ by the group determinant identity, inverting the column labels. The coordinate matrix of all $g A$ on the $u_i$ thus has determinant $±Z_Sigma\/sqrt(Delta_L)$. It has entries in $F$ since $H=F ⊗_Q L$. Its determinant is real, so
$ Z_Sigma\/sqrt(Delta_L) in Q_(>0). $
For $n$ even the numerator alone need not be rational.]

#pagebreak()

#head[08   /   THE MAIN CONJECTURE][An integral generator for each character]
Fix a place $lambda$ over $p$ of $F$ and a finite extension of $F_lambda$ with integer ring $J$ containing the character values. For each $chi$ put $rho=eta_lambda^(-1) chi$ using the chosen embeddings. The ray group
$ cal(G)=Gal(F(p^infinity frak(f))\/F)=Delta times Gamma, quad Gamma ≃ Z_p^2 $
has finite torsion subgroup $Delta$. Fix a splitting. Extend $rho^(-1)|_Delta$ trivially over $Gamma$ and call this finite character $xi$. Its conductor divides $frak(f)$ after increasing the $p$-part uniformly. Indeed away from $p$ inertia lies in $Delta$.

Use #link(bf+"#page=26")[Burungale–Flach, (36)–(37)] with $Lambda=J[[Gamma]]$. Their $Lambda(xi)$ has character $xi^(-1)$ times the universal group element on $Gamma$. Set
$ cal(C)=RG(OO_F [1\/Sigma],Lambda(xi)(1)). $
Here and below inverting a set means inverting the primes above it. By #link(bf+"#page=27")[their Theorem 4.1] one has
$ det^(-1)_Lambda cal(C)=Lambda z_(p^infinity frak(f)) $
in the generic degree-one line. The element is the projected ray element of Lemma 6 there, with all omitted Euler factors. The theorem uses the individual-character result of #link(jl+"#page=24")[Johnson-Leung–Kings, §5.2]. It allows every prime. We do not assume an equivariant main conjecture over the torsion group.

#note[*Specialization.* Evaluate by $kappa:Lambda -> J$ with character $xi rho$ on $Gamma$. The coefficient becomes $J(rho)(1)$, where here $J(rho)$ means action by $rho$. As in #link(bf+"#page=30")[equation (39)], derived base change gives
$ cal(C) ⊗_Lambda^LL J ≃ RG(OO_F [1\/Sigma],J(rho)(1)). $
These complexes are perfect by global finiteness and finite cohomological dimension over the totally imaginary field. Equivalently one can specialize by two successive evaluation parameters.]

We use the determinant theorem before specialization. The exponent-one consequence for elliptic curves in the same reference would not suffice.

#pagebreak()

#head[09   /   SPECIALIZATION][The edge map and the inverse action]
Let $z_chi=co_(H\/F) (z ⊗ 1_chi)$ in the specialized rational cohomology, extending coefficients. Restricting back gives $sum_g chi(g) g z$ in the underlying line. We verify that $z_chi$ is the specialization of the element on page 8.

#sub[Smoothed comparison]
For an auxiliary ideal $frak(a)$ prime to $6p frak(f)$ use the common smoothed system of ray units. At precision modulo a power of the maximal ideal of $J$, take a ray layer $F_i$ containing $H$ through which $rho$ factors to that precision. Projecting the induced module to the character sends the Kummer class of the smoothed unit $u_i$ to
$ co_(F_i\/F) (u_i ⊗ gamma ⊗ 1_chi). $
Indeed apply Shapiro in the identity coordinate and then the trace. Norm compatibility and the projection formula give the same result at any larger layer. Tracing first to $H$ after the $gamma$ twist gives Kato’s construction on page 7, followed by the displayed twisted trace. Both calculations use the same modulus.

With positive left regular coefficients, the natural action of $sigma$ on units corresponds to the coefficient $[sigma^(-1)]$ by #link(jl+"#page=20")[Johnson-Leung–Kings, (14)]. Thus the natural smoothing operator specializes to $NN frak(a)-rho(sigma_(frak(a)))^(-1)$. For a prime above a split rational prime this is nonzero for every $chi$, since the fractional ideal of $eta(frak(a))\/NN frak(a)$ is $frak(a)\/overline(frak(a))$. We can remove the smoothing in rational specialization, with no unit assumption in $J$.

#note[*Nonvanishing.* After restriction the dual exponential gives the resolvent on page 7. This element is nonzero at every coefficient embedding. Indeed after scalar extension the resolvent in $H$ has components that differ by character units, and its component at the fixed complex embedding is nonzero. Thus the edge image $z_chi$ is nonzero. The argument uses a common period for all characters and leaves no Gauss sum to insert separately.]

#pagebreak()

#head[10   /   THE CHARACTER LINES][Why specialization gives the actual lattice]
Localize $Lambda$ at $ker kappa$. This gives a regular local ring $A'$ of dimension two and residue field $op("Frac")(J)$, the fraction field of $J$. The generic cohomology has rank one in degree one only, by #link(jl+"#page=24")[Johnson-Leung–Kings, Theorem 5.2 and Corollary 5.3]. The additional deleted primes do not affect the ranks since the generic local Euler factors are nonzero. At the residue field degree zero vanishes. The character $epsilon rho$ is nontrivial, for instance by its two different Hodge–Tate weights. Degrees above two vanish by cohomological dimension.

#sub[The calculation with maximal minors]
Split unit entries off a bounded finite free representative over $A'$ until the reduction has zero differentials. By the dimensions just noted this gives a matrix
$ (A')^(j+1) arrow.r^M (A')^j quad "in degrees one and two". $
The inverse determinant generator in the generic kernel is the vector of signed maximal minors, up to a unit, by exterior expansion. This vector is integral over $A'$. The unsmoothed element there is a cohomology class because the smoothing denominator on page 9 is invertible in $A'$. By page 8 it agrees with that vector up to a unit. Equality in the generic kernel is equality in the kernel over $A'$.

The reduction is nonzero by page 9. Thus a maximal minor is a unit. Equivalently, in this minimal representative $j=0$. The rational specialization therefore has dimension one in degree one only, with the determinant edge map taking the specialized element to $z_chi$.

#note[Base change of the original invertible determinant over $J$, followed by this calculation in its rational line, gives
$ J z_chi=det^(-1)_J RG(OO_F [1\/Sigma],J(rho)(1)). $
This is the two-term argument behind #link(bf+"#page=28")[Burungale–Flach, Lemma 8]. No assumption on pseudo-null kernels is required. Nor is the smoothing factor required to be a unit of $J$.]

#pagebreak()

#head[11   /   FOURIER DESCENT][Cancellation at primes dividing the degree]
Let $C_lambda$ be the $lambda$ line of $C_0$ over $F$, extended to $J$. Use the positive regular action on $J[G]$. The map
$ J[G] -> ⨁_(chi in hat(G)) J(chi), quad [g] mapsto (chi(g))_chi $
is injective with finite cokernel $Q'$ of length $j$ over $J$. No assumption on the divisibility of $n$ is imposed. Apply this map after tensoring with $C_lambda$, then take global cohomology over $F$ with $Sigma$ omitted.

#sub[The two indices]
By Shapiro the source is the complex over $H$ with coefficients $C_lambda$. The target consists of the complexes of page 10. The alternating length of the cone equals $-j$ by the #link(adt+"#page=75")[finite global Euler characteristic] of $C_lambda ⊗_J Q'$ over the imaginary quadratic field $F$. This also holds at two since $F$ has no real place. Therefore the image of the inverse determinant has index exponent $j$ in the target. For the sign, a finite cokernel of length one in degree one gives exponent one.

Under the identity-coordinate Shapiro map, multiplying by $[g]$ acts as $g^(-1)$ on upstairs cohomology. Evaluation at $chi$ is the twisted trace of page 9. Consequently the classes $g z$ have columns $(chi(g)^(-1) z_chi)_chi$. Their determinant relative to the product generator has valuation $j$ in $J$, since inversion just permutes the Fourier columns.

#note[*Integral product formula.* Both indices are the same. In the rational top exterior power one obtains
$ J dot (⋀_(g in G) g z)=det^(-1)_J RG(OO_H [1\/Sigma],C_lambda). $
In particular this calculation does not require dividing the elliptic-unit element by $n$, or the existence of an integral character decomposition of $J[G]$.]

The rational complex on the right has dimension $n$ in degree one only. Its dual exponential is invertible by the determinant on page 7. The equality descends through the faithfully flat coefficient extension from $OO_lambda$ to $J$.

#pagebreak()

#head[12   /   DESCENT TO THE REAL FIELD][The different of the CM coefficient field]
Write $G_(L,Sigma)$ for the Galois group allowing ramification above $Sigma$ and infinity. The cohomological map of restriction followed by coefficient multiplication comes from
$ C_0 ⊗_(Z_p) OO_p -> Ind_(G_H)^(G_L) C_0|_(G_H), quad
x ⊗ a mapsto (a x,a c(x)), $
in coordinates at $1,c$, with $c$ complex conjugation. Here $c(x)=-overline(x)$ and the action on $a$ on the left is trivial. Its determinant is a unit times $tau$. This gives an isomorphism away from three, including at two where the modules at the real places are induced. Shapiro and page 11 give the rational ranks over $L$.

#sub[The two quotients at three]
The cokernel here is the trivial module $ff_3$ via the sum modulo $tau$, since the action over $H$ is trivial modulo $tau$ and conjugation interchanges the coordinates. The inclusion $C_0 -> C=tau^(-1) OO_3$ also has trivial cokernel of order three, as $c(1\/tau)=1\/tau$. Over the totally real field $L$ the global Euler characteristic of the trivial $ff_3$ has length $-n+n=0$. Neither comparison changes the determinant exponent.

#sub[Restriction on the filtered line]
The dual exponential commutes with restriction by #link(kat+"#page=72")[Kato, §9.3]. In $F_p ⊗ F_p$ with $F_p=F ⊗ Q_p$, the holomorphic component is the diagonal idempotent for the two actions. Its coefficient trace sends $(x,0)$ to $x$. Thus on this line restriction and projection give ordinary scalar extension, also at the ramified coefficient prime.

#note[Apply the top exterior power of the local dual exponential to the inverse global determinant for $C$ over $L$, measuring it in the basis $u_i$ of page 6 on the filtered line. By pages 7 and 11 its image is the fractional lattice
$ (Z_Sigma\/sqrt(Delta_L)) Z_p. $
All comparisons can be checked after scalar extension. In particular $H^2 (G_(L,Sigma),C)$ is finite and the rational localization followed by dual exponential is an isomorphism.]

#pagebreak()

#head[13   /   POITOU–TATE][The index of the trace pairing]
Both $W$ and $(C ⊗ Q_p)\/C$ have zero global invariants. Indeed three splits completely in $L$. At three use the nontrivial cubic inertia scalar for $p!=3$, also modulo two. At $p=3$ we have $0 -> mu_3 -> B\/3 -> ff_3 -> 0$. Over $F$ the CM multiplier modulo three has the form $1+tau k_D$ for the Kummer character of $D$ up to sign, by page 5. The extension is nonsplit even locally at three by valuation. Its determinant is cyclotomic modulo three, giving the dual assertion.

Write $h_2=length H^2 (G_(L,Sigma),C)$. By #link(ttate+"#page=4")[Poitou–Tate] the everywhere trivial kernel for $W$ has length $h_2-b-d$. Indeed the dual of degree two receives the local invariants with kernel the global invariants and maps onto this kernel. The real Tate terms vanish. Away from $Sigma$ the Selmer condition is unramified, since Frobenius minus one is surjective on the unramified divisible module by purity.

#sub[The remaining local kernel]
The quotient of $S_p (L)$ by this kernel is the kernel of the map from $K e\/M$ to the Pontryagin dual of $H^1 (G_(L,Sigma),C)$ by the local pairings. The latter cohomology is free of rank $n$ by pages 11–12 and the invariant calculation. Let $N$ be its image under dual exponential in $K$, with determinant $p^k det O$. By the adjunction on page 34, the kernel is $N^♯ e\/M$ where $N^♯$ is dual under $Tr_(K\/Q_p)$. Its length is $k+v_p (Delta_L)-a$, since $det N^♯=p^(-k-v_p (Delta_L)) det O$.

#note[*Comparison.* The inverse determinant in degree one is the top exterior power of the free group multiplied by $p^(h_2)$, by resolution of a cyclic module in degree two. Page 12 now gives
$ v_p (Z_Sigma sqrt(Delta_L))=length S_p (L)+a+b+d. $
This proves finiteness at each prime. The two discriminant terms came from the real embedding matrix and the trace-dual lattice respectively.]

#pagebreak()

#head[14   /   LOCAL TERMS][Good reduction and a tame local lemma]
At a good prime $p>=5$ unramified in $L$ one has
$ a+b-v_p (P)=0 $
by #link(bg+"#page=8")[Berger, Proposition II.2], separately over each unramified completion. With $Q_p (1)$ of weight one the weights are zero and two. Use the interval $[0,3]$ with no slope $-3$. The crystalline lattice is obtained by good elliptic comparison and the CM projector with denominator three, or equivalently by Fontaine–Laffaille comparison and tensor compatibility in weights zero through $2<=p-2$. The quotient by filtration zero has basis $e$ over the integers of the completion. In the fundamental sequence the tangent determinant is the determinant of the exponential divided by $P$. The determinant of integral finite cohomology includes $p^(-b)$ times the determinant of its free lattice. These give the signs in the identity.

#sub[The ordinary ramified case]
We require a separate calculation when $p in R$. Here $p$ splits in $F$. The two CM lines of $B$ split integrally. One is unramified and the other is $Z_p (2)$ times an unramified unit character. This follows from the connected and étale factors of the ordinary elliptic group and its Weil pairing. Only the latter line has tangent space. Write $U_+$ for that line, $V_+=U_+ ⊗ Q_p$.

#note[*Local lemma.* Let $K'$ be a tamely ramified abelian extension of $Q_p$ with unramified subfield $k$, residue degree $f$ and ramification index $h>1$, with $p>3h+1$. Then $h ∣ p-1$. Choose a uniformizer $delta$ with $delta^h=D_0 in k$ by tame Kummer theory. In each nontrivial inertia component $1<=j<h$ the inverse image of the integral lattice under the exponential on $V_+$ is exactly
$ p OO_k delta^j e. $
Here $e$ is the ordinary good tangent basis. The proof on pages 15–18 allows arbitrary residue degree, including multiples of $p$.]

Indeed the divisibility of $p-1$ follows from the conjugation action of Frobenius on tame inertia. A uniformizer with the required character can also be obtained by the tame character projector.

#pagebreak()

#head[15   /   THE TAME LEMMA][A lift over a tower of uniformizers]
A generator $d$ in the dual filtered line, dual to $e$, satisfies $phi d=beta d$, $beta=p^2 c$ for $c in Z_p^×$. Its evaluation on a primitive elliptic tensor cycle is $t^2$ times an unramified unit, with $t$ the cyclotomic period. In fact the étale unit line of the ordinary elliptic group has unit comparison on the unit-root summand. The connected line then has comparison $t$ times a unit by cup product. Equivalently the two factors are height-one groups over the completed maximal unramified ring, étale and multiplicative respectively. Squaring gives the assertion for $U_+$.

Let $u=[underline(delta)]$ in $A_infinity=W(OO_(CC_p^flat))$, from compatible $p$-power roots of $delta$. Use the unramified embedding of $k$ with Frobenius $sigma$. Define
$ L_0=product_(i>=0) (1-u^(h p^i)\/sigma^i (D_0))^2, quad
 A=D_0 X u^j+Y u^(h+j), quad G_0=phi(L_0) A $
for $X,Y in OO_k$. Solve
$ phi y=(beta\/D_0^2)(D_0-u^h)^2 y + A $
in $A_infinity$ by reduction and successive lifting. Each step solves a monic additive equation in the algebraically closed tilt with integral roots. Set
$ H=L_0 y+sum_(i>=0) beta^(-i-1) phi^i (G_0). $
Then $phi H=beta H$. All terms converge in $B_cris^+$ by #link(brc+"#page=183")[Brinon–Conrad, (11.3.4)]. For example $u^(h p) in p A_cris$ by divided powers since $u^h-D_0 in ker theta$. Powers thus gain valuation exponentially in the summation index.

#note[For $z in OO_k$ we want $p^2 H equiv p z delta^j mod Fil^2 B_dR$. Division by the evaluation period identifies this with a Frobenius-fixed lift of the tangent argument $p z delta^j e$. Its Galois differences in the twisted representation compute the exponential by the fundamental exact sequence. The term $L_0 y$ vanishes to order two.]

#pagebreak()

#head[16   /   THE TAME LEMMA][Solving the two equations]
Take the value and $u partial_u$ derivative of the sum on page 15 at $delta$. Multiply both by $beta\/(D_0 delta^j)$. The two entries must be $(p c z\/D_0,0)^t$. They depend $Z_p$-linearly on $X,Y$. Modulo $p$ the two columns are
$ vec(1,j), quad vec(1,h+j). $
Indeed $phi L_0$ has value one and logarithmic derivative zero modulo $p$. At index $i>=1$ the coefficient of $sigma^i X$ or $sigma^i Y$ for monomial degree $l=j,h+j$ has valuation
$ l(p^i-1)\/h-2i>0 $
before the unit factor from the product. Differentiation by $u partial_u$ preserves the bound. The coefficients lie in $k$ since $h ∣ p-1$. Thus the full map is a $Z_p$-linear automorphism of $OO_k^2$. In particular
$ Y equiv -j p c z\/(h D_0) mod p, $
a unit for every unit $z$. The two conditions suffice since the difference of $u$ and $delta$ is in the first filtration step. Constants from algebraic extensions are viewed in $B_dR$ for this calculation.

#sub[The homogeneous period]
Choose $b'$ solving the homogeneous equation for $y$ with nonzero reduction $b'_0$. Write $r_0=underline(delta)$. Then
$ (b'_0)^(p-1)=overline((beta\/D_0^2)) r_0^(2h), quad v_p (theta(b'))=2\/(p-1). $
The last identity follows since this valuation is less than one. Homogeneous integral solutions in $A_infinity$ form $b' Z_p$, by subtracting a multiple and dividing by $p$ successively.

#note[Both $u^h-D_0$ and $xi_p=([eps']-1)\/([eps'^(1\/p)]-1)$ for compatible cyclotomic roots $eps'$ generate $ker theta$ in $A_infinity$. Both reductions have valuation one, and $theta([eps'^(1\/p)]-1)=zeta_p-1$. Thus $v_p (theta((u^h-D_0)\/t))=-1\/(p-1)$. The ratio of $L_0 b'$ to the evaluation period lies in $B_cris^(phi=1) ∩ B_dR^+=Q_p$ and has valuation $-2-2\/(p-1)+2\/(p-1)=-2$. Consequently $p^2 L_0 b'$ generates the evaluation lattice.]

#pagebreak()

#head[17   /   THE TAME LEMMA][Detecting primitive classes after restriction]
Let $K'_infinity$ be the extension obtained by adjoining all the chosen $p$-power roots of $delta$ to $K'$, and let $H_infinity$ be its absolute Galois group. This tower has field of norms $k_0 ((r_0))$ with $k_0$ the residue field of $k$. See #link(win)[Wintenberger] and #link(brc+"#page=8")[Brinon–Conrad, Example 1.3.3]. The elements $u$ and the unramified coefficients are fixed by $H_infinity$. The differences of $y$ on this group belong to $b' Z_p$. Page 16 proves that the cocycle represented by $p^2 H$ is integral on $H_infinity$.

#sub[The residual equation]
For $z$ a unit, reduction in the basis $p^2 L_0 b'$ is given by differences of $y_0\/b'_0$, where $y_0$ denotes reduction of $y$. On a subgroup fixing $b'_0$ this gives an additive character. In the tilt the equation is
$ (y_0\/b'_0)^p-y_0\/b'_0=overline(Y) r_0^(h+j)\/(b'_0)^p. $
Enlarge constants by a finite extension so the scalar in the equation for $b'_0$ on page 16 has a $(p-1)$-st root. Take $s^(p-1)=r_0$. Then $b'_0$ is a nonzero constant times $s^(2h)$. The right side is a nonzero constant times
$ s^((h+j) (p-1)-2h p)=s^(-((h-j)p+h+j)). $
The pole order is positive and prime to $p$, since $0<h+j<p$. Such a Laurent series cannot be a difference under the $p$-power map, since any pole in a difference has order divisible by $p$.

#note[By the field of norms this is a nonzero cohomology class after restriction. The homogeneous residual coefficient there is trivial since $b'_0$ is fixed. Thus no residual boundary can account for the nonzero character. To deduce primitivity in the original integral lattice one must still check integrality before restriction and control rational boundaries. Both are done on page 18.]

#pagebreak()

#head[18   /   THE TAME LEMMA][Returning from the tower]
Let $A_+=V_+\/U_+$ and $epsilon$ be cyclotomic. Inertia in $H_infinity$ contains an element $gamma$ on which $epsilon$ modulo $p$ has order $(p-1)\/h>3$. Indeed the tower consists of totally ramified steps of $p$-power degree. Its intersection with the maximal tame extension over $K'$ is $K'$. Inertia still surjects onto tame inertia by including the maximal unramified extension in this argument. The order assertion follows on restricting cyclotomic inertia from $Q_p$. Thus $A_+^(H_infinity)=0$.

#sub[Injectivity with discrete coefficients]
Let a cocycle in $A_+$ vanish on $H_infinity$ after subtracting a boundary. Put $N=K'_infinity (mu_(p^infinity))$ and $Gamma=Gal(N\/K')$. Since the cocycle is zero on the normal subgroup fixing $N$, it descends to $Gamma$ with values in $A_+^(G_N)$. Let $J_0=Gal(N\/K'(mu_(p^infinity)))$. It embeds in $Z_p (1)$ by its action on the roots, and conjugation on it is cyclotomic.

Since $epsilon(gamma)-1$ is a unit, $J_0=[gamma,J_0]$. The coefficient action is scalar, so $J_0$ acts trivially on these invariants. The cocycle restricts to a homomorphism there. Conjugation by $gamma$ acts by $epsilon(gamma)$ on the source and $epsilon(gamma)^2$ on the target. Thus the homomorphism vanishes. The quotient by $J_0$ is abelian. Commuting with $gamma$ now annihilates every value by the unit $epsilon(gamma)^2-1$.

#note[Restriction on discrete degree one is therefore injective. Page 17 proves integrality upstairs, hence also downstairs. A rational boundary integral on $H_infinity$ must have an integral defining vector since $A_+^(H_infinity)=0$. The residual test on page 17 excludes divisibility of the integral class by $p$ for every unit $z$. By $Q_p$-linearity the inverse lattice in the indicated component is exactly $p OO_k delta^j e$. The tame projectors are integral since $h ∣ p-1$. This proves the local lemma. #endproof]

#pagebreak()

#head[19   /   THEOREM A][Restoring Euler factors and taking the ratio]
Put $Z_L=L_L (T,2)\/Omega^(2n)$. At a place $v$ over $R$ away from $p$, $V$ is unramified. The length of $W^(G_v)$ equals the valuation of $det(1-Fr_v ∣ V)$ by the invariants sequence, using arithmetic Frobenius. The local Euler polynomial at $s=2$ differs only by a $p$-unit, by taking reciprocals of the eigenvalues. Thus deletion contributes equally on both sides of page 13. The primes over $3m$ have trivial Euler factors. Let $d_0$ be the sum of lengths away from $p$ over $3m$ alone. Restoring also the Euler polynomial $P$ over $p$ gives
$ Z_L sqrt(Delta_L) in Q_(>0), quad
v_p (Z_L sqrt(Delta_L))=length S_p (L)+a+b-v_p (P)+d_0. $

#sub[At a prime of ramification]
At $p in R$ consider a completion as on page 14. The determinant $P$ and $b$ are the same as over $k$. The crystalline module is unchanged by totally ramified base extension for this crystalline representation. The weight-zero line is unramified and the weight-two line has no residual invariants by page 18. In the trivial inertia component integral cohomology is obtained from $k$ by restriction since $h$ is a unit. Hence this component together with $b-v_p (P)$ contributes zero by page 14. Each of the other $h-1$ components contributes $-f$ by the lemma. Summing gives $-v_p (Delta_L)$ by the tame different formula.

#note[*Taking the ratio.* At $p ∣ 6m$ all local terms are $n$ times their values over $Q$, by complete splitting. At the remaining unramified good primes the correction vanishes by page 14. Also $d_0$ scales by $n$. Finiteness at each prime and rationality above now give finiteness of the direct sums. Subtraction of $n$ times the base formula yields
$ (Z_L Delta_L^(3\/2))/Z_Q^n=(num S(L))/(num S(Q)^n) $
by equality of valuations and positivity. This proves Theorem A. #endproof]

#pagebreak()

#head[20   /   APPLICATION][An exact valuation on cyclic extensions]
Specialize to $X_3$. Let $a>=1$ and $t>=2$ and set $n=7^a$. There are infinitely many cyclic fields $L\/Q$ of degree $n$, totally ramified at exactly $t$ primes and unramified elsewhere, for which
$ v_7 ((L_L (T,2))/(L_Q (T,2)^n))=2a t. $
The quotient is rational since the discriminant is a square. This conclusion uses Theorem A alone from this paper and the Selmer calculation cited below.

#sub[Selection of the primes]
Take the fields constructed on pages 3–11 and 15–17 of the companion #link(cy)[_Integral cyclic descent and character twists of K3 surfaces_]. Impose splitting at two, three and seven and avoid the primes up to $3n+1$. Include $F$ in the auxiliary splitting field. These are allowed finite conditions. The construction prescribes off-diagonal evaluations and a nonsingular matrix in addition to splitting in the auxiliary field. It proves
$ S_7 (Q)=0, quad S_7 (L) ≃ (Z\/n)^(2t). $
As $7$ is unramified, page 19 gives the assertion. For $n=7,t=2$ the valuation is four. The calculation in the companion paper uses arithmetic duality and a ray class computation independent of the analytic formula.

#note[*Why the choice matters.* Merely taking primes in the same congruence class does not give this valuation. For example take $235747,490309$. Each is prime and one modulo 21. Two, three and seven are seventh powers at both. At either root $z$ of $z^2+z+1=0$ the element $5+z$ is a noncube at both primes, as checked by the script on page 33. Hence $W[7]$ has no Frobenius invariants there by the squared CM character calculation on page 15 of the companion draft.]

Take any degree-seven quotient of the compositum of the two cyclic septic fields of these conductors, nonzero on both inertia groups. A fixed Selmer class descends uniquely since $W$ has no global invariants upstairs. Its inertia values at the two primes must be Frobenius-fixed seven-torsion, hence zero. It therefore descends to $S_7 (Q)$. A nonzero seven-primary group under a group of order seven has nonzero invariants. Thus the valuation here is zero.

#pagebreak()

#head[21   /   ANALYTIC CHECK][Bounding denominators independently]
For $X_3$ let $t=1$ or a prime congruent to one modulo 24. Let $chi_t$ be the trivial or quadratic character of conductor $t$ and put $M=9t$. Denote the primitive twisted value divided by $Omega^2$ by $Q_t$. The character over $F$ is $eta$ times $chi_t$ on norms. Its conductor is $(M)$ by page 5 and tame ramification. Write
$ xi(a)=eta((a)) chi_t (a overline(a))\/a^2, quad Omega_1=3^(1\/6) Omega. $
Writing $wp$ for the Weierstrass function with the indicated lattice gives
$ Q_t=root(3,3)/(6 M^2) sum_(a in (OO\/M OO)^×) xi(a) wp(Omega_1 overline(a)\/M ; Omega_1 OO). $
Indeed for real $s>2$ sum over generators $b$ with weight $xi(b)b^2 abs(b)^(-2s)\/6$. Subtract in each residue class the terms at $M u$ from those at $a+M u$ for $u in OO$ nonzero. The subtracted sum vanishes by rotation and the differences are uniformly $O(abs(u)^(-3))$ near two from the right. Scaling the lattice gives the formula.

#sub[An algebraic bound]
The summands are constant on orbits of the six units by rotation. Four times each abscissa is integral by scaling both coordinates on $E_1$ by four to get $Y^2=X^3-16$. Otherwise a point of order $M$ would lie in the formal group, as would its nonzero multiple of order three. All three-torsion abscissae are integral on this model. Thus $4M^2 Q_t$ is an algebraic integer.

#note[Page 7 gives rationality of $Q_1$ after restoring rational factors. For $t>1$ use $L=Q(sqrt(t))$. The corresponding restored determinant gives $Q_1 Q_t\/sqrt(t)$ rational. Hence both $324 Q_1$ and $4M^2 sqrt(t) Q_t$ are ordinary integers. This argument uses Kato’s rationality, independently of the main conjecture and local index calculations.]

#pagebreak()

#head[22   /   ANALYTIC CHECK][Four real quadratic fields]
For the reference curve $E_1$ without a twist the primary square has conductor $(3)$. It cannot drop to $(tau)$ since $zeta_3 equiv 1 mod tau$ but $zeta_3^2!=1$. The six terms as on page 21 give the value $L_"ref"=Omega_1^2\/9$, since the abscissa at $Omega_1\/3$ is one, the unique nontrivial real three-torsion abscissa. Thus $Q_t= root(3,3) L(T ⊗ chi_t,2)\/(9 L_"ref")$.

#sub[The interval calculation]
The CM theta series has weight three and level $3 M^2$ by #link(sc+"#page=3")[Schütt, Theorem 1.4]. Put $u=2pi\/(sqrt(3) M)$, $z=exp(-u)$ and $g(x)=sum a_k z^(k x)$ for its real coefficients. Then $g(1\/x)=epsilon x^3 g(x)$ by the Fricke relation. The interval for $g(1)$ excludes zero in every case below, giving $epsilon=1$. Splitting the Mellin integral at one gives
$ L(T ⊗ chi_t,2)=sum_(k>=1) a_k z^k (1+2u k)\/k^2. $
Bound $abs(a_k)<=k^2$ by counting ideals. The tails are bounded by sums of $k^2 z^k$ and $(1+2u k) z^k$ respectively. The precision and rounding on page 33 isolate $324 Q_1=72$. The following table uses $R_t=Q_t\/Q_1$.
#v(4pt)
#table(columns:(1fr,1.6fr,1.6fr,1.6fr),stroke:tb,inset:5pt,align:center,
[$t$],[$sqrt(t) R_t$],[$t^(3\/2) R_t$],[$num S(Q(sqrt(t)))$],
[73],[405/73],[405],[1620],
[97],[801/97],[801],[3204],
[193],[2835/193],[2835],[11340],
[241],[3240/241],[3240],[12960])
#note[The third column is computed analytically. By Theorem A it equals $num S(Q(sqrt(t)))\/num S(Q)^2$. The last column additionally uses Theorem B, which gives $num S(Q)=2$. These are deductions about Selmer orders, with no independent Selmer enumeration in the last column.]

#pagebreak()

#head[23   /   TWO][Constructing a finite class]
On pages 23–30 work over the rational local fields, reusing $L$ for a period product and local letters for scalars. Use the good curve $E_(-1)$ with equation $y^2+y=X^3$. The ratio $-D$ is a local unit cube. The two elliptic curves therefore differ after scaling by a quadratic twist, which disappears on the tensor square. The tangent coordinate changes by a unit. Write $T_0=tau OO_2=OO_2$ for the saturated tensor lattice.

On the dual crystalline plane let $d=omega_(-1)^2$. The basis $d,phi d$ satisfies $phi^2 d=4d$ since the elliptic Frobenius has trace zero. Its filtration is generated in degree two by $d$. Evaluation of a comparison vector on this basis gives $(h,phi h)$ with $phi^2 h=4h$. When both entries are in $B_cris^+$, the remaining filtration condition for a homogeneous solution is $h in Fil^2$. This follows by filtered Frobenius comparison or the fundamental exact sequence. For a prescribed constant $c$, the condition $h-c in Fil^2$ instead gives a lift of $c e$, up to a unit. Then $g h-h$ represents its exponential.

#sub[A convergent solution]
Take $u$ to be the Teichmüller lift of compatible roots of two. Define
$ L(u)=product_(j>=0) (1-u^(4^j)\/2)^2, quad G(u)=L(u^4)(1+k u), $
$ f(u)=1/3 + sum_(n>=0) 4^(-n-1) (G(u^(4^n))-1). $
These series converge on the open unit disc, hence evaluate in $B_cris^+$ as in #link(brc+"#page=183")[Brinon–Conrad, §11.3]. Indeed a power of $u$ lies in $p A_cris$ by divided powers. We have $4 f-f(u^4)=G$. Choose $k$ so $f'(2)=0$. In $4 f'(2)$ the constant term is divisible by 32 and the coefficient of $k$ is odd. Indeed the derivative of $L(u^4)$ at two is $32 L'(16)$ and the later terms carry $2^(4^n-1)$ for $n>=1$. Thus $k in 32 Z_2$ and $f(2)$ is a unit.

#note[Choose $y in A_infinity=W(OO_(CC_2^flat))$ satisfying $phi^2 y=(2-u)^2 y+1+k u$. Here and below, reduce first and then lift one digit at a time by solving a monic additive equation in the algebraically closed tilt. Its roots are integral. Then $h=L y+f$ has $phi^2 h=4h$ and $h-f(2) in Fil^2$.]

#pagebreak()

#head[24   /   TWO][Measuring the homogeneous solution lattice]
Let $G_infinity$ fix the tower of two-power roots of two, and $r^3=underline(2)$ in the tilt. Lift $r$ to a solution $b in A_infinity$ of $phi^2 b=(2-u)b$. On $G_infinity$ the differences of the preceding $y$ lie in $b^2 W(ff_4)$. Indeed the reduction of any homogeneous solution is a multiple of $r^2$ by a constant in $ff_4$. Subtract and divide by two to iterate.

#sub[Two determinants]
For the evaluation lattice of $T_0$ the determinant in the coordinates $(d,phi d)$ is $4 t^2$ times a unit, where $t$ is Fontaine’s cyclotomic period. To see this, use the two CM lines after unramified base change. Frobenius carries the holomorphic elliptic line to twice a primitive generator of the opposite line by crystalline divisibility and determinant two. The opposite square therefore costs four. The elliptic comparison determinant is $t$ times a unit by the cup product, and the CM splitting has unit determinant at two.

For the lattice $L b^2 W(ff_4)$ the same determinant is a unit times $(lambda b phi(b))^2$, where $lambda=product_(j>=0) (1-u^(2^j)\/2)$. This follows by taking a basis of the unramified constants. The factor $lambda b phi(b)$ has Frobenius eigenvalue two and filtration at least one, so equals $t$ times a rational scalar. Its scalar has valuation
$ -1-1+1\/3+2\/3=-1. $
Indeed $u-2$ and $([epsilon]-1)\/([epsilon^(1\/2)]-1)$ generate $ker theta$ for the cyclotomic sequence $epsilon$. Thus $theta((u-2)\/t)$ has valuation $-1$. The first denominator costs one more. The reductions of $b,phi(b)$ give the last two valuations, and the later factors are units. Here $t equiv [epsilon]-1 mod Fil^2$ and $theta([epsilon^(1\/2)]-1)=-2$.

#note[The determinant ratio has valuation $-4$. Both lattices are stable under $G_infinity$. The normal closure is pro-two, preserving the irreducible action of the order-three rotation on the residual plane. Hence the lattices are homothetic and $L b^2 W(ff_4)=2^(-2) T_0$. Restriction on $H^1 (V\/T_0)$ is injective by inflation–restriction to that normal closure. Primitivity is checked next.]

#pagebreak()

#head[25   /   TWO][Detecting the exact denominator modulo two]
In the notation of page 24 let $H$ be the absolute group of the extension adjoining a cube root of two to the two-power tower. Its field of norms is $ff_2 ((r))$. Indeed the compatible uniformizers can be taken to be the negatives of the successive two-power roots of that cube root. Their common tilt parameter has cube $underline(2)$. One can choose compatible two-power roots of the cube root by coprimality. We use #link(win)[Wintenberger’s equivalence] for this tower and its finite extensions.

#sub[Reduction of the integral cocycle]
The period representative of $4 exp(e)$ is integral on the tower. By the determinant computation, in the basis $4 L b^2 W(ff_4)$ its reduction on $H$ is given up to an invertible change of basis by the differences of
$ z=y_0\/r^2, quad z^4-z=r^(-8), $
where $y_0$ denotes the reduction of $y$ modulo two. This follows by dividing the reduced equation on page 23 by $r^8$. The residual constants $ff_4$ have their ordinary Galois action on $H$ since $r$ is fixed. The trace of this cocycle is the character of the equation
$ Z^2-Z=r^(-8), quad Z=z+z^2. $
The right side is equivalent to $r^(-1)$ modulo Frobenius minus identity, giving a nontrivial character by its pole of order one. Thus the cocycle is nonzero even as a cohomology class modulo two.

#sub[Returning to the rational field]
The injectivity on page 24 implies that four times the original class is integral over $Q_2$. It cannot be divisible by two in integral cohomology. Indeed a rational equality with twice an integral class would differ from the chosen cocycle by a boundary in $V$. On the whole two-power tower the boundary is integral, hence its defining vector is integral since the torsion quotient has no invariants there. Restricting further to $H$ would contradict the trace test.

#note[For $B$ we get $a=-2$, $b=0$. The trace-zero good model has $P=(1-1\/2)(1+1\/2)=3\/4$. Therefore the local exponent $a+b-v_2 (P)+d_0$ is zero. This uses only oddness of $D$ for the local calculation.]

#pagebreak()

#head[26   /   THREE][A crystalline coordinate over the CM field]
Locally put $F_3=Q_3 (tau)$ and $beta=tau^2=-3$. Put $a=-4\/m in Z_3^×$, $pi=a tau$ and take compatible $pi_j^(3^j)=pi$. Then
$ D\/4=pi^2\/a^3. $
Over $F_3 (pi_1)$ the tensor square loses the residual quadratic twist as on page 23. The tangent coordinate for $E_D$ becomes $pi_1^2 e_4\/a$. This choice of uniformizer accommodates every allowed residue of $m$.

Writing $E_4$ as $y^2=X^3-1$, substitute $X=1+tau x$, $y=tau^(3\/2) y'$. This gives the good model $y'^2=x^3-tau x^2-x$ over $F_3$, again up to a quadratic twist. Its differential is $sqrt(tau) omega_4$. Its special fibre has trace zero. The CM action of $zeta_3$ reduces to translation of the abscissa by a nonzero element of $ff_3$, so commutes with Frobenius. On the rational crystalline plane the centralizer of this quadratic field equals the field. Therefore Frobenius acts as $±tau$.

#sub[Normalization of a CM evaluation]
Extend the crystalline space by coefficients $F_3$ with Frobenius trivial on coefficients. Choose an $OO_3$-generator $v$ of the integral elliptic Dieudonné module. The vector $([tau]^∗ +tau)v$ is a primitive eigenvector, and its conjugate gives determinant $2 tau$ up to a unit. It corresponds in the good de Rham model to a unit times the holomorphic differential. Page 27 justifies this unit assertion over the ramified base. The Dieudonné module is free of rank one over $OO_3$, since the action is faithful and the underlying module is torsion free of rank two over $Z_3$. Hence the endomorphism $[tau]$ has rank one on reduction.

#note[Evaluation on an elliptic Tate generator gives a period $P$ with $P overline(P)=t$ times a unit by cup product. Indeed the determinant $2 tau$ cancels that of the two embeddings on the Tate basis $1,tau$. The bar acts on coefficients alone. The square $P^2$ corresponds to the generator of $OO_3$ in multiplication coordinates, with tangent target a unit times $tau pi_1^2$.]

#pagebreak()

#head[27   /   THREE][An integral comparison at ramification index two]
Write $Y$ for the good elliptic curve of page 26 over $R=OO_3$, with special fibre $Y_s$ over $ff_3$. Put $D=H^1_"crys" (Y_s\/Z_3)$. This page needs an integral identification in the rational good-reduction comparison. In particular a rational comparison without control of the differential lattice would not suffice.

#sub[The integral comparison at the boundary]
Apply #link("https://arxiv.org/pdf/2507.17631#page=24")[Abhinandan–Youcis, Theorem 4.9] to the smooth proper formal completion of $Y$ with the structure crystal. The ramification index is two and the residue characteristic is three. The required number of Frobenius twists is at least
$ ceil(log_3 (2\/(3-1)))=0. $
We may therefore take zero twists. Flatness of $R$ over $Z_3$ and proper comparison give in degree one
$ D ⊗_(Z_3) R ≃ H^1_dR (Y\/R). $
The rationalized map is the Berthelot–Ogus map by #link("https://arxiv.org/pdf/2507.17631#page=25")[Theorem 4.16, Corollary 4.17 and Remark 4.18]. See also Example 4.21 for the structure crystal and the boundary case. This gives the same rational comparison as the good-reduction construction, with the integral lattices specified.

#sub[Compatibility with multiplication]
CM endomorphisms over the fraction field extend to the good elliptic model by the Néron property. Naturality identifies their action on the special fibre in crystalline cohomology with the action on the de Rham module. In particular the primitive vector $([tau]^∗ +tau)v$ of page 26 remains primitive under this map. The vector has eigenvalue $tau$ for $[tau]^∗$, the eigenvalue on the holomorphic line with the chosen embedding. The integral holomorphic line is saturated by the Hodge sequence of the elliptic scheme.

#note[The vector is therefore a unit multiple of the invariant differential in that line. Tensoring the line with itself preserves the unit comparison. This is the assertion used on page 26. No inverse different is inserted into the tangent coordinate.]

#pagebreak()

#head[28   /   THREE][Two jets for an arbitrary unit]
Write $u$ for the Teichmüller lift with $theta(u)=pi_1$ from the tower. Use $A_infinity ⊗_(Z_3) OO_3$ for integral solutions, with $phi$ acting on Witt vectors alone. Thus $phi u=u^3$ and $phi pi=pi$. Put $c=pi^2=a^2 beta$. Since $u^6-c$ generates $ker theta$ before extending coefficients, $u^18 in 3 A_cris$ gives convergence. Set
$ L=product_(j>=1) (1-u^(3^j)\/pi)^2, quad A=pi B u^2+u^5+E u^3+H u^9, $
$ G=phi(L) A, quad f=sum_(i>=0) beta^(-i-1) phi^i (G). $
Choose an integral solution $phi y=a^(-2) (pi-u^3)^2 y+A$ by successive approximation modulo $tau$. Then $h=L y+f$ satisfies $phi h=beta h$. We need $f'(pi_1)=0$ and $f(pi_1)$ a unit multiple over $F_3$ of $tau pi_1^2$, by page 26. The other embedding has filtration zero. A coefficient unit then matches the precise target.

Use $u partial_u$. Put $q_j=c^((3^(j+1)-1)\/2)$. The value and logarithmic derivative of $phi^(i+1) (L)$ at $pi_1$ are
$ g_i=product_(j>=i) (1-q_j)^2, quad d_i=-2 sum_(j>=i) 3^(j+2) q_j\/(1-q_j). $
Only the first two monomials at $i=0$ contribute to $pi_1^2 F_3$. Set $B=-(5+d_0)\/(2+d_0)$. Their value in $beta f$ is $pi pi_1^2 g_0 (B+1)$, with $v_3 (B+1)=1$.

#sub[The remaining pair of equations]
Divide the component in $F_3$ of the value and derivative of $beta f$ by $pi$. For monomial degree $k$, sum
$ beta^(-i) c^((k 3^i + 3 [k=2]-3)\/6) g_i vec(1,k 3^i+d_i), $
starting at one for $k=2,5$ and zero otherwise. Combine the first two columns with weights $B,1$ to obtain $X$, and write $Y,Z$ for the columns of $E,H$.

#note[Using $a^2 equiv 1 mod 3$ gives $X equiv (2,3)^t$, $Y equiv (2,3)^t$ with rows modulo 3 and 9. Also $Z equiv (6,0)^t$ with rows modulo 9 and 27. It suffices to retain $i<=2$ by the displayed exponent. Thus $det(Y,Z)$ has valuation two, and $det(Y,X)$ is divisible by nine. Solving $X+E Y+H Z=0$ gives $H in Z_3$ and $E equiv 2 mod 3$.]

#pagebreak()

#head[29   /   THREE][The scale and the character on the tower]
Let $F_infinity=union_n F_3 (pi_n)$ with absolute group $G_infinity$. Its field of norms is $ff_3 ((r))$ where $r$ corresponds to the sequence $pi_n$ and $u=[r^(1\/3)]$. Choose $b$ satisfying $phi b=a^(-1) (pi-u^3)b$ with nonzero reduction $b_0$ modulo $tau$, so $b_0^2=-r\/overline(a)$. The homogeneous differences of $y$ on $G_infinity$ are of the form $b^2$ times integral CM constants, by the digit argument of page 24.

#sub[Comparison with the lattice of page 26]
The vector $L b^2$ satisfies the homogeneous comparison conditions, and spans the one-dimensional space over the CM coefficient field. To compare it to $P^2$ put $lambda=product_(j>=1) (1-u^(3^j)\/pi)$. The product
$ (lambda b) overline((lambda b)) = b overline(b) product_(j>=1) (1-u^(2 dot 3^j)\/c) $
is a rational multiple of $t$ by Frobenius and filtration. Its scalar has valuation $-1$. In fact the two factors $b$ have specialization valuations $1\/4$ each, the first denominator costs one, and $theta((u^6-c)\/t)$ has valuation $-1\/2$ by the generators of $ker theta$ on page 16 with $p=3$. All other factors are units. Squaring and comparing the norms proves
$ (L b^2) OO_3 = P^2 dot 3^(-1) OO_3. $

#sub[The projected finite character]
The quotient $h\/P^2$ is Frobenius-fixed since $phi h=beta h$ and $phi(P^2)=beta P^2$. Also $P overline(P)$ is $t$ times a unit and the filtration orders of $P$ are one and zero. After matching the target of page 26 this lifts $e$. The twisted action cancels the period character in the denominator. Thus $exp(e)$ on the tower has a representative with values in $3^(-1) OO_3$. Multiply by three and reduce modulo $tau$. From $y\/b^2$ the Artin–Schreier right side, up to nonzero scalar, is
$ (u^5+2 u^3+H u^9)\/u^9 ∼ r^(-4)-r^(-2)+overline(H). $
With $u_0=r^(1\/3)$ the first computation is in the perfection. Cube the Artin–Schreier equation to descend to the field of norms. Frobenius fixes the character values, and $r^(-4)-r^(-6)+overline(H)^3$ differs from the displayed representative by a Frobenius difference. At $1-r^4$ the residue of this expression times $ddf log(1-r^4)$ is $-4$ modulo three. The constant has no effect. See #link(bk)[Kosters–Wan, §§3–4]. This gives a nonzero test for descent.

#pagebreak()

#head[30   /   THREE][A cube in the ground field detects descent]
Put $A=V\/OO_3$, $M=A[3]$. The kernel of restriction on $H^1 (Q_3,A)$ to $G_infinity$ is killed by three. To see this take the normal closure $N=F_infinity (mu_(3^infinity))$. The classes of 4 and $pi$ are independent modulo cubes over $F_3$ by valuation and the noncube rational unit 4. They stay independent over the cyclotomic extension. Each nontrivial product gives a cubic extension of $F_3$ inverted by conjugation, since $-1$ is a cube, hence cannot lie in the abelian cyclotomic extension of $Q_3$. Over that cyclotomic field the tower for $pi$ is procyclic with unique cubic step. Thus 4 is still a noncube in $N$.

As $D=4 pi^2\/a^3$, the multiplier of the plane on $G_N$ has a nontrivial term modulo $tau^2$. Hence $A^(G_N)=A[tau]$, so inflation–restriction proves the assertion. The same invariant group occurs on $G_infinity$.

#sub[Why an order-three class cannot give the computed value]
If a class killed by three is defined over $Q_3$, it comes from $H^1 (Q_3,M)$. Projecting to the trivial quotient of $M$ gives a rational cubic character. After restriction the ambiguity in a lift to $M$ is the image of $A^(G_infinity)\/3$. Dividing $1\/tau$ by three and taking its boundary shows the projected ambiguity is a multiple of $k_D$, hence also comes from $F_3$.

By the norm test on page 35 every cubic character from $F_3$ vanishes on $1-r^4$ in the field of norms. The compatible sequence $1-pi_n^4$ has bottom entry $1-pi^4 in 1+9 Z_3$. Every such unit is a cube by the three-adic logarithm. Local reciprocity therefore gives zero on each component by norm compatibility. Equivalently, for a cyclic extension the compatible norm preimages exist by compactness of the unit groups at the finite stages.

#note[The class of $exp(e)$ modulo $B$ is killed by three after restriction. Its projection on page 29 excludes even a lift from rational three-torsion. Since the restriction kernel is killed by three, the original class has order nine. Thus $a=-2$ for $B$ at three. Also $b=0$ by page 13 and $P=1$ by page 5.]

#pagebreak()

#head[31   /   THEOREM B][The absolute normalization]
Return to the ground field $Q$. Assume each prime of $m$ is one modulo three and at least thirteen. Let $p ∣ m$. Write $delta^3=D$ locally, $K'=Q_p (delta)$. Dividing the coordinates of $E_D$ by $delta$ and $sqrt(D)$ identifies the elliptic curve with $E_1$ up to a quadratic twist over $K'$. On the tensor square this twist disappears. The comparison respects the integral summands and takes $e$ to $delta e_1$, where $e_1$ is the tangent basis for the good curve $E_1$. This follows by pulling back the differential and squaring.

#sub[The cubic component]
Here $h=3$ and $j=1$ in the lemma on page 14. The extension is cyclic since $mu_3 ⊂ Q_p$. Integral descent by averaging is exact since $p!=3$. The lemma therefore gives $a=-1$ for the original plane over $Q_p$. Neither residual line has invariants. One has nontrivial cubic inertia and on the other the cyclotomic square remains nontrivial over $K'$ by $p>10$. Thus $b=0$. Both lines have nontrivial finite inertial type, so $P=1$.

#sub[The other local terms]
Over $Q$ at a prime dividing $3m$ away from $p$, nontrivial cubic inertia excludes invariants if $p!=3$. For $p=3$ each prime of $m$ fixes exactly $W[tau]$ by the cubic scalar. This line has action $mu_3$ and the prime splits in $F$. Hence $d_0=r$ at three and is zero elsewhere.

#note[For $B$ the exponents $a+b-v_p (P)+d_0$ are zero at two by page 25, $r-2$ at three by page 30, $-1$ at each prime of $m$ and zero elsewhere. By page 19,
$ L_Q (T,2)\/Omega^2=(3^r\/(9m)) num S(Q). $
The isomorphism $V\/B -> V\/U$ given by multiplication by six preserves the images defining the Selmer groups. Theorem A now gives Theorem B. #endproof]

The restriction on the factors of $m$ keeps this last step within the ordinary local lemma. It was not used in the relative calculation.

#pagebreak()

#head[32   /   THE DIVISORS][The leading coefficient of full degree two]
Put $H_0=Q(sqrt(D))$, $C'=Q(root(3,D))$, $J'=Q(root(3,2D))$. Use composita in the table. Repeated fields are counted with multiplicity.
#v(5pt)
#table(columns:(1fr,0.7fr,1.45fr,1fr,1fr,0.95fr,0.8fr,0.8fr),stroke:tb,inset:4pt,
[$A$],[$F$],[$Q(sqrt(3))$],[$C' H_0$],[$J' H_0$],[$J'(i)$],[$H_0$],[$J'$],
[$n_A$],[1],[1],[2],[2],[1],[$-4$],[$-3$])
#v(3pt)
Let $k(B')=2^(r_1) (2pi)^(r_2) h_(B') R_(B')\/(w_(B') sqrt(Delta_(B')))$ be the zeta residue of a number field, using its ordinary ideal class number, unit regulator, number of roots of unity and absolute discriminant.

#note[The full degree-two answer with all finite factors is
$ lim_(s->2) (s-2)^3 L_L (H^2 (X_D),s)=k(L)^3 product_A k(L A)^(n_A) dot L_L (T,2). $
Use Theorem B for its last factor under the additional hypothesis. At weight two the central point is $3\/2$. The pole here counts rational divisors over $L$.]

#sub[Verification of the representation]
For $B'=(-D,-D,1)$ in $w^2+sum B'_j x_j^6=0$, use #link(gln+"#page=33")[Gvirtz–Loughran–Nakahara, Theorem 7.2] and #link(gln+"#page=45")[Proposition 8.8]. The hyperplane and $333$ mode give two trivial lines. The other pairs are inductions from the sextic character of $t$ over $F$, up to sixth powers and inversion. Their parameters are
$ 1,D^2,D^2 quad (135), quad -1,D,D quad (234), quad 4\/D,4\/D,-4D^2 quad (225). $
The respective rules are $product (B'_j)^(-a_j)$, $(-4)^3 product (B'_j)^(-a_j)$ and $-4 product (B'_j)^(-a_j)$.

By Fourier decomposition each induction is $[R_6]-[R_3]-[R_2]+[Q]$ for the permutation sets of roots of $X^j-t$. Multiplication gives $zeta_Q^3 product_A zeta_A^(n_A)$ at $s-1$. The splitting field is unramified outside $6m$, hence disjoint from $L$ by Minkowski. Restriction replaces each field by its compositum with $L$. The exponents in the table sum to zero, proving the formula.

#pagebreak()

#head[33   /   REPRODUCTION][Exact arithmetic for the two applications]
Run #raw("python verify_abelian.py") with Python 3.9 or later. The program uses the standard library and integer or rational operations throughout. Arithmetic checks are separate from the determinant and local proofs.

#sub[The fields on page 22]
For a split prime $p$ take a primary generator $a+b zeta_3$ with $3 ∣ b$. Multiply its square by the inverse cubic residue symbol of three using the root $-a\/b mod p$, and take the trace. The sign of the generator is immaterial. At the inert good primes the untwisted local factor is $(1-p^(2-2s))^(-1)$. The Dirichlet coefficients follow by the degree-two recurrence and multiplicativity. The script multiplies them by the quadratic character, setting the coefficients supported on multiples of $t$ to zero for $t>1$.

Use outward rounding at scale $10^42$, adjacent terms in Machin’s arctangent series for $pi$ and the Taylor expansion of the negative exponential. Use cutoff 128 for the reference, 256 for the base and $24 M$ otherwise. The tails on page 22 follow from the geometric series and two derivatives. Integer isolation is applied first to $324 Q_1$ and then to
$ 4 (9t)^2 sqrt(t) Q_t = 72 t^2 sqrt(t) R_t. $
The certified intervals have width less than $10^(-18)$. For example the twisted value at $t=73$ lies strictly between $0.93677342132961328199$ and $0.93677342132961328200$.

#sub[The two ramified primes on page 20]
The program checks primality by trial division and tests the three seventh powers. For each of the two roots of $X^2+X+1$ it evaluates $(5+X)^((p-1)\/3)$. The outputs are $33747$ at the first prime and $464118$ at the second, at both respective roots. They differ from one.

#note[The septic example tests a necessary distinction between unrestricted congruence conditions and the chosen Frobenius conditions. No field in the positive-valuation family on page 20 is singled out by this script.]

#pagebreak()

#head[34   /   SUPPLEMENT][Two normalization checks for Theorem A]
#sub[The trace on the tensor plane]
For clarity, take the auxiliary modulus in the period comparison on page 7 to be $a OO$ with $a$ a positive integer divisible by the conductor of the elliptic character and the original modulus. Multiplication by $Omega\/a$ takes the canonical pair of #link(kat+"#page=137")[Kato, (15.3.1)] to the curve with marked point $Omega\/a$ modulo $Omega OO$. The isomorphism descends to the ray field by uniqueness. Changing the modulus transports the Betti vector and differential together, by the last paragraph of §15.8. This uses rational transport only.

For a coefficient $u in F$ put $l_u (x)=Tr(u x)$. Under the multiplication coordinate of page 4, the restriction of $l_u ⊗ l_v$ to the equal-character plane is $l_(u v)$. Indeed on a pure tensor the product of the two traces is
$ Tr(u v x y) + Tr(u overline(v) x overline(y)). $
The second term vanishes on the plane after summing the tensors. Thus $gamma$ gives the ordinary trace there, and its integral coefficient span, after twisting, gives $C_0$. At three the full trace dual is larger. This is why the second comparison on page 12 is necessary.

#sub[The cup product at the rational place]
Let $z in H^1 (Q_p,V^∨ (1))$. In cohomology with coefficients extended to $B_dR^+$ it maps to $log epsilon$ times $d=exp^∗ z$ by #link(kat+"#page=72")[Kato, §9.3]. Use the boundary for
$ 0 -> Q_p -> B_cris^(phi=1) -> B_dR\/B_dR^+ -> 0. $
Cup product with $z$ commutes up to sign with this boundary after tensoring and contracting. On the quotient, pairing a tangent representative $x$ with $z$ therefore gives $d(x) log epsilon$, since multiplication there factors through the action of $B_dR^+$. Applying the boundary gives
$ inv_p (exp_V (x) ∪ z)= ± d(x) inv_p (exp_(Q_p (1))(1) ∪ log epsilon). $

#note[The last invariant is $±1$. Indeed the exponential for $Q_p (1)$ on a sufficiently deep ideal is the Kummer class of the ordinary exponential. Pairing with $log epsilon$ gives the original parameter up to the reciprocity sign. Extend by $Q_p$-linearity. This works at two by starting in $4 Z_2$, and introduces no factor of two. Over each completion of $L$ the same argument gives the field trace, by local reciprocity and the logarithm of the norm.]

#pagebreak()

#head[35   /   SUPPLEMENT][Norm tests for the local towers]
For clarity we justify the passage between characters in mixed characteristic and the tests used on page 30. Let $K_j$ be obtained over a local field $K_0$ by compatible $p^j$-th roots $pi_j$ of a uniformizer $pi_0$. The residue field here is $ff_p$. Use the field of norms $X=ff_p ((r))$ of $K_infinity$ and the Galois equivalence of #link(win)[Wintenberger, §§2–3]. An element $x in X^×$ has compatible coordinates $x_j in K_j^×$.

#note[*Vanishing criterion.* If a character $ell:G_(K_0) -> ff_p$ is restricted to the tower, its value under reciprocity on $x$ vanishes if and only if its original value on $x_0$ vanishes. Only vanishing is asserted here.]

Suppose $ell$ cuts out a cyclic extension $E\/K_0$ of degree $p$. If $E$ occurs in a tower level, $x_0$ is automatically a norm from $E$, and the restricted character is zero. Otherwise put $E_j=E K_j$. Under the Galois equivalence the corresponding extension of $X$ has degree $p$ and its norm is componentwise, by taking the product over the cyclic group at each level.

If $x$ is such a norm, $x_0$ is a norm from $E$. Conversely, if $x_0$ is a norm, then $x_j$ is a norm from $E_j$ for every $j$ by compatibility of local reciprocity with the norm from $K_j$ to $K_0$. The nonempty sets of norm preimages are compact, since the valuation of a preimage is fixed. The transition norms carry each set to the preceding one. Taking a compatible sequence by compactness proves the converse.

#sub[The chosen coordinates]
For odd $p$ the parameter $r$ has entries $pi_j$. At two use $-pi_j$, which gives the same tilt parameter after reduction. For $p ∤ k$ the entries of $1-r^k$ are $1-pi_j^k$ in all the instances used here. Indeed their one-step norms have precisely that form, and the reduction in the tilt gives $1-r^k$. The degree-one Artin–Schreier pairing is computed up to sign by $op("res")(f ddf log x)$ for $z^p-z=f$, by #link(bk+"#page=17")[Kosters–Wan, the length-one formula after Theorem 4.5].

#pagebreak()

#head[36   /   REFERENCES AND REVIEW][Dependencies of the proof]
#sub[The global argument]
#link(kat+"#page=143")[K. Kato, _p-adic Hodge theory and values of zeta functions of modular forms_], Astérisque 295 (2004), §§9.3, 15.3, 15.8 and Proposition 15.9. In particular the reciprocity law on printed page 258 allows every positive exponent. The untwisted Hecke character has type $(-2,0)$. Page 7 works with all finite test characters at once.

#link("https://arxiv.org/pdf/0804.2828#page=24")[J. Johnson-Leung and G. Kings, _On the equivariant and the non-equivariant main conjecture for imaginary quadratic fields_], Theorem 5.2 and Corollary 5.3 in the preprint. The all-prime result concerns an individual character. The stronger equivariant statement has additional hypotheses.

#link(bf+"#page=27")[A. Burungale and M. Flach, _The conjecture of Birch and Swinnerton-Dyer for certain elliptic curves with complex multiplication_], Cambridge J. Math. 12 (2024). We use the normalization of the elliptic units in Lemma 6, Theorem 4.1 and the base change in (39). The passage to exponent two is made explicitly on pages 7–9 here.

#link(adt+"#page=75")[J. S. Milne, _Arithmetic Duality Theorems_], I.4–5, and #link(ttate)[J. Tate, _Duality theorems in Galois cohomology over number fields_]. At real places the induced lattices used in this paper have zero Tate cohomology.

#sub[Comparison with Han]
#link(hh)[B. Han, _On Bloch–Kato’s Tamagawa number conjecture for Hecke characters of imaginary quadratic fields_], 1997. The abstract limits the global calculation to primes away from two and three. The #link(hh+"#page=89")[end of §6.3] records the unresolved ramified factor. The group comparisons in (6.1.6) and (6.2.3) also require more than an equality of characteristic ideals. For instance $Z_p [[Y]]\/(Y+p)^2$ and two copies of $Z_p [[Y]]\/(Y+p)$ have the same characteristic ideal but different groups at $Y=0$. This observation concerns the comparison method. Neither theorem in this paper relies on Han’s formula.

#pagebreak()

#head[37   /   REFERENCES AND REVIEW][Geometry and local comparisons]
#link(gln+"#page=33")[D. Gvirtz, D. Loughran and M. Nakahara, _Quantitative arithmetic of diagonal degree 2 K3 surfaces_], Theorem 7.2, Lemma 8.4 and Proposition 8.8. We use their cohomology and the action on the modes. The choice of signs in the triple table is for the equation with all terms on the left.

#link(sc+"#page=3")[M. Schütt, _CM newforms with rational coefficients_], Theorem 1.4, for the Hecke theta series. The ideal norm of the conductor is $M^2$, giving level $3 M^2$ over this CM field.

#link(bg+"#page=8")[L. Berger, _Nombres de Tamagawa de certaines représentations cristallines_], Proposition II.2. #link(fin+"#page=42")[J.-M. Fontaine, _Le corps des périodes p-adiques_], §5.3.6. #link(brc)[O. Brinon and B. Conrad, _CMI Summer School Notes on p-adic Hodge Theory_], §§11–12. These provide the good-prime integral comparison, the fundamental sequences and the convergence tools for period rings.

#link("https://doi.org/10.1007/BF01389319")[P. Berthelot and A. Ogus, _F-isocrystals and de Rham cohomology I_], Invent. Math. 72 (1983). For the integral comparison at the boundary see #link("https://arxiv.org/pdf/2507.17631#page=24")[Abhinandan–Youcis, §§4.3–4.4].

#link(win)[J.-P. Wintenberger, _Le corps des normes de certaines extensions infinies de corps locaux_], Ann. Sci. ÉNS 16 (1983). #link(bk)[M. Kosters and D. Wan, _On the arithmetic of $Z_p$-extensions_], §§3–4, for the Artin–Schreier–Witt pairing. Only the length-one residue test is needed here.

#note[*Scope of the comparison.* Theorems A and B use the geometric transcendental lattice on page 2. The leading coefficient of full cohomology on page 32 is obtained by adjoining the divisor factor with the ordinary analytic class number formula. There is no claim here about an integral splitting of full cohomology. The cyclic application uses the separate arithmetic argument in the linked companion draft. The two main theorems are independent of it.]

#small[The proof relies on the square of a CM elliptic character, on explicit reciprocity in weight two and on individual-character main conjectures. A realization of a general K3 representation in endomorphisms of abelian cohomology would not furnish these three inputs.]