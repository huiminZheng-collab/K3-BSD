// Typst 0.15. Self-contained. Compile with typst compile K3-Forms.typ
#set document(title:"Integral leading terms and Selmer groups of Kummer forms",author:"Research note",keywords:("K3 surfaces","Adjoint Selmer groups","Picard rank","Tamagawa numbers"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXI #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Integral leading terms and Selmer groups #h(1fr)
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


#let circ=math.circle.stroked.small
#let RR=math.bb("R")
#let ad=math.op("ad")
#let Sym=math.op("Sym")
#let Km=math.op("Km")
#let Fil=math.op("Fil")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let et=math.upright("ét")
#let fin=math.upright("fin")
#let Cl=math.op("Cl")
#let GL=math.op("GL")
#let Len=math.op("length")
#let Res=math.op("Res")
#let calL=math.cal("L")
#let calE=math.cal("E")
#let calB=math.cal("B")
#let calD=math.cal("D")
#let calF=math.cal("F")
#let calM=math.cal("M")
#let calP=math.cal("P")
#let calA=math.cal("A")
#let ttors=math.upright("tors")
#let gg="https://github.com/huiminZheng-collab/K3-BSD/blob/"
#let lev=gg+"d80be18bb083c0eec4575a020c4b5c9958e2a298/K3-Level.pdf"
#let dyad=gg+"b1c4a2c17626fc86cd0db8f59feff407683c704f/K3-Dyadic.pdf"
#let solv=gg+"f21b1146e1bc74e80ba77fea4a82923961f2f04f/K3-Solvable.pdf"
#let fkm="https://arxiv.org/pdf/2603.21471"
#let adt="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let raj="https://arxiv.org/pdf/1901.03820"
#let cp="https://arxiv.org/pdf/1301.6326"
#let com="https://arxiv.org/pdf/1601.00929"
#let sz="https://arxiv.org/pdf/1612.05993"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let vr="https://hexagonmath.org/pdf/2612.11048v1"
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(5pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Integral leading terms and Selmer groups \ of Kummer forms]
#v(6pt)
#tops[A comparison at level eleven and a construction over number fields]
#v(6pt)
#set text(size:11.78pt)
Let $Y$ be a projective K3 surface over $Q$. Set $E=X_0 (11)$ and $a_q=q+1-"#" E(FF_q)$. Consider the set of common good primes satisfying
$ "#" Y(FF_q) ≡ 1+a_q^2 mod q. $

#note[*Theorem A.* If its upper natural density exceeds one half, $Y$ has geometric Picard rank nineteen. Put $N=NS(overline(Y))_Q$, $rho=dim N^(G_Q)$. In the direct compact determinant convention of §§4–9,
$ lim_(s→2) (s-2)^rho L_fin (H^2 (Y),s) = D(z) product_p p^(E_p (z)) = C(N) D_infinity \/22. $
Here $z$ is any rational basis of the comparison line, $D(z)$ its positive period in our convention, and $E_p (z)$ uses the full lattice $H^2_et (overline(Y),ZZ_p (2))$ at every prime. The divisor factor $C(N)$ is specified in §9. The period $D_infinity$ comes from $E$.]

The point-count test over $Q$ is a special case of #link(vr+"#page=2")[R. van Rijn, _Sharp multiplicity one for K3 point counts modulo $p$_, Theorem 2]. We give the argument over number fields. The arithmetic comparison above is over $Q$. Sections 10–14 give families with no density hypothesis to check, including infinitely many rational forms of arithmetic Picard rank four.

#note[*Theorem B (§15).* Over any number field, the Kummer forms of any fixed abelian surface have unbounded two-rank in the finite quotient of the dual Selmer group for full degree two. The classes are supported on the exceptional divisors. The proof is independent of Theorem A.]

#small[Theorem A depends on the #link(lev)[odd] and #link(dyad)[dyadic] level-eleven research drafts. The latter uses #link(fkm+"#page=4")[Flach–Krause–Morin, Theorem 1.2.1]. We take these inputs as stated. We claim neither external peer review nor priority. The assertion is a scalar determinant equality for realizations. It makes no identification of finite motivic groups.]

#pagebreak()

#head[02   /   RECOGNITION][A congruence over a number field]
#set text(size:11.8pt)
Let $K$ be a number field. Only in §§2–3 let $E$ be any elliptic curve without complex multiplication over $K$, and $Y$ a K3 surface over $K$. Write $S=Sym^2 H^1 (E)$ and $T_Y$ for the transcendental quotient of $H^2 (Y)$. For a finite place of common good reduction write $q$ for the norm and $a_v$ for the elliptic trace.

#note[*Proposition.* The primes with $"#" Y(FF_q) ≡ 1+a_v^2 mod q$ have natural density zero, one half or one. Positive density implies
$ T_Y ≃ S ⊗ chi $
by algebraic correspondences on rational realizations over $K$, for a character of order dividing two. The density is one precisely in the untwisted case.]

