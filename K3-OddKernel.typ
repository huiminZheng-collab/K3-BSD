// Typst 0.15. Self-contained. Compile with typst compile K3-OddKernel.typ
#set document(title:"A finite localization kernel for the geometric Brauer module of a K3 surface",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","local-global principles","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#245C85")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  X #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Localization of the geometric Brauer module #h(1fr)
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
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#EAF3FA"),stroke:(left:2pt+teal),breakable:false)[#body]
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
#let In=math.op("Inf")

#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"


#let cmon="https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf"
#let cha="https://www.math.ens.psl.eu/~charles/Picard.pdf"
#let pan="https://www.kurims.kyoto-u.ac.jp/~piotr/291y_notes.pdf"
#let nuK="https://github.com/huiminZheng-collab/K3-BSD/blob/97ca449cead8d897dbcc7a68373a97dc14872935/K3-Nonunit.pdf"
#let rub="https://swc-math.github.io/aws/1999/99RubinES.pdf"
#let sz="https://arxiv.org/pdf/math/0605351"
#let Lie=math.op("Lie")
#let kerD=math.cal("D")
#let kerS=math.cal("S")
#let Inf=math.op("Inf")
#let rank=math.op("rank")

#let Z=math.bb("Z")
#let End=math.op("End")
#let Res=math.op("Res")
#let et=math.upright("ét")
#let loc=math.upright("loc")
#let Tr=math.op("Tr")
#let SL=math.op("SL")
#let FF=math.bb("F")
#let PGL=math.op("PGL")
#let O=math.cal("O")
#let sl=math.frak("sl")
#let Hd=math.upright("Hdg")
#let Mat=math.op("Mat")
#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let coker=math.op("coker")
#let Fr=math.op("Frob")
#let vol=math.op("dens")
#let dualP=math.upright("D")

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:23pt,weight:"bold")[A finite localization kernel for the geometric Brauer module of a K3 surface]
#v(7pt)
#tops[Odd orthogonal monodromy and the density of simultaneous vanishing]
#v(7pt)

Let $X$ be a K3 surface over a number field $K$. Write $B=Br(Xb)$ for the geometric Brauer group with its discrete Galois action. For a finite extension $J\/K$, take continuous cohomology and put
$ kerS(J)=ker ( H^1 (J,B) arrow.r product_w H^1 (J_w,B) ). $
Let $kerD(J)$ consist of classes whose localizations vanish on a set of finite places of $J$ of natural density one. This set may depend on the class. All places enter the first kernel.

#note[*Theorem A.* Suppose the geometric Picard number of $X$ is odd. More generally assume the totally real, odd-dimensional condition of §2. Then $kerS(J) subset.eq kerD(J)$ are finite for every finite extension $J\/K$.

There exists an integer $N_X>0$ such that for every finite Galois extension $J\/K$ of degree prime to $N_X$ restriction induces isomorphisms
$ kerS(K) arrow.r kerS(J), quad kerD(K) arrow.r kerD(J). $
Only primes dividing $N_X$ occur in the orders of these four groups.]

This applies in particular to geometric Picard number one. Along all Galois extensions of degree a power of any sufficiently large prime, it controls the entire kernels at once.

Theorem B (§8) gives a density formula for finite families, with an application to the layers of a Bloch–Kato group. Section 12 proves a converse for the density-one kernel after finite extension. Sections 13–14 give an equivalent criterion for finiteness at a large prime over the auxiliary field, using rational residue maps. The proof uses the adelic theorem of Cadoret and Moonen. No conjecture on special values is assumed.

#pagebreak()

#head[02   /   MONODROMY][The integral image on the Brauer module]
#set text(size:12.02pt)
Fix $K ↪ cc$. Set $T=NS(Xb)_Q^perp$ in $H^2 (X(cc),Q(1))$, $E=End_Hd (T)$ and $m=dim_E T$. We assume that $E$ is totally real and $m$ is odd. Odd geometric Picard number forces this by Zarhin’s theorem, since $dim_Q T=22-rho(Xb)$ and a CM field has even degree. The distinguished real summand contains the two conjugate extreme Hodge lines, so $m>=3$. The Mumford–Tate group acts trivially on divisors and on $T$ is
$ G=Res_(E\/Q) SO(T,Phi), $
where $Phi$ is an $E$-bilinear symmetric form whose trace is the polarization. We use the connected group as described in #link(cmon+"#page=15")[Cadoret–Moonen, proof of Proposition 6.2]. In particular determinant one is imposed in each geometric orthogonal factor.