Fix a coefficient prime $ell$. Consider the joint algebraic monodromy group $G$ of $V=H^2_et (overline(Y),Q_ell (1))$ and $U=S_ell (1)$. The projection of $G^circ$ to the second factor acts absolutely irreducibly and nontrivially. Indeed Serre’s open image theorem gives the adjoint group of type $A_1$ on this factor. The normalized traces at geometric Frobenius are
$ ("#" Y(FF_q)-1-q^2)\/q, quad a_v^2 \/q-1. $
Thus the congruence is exactly the condition that the difference is an integer. Purity bounds its absolute value by 25. This is a finite union of closed trace conditions on $G$.

By #link(raj+"#page=9")[Rajan’s algebraic Chebotarev theorem, as stated by Patankar–Rajan, Theorem 2.1], the density exists. Positive density forces a component $g G^circ$ on which the trace difference is constant, since each geometric component is irreducible.

By #link(com)[Commelin, Theorem 1.1 and Lemma 7.2], applied to $E^2 times Y$, the connected group for the two transcendental parts is their joint Mumford–Tate group after scalar extension. Adding the finite divisor representation leaves the connected group unchanged. In particular it is reductive.

#pagebreak()

#head[03   /   GLOBAL DESCENT][Removing the quadratic ambiguity]
#set text(size:11.67pt)
Work over an algebraic closure of the coefficient field. For $h in G^circ$, the function $tr(U(g) U(h))$ is nonzero since the span of $U(h)$ is the full matrix algebra. If $V$ lacked the constituent $U$ on $G^circ$, independence of matrix coefficients would preclude its difference from $tr(V(g) V(h))$ being constant. Indeed the simultaneous span on distinct irreducibles is the product of their matrix algebras by semisimplicity and density. This argument permits $g$ to permute the other isotypic spaces.

Consequently $dual_Hdg (S,T_Y)≠0$ by the joint group equality and base change of invariants. The transcendental Hodge structure of $Y$ is simple. In a rational Hodge splitting, any summand missing the holomorphic line has type $(1,1)$ and is algebraic by Lefschetz. Thus $S ≃ T_Y$ as Hodge structures, and the Hom space has dimension one by absolute irreducibility of $U$ on the connected group.

Both $Y$ and $Km(E^2)$ now have geometric Picard rank nineteen. The Hodge conjecture for their product holds by the #link("https://arxiv.org/pdf/1907.10868#page=29")[proof of Fu–Vial, Proposition A.10]. Via the Kummer correspondence a generator and its inverse on the transcendental parts are algebraic. Cycles may be taken over $overline(K)$ by spreading each component over a connected base and specializing at a closed point, since its cohomology class on the constant product is locally constant.

On cohomology classes of these correspondences Galois acts through a finite quotient, since a generator is defined over a finite extension. Its action on the rational Hom line is therefore a sign $chi$. Tensor with the sign line of this character and average the correspondences and their inverses over a common Galois field. This gives the claimed maps over $K$ on realizations. Since $det U=1$, the determinant of $T_(Y,ell) (1)$ is $chi$.

Divisor traces before normalization are multiples of $q$. For $chi(v)=-1$ the test requires $q ∣ 2a_v^2$. Outside a density-zero set the norm is an odd prime, and then for large $q$ this forces $a_v=0$ by Hasse’s bound. This has density zero by open image and algebraic Chebotarev. For $chi(v)=1$ the test holds. Chebotarev finishes the proof. #endproof

#pagebreak()

#head[04   /   THE COMPARISON][A determinant for the actual lattice]
#set text(size:11.62pt)
Return to $K=Q$, $E=X_0 (11)$. Under the hypothesis of Theorem A we have a rational decomposition
$ H^2 (Y)(2) ≃ S(2) ⊕ N(1). $
The second summand comes from divisors and the rational splitting uses intersection. For each prime $p$ use
$ T=H^2_et (overline(Y),ZZ_p (2)), quad
 C_c (T)="fib"(R Gamma(G_(Q,Sigma),T) → ⨁_(v in Sigma) R Gamma(Q_v,T)). $
Here $Sigma$ contains infinity, $p$, eleven, all ramification and bad places. Use ordinary cochains at the real place. The complex is perfect over $ZZ_p$ by finite generation and high-degree localization. We use its direct determinant $calL_p$. A finite module of length $a$ in odd degree contributes $p^a$ to an integral determinant in rational coordinates. Even degree gives $p^(-a)$.

#sub[Changing an integral lattice]
For a finite $p$-power order coefficient module $B$ write $e$ for the alternating sum of lengths through degree two. By #link(adt)[Milne, Arithmetic Duality Theorems, I.2.8, I.4.10 and I.5.1],
$ e_"glob"=Len B^(c=1)-Len B, quad sum_(v in Sigma_f) e_v = -Len B. $
At infinity ordinary cohomology has $e_infinity=Len B^(c=1)$ by periodicity and the Herbrand quotient, with $c$ complex conjugation. In degrees at least three localization is an isomorphism. Thus the full Euler length of $C_c (B)$ is zero, also at two.

#note[Intersecting commensurable lattices and applying the exact triangles for their finite quotients proves equality of compact determinant lattices in rational coordinates. Hence $calL_p$ may be computed on any split lattice. This does not imply isomorphism of the individual integral cohomology groups.]

#pagebreak()

#head[05   /   THE TRANSCENDENTAL FACTOR][Transport along a rational correspondence]
#set text(size:11.51pt)
Use the rational line $Delta_S=det^(-1) B^+ ⊗ det t$ for $S(2)$, with Betti plus part $B^+$ and $t=S_dR \/Fil^2$. For bases $b,t_0$ of the two determinants set $z=b^(-1) ⊗ t_0$. The real factor $D(z)$ is the absolute determinant from the plus basis to the tangent basis, using the double Tate twist. For $a in Q^times$ we have $D(a z)=D(z)\/|a|$.

Rational global invariants and finite Selmer groups vanish for $S(2)$ and its Tate dual by the #link(lev)[odd] and #link(dyad)[dyadic] calculations. The rational global finite complex is thus acyclic by Poitou–Tate. Its triangle with compact cochains identifies their determinant with the product of inverse local finite determinants. At infinity use invariants. Away from $p$ cancel the two copies of inertia invariants in the model with differential $1-Fr$. At $p$ cancel the crystalline terms in
$ D_cris → D_cris ⊕ t_(Q_p), quad x ↦ ((1-phi)x,x mod Fil^0), $
for the twisted representation. These identity cancellations retain the full Euler factors. They define a map $theta_p$ from the rational line over $Q_p$ to the compact determinant. Set
$ ZZ_p theta_p (z)=p^(E_p (z)) calL_p $
on this summand, and use the same rule on all factors below. Extra good places contribute zero by the unramified model.

For the integral plus basis of $Sym^2 H_B^1(E)$ and tangent basis $omega theta,theta^2$ of #link(lev+"#page=16")[the odd calculation, §16], write $D_infinity=D(z)$. Our two inputs give $L_fin (S,2)=D_infinity \/22$ and $E_p (z)=v_p (1\/22)$. If a correspondence to $S$ takes the determinant bases for $Y$ to $c_0 b,d_0 t_0$, then §4 and naturality give
#note[$ D_Y=|c_0 \/d_0|D_infinity, quad E_p (Y)=v_p (d_0 \/c_0)-v_p (22). $]
This assertion uses the transcendental quotient alone. At two one must use the compact fibre before separating integral real terms.

#pagebreak()

#head[06   /   THE DIVISOR FACTOR][Real comparison for an Artin twist]
#set text(size:11.62pt)
Let $A$ be a rational finite-image representation of $G_Q$ split by a finite Galois field $J$ with group $Gamma$. For $A(1)$ use the spaces
$ B^+=A^(c=-1)(1), quad t=(A ⊗ J)^Gamma, quad
 M=(A ⊗ calO_J^times)^Gamma, quad P=A_Gamma. $
Units here are tensored with $Q$, and $P$ denotes coinvariants, dual to invariants of $A^∨$. These spaces are unchanged on passing to a larger splitting field. The comparison line is
$ Delta_A=det^(-1) B^+ ⊗ det t ⊗ det^(-1) M ⊗ det^(-1) P. $
Dirichlet’s theorem, with one fixed embedding into $cc$, gives
$ 0 → M_RR →^(log |·|) A_RR^(c=1) → P_RR → 0. $
Indeed real logarithms on all embeddings of $J$ identify units with the hyperplane of sum zero among conjugation-invariant coordinates. Tensor with $A$ and take invariants. The last arrow above is ordinary projection to coinvariants.

For bases giving $z$ in this line, $D(z)$ is the absolute determinant in the additive basis of $t$, evaluated in $A_cc$, of the Betti plus columns with $2 pi i$, the logarithm columns and lifts of the $P$ basis through the last arrow. The result is independent of the lifts.

#sub[Permutation bases]
For $A=Q["Emb"(L,overline(Q))]$ take the field integer basis, fundamental units, a single embedding class in $P$, and differences in conjugate pairs for $B^+$. Lift the embedding class by a vector of coordinate sum one. Write $(r_1,r_2)$ for the signature, $R$ for the regulator and $d_L$ for the discriminant. Adding the two rows in each complex pair leaves the doubled logarithms, and expansion in the difference columns yields
#note[$ D(z_L)=frac((2 pi)^(r_2) R,sqrt(|d_L|)). $]
The last logarithmic minor is the ordinary regulator. The real-place powers of two will enter at the finite comparison.

#pagebreak()