For a prime $p$ set $A_p=B[p^infinity]$, $W_p=T_p B$, $V_p=W_p ⊗ Q_p$. Kummer theory gives the exact sequence
$ 0 arrow.r NS(Xb) ⊗ Z_p arrow.r H^2_et (Xb,Z_p (1)) arrow.r W_p arrow.r 0. $
Indeed $H^3_et (Xb,Z_p (1))=0$ by comparison and the divisor lattice is primitive. Thus $A_p=V_p\/W_p$ and $V_p$ identifies with $T ⊗ Q_p$ by orthogonal projection. At exceptional primes we retain the quotient lattice. Write $Gamma_p (J)$ for the image of $G_J=Gal(overline(K)\/J)$ on $W_p$.

By #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6], taking a normal core gives a finite Galois $K_0\/K$ with adelic image open in $G(bb(A)_f)$, contained in $G$ at each prime. Restriction to the rational transcendental part identifies the full Mumford–Tate group with $G$, since the divisor summand is trivial. In particular $Gamma_p (K_0)$ is open in $G(Q_p)$ for every $p$. For all sufficiently large $p$,
$ W_p = ⨁_(v | p) W_v, quad W_v=O_v^m, quad Gamma_p (K_0)=product_(v | p) SO(W_v,Phi_v). $
Here $O_v=O_(E_v)$ is unramified. Outside finitely many primes the divisor discriminant and the different are units, the $O_E$-action is integral and the forms are unimodular. The stabilizer there is the displayed product, and an adelic open subgroup contains all but finitely many full factors.

#pagebreak()

#head[03   /   INFLATION][Vanishing at density one forces descent]
#set text(size:11.95pt)
Fix $J,p$, abbreviate $W=W_p$, $V=V_p$, $A=A_p$, $Gamma=Gamma_p (J)$, and write $N=ker (pi:G_J arrow.r Gamma)$. We claim that
$ kerD(J)[p^infinity] subset.eq Inf H^1 (Gamma,A). $
A continuous cocycle $c:G_J arrow.r A$ has finite image by compactness. Both it and the module are unramified outside a finite set, using a finite layer for the cocycle and smooth proper base change for $W$. For an unramified Frobenius lift $sigma$, with $g=pi(sigma)$, local vanishing is equivalent to
$ c(sigma) in (g-1)A. $
Indeed a coboundary matching this value agrees on the procyclic quotient.

Consider all $sigma$ with $g in G(Q_p)$ and each $E_v$-rank of $g-1$ equal to $m-1$. This is an open locus since $Gamma$ contains an open subgroup of $G(Q_p)$ and odd special orthogonal matrices fix a vector. The test is closed on this locus. Locally choose a constant lift $a in V$ of $c(sigma)$. The condition says $a+w in (g-1)V$ for some $w in W$. At fixed rank, augmented minors impose closed conditions, and $W$ is compact. Failure at one such point thus gives an open set of failure in $G_J$. The test is conjugacy invariant. Saturating a finite-quotient neighborhood by conjugation and applying Chebotarev contradicts density-one vanishing.

Consequently $c(n) in (g-1)A$ for every $n in N$ and every such $g$, by comparing $n sigma$ and $sigma$. To separate these images take any $lambda in W^∨$. Over $Q_p$ write it by trace duality as the sum of $Tr_(E_v\/Q_p) Phi_v (x_v,-)$. In each factor choose an alternating form with radical $E_v x_v$ if $x_v != 0$, or any line otherwise. Via $Phi_v$ these give a skew adjoint $Y$ of rank $m-1$ in each factor with $lambda Y=0$. For large $a$ the Cayley transform
$ g=(1+p^a Y)(1-p^a Y)^(-1) $
lies in $Gamma$ by openness over $J K_0$, and $im(g-1)=im Y$. Hence $lambda$ kills $c(n)$ in $Q_p\/Z_p$. All such functionals separate $A$, giving the claim. #endproof

#pagebreak()

#head[04   /   EXCEPTIONAL PRIMES][Finiteness for a fixed prime]
For every $p$, including 2, we prove that $H^1 (Gamma,A)$ is finite. The compact $p$-adic analytic group $Gamma$ is topologically finitely generated and its Lie algebra is $Lie G_(Q_p)$, semisimple by §2. We have
$ H^1 (Gamma,V)=0. $
In fact the graph of a continuous cocycle into $V$ is a continuous homomorphism into $V ⋊ Gamma$, hence analytic. Its differential gives a Lie algebra cocycle. By Whitehead’s first lemma, subtracting a coboundary makes this differential zero in the $V$ coordinate. The two homomorphisms given by this graph and the zero section then agree near the identity, by compatibility with exponentiation. Restriction and corestriction give the assertion over $Q_p$. See #link(pan+"#page=96")[Pstrągowski, _p-adic analytic groups_, pp. 96–97] for the analytic facts and #link(rub+"#page=170")[Rubin, _Euler Systems_, Appendix C] for the related Lie algebra argument.

#sub[From rational to discrete coefficients]
There are no fixed vectors in $V$ by openness. Choose finitely many $g_i$ for which $x mapsto ((g_i-1)x)_i$ is injective on $V$. The preimage of $W^r$ for this map with $r$ components is a lattice, so $A^Gamma$ is finite. The connecting map from $A^Gamma$ onto $H^1 (Gamma,W)$ is surjective by the rational vanishing. Also
$ 0 arrow.r A^Gamma \/ p^a A^Gamma arrow.r H^1 (Gamma,W\/p^a W) arrow.r H^1 (Gamma,A)[p^a] arrow.r 0. $
The middle groups are finite since a cocycle is determined on finitely many generators. Under reduction the right transition is multiplication by $p$. Passing to inverse limits gives a surjection from $H^1 (Gamma,W)$ onto $T_p H^1 (Gamma,A)$. Indeed compatible lifts exist by compactness of the finite sets of possible classes and then of their cocycle representatives.

This Tate module is torsion free, hence zero. An unbounded $p$-group with finite $p$-torsion has a nonzero Tate module, by choosing a compatible branch of elements of exact order $p^a$ in finite layers. This proves finiteness. #endproof

#pagebreak()

#head[05   /   INTEGRAL GROUPS][The three-dimensional calculation]
#set text(size:11.88pt)
Let $R$ be the integers in a finite unramified extension of $Q_p$, $k$ its residue field and $p>=5$. Every odd-rank unimodular form is similar over $R$ to the sum of squares. Scale to square determinant and use classification over $k$, lifting the isometry by successive approximation since 2 is a unit. For this form we show
$ H^1 (SO_3 (R),k^3)=0, $
and that $SO_3 (R)$ has no nontrivial finite quotient of odd order.

Use $sl_2 (R)$ with form $-det$. Conjugation identifies $PGL_2 (R)$ with $SO_3 (R)$. Indeed reflection in a vector $U$ of unit norm is $Y mapsto - U Y U^(-1)$ by the trace identity. Unit reflections generate the orthogonal group. For two vectors of the same unit norm, one of the sum and difference has unit norm, so one or two reflections carry one vector to the other. Induct on an orthogonal basis. Even products give the claim, since the kernel of conjugation consists of scalars before projectivizing.

#sub[Normalize a cocycle on a finite subgroup]
Average to make the cocycle zero on the group generated by $diag([s],1)$ for Teichmüller lifts $[s]$ of $s in k^times$ and the swap matrix. Its order is prime to $p$. Write the value at the upper unipotent $u(x)$ in the basis $e,h,f$ of upper, diagonal $diag(1,-1)$ and lower generators. The $f$ coordinate is additive, so factors through $R\/p R=k$. Torus conjugation scales this coordinate by $s^(-1)$ while replacing $x$ by $[s] x$. Taking $s=2$ forces it to vanish since $2 != 2^(-1)$ in $k$. The $h$ coordinate is now additive with trivial weight and vanishes likewise. The $e$ coordinate is additive of weight one, hence $a overline(x)$ for a fixed $a in k$.