#head[07   /   INTEGRAL COCHAINS][Units, ideal classes and the real signs]
#set text(size:11.55pt)
For the permutation module use Shapiro over $L$ with lattice $ZZ_p (1)$. Let $Sigma$ now include all places over the rational set. Write $E_Sigma$ for completed $Sigma$-units, $W$ for the product over $Sigma$ of the pro-$p$ completions of the multiplicative groups, $B_infinity$ for the sum of $ZZ_p (1)$ over the complex places. With ordinary archimedean cochains we obtain
$ 0 → B_infinity → H_c^1 → E_Sigma → W → H_c^2 → Cl_(L,Sigma)[p^infinity] → 0, $
$ H_c^3 ≃ ZZ_p. $
There is no other cohomology. Indeed degree zero locally gives $B_infinity$. Kummer theory identifies both degree-one terms. By #link(adt+"#page=65")[Poitou–Tate, I.4.10], the degree-two localization kernel is dual to characters of $p$-power order unramified outside $Sigma$ and split throughout $Sigma$. These are the ordinary $Sigma$-class characters. The cokernel is $ZZ_p$ by the sum of local invariants and restriction is an isomorphism in higher degrees. Ordinary and Tate cohomology coincide at real places in the positive degrees used here. The statements follow by inverse limits from finite levels.

Rationally cancel valuations of the $Sigma$-units against those in $W$ and apply local logarithms on the remaining units. This identifies the compact determinant with $Delta_A$ over $Q_p$, using the dual of $P$ as the global dual invariants in degree-three duality. The identification needs no nonvanishing of a $p$-adic regulator.

#sub[The integral contributions]
Let $h,h_Sigma,w$ be the two class numbers and the number of roots of unity. Global torsion contributes $w\/h_Sigma$. The valuation image has index $h\/h_Sigma$ by the ideal sequence. Since the units occur with inverse determinant this gives $w\/h$ in total. At the real places the signs in $W$ contribute $2^(-r_1)$ as a fractional ideal over $ZZ_p$. The complex degree-zero terms give exactly the inverse Betti plus lattice.

#pagebreak()

#head[08   /   THE LOCAL FACTORS][The direct compact normalization]
#set text(size:11.66pt)
At $v ∣ p$ put $q_v=N v$ for the residue size and $w_v$ for the order of the $p$-power roots of unity in $L_v$. The logarithmic lattice of the principal units has relative determinant $q_v w_v$ against $calO_v$, as a fractional ideal over $ZZ_p$. Indeed on a sufficiently deep group $U^m$ the logarithm is an isomorphism to the $m$th power of the maximal ideal, and $[U^1:U^m]=q_v^(m-1)$. Divide this latter index by $w_v$ for logarithmic images. This comparison of covolumes does not require containment in $calO_v$.

Torsion in $W$ contributes $1\/w_v$, leaving $q_v$. At $v ∤ p$ finite, only unit torsion remains after valuation cancellation, contributing $1\/(q_v-1)$ up to a $p$-unit. Thus for $P_v=1-q_v^(-1)$ the compact lattice in the coordinates of §7 is
$ calL_p=frac(w,2^(r_1) h) product_(v in Sigma_f) P_v^(-1) ZZ_p z_L. $

#sub[Restoring the finite models]
The map $theta_p$ takes $z_L$ in these coordinates to $product_(v in Sigma_f) P_v^(-1) z_L$, up to sign. Indeed for $v ∤ p$ the rational unramified pair is acyclic. At $v ∣ p$ the determinant of $1-phi$ on the crystalline space is $1-q_v^(-1)$ by cyclic Frobenius on the unramified subfield with twist one. In the inverse determinant identity cancellation gives the reciprocal. The remaining exponential is inverse to the unit logarithm by #link(bk+"#page=27")[Bloch–Kato, Example 3.10.1]. Consequently
#note[$ E_p (z_L)=v_p (2^(r_1) h\/w), quad
 D(z_L) product_p p^(E_p (z_L)) = Res_(s=1) zeta_L (s). $]
The last equality is the analytic class number formula. In particular the real signs cannot be discarded at two.

#pagebreak()

#head[09   /   ASSEMBLY][Artin induction and the full surface]
#set text(size:11.45pt)
For general $A$ the rational finite comparison is natural. To see this before cancelling the valuations, tensor the rational calculation of §7 over $J$ with $A$ and take $Gamma$-invariants, an exact functor. In the global and local terms this gives the required cohomology by restriction and Shapiro. At an archimedean place fixed vectors give $B^+$. At a finite place the local valuation quotient is the corresponding space of decomposition-group invariants. Cancel valuations by the rational unit sequence. The last compact group is canonically dual to $(A^∨)^(G_Q)$ by the sum of invariants. Restriction in this last identification is the norm $A_Gamma → A^Gamma$, $[a] ↦ sum_(g in Gamma) g a$, by the duality with corestriction. Its composite with projection multiplies by the extension degree. We use the identification over the ground field.

The identity cancellations of §8 are natural on the original local rational models. Under Shapiro the unramified pair reduces by cyclic elimination and the crystalline model by evaluation on the identity coset, as in #link(solv+"#page=8")[Solvable descent, §7a]. Thus for permutations these maps recover precisely §§7–8, with the local invariant sum over the permutation field. All identifications commute with direct sums and rational isomorphisms.