By swapping, the lower value is $a overline(x) f$. The product $u(1) l(-1) u(1)$ with lower unipotent $l$ belongs to the averaging group. The cocycle rule gives $0=a(2e-h-2f)$, so $a=0$. Upper and lower subgroups generate the image of $SL_2 (R)$ by local elimination. The determinant modulo squares has order two, represented by the diagonal lifts. This proves vanishing. Any odd-order quotient kills $diag(-1,1)$, which inverts both unipotent groups, and so is trivial. #endproof

#pagebreak()

#head[06   /   LARGE PRIMES][Generation and residual vanishing]
#set text(size:12pt)
Write $U_n=SO_n (R)$ for the sum of squares. For $n>=3$, coordinate copies of $U_3$ generate $U_n$. To see this, start with a norm-one column and a list of its available coordinates. When the list has at least four entries, some triple has unit norm. Otherwise comparison of triples modulo $p$ makes all the squares equal and then zero since $p!=3$. Every unit is a sum of two squares by the finite field count and Hensel lifting. By the reflection argument of §5 a rotation of this triple can therefore clear one coordinate. Correct the determinant, if necessary, by reflection in the cleared axis. Shorten the list and repeat. The last three entries can be taken to a coordinate vector. Signed permutations of determinant one are available, by signed transpositions and double sign changes. The stabilizer now gives induction on $n$, starting at three. Thus no $U_n$ has a nontrivial finite odd-order quotient.

For $n>=5$ normalize a cocycle with values in $k^n$ to zero on the even diagonal signs. For any coordinate triple, the signs negating this triple and one further coordinate centralize its rotations. They have zero common fixed space as the fourth coordinate varies. The cocycle is therefore zero on every triple, proving $H^1 (U_n,k^n)=0$.

#sub[Restriction of scalars]
For $n>=3$ the $FF_p$-algebra generated on $k^n$ is $Mat_n (k)$. The sign characters on the axes are distinct and give coordinate projectors. Signed permutations supply matrix units. Any $a in k$ occurs as an entry by completing $a$ to a unit vector in three variables over $k$, lifting it and applying rotations. Cutting out entries proves the assertion.

At all large $p$ of §2 each $M_v=W_v\/p W_v$ is thus simple over $FF_p$, with commutant $k_v=O_v\/p O_v$. Different factors give inequivalent modules. For $P=Gamma_p (K_0)$, we have $M_v^P=0$ and $H^1 (P,M_v)=0$ by the product structure and §§5–6. Indeed a normalized cocycle on the acting factor must take invariant values on the others. Filtration and direct limit yield
$ A_p^P=0, quad H^1 (P,A_p)=0. $
Both vanishings hold for $Gamma_p (K)$ as well, by normality and inflation–restriction. #endproof

#pagebreak()

#head[07   /   DENSITY][The local test on a compact image]
#set text(size:12.02pt)
We give the measure argument once, allowing a finite family of cocycles. Work with $W,V,A,Gamma$ of §3. Consider the compact image of $G_J$ recording the linear action and the cocycles, in a semidirect product of a finite module by $Gamma$. Simultaneous vanishing at a Frobenius element is tested on this image by membership of each translation in $(g-1)A$.

#sub[Where the rank changes]
In each geometric component of the Zariski closure of $Gamma$, $g-1$ has its componentwise maximal rank off a proper closed subset. These exceptional sets have Haar measure zero in $Gamma$. Indeed the intersection of $Gamma$ with the identity component is Zariski dense there, by the finite component decomposition. Translate back to this subgroup. If a proper closed subset had positive measure, take an irreducible one of smallest dimension. Distinct translates intersect in smaller dimension and therefore in measure zero. Only finitely many translates of positive equal measure are possible. The stabilizer would then be Zariski dense by connectedness, contradicting properness.

#sub[Continuity at maximal rank]
Off this null set put $U_g=(g-1)V$. The local test on a value $p^(-a) w$ modulo $W$ reads
$ w in (W ∩ U_g)+p^a W. $
The saturated submodule $W ∩ U_g$ is a direct summand. At a given point extend a basis of it to a basis of $W$. In this chart nearby subspaces are graphs of rational matrices depending continuously on $g$, by a nonzero maximal minor. Their entries vanish at the chosen point and are integral nearby. Thus the test is locally constant for fixed $a$. This also covers rank zero and full rank.

The simultaneous test is conjugacy invariant since coboundaries die in the quotient. Its boundary has measure zero. Approximation from inside and outside by conjugacy-stable unions of cosets of open normal subgroups and finite Chebotarev give natural density equal to normalized Haar measure. In particular, for classes inflated from the linear image the density depends only on that image and their cocycles there. #endproof

#pagebreak()

#head[08   /   BASE CHANGE][Proof of Theorem A and the counting theorem]
#set text(size:11.95pt)
Every continuous cocycle into $B$ has finite image, so decomposition into primary parts commutes with $H^1$ and with the two local conditions. For each fixed $J$ the argument of §§2–6 applies with $J$ as base field. This proves finiteness.

Fix a finite set $S$ containing 2, 3 and all primes excluded in §6 over $K_0$. Choose
$ N_X=2[K_0:K] product_(p in S) (p dot abs(im (Gamma_p (K) arrow.r GL(W_p\/p W_p)))) . $
Let $J\/K$ be Galois of degree prime to this integer. Then
$ Gamma_p (J)=Gamma_p (K) quad "for every" p. $
Indeed the quotient has order dividing $[J:K]$. At $p in S$ the congruence kernel is pro-$p$. At other primes the quotient kills $Gamma_p (K_0)$ by §6, then is trivial by the degree condition.

By §3 every class of $kerD(J)$ comes from the same linear images as over $K$. Inflation is injective over both fields. By §7 the density for each inflated class is unchanged. This proves the assertion on $kerD$, supported on $S$ by §6. For the everywhere kernel local restriction is injective on these primary parts, by corestriction since each local degree divides $[J:K]$. This proves Theorem A. #endproof

#note[*Theorem B.* For $p ∉ S$ and $J supset.eq K_0$ with $Gamma_p (J)=Gamma_p (K_0)$, put $A_v=(W_v ⊗ Q_p)\/W_v$. For any finite subgroup $C subset.eq H^1 (J,A_p)$ let $C_v$ be the $O_v$-span of its projection to $H^1 (J,A_v)$ and $C^+=⊕_(v | p) C_v$. Then
$ "dens" {w : loc_w C=0 }=1\/abs(C^+). $]

Here $w$ runs over the finite places of $J$. In particular the conclusion holds over $K_0$ and over its compositum with any of the Galois extensions in Theorem A, by the same odd quotient argument.

#pagebreak()

#head[09   /   INDEPENDENCE][Joint translation images at all levels]
#set text(size:12.04pt)
Localizing $C$ or its enlarged module $C^+$ gives the same simultaneous vanishing test, since the local maps respect the projections and are $O_v$-linear on each summand. Decompose
$ C_v=⊕_i (O_v\/p^(a_(v i)) O_v) c_(v i), quad a_(v i)>=1. $
For clarity the $c_(v i)$ are generators of the indicated exact orders. Each class lifts uniquely as a cohomology class with coefficients $A_v [p^(a_(v i))] ≅ W_v\/p^(a_(v i)) W_v$ because $A_v^(G_J)=0$. Choose representative cocycles. Write
$ D=⊕_(v,i) W_v\/p^(a_(v i)) W_v, quad N=ker (G_J arrow.r P), $
where $P=Gamma_p (K_0)$. Restricting the joint cocycle to $N$ gives a homomorphism with $P$-stable image in $D$.

#sub[Surjectivity]
Reduction of each component modulo $p$ represents the class $p^(a_(v i)-1) c_(v i)$ with coefficients in $M_v$, under the injection from $H^1 (J,M_v)$ to $H^1 (J,A_v)$. For fixed $v$ these classes are independent over $k_v$. They stay independent on $N$ by $H^1 (P,M_v)=0$. If the image in $D\/p D$ were proper, the nonzero quotient of that semisimple module would admit a simple quotient isomorphic to an $M_v$. Composing with the quotient map would give a nonzero $k_v$-linear relation on the corresponding restrictions, by the commutant and inequivalence in §6. Thus the image is full modulo $p$. It equals $D$ by Nakayama over $Z_p$.

The joint image is therefore the whole semidirect product $D ⋊ P$. In particular conditional on the linear coordinate $g$, its translation coordinate is uniform on $D$. The proof uses independent classes only in the socle of each coefficient block. There is no assumption that the selected generators have equal order.