Write $m[N]=sum_j a_j [Q[G\/G_j]]$ by rational Artin induction on a finite splitting group $G$, with $m>0$, $a_j$ integral and fixed fields $L_j$. Artin formalism gives pole order $rho$ at two for $L_fin (N,s-1)$, with positive leading coefficient
$ C(N)=(product_j (Res_(u=1) zeta_(L_j)(u))^(a_j))^(1\/m). $
Here meromorphy follows by Brauer induction and positivity on the right by real Euler factors. Move negative terms across for an actual isomorphism. By §4 one may change all lattices. The product $D(z) product_p p^(E_p (z))$ is basis independent by the product formula and multiplicative. By §8 the induced relation gives finite support of the exponents and the $m$th power of the product for $N(1)$. The positive root gives $C(N)$.

Apply this with $Delta_S ⊗ Delta_N$, using the product periods and comparison maps. Sections 4–5 give Theorem A including primes dividing the discriminant of the divisor lattice. #endproof

#pagebreak()

#head[10   /   EXPLICIT FORMS][Twisting by translations]
#set text(size:11.64pt)
Write $E_0=E$ in the model $y^2+y=x^3-x^2-10 x-20$. There are two other curves we use, with the indicated maps $f_i$ from $E$,
$ E_C=E\/mu_5, quad E_D=E\/⟨(5,5)⟩, quad f_0=1. $
Indeed $E[5]=mu_5 ⊕ ZZ\/5$ by the Shimura and cuspidal subgroups, see #link("https://math.stanford.edu/~conrad/vigregroup/vigre03/moduli.pdf#page=14")[Parson, §8.1] and #link(lev+"#page=6")[the odd calculation, §6]. Let $A=E[2]$. The maps identify the two-torsion of $B=E_i times E_j$ with $A^2$ for all six unordered pairs.

For $xi in H^1 (Q,A^2)$ let $Y_(i j,xi)$ be the twist of $Km(B)$ by the cocycle acting by translations. These commute with negation, giving the usual Kummer surface of a two-covering. Write $Omega_xi$ for the sixteen points of the associated torsor and $L_O$ for the field of any point in an orbit $O$. With rational coefficients we have
$ N ≃ Q^3 ⊕ Q[Omega_xi], quad T_Y ≃ S. $
Indeed blow up the sixteen points before taking the quotient. Translations act trivially on the cohomology coming from the abelian surface. There are two factor classes and a graph of a rational isogeny, spanning its divisor space since $E$ has no complex multiplication. The exceptional classes are permuted by the affine action. See #link("https://epiga.episciences.org/11110/pdf#page=20")[Lazda–Skorobogatov, §7] for the twisted decomposition.

The rational identification on the transcendental quotient is pullback through the Kummer diagram and $f_i times f_j$, followed by passage to the symmetric quotient. It descends by averaging the graph over a splitting field, since all its conjugates act alike there. Theorem A therefore applies directly, with
#note[$ rho=3+"#" (Omega_xi \/G_Q), quad C(N)=product_O r_(L_O), quad r_L=Res_(s=1) zeta_L (s). $]

#pagebreak()

#head[11   /   THE ISOGENIES][Two changes of determinant bases]
#set text(size:11.69pt)
Use the Betti lattice of $Y$ modulo geometric divisors and its plus part after twist two. By #link(sz+"#page=9")[Skorobogatov–Zarhin, Proposition 2.7] pullback through the Kummer diagram identifies the quotient lattice with that of $B$, including at two. Indeed the geometric Kummer sequence identifies the completions after twist one with Tate modules of the geometric Brauer groups. Translation acts trivially there. This gives the integral assertion independently of the rational averaging.

The lattice in $Sym^2 H_B^1 (E)$ is the image of the integral tensor product by $f_i^* ⊗ f_j^*$ followed by the symmetric quotient. This follows from Künneth since the rational kernel consists of divisor classes and the integral kernel is saturated. Away from five this is the reference lattice. At five complex conjugation splits the two lines integrally. Write $n_i=v_5 (deg f_i)$. Each pullback has determinant of valuation $n_i$ by cup product. The plus lattice in the symmetric square is generated at five by the two pure squares in the eigenbasis. Thus the plus index is $c_0=5^(n_i+n_j)$, up to sign.

#sub[The tangent volume]
Use the image of the integral de Rham tensor product of the two elliptic schemes at good primes, modulo divisors and $Fil^2$ in the rational quotient. At eleven take the preimage of the reference tangent lattice under the rational isomorphism. This is a choice of normalization at eleven. These local prescriptions give a rational basis of the determinant up to sign.