#pagebreak()

#head[10   /   COUNTING][A rank-one quotient in each factor]
#set text(size:12.12pt)
For Haar-almost every $g in P$ each $g_v-1$ has $E_v$-rank $m-1$. Indeed this is the maximal rank by odd dimension and the Cayley construction in §3, and §7 applies. Then
$ Q_v (g)=W_v \/ (W_v ∩ (g_v-1)(W_v ⊗ Q_p)) $
is free of rank one over $O_v$. For each translation coordinate the vanishing condition in §7 amounts to zero projection to $Q_v (g) \/p^(a_(v i)) Q_v (g)$. By §9 the conditional proportion is
$ product_(v,i) abs(k_v)^(-a_(v i))=1\/abs(C^+). $
Integrating and using §7 proves Theorem B. #endproof

#sub[The original field when $E=Q$]
There is an exact variant for any finite $J\/K$ whose linear image contains $P$ at the chosen prime. Since the action preserves the rational quadratic form, $P=SO(W_p)$ has index one or two in $Gamma_p (J)$. For any finite $C subset.eq H^1 (J,A_p)$ put $theta=1\/[Gamma_p (J):P]$. Then
#note[$ "dens" {w : loc_w C != 0 }=theta (1-1\/abs(C)). $]
Indeed §9 applies with the full image in place of $P$ by §6 and inflation–restriction. On the determinant-one component the preceding computation applies with $C^+=C$. If the negative component occurs it contains $-1$ and there $g-1$ is generically invertible, so $(g-1)A_p=A_p$ almost surely on that component. This proves the formula.

For example, if $E=Q$, $p$ is sufficiently large and $J=K$, a class of exact order $p^a$ is detected with density $1-p^(-a)$ or $(1-p^(-a))\/2$ according to the determinant character. For arbitrary $E$ outside the setting of Theorem B, §7 still gives a Haar measure, with no assumption of connectedness.

#pagebreak()

#head[11   /   SELMER GROUPS][What can be recovered from the density?]
#set text(size:12.03pt)
Take $J=K_0$ and choose $S$ large enough to contain every rational prime below a place of bad reduction and ensure that the image away from $S$ is the full product of the groups in §2, by adelic openness. For $p ∉ S$ write $D_p=H^1_f (J,A_p)$, taking the image of the rational finite local condition at each place, unramified away from $p$ at finite places and crystalline at places above $p$. See #link(bk)[Bloch–Kato, §3]. These conditions are stable under $O_E ⊗ Z_p$ by functoriality. The groups $D_p [p^a]$ are finite. Their lifts to finite coefficients are unramified outside the bad places and those above the fixed $p$, since inertia acts trivially at good places away from $p$. Hermite–Minkowski applied to the finite semidirect product cutting out each lifted cocycle gives finiteness.

By Theorem B the simultaneous vanishing density $delta_(p,a)$ for $D_p [p^a]$ satisfies
$ -log_p delta_(p,a)=log_p abs(D_p [p^a])=a r_p+log_p abs(D_p \/ D_(p,divi)) $
for all sufficiently large $a$, with $r_p$ the $Z_p$-corank. Indeed finite $p$-torsion gives a finitely generated Pontryagin dual by compact Nakayama. Thus the slope measures the divisible part and the intercept measures the finite quotient.

#sub[The simultaneous test away from a finite set]
Put $D=⊕_(p ∉ S) D_p$. Then
#note[$ "dens" {w : loc_w D=0 }=cases(1\/abs(D) & "if " D " is finite", 0 & "if " D " is infinite"). $]

For finite collections of finite layers, §9 works over the joint linear image. The extra factors commute with the acting factor and its invariants vanish. By inflation–restriction with the common kernel as in §9, the joint translation subgroup projects onto each primary block and hence is the whole product by coprimality. The Haar measures therefore multiply. This proves the finite case. In the infinite case the upper density is bounded by the reciprocal of arbitrarily large finite layer orders. The criterion alone supplies no positive lower bound.

#pagebreak()

#head[12   /   THE COMPLEMENTARY CASE][When the density test loses all information]
#set text(size:12pt)
Drop the odd orthogonal hypothesis. Suppose $E$ is CM or $m$ is even. After a fixed finite extension $K_0\/K$, for all finite $J\/K_0$ one has
#note[$ kerD(J)=H^1 (J,B), quad dim_(FF_p) kerD(J)[p]=infinity quad "for every prime " p. $]
Indeed choose $K_0$ as in the adelic theorem so the linear images have connected Zariski closure. In the totally real case of even dimension over $E$, the connected special orthogonal product contains $-1$. In the CM case the connected unitary group also contains $-1$, by #link(cmon+"#page=15")[Cadoret–Moonen, §6.2]. Thus $det(g-1)$ is generically nonzero on the twisted transcendental representation, including over $Q_2$. Thus $(g-1)A_p=A_p$ almost surely for each $p$. The proof of §7 applies without the odd hypothesis, proving the first equality by finite support.

To check infinitude put $M=A_p [p]$ and take a finite Galois $F\/J$ trivializing $M$ and $mu_p$, with group $H$. By Kummer theory,
$ H^1 (F,M) ≅ (F^times \/ (F^times)^p) ⊗_(FF_p) M(-1). $
The valuation map to finite divisors modulo $p$, tensored with $M(-1)$, has finite kernel and cokernel by the unit and class group theorems. Its target has infinite-dimensional $H$-invariants, since each completely split prime contributes a regular permutation module tensored with $M(-1)$. Passing to invariants preserves this infinitude in the source, as the kernel is finite and has finite first cohomology. Inflation–restriction gives infinite dimension in $H^1 (J,M)$ because $H^2 (H,M)$ is finite. The kernel on passage to $H^1 (J,A_p)$ is finite since $A_p^(G_J)$ is a subgroup of a finite sum of $Q_p\/Z_p$ and is cofinitely generated. #endproof

This says nothing about vanishing at *every* place in this case. It also shows why a positive-density criterion for the order of $D$ in §11 requires an assumption on monodromy. In the complementary case each finite family automatically passes the density-one test.

#pagebreak()

#head[13   /   INTEGRAL RESIDUES][A test using the opposite twist]
#set text(size:11.94pt)
Return to §11 with $J=K_0$, $p ∉ S$. Set $U=dual_(Z_p)(W_p,Z_p)(1)$ and $D_p=H^1_f (J,A_p)$. At a good finite place $w$ away from $p$ let $P^w$ consist of global $H^1 (J,U)$ classes satisfying the integral finite conditions away from $w$, defined by inverse image from rational cohomology. Use the residue map
$ partial_w : P^w arrow.r U(-1)^(Fr_w=1). $
The induced identification of the local quotient with the target follows from tame inertia. Indeed the unramified quotient of the local Galois group has cohomological dimension one. Inertia acts trivially on $U$ and $H^1 (I_w,U)=U(-1)$ is torsion free, so the integral finite condition is precisely the unramified subgroup. For $A_p$ all unramified classes lift from rational coinvariants. Write $(-)^dualP$ for Pontryagin duality. Then
#note[$ (coker partial_w)^dualP ≅ loc_w D_p. $]

*Proof.* At each place the finite lattice condition and discrete condition are exact annihilators by #link(bk+"#page=22")[Bloch–Kato, Proposition 3.8] and local Tate duality. In $U\/p^a U$ take the image of the lattice condition. Its annihilator in $A_p [p^a]$ is the preimage of the discrete condition by compatibility. Thus the global dual group at this level is $D_p [p^a]$ since $A_p^(G_J)=0$.

Apply finite #link(mil+"#page=65")[Poitou–Tate duality, Milne I.4.10(b)] to relaxation at $w$. The annihilator of the relaxed image in the local quotient is the localization of this finite dual group. Outside $w$, the places above $p$, bad and infinite places one can use unramified conditions at every level, since unramified coinvariants lift.

Take inverse limits on the compact side, direct limits on the discrete side. All compact-side terms at finite level are finite, hence inverse limits are exact. The inverse limit gives $P^w$ because the local lattice conditions are closed, and continuous cohomology is the limit as in §4 over the fixed ramification set. The finite local quotients are $(U(-1)\/p^a U(-1))^(Fr_w=1)$. Taking invariants commutes with inverse limits, even though it need not commute with reduction. On the discrete side the local maps between levels need not be injective. Filtered colimits are exact and commute with images, giving $loc_w D_p$ since continuous cohomology of discrete modules commutes with these colimits. #endproof