In minimal differentials and integral cup-one complements over $ZZ[1\/11]$ write
$ f_i^* omega_i=a_i omega, quad f_i^* theta_i=b_i omega+e_i theta. $
Put $(r_i,s_i)=(v_5 (a_i),v_5 (e_i))$. These are $(0,0),(1,0),(0,1)$ for $0,C,D$. Indeed $E$ is ordinary at five, $mu_5$ lies in the formal group and the rational point reduces nontrivially. Apply #link("https://arxiv.org/pdf/1208.5519#page=10")[Dokchitser–Dokchitser, Proposition 4.8], then use $a_i e_i=deg f_i$.

#pagebreak()

#head[12   /   THE PRIME FIVE][The six exponents]
#set text(size:11.72pt)
Modulo $omega^2$ the three remaining columns in the basis $omega theta,theta^2$ form the matrix
$ mat(a_i e_j,e_i a_j,b_i e_j+e_i b_j;0,0,e_i e_j). $
Its maximal minors give the determinant ideal independently of the off-diagonal entries. At the other good primes the maps are invertible. Consequently, up to sign,
$ d_0=5^(s_i+s_j+min(r_i+s_j,s_i+r_j)). $
Here is the resulting transcendental comparison. Put $k=v_5 (d_0 \/c_0)$. The last column uses the tangent and Betti bases on the varying surface.
#v(3pt)
#table(columns:(1.3fr,1fr,1fr,1fr,1.2fr),align:center,stroke:thin,inset:5pt,
th[Pair],[$v_5 (c_0)$],[$v_5 (d_0)$],[$E_5=k$],[$D_Y \/D_infinity$],
[$0,0$],[0],[0],[0],[1],
[$0,C$],[1],[0],[$-1$],[5],
[$0,D$],[1],[1],[0],[1],
[$C,C$],[2],[1],[$-1$],[5],
[$C,D$],[2],[1],[$-1$],[5],
[$D,D$],[2],[3],[1],[$1\/5$])
#v(5pt)
For the full cohomology adjoin the permutation bases of §6 for the orbits in §10 and for the three fixed classes. The trivial permutation field contributes one at every place in this convention. Thus
#note[$ E_p (z)=k v_p (5)-v_p (22)+sum_O v_p (frac(2^(r_1 (L_O)) h_(L_O),w_(L_O))). $]
This records the integral exponents even if a class number is divisible by two or five. The change in period exactly compensates the power of five. One cannot infer from this argument that the discrete Selmer groups for changed lattices vanish.

For the trivial torsor the five orbits have fields $Q,F,F,F,J$ with $F,J$ as in §13, by #link(dyad+"#page=17")[the dyadic calculation, §17]. Hence the pole has order eight and the coefficient is $r_F^3 r_J D_infinity \/22$.

#pagebreak()

#head[13   /   AN INFINITE FAMILY][A single orbit of sixteen exceptional curves]
#set text(size:11.68pt)
Let $F=Q(alpha)$ for $g(alpha)=0$, $g(x)=x^3-x^2+x+1$, and let $J$ be its splitting field. By #link(dyad+"#page=3")[the dyadic calculation, §§3–5], $J=Q(E[2])$ with group $S_3$, $F$ has discriminant $-44$ and class number one. Indeed the Minkowski bound is less than two. The module $A$ is the augmentation kernel on the three embeddings. The sum is split by the constant vector. Thus Shapiro and Kummer theory identify
$ H^1 (Q,A)=ker(F^times \/F^(times 2) →^"norm" Q^times \/Q^(times 2)). $

Take a prime $ell ∤ 22$ split completely in $J$. Choose generators $pi_1,pi_2$ of distinct primes in $F$ over $ell$, both of norm $ell$. Let $xi_ell$ be the pair of square classes $ell pi_1,ell pi_2$, of norm $ell^4$. On inertia at $ell$ the two classes have valuation vectors modulo two
$ (0,1,1), quad (1,0,1). $
Hence tame inertia contains a translation by a pair forming a basis of $A$. Conjugation by the affine image acts on translations via the full linear image $S_3$. The orbit of this pair spans $A^2$. Indeed the invertible two by two matrices over $FF_2$ span the matrix space, by adding the identity to transvections and multiplying by the interchange matrix.

Thus the affine image contains all sixteen translations and has order 96. There is just one orbit with field $L_ell$ of degree sixteen. Complex conjugation acts on $A$ by a transvection. On each copy the kernel and image of $c-1$ agree, so any affine lift of order two has two fixed points there. The signature is $(4,6)$.

At $ell$ inertia acts by eight transpositions, so $v_ell (d_(L_ell))=8$ by tame ramification. For a different chosen prime the defining square classes are units here, hence unramified. Comparing degree-two cohomology at an auxiliary prime distinguishes the surfaces over $Q$. Chebotarev gives infinitely many choices.

#pagebreak()