#pagebreak()

#head[14   /   A DENSITY CRITERION][The distribution of a residue index]
#set text(size:12.12pt)
Write $D_v$ for the $v$-factor of $D_p$ for $v | p$, and $R_(w,v)$ for the $v$-factor of $coker partial_w$. The action on $U$ is by precomposition. The isomorphism of §13 respects the action with the transpose convention on the dual. For nonnegative integers $b_v$ put $C=⊕_(v | p) p^(b_v) D_v$. Then
#note[$ vol {w : p^(b_v) R_(w,v)=0 " for every " v | p}
=cases(1\/abs(C) & "if " D_p " is finite", 0 & "otherwise"). $]
Indeed the test is exactly vanishing of $loc_w C$. The finite case is Theorem B. If $D_p$ is infinite then so is $C$, and finite layers suffice to bound the upper density by zero as in §11. When $D_p$ is finite, varying one exponent at a time recovers the elementary divisors of each $D_v$ by taking successive ratios.

#sub[One place at a time, over the rationals]
There is also a zero–one law for surjectivity of $partial_w ⊗ Q_p$. If $D_p$ is finite this holds at every good $w$ away from $p$ by §13. Otherwise write $D_(p,divi)$ for its nonzero divisible subgroup. Rational surjectivity means that the cokernel is finite because the target is a finite free lattice. A finite local image kills the divisible subgroup, and conversely killing it leaves a finite image. Applying Theorem B to the arbitrarily large finite layers of $D_(p,divi)$ gives density zero. In particular,
$ D_p " is finite" quad ⟺ quad partial_w ⊗ Q_p " is onto on a set of positive upper density". $

When $E=Q$ the target has rank one at a density-one set of places by §10. In that case it suffices to produce a nonzero residue at each place of a set of positive upper density, using a global class allowed to depend on the place and finite at every other place. The construction of such global lifts remains a separate problem. The conclusion for rational surjectivity uses the divisible subgroup directly, avoiding any inference about the density of a countable union of exceptional sets.

#pagebreak()

#head[15   /   SCOPE AND SOURCES][Three different finiteness questions]
#set text(size:12.02pt)
The quotient $Br(X_J)\/Br_0 (X_J)$ is finite for any K3 surface over a number field by #link(sz)[Skorobogatov–Zarhin, _A finiteness theorem for the Brauer group of abelian varieties and K3 surfaces_]. Here $Br_0$ denotes the image of the ground field. That quotient and the group $B^(G_J)$ concern Brauer classes. Theorem A treats degree-one Galois cohomology with coefficients in $B$.

The local zero condition defining $kerS(J)[p^infinity]$ implies the finite local conditions defining $D_p$. Good reduction does not make these two tests equal. A rationally unramified class may give a nonzero unramified local class in $A_p$, precisely the phenomenon measured in §§9–11. Thus the finiteness of $kerS(J)$ in Theorem A leaves open finiteness of the larger Selmer group.

For the transcendental summand of $H^2 (X)(2)$, the dual twist is the transcendental part of $H^2 (X)(1)$. Its discrete realization using the dual of the orthogonal integral lattice is $A_p$ by unimodularity of the ambient pairing. This explains the relevance of the groups in §11 to special values. No comparison of the real regulator with the special value or proof of the full Tamagawa number formula follows here.

#sub[Guide to the inputs]
- #link(cmon)[A. Cadoret and B. Moonen, _Integral and adelic aspects of the Mumford–Tate conjecture_], §§6.2 and 6.6, author-hosted version. The finite-index assertion for the adelic image is essential in §§6, 8 and 11.
- #link(cha)[F. Charles, _On the Picard number of K3 surfaces over number fields_], Remark 2 and Proposition 15 for the background on the eigenvalue dichotomy. We work with the connected groups specified in §§2 and 12, allowing extra components where indicated.
- #link(nuK)[_Nonunit Euler factors and growing Selmer groups for a Kummer surface_], §§18–19, an earlier research draft in this series, gives the single absolutely simple residual case of the density argument. The present proofs do not depend on its special-value computations.

#small[Research draft for independent verification. No assertion of priority is intended.]