#head[14   /   A COMPUTED EXAMPLE][The form ramified at forty-seven]
#set text(size:11.67pt)
For every field in §13 the pole has order four and
$ lim_(s→2) (s-2)^4 L_fin (H^2 (Y_(i j,xi_ell)),s)=frac(r_(L_ell) D_infinity,22). $
Take $ell=47$. The roots of $g$ modulo 47 are $9,11,28$. Choose
$ pi_1=-alpha^2-2alpha+2, quad pi_2=alpha^2-4alpha+2. $
Both have norm 47 and vanish at different roots. For $a=47 pi_i$, take square roots of its three conjugates with product $47^2$. The four sign choices form the associated $A$-torsor, by the augmentation description. Their sums are roots of
$ x^4-2 t_1 x^2-8 dot 47^2 x+t_1^2-4 t_2, $
where $t_1,t_2$ are the first two elementary symmetric functions of the conjugates. Thus $L_47$ is the compositum obtained from one root of each quartic
$ x^4-470x^2-17672x-148003, quad x^4-94x^2-17672x+46389. $
Both are separable and the pairs form one orbit by §13. The accompanying PARI/GP script checks the fields using #raw("polcompositum"), #raw("nfinit") and a certified #raw("bnfinit") computation. It gives
$ d_(L_47)=2^18 dot 11^6 dot 47^8, quad h_(L_47)=1, quad w_(L_47)=2. $
For the pair $0,0$ the integral and real factors are therefore
#note[$ E_2 (z)=2, quad E_11 (z)=-1, quad E_p (z)=0 quad (p≠2,11), $
$ D(z)=D_infinity frac((2 pi)^6 R_(L_47),sqrt(d_(L_47))), quad product_p p^(E_p (z))=4\/11. $]
Using #raw("verify_level11.gp") with PARI/GP 2.15 gives $1.87768218894230715…$ for the coefficient. The script also compares the untwisted coefficient $0.06419122763661368…$ by two numerical computations. These checks play no role in the determinant proof.

#small[These are distinct rational forms for fixed $i,j$. They become isomorphic over the algebraic closure. Neither an integral comparison over arbitrary number fields nor a formula for a general K3 surface follows from the point-count proposition alone.]

#pagebreak()

#head[15   /   GROWTH OVER NUMBER FIELDS][Twisting a fixed abelian surface]
#set text(size:11.65pt)
Let $B$ be any abelian surface over a number field $K$, $A=B[2]$, $J=K(A)$. Consider Kummer surfaces $Y$ twisted by $xi in H^1 (K,A)$ as in §10. Set
$ Lambda_p = H^2_et (overline(Y),ZZ_p (1)), quad V_p=Lambda_p ⊗ Q_p, quad D_p=V_p \/Lambda_p. $
This lattice is Tate dual to the one in §4 by Poincaré duality. Put $F_p=H_f^1 (K,D_p)$, with local conditions the images of the Bloch–Kato rational finite groups, unramified away from $p$, crystalline at $p$ and zero at infinity. Write $F_p^0$ for the quotient by its maximal divisible subgroup.

#note[*Theorem B.* For any $k>=1$ there are infinitely many pairwise nonisomorphic such $Y$ over $K$, all with a single orbit of exceptional curves, for which
$ dim_(FF_2) F_2^0 [2] >= k. $
The geometric surface is fixed. The invariant divisor rank is $rank NS(overline(B))^(G_K)+1$.]

The group $F_p^0$ is finite. Indeed outside finitely many places the lattice is unramified and the local condition has unramified image. There $H^1 (I_v,D_p [p]) → H^1 (I_v,D_p)$ is injective because inertia acts trivially, so lifts to the finite layer are also unramified. The $p$-torsion in $F_p$ is finite by the coefficient sequence for $D_p [p]$ and finiteness of degree-one cohomology with finite coefficients and restricted ramification. The structure theorem for cofinitely generated $ZZ_p$-modules applies.

#sub[Preparing the primes]
Take $k+4$ distinct odd primes $v_i$ of good reduction split completely in $J$. Require a prime $w_i$ of $J$ above each to have a totally positive generator $b_i$ congruent to one modulo eight. Chebotarev supplies these by splitting completely in the normal closure over $K$ of the narrow ray class field modulo eight over $J$. Write $a_i=N_(J\/K) b_i$. This generates $v_i$, is positive at real places and is a square at all dyadic places by Hensel’s lemma.

#pagebreak()

#head[16   /   THE TORSOR][Corestriction and unramified characters]
#set text(size:11.68pt)
Write $chi_b$ for the additive quadratic character attached to a square class. Choose nonzero $u_i in A$ with the first four a basis over $FF_2$, and take
$ xi=sum_i "cor"_(J\/K) (chi_(b_i) u_i) in H^1 (K,A). $
Over $J$ the action on $A$ is trivial. At $v_i$ the decomposition group acts by translations on the torsor. Its inertia image is the translation by $u_i$ and the identity, using the embedding specified by $w_i$. Indeed restriction of the corestriction is the sum of the conjugate classes. Only the identity term from index $i$ has odd valuation there, as $v_i$ splits completely and $(b_i)=w_i$. All other terms are unramified.

The affine image thus contains all translations. In particular it acts transitively and the field $L$ of a point has degree sixteen. This also gives the rank assertion by the rational blowup decomposition. Choosing the sets of primes disjointly gives different $K$-forms. In degree two at any chosen $v_i$, the exceptional part is ramified, whereas for another set all its defining characters are unramified there. The abelian contribution is unramified by good reduction, using an auxiliary coefficient prime.

#sub[The last $k$ characters]
For $i>4$ put $eta_i=chi_(a_i)$. Their restrictions to $G_L$ are independent. If a sum dies there, it factors through the affine image and kills a point stabilizer. It kills the first four inertia groups as well, hence the full translation subgroup. Together these generate the image. The original characters are independent by their distinct ramification.

#note[The restricted characters are unramified at all finite places. At $v_i$ inertia acts by eight transpositions, so every ramification index in $L$ there is two. The valuation of $a_i$ becomes even, which suffices at odd residue characteristic. The real places split. Thus the ordinary class group of $L$ already has two-rank at least $k$.]

#pagebreak()

#head[17   /   THE GEOMETRIC LATTICE][Lifting through the half-sums]
#set text(size:11.6pt)
Let $e_x$ denote the exceptional class for the point $x$ of the torsor $Omega$. By the #link(sz+"#page=5")[Kummer lattice description of Nikulin, recalled by Skorobogatov–Zarhin after Lemma 2.2], the following lie in $Lambda_2$ for every affine hyperplane $H$,
$ delta=1\/2 sum_(x in Omega) e_x, quad b_H=1\/2 sum_(x in H) e_x. $
The first is fixed over $K$. Use the cocycle $z_i(g)=eta_i (g) delta\/2$ in $D_2$ for each $i>4$. Its values have order dividing two. They pair with $e_x$ by $-eta_i (g)\/2$ since the exceptional curves are disjoint of square $-2$.

At infinity and above two the character vanishes. At any other place except $v_i$ it is unramified. This gives a rational unramified lift even at bad places. Indeed take the continuous unramified map to $ZZ_2$ sending arithmetic Frobenius to one and multiply by the value of the character on Frobenius, represented by zero or one, times $delta\/2$ in $V_2$.

At $v_i$ write $s(g) in A$ for the local translation. Choose a linear form $lambda$ with $lambda(u_i)=1$ and an affine hyperplane $H$ parallel to its kernel. Each translation preserves $H$ or exchanges it with its complement. Thus for every local $g$,
#note[$ (g-1)(b_H \/2)=lambda(s(g)) delta\/2 quad "in" D_2. $]
Subtract this coboundary. The remaining character $eta_i-lambda compose s$ is unramified since tame inertia at this odd prime has a unique quotient of order two and both characters are nontrivial there. The same rational lift now works. This proves the full propagated finite condition. Using an unramified discrete cocycle alone would not in general justify that step.

#small[The half-sum matters twice. The sum of all the exceptional classes divided by two is already integral and gives zero modulo the lattice. Dividing the primitive class $delta$ by two produces the required nonzero values.]

#pagebreak()

#head[18   /   SELMER GROUPS][Detection and comparison with the leading term]
#set text(size:11.55pt)
Restrict to $L$ and pair with the corresponding exceptional class. This is induced by a map of lattices over $L$, so preserves the propagated local conditions. It gives
$ F_2 → H_f^1 (L,Q_2 \/ZZ_2)=dual(Cl(L),Q_2 \/ZZ_2). $
Indeed the finite rational classes for the trivial representation are unramified, including above two by the crystalline finite complex. Every unramified torsion character lifts locally. At infinity the condition is zero, giving the ordinary class group. The target is finite so this map kills the maximal divisible subgroup. The images of the $z_i$ are independent by §16. This proves Theorem B. #endproof

#sub[The level-eleven family]
Take $B=E^2$ over $Q$ as in §10. Here $F_p$ is finite for every $p$. For odd $p$ the integral decomposition is the permutation lattice on $Omega$, three trivial lines and $ad^0 T_p E$. This follows by pullback through the double cover and splitting off the alternating line as in #link(lev+"#page=2")[the odd calculation, §2]. Translations preserve the splitting, acting only on the exceptional part. The last summand gives zero discrete Selmer group by that calculation. Shapiro and the class group calculation above yield
$ F_p ≃ ⨁_O dual(Cl(L_O),Q_p \/ZZ_p) quad (p " odd"). $
At two there is a commensurable split lattice with the same description using $ad^0 T_2 E$ on the rational adjoint part. Its discrete Selmer group is finite by the #link(dyad)[dyadic calculation]. Maps of lattices in both directions composing to a power of two preserve the propagated conditions. Consequently $F_2$ has bounded exponent for each surface and is finite by §15.

For the forms of §16 the signature is $(4,6)$ as in §13. With the bases of §12 the class group bound gives
#note[$ dim_(FF_2) F_2 [2] >= k, quad E_2 (z)=2+v_2 (h_L) >= k+2. $]
Both bounds come from exceptional divisors. The constructed cocycles project to zero in the geometric Brauer quotient. No growth of the transcendental Selmer group follows.