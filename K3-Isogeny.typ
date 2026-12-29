// Typst 0.15. Self-contained. Compile with typst compile K3-Isogeny.typ
#set document(title:"Realizing Selmer conditions by isogenies",author:"Research note",keywords:("K3 surfaces","Selmer groups","Poitou–Tate duality","Mordell–Weil groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) Isogenies and K3 surfaces #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 Realizing Selmer conditions by isogenies #h(1fr)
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
#let note(body)=block(above:11pt,below:10pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#ECF6F4"),stroke:(left:2pt+teal),breakable:false)[#body]
#let small(body)=block(above:11pt,below:6pt)[#set text(size:11.15pt,fill:secondary);#set par(leading:0.52em);#body]
#let thin = (x,y)=> if y==0 {(bottom:0.8pt+teal)} else {(bottom:0.35pt+linecol)}
#let Q=math.bb("Q")
#let Xb=math.overline("X")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]
#let ZZ=math.bb("Z")

#let et=math.upright("ét")

#let Gal=math.op("Gal")

#let Hom=math.op("Hom")
#let pr=math.upright("prim")
#let tor=math.upright("tors")
#let tg(t)=text(weight:"bold",fill:teal,t)

#let NS=math.op("NS")
#let Mat=math.op("Mat")
#let rk=math.op("rank")
#let ord=math.op("ord")
#let tr=math.op("tr")

#let Fil=math.op("Fil")
#let cA=math.cal("A")

#let kerop=math.op("ker")

#let sz="https://arxiv.org/pdf/math/0605351#page=2"

#let coker=math.op("coker")
#let Bra=math.op("Br")
#let fr=math.upright("fr")
#let ur=math.upright("ur")
#let starref="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/"

#let reg=math.op("reg")
#let im=math.op("im")
#let att(t)=emph[t]

#let bsdlink=starref+"The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf"
#let Hdg=math.upright("Hdg")
#let Sha=math.upright("Ш")

#let Sel=math.op("Sel")

#let Res=math.op("Res")
#let Tate=math.op("T")
#let cesh="https://www.math.uni-bonn.de/people/kestutis/selmer-growth.pdf#page=17"
#let psha="https://math.mit.edu/~poonen/papers/sha.pdf#page=2"
#let visible="https://wstein.org/papers/visibility_of_sha/jnt_version.pdf#page=2"
#let cor=math.op("cor")

#let Aut=math.op("Aut")

#let Coind=math.op("Coind")
#let rmg="https://arxiv.org/pdf/2103.08530#page=40"
#tag[01   /   RESEARCH DRAFT   ·   FOR INDEPENDENT REVIEW]
#v(7pt)
#text(size:23pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Realizing Selmer conditions by isogenies]
#v(6pt)
#tops[Simultaneous torsion representatives and a K3 application]
#v(8pt)
#set text(size:12.95pt)
Let $F$ be a number field and $M$ a finite discrete $G_F$-module of exponent $m$. For each place $v$ choose a subgroup $L_v subset H^1 (F_v,M)$, equal to the unramified subgroup for almost all $v$. Write $L=(L_v)_v$ and $M^D=Hom(M,mu_m)$. Let $L^perp$ denote the local orthogonal complements for $M^D$ under Tate duality.

#note[*Theorem A.* There is an isogeny $f:A→B$ over $F$ with kernel identified with $M$ whose local Kummer images are exactly $L_v$ at every place. We may arrange simultaneously that
$ Sel_L (F,M) = partial_f (B(F)[m]), $
$ Sel_(L^perp) (F,M^D) = partial_(f^∨) (A^∨(F)[m]). $
Both varieties are $F$-isogenous to a product of Weil restrictions of powers of the single elliptic curve $E:y^2=x^3-x$. In particular they are geometrically isogenous to a power of $E$.]

As a consequence the isogeny and its dual induce isomorphisms on the Mordell–Weil groups modulo torsion and on the Tate–Shafarevich groups, without any finiteness hypothesis on the latter. Almost all places in the input means all except a finite set, with no restriction on the exceptional subgroups. The dimensions of the constructed varieties are unrestricted.

#small[The geometric isogeny class is deliberately simple. The arithmetic information enters through the fields of restriction of scalars and the finite subgroups used in taking quotients. Theorem A is a finite-module statement. It provides no common dimension or single isogeny for an infinite tower.]

#pagebreak()

#head[02   /   APPLICATION][A torsion ratio for the K3 obstruction]
#set text(size:12.89pt)
Let $X$ be any smooth projective K3 surface over $F$, $Xb=X_(overline(F))$, and take any prime $p$. Put
$ cA=Bra(Xb)[p^infinity], quad W=T_p cA, quad D_p=H_f^1 (F,cA). $
The local conditions are images of the Bloch–Kato finite subgroups for $W[1\/p]$. No monodromy assumption, lower bound on $p$ or restriction on the geometric Picard number will be made.

#note[*Theorem B.* For each $n≥1$ one can choose an isogeny $f_n:A_n→B_n$ as in Theorem A, with kernel $cA[p^n]$, for which
$ abs(D_p [p^n]) = frac(abs(B_n (F)_tor),abs(A_n (F)_tor)). $
This includes the correction from geometric Brauer invariants for this discrete Selmer group. A version with just the forward torsion representatives can be constructed without first determining the global Selmer subgroup.]

Write $q_n$ for this positive integer and $q_0=1$. Finiteness of $D_p$ is equivalent to $q_n=q_(n-1)$ at some single level $n≥1$. When equality first occurs, the common value is $abs(D_p)$. We give the proof and a formula for the corank in §15.

#sub[Scope]
The isogenies can have different dimensions at every level. Even complete knowledge of the common analytic rank and leading term of a pair gives no separate value of the displayed torsion ratio by the argument here. Section 16 explains this cancellation. The global problem is to prove that consecutive values agree, or to bound the ratios independently of the level. This note supplies neither such a bound nor a K3 special-value theorem.

#small[The groups $D_p$ are formed from the geometric Brauer module. They are distinct from the absolute Brauer group of $X$ and from the invariants in the geometric Brauer group.]

#pagebreak()

#head[03   /   PRELIMINARIES][Kummer images as kernels]
#set text(size:12.72pt)
We identify finite Galois modules with finite étale group schemes in characteristic zero. Cohomology is continuous. Let $T$ be a finite set containing the archimedean places, all places over $2m$, the ramification of $M$ and all places at which $L_v$ differs from the unramified group. At a new place added to $T$ retain the given local condition unless a new module is being defined. The global group
$ Sel_L (F,M)=kerop(H^1 (F,M)→product_v H^1 (F_v,M)\/L_v) $
is finite by Hermite–Minkowski. Indeed the classes factor through extensions of bounded degree unramified off $T$, using the combined action and cocycle into the finite affine group. All assertions are trivial for the zero module.

For any embedding $j:M↪A$ into an abelian variety use the quotient isogeny $A→A\/j(M)$. Its Kummer image over any field $K$ over $F$ is
$ K_j (K)=kerop(H^1 (K,M)→H^1 (K,A)). $
This implies three useful rules.

+ Diagonal embeddings into products take intersections of Kummer images.
+ Restricting an embedding $N↪A$ along an injection $M↪N$ takes the inverse image in cohomology.
+ For a finite extension $K\/F$, an injection of $M|_(G_K)$ into $A\/K$ gives an injection into $Res_(K\/F) A$ by adjunction. Locally the condition is that the class restrict into the indicated images at every place above $v$, by Shapiro’s lemma. The same assertion holds globally with restriction to $K$.

For clarity, $A\/K$ in the last rule denotes a variety over $K$. Geometrically the restricted product has one factor per embedding. A test on one such factor already proves injectivity of the diagonal morphism.

#pagebreak()

#head[04   /   LOCAL INPUTS][Duality, good reduction and approximation]
#set text(size:12.71pt)
For any isogeny the dual kernel is the Cartier dual of the kernel. Local Kummer images are exact annihilators under Tate duality, including the real places. See #link(cesh)[Česnavičius, Appendix B, Proposition B.1]. At a finite place where $m$ is invertible and $M$ unramified the unramified conditions on $M$ and $M^D$ are exact annihilators. Indeed the cup vanishes by the cohomological dimension of the residue field, and the orders multiply to $abs(H^1 (F_v,M))$ by the local Euler characteristic formula and duality.

At a place of good reduction of $E$ away from $m$ the Kummer image for multiplication by $m$ on every power of $E$ is the full unramified subgroup. The isogeny extends over the integers as a finite étale map, giving one inclusion. The reverse follows from Lang’s theorem for the connected special fiber and smooth lifting. These facts persist after any finite local extension.

#sub[Prescribing several completions]
Over any number field, at a finite list of places prescribe finite separable local algebras of a common dimension $a$. There exists a field extension of degree $a$ giving all of them. Choose separable monic defining polynomials with disjoint roots for repeated factors, and approximate their products. Use Krasner’s lemma and continuity of roots at finite places and constancy of the real signature off the discriminant. At a fresh finite prime impose Eisenstein to ensure irreducibility.

In particular one may require complete splitting at some places and containment of specified finite local extensions in every factor at the other places. Take a common multiple of the required degrees and repeat the factors. For a fixed finite module, finitely many local degree-one cohomology classes can be killed simultaneously after finite extension since every continuous cocycle factors through a finite quotient. Local degree-one groups themselves are finite.

#pagebreak()

#head[05   /   THE TWO EXTREMES][A pair of elliptic constructions]
#set text(size:12.68pt)
*Lemma.* Let $N$ be a finite module killed by $m$ and unramified off $T$ as in §3. There is an embedding with full Kummer image at $T$ and unramified image everywhere else. It can be chosen so that every class in $H^1 (G_(F,T),N)$ becomes zero in degree one on the ambient $m$-torsion. Here $G_(F,T)$ is the Galois group unramified off $T$.

Choose a finite Galois extension $F_0\/F$ unramified outside $T$ splitting $N$ and $E[m]$ and killing all the classes just specified. This is possible by §3 and good reduction of $E$ outside $2$. Over $F_0$ choose an extension $K_1$ such that every completion over $T$ kills every class restricted from $H^1 (F_v,N)$, using §4. Over $K_1$ embed the constant group $N$ in $E[m]^a$ for sufficiently large $a$ by the structure theorem for finite abelian groups. Adjunction gives an embedding
$ N ↪ (Res_(K_1\/F) E^a)[m]. $
At $T$ the Kummer image is full by construction.

Away from $T$, unramified classes restrict to unramified classes and hence belong to the Kummer image by §§3–4. Conversely, at a place unramified in $K_1\/F$, a class mapping into the Kummer image must become unramified in $E[m]^a$ after restriction. The inertia group is unchanged and acts trivially on the two coefficients. Thus the injection of coefficients gives an injection on inertia Hom groups. The original class is unramified.

#small[For the converse, the kernel on $H^1 (K_(1,w),E[m]^a)$ of passage to $H^1 (K_(1,w),E^a)$ is the multiplication Kummer group. This is where good reduction at all places outside $T$ is used.]

#pagebreak()

#head[06   /   THE TWO EXTREMES][Removing the extra ramification]
#set text(size:12.86pt)
Repeat the construction over the same $F_0$ to obtain $K_2$, demanding in addition complete splitting over $F_0$ at all places above the finitely many primes outside $T$ ramified in $K_1\/F$. Since $F_0\/F$ is unramified there, $K_2\/F$ is unramified there. Take the diagonal embedding into the two restrictions of scalars. The intersection rule now gives precisely the unramified condition at every place outside $T$.

For each global class in the lemma both restrictions are zero already on the finite modules. By Shapiro the class maps to zero in degree one on the ambient $m$-torsion, proving the final assertion. #endproof

#sub[The opposite condition]
Apply the lemma to $N^D$ and take the dual isogeny. Its kernel is $N$ and by §4 its Kummer image is zero at $T$ and precisely unramified at every remaining place. This will be used over several auxiliary number fields, each time with the same elliptic curve defined over the rationals. The dual of a Weil restriction of a power of $E$ is the corresponding restriction of the dual, by descent of the product polarization. Taking quotients by finite subgroups and taking duals preserve the required isogeny class.

#sub[Finite torsion witnesses]
If a class $c in H^1 (F,N)$ maps to zero in $H^1 (F,A[m])$ for an injection $N↪A[m]$, choose a geometric $m$-torsion point $a$ with $sigma a-a=c(sigma)$ after mapping coefficients. Its image in $A\/N$ is a rational $m$-torsion point with boundary $c$. The geometric lift need not be rational. This distinction will also matter for the dual isogeny.

#note[No restriction on the degree of $K_i\/F$ relative to $m$ is necessary. The argument tests inertia before any corestriction. At real places a complex completion is permitted when killing a class.]

#pagebreak()

#head[07   /   AN ARBITRARY SUBGROUP][Encoding one local condition]
#set text(size:12.77pt)
We now realize $L$ itself. Choose a finite Galois extension $C\/F$ splitting $M$ through which all cocycles of $H^1 (G_(F,T),M)$ used in §5 factor. Enlarge $C$ so that for each $v in T$ representatives of generators of $L_v$ factor through the corresponding decomposition group $H_v subset Gal(C\/F)$. To do this, choose a finite Galois extension locally through which both action and representatives factor, use §4 to prescribe completions and take a Galois closure globally. Fix a place above each $v$.

Let $T'$ include $T$ and all ramified places of $C\/F$. At $u in T'∖T$ keep $L_u=H^1_ur (F_u,M)$. No generators at these extra places need factor through $C$.

Fix $v in T$. In the notation $H=H_v$, let $x_1,…,x_r$ be the selected cocycles on $H$. Form a finite $H$-module $N_v$ with underlying group $M⊕(ZZ\/m)^r$ by
$ sigma(a,t)=(sigma a+sum_i t_i x_i (sigma),t). $
The cocycle law gives an action and the connecting classes of the standard basis are the $x_i$. Consequently
$ kerop(H^1 (F_v,M)→H^1 (F_v,N_v))=L_v. $
The same kernel calculation on $H$ gives the subgroup generated by the chosen classes there. In particular $N_v$ is still killed by $m$.

#sub[The distinguished completion]
Write $K_0=C^H$. At the place under the chosen one, its completion is $F_v$ since the decomposition group fixes $K_0$. Denote this place of $K_0$ by $w_0$. The $H$-module above defines a module over $K_0$ extending the indicated local action on $N_v$. At $w_0$ we recover exactly the local calculation.

#pagebreak()

#head[08   /   RESTRICTION OF SCALARS][Isolating one place without side effects]
#set text(size:12.60pt)
Choose an extension $K\/K_0$ with $w_0$ completely split. At every other place of $K_0$ above a place $u in T'$ require every completion to kill the restriction of $L_u$. This is possible by §4, using as many degree-one factors at $w_0$ as the common degree requires. In particular at the extra primes of $T'∖T$ we kill the whole unramified subgroup, even if it does not factor through the given local extension in $C$.

Over $K$ apply §6 to the restriction of $N_v$, obtaining an embedding in an abelian variety $A_v$ with zero condition over $T'$ and unramified condition elsewhere. This uses the fact that the action on $N_v$ factors through $Gal(C\/K_0)$ and remains unramified away from $T'$ after any base change. Compose the inclusion of $M$ with this embedding and use adjunction to obtain
$ j_v:M ↪ Res_(K\/F) A_v . $
At the distinguished place, every completion over $w_0$ imposes the same kernel $L_v$. All other completions above places of $T'$ admit the required classes by construction. Finally a class unramified at $u ∉ T'$ stays unramified after restriction and change of coefficients, even at a new ramified prime of $K\/F$.

#sub[An exact local realization]
Take the product of the $j_v$ for $v in T$, together with the full-at-$T$ embedding of §5 for $M$, using the diagonal map from $M$. At $T$ each prescribed subgroup is imposed by its own factor and allowed by all the others. Away from $T$ the last factor imposes precisely the unramified subgroup and all the others allow it. This proves the local assertion of Theorem A. Transitivity of Weil restriction and preservation of isogenies under finite separable restriction of scalars give the claimed isogeny class. #endproof

#pagebreak()

#head[09   /   GLOBAL CLASSES][The forward construction needs no generators]
#set text(size:12.70pt)
For the embedding $j:M→A$ of §8, we claim
$ Sel_L (F,M)=kerop(H^1 (F,M)→H^1 (F,A[m])). $
One inclusion follows from the local assertion. For the other take $x in Sel_L (F,M)$. On the full-at-$T$ factor of §5 this class dies in cohomology on the ambient $m$-torsion. For $j_v$ it suffices to see that $x$ restricts to zero with coefficients $N_v$ over $K_0$.

By §7 the restriction with these coefficients is inflated from $H^1 (H,N_v)$. On the distinguished completion it vanishes by the kernel calculation. Inflation from $H$ to the local Galois group is injective in degree one, as the action factors through $H$. Thus the class already vanishes over $K_0$. It also vanishes over $K$ and after the map to $A_v [m]$. Shapiro now proves the claim on all factors.

#sub[The exact finite quotient]
Writing $f:A→B=A\/M$, we obtain
#note[$ Sel_L (F,M) ≃ (A[m]\/M)(F) \/ f(A(F)[m]) . $]
Here $A[m]\/M$ is viewed inside $B[m]$. This follows from the cohomology sequence on the finite modules. In particular all classes have rational representatives with geometric $m$-torsion lifts.

This construction uses only the local data and a field splitting all classes unramified off $T$. The latter may be taken to contain the compositum of all Galois extensions unramified off $T$ with group order at most $abs(M) abs(Aut(M))$, in addition to splitting $E[m]$. This follows by using the affine group in §3. No list of the classes passing the local tests is required. The field can be very large.

#small[The two field choices serve different purposes. The common $F_0$ is unramified off $T$. The larger $C$ used to impose conditions at $T$ may ramify at more places.]

#pagebreak()

#head[10   /   BOTH DIRECTIONS][A lifting lemma for dual classes]
#set text(size:12.59pt)
To make the dual assertion simultaneous, choose cocycles $x_1,…,x_r$ generating $Sel_L (F,M)$ and $y_1,…,y_t$ generating $Sel_(L^perp) (F,M^D)$. In contrast with §9 we now use the global groups. Form the extension of §7 globally with these $x_i$,
$ 0 → M → U → R → 0, quad R=(ZZ\/m)^r. $
Its underlying group is $M⊕R$. Each $y_j$ lifts to a class $z_j in H^1 (F,U^D)$.

#sub[The obstruction]
Indeed dualizing gives an obstruction in
$ H^2 (F,R^D)=Bra(F)[m]^r. $
The coordinates are the cup products of $x_i$ and $y_j$ up to sign. Explicitly, in additive notation for the coefficient pairing, lift the cochain $y_j (sigma)$ by the character zero on the chosen copy of $R$. In the differential at $(sigma,tau)$ its evaluation on the $i$-th basis element is
$ -〈x_i (sigma),sigma y_j (tau)〉. $
This follows from $sigma x_i (sigma^(-1))=-x_i (sigma)$. The pairing here takes values in $mu_m$. The obstruction is locally zero everywhere by the defining orthogonality, hence zero globally by the Brauer–Hasse–Noether theorem. This proves the lift, including for even $m$. No vanishing of a degree-two group for a general coefficient is being used.

#sub[A compatible structure on U]
Take a finite set $T_1$ containing $T$, the ramification of $U$ and that of the chosen lifts. At $v in T_1$ put $P_v=im(L_v→H^1 (F_v,U))$. Elsewhere set $P_v=H^1_ur (F_v,U)$. Then
$ L_v=(H^1 (F_v,M)→H^1 (F_v,U))^(-1) (P_v), quad z_j in Sel_(P^perp) (F,U^D). $
The verification is on the next page.

#pagebreak()

#head[11   /   BOTH DIRECTIONS][Proof of Theorem A]
#set text(size:12.61pt)
At $T_1$, the local kernel for passage from $M$ to $U$ is generated by the localized $x_i$ and lies in $L_v$. Elsewhere the injection of unramified modules is injective on inertia Hom, giving the preimage assertion in §10. The orthogonality of $z_j$ follows by functoriality at $T_1$ and unramifiedness elsewhere. It matters that $P_v$ away from $T_1$ is the entire unramified subgroup.

Apply §9 to $U^D$ with conditions $P^perp$. We may use $m$ throughout since $U$ is killed by $m$. Denote the resulting isogeny by
$ g:C_0 → C_1=C_0\/U^D . $
For each $z_j$ there is a point of $C_1 (F)[m]$ with a geometric lift in $C_0 [m]$ realizing $z_j$. Identify $kerop g^∨$ with $U$ by the pairing for $g^∨$ so its dual identification recovers the given $U^D$. Its local images are $P$. Factor it as
$ A=C_1^∨ →^f B=A\/M →^h C_0^∨ . $
The local condition of $f$ is the preimage in §10, hence exactly $L$. Moreover $U\/M=R$ is a constant subgroup of $B[m]$. Its rational basis elements have boundaries $x_i$ for $f$, with geometric lifts in $U$.

#sub[The other side]
Dually $g=f^∨ h^∨$. Under this factorization the map on kernels from $U^D$ to $M^D$ is the natural restriction by Cartier duality. Sending the geometric lifts of the $z_j$ along $h^∨$ gives geometric $m$-torsion lifts for $f^∨$ of the same rational points of $C_1=A^∨$. Their boundaries are precisely the $y_j$. Thus both sets of generators are realized on one pair. All quotients and duals remain in the claimed isogeny class. #endproof

#note[In either direction every class has a rational torsion representative and a geometric torsion lift killed by $m$. This last property is stronger than generation by arbitrary rational points.]

#pagebreak()

#head[12   /   CONSEQUENCES][Mordell–Weil and Tate–Shafarevich groups]
#set text(size:12.77pt)
For the pair of Theorem A the isogeny induces a bijection between the free quotients of the Mordell–Weil groups. Indeed its kernel is finite, and its cokernel is generated by torsion representatives. A rational point mapping to torsion is torsion by composing with a complementary isogeny. Thus
$ abs(Sel_L (F,M))=abs(M^(G_F)) frac(abs(B(F)_tor),abs(A(F)_tor)). $
The same statements hold for the dual isogeny with $L^perp$ and $M^D$. These counting formulas use the full rational torsion subgroups. The formula in §9 uses a smaller subgroup with specified lifts instead.

#sub[No finiteness hypothesis on the obstruction groups]
The usual Kummer exact sequence shows that
$ Sha(A\/F) →^f Sha(B\/F), quad Sha(B^∨\/F) →^(f^∨) Sha(A^∨\/F) $
are both injective. Indeed the kernel in either case is the corresponding Selmer group modulo the rational point image.

Both maps are surjective on maximal divisible subgroups. The complementary isogeny in each case has composites multiplication by $m$ since the kernel is killed by $m$. Divisible subgroups map into divisible subgroups, and multiplication by $m$ on a divisible group is onto. Thus the maps on quotients by the maximal divisible subgroups are still injective.

At each prime the primary parts of the quotients are finite by finiteness of ordinary finite-level Selmer groups and the structure theorem for cofinitely generated primary groups. The #link(psha)[Cassels–Tate pairing] identifies their orders for each variety and its dual. The two injections thus give opposite inequalities between the same finite orders. Both maps on each primary quotient are bijective, proving surjectivity on the full groups. #endproof

#small[The injectivity in the forward direction alone already follows for §9. The order comparison uses the simultaneous conclusion of §11.]

#pagebreak()

#head[13   /   MULTIPLE CONDITIONS][A common source and compatible maps]
#set text(size:12.54pt)
For finitely many systems $L^i$ on the same $M$ one can keep the source fixed. Include, for example, every subgroup choice on a given finite set of places with fixed unramified conditions elsewhere. Index distinct systems by the partial order of inclusion. For each $i$ choose $M↪A_i$ as in Theorem A, with both sets of geometric torsion lifts.

Put $A=product_i A_i$. Embed $M$ in $A$ using the chosen embeddings on exactly the factors $j≥i$ and zero on the others. Call this embedding $u_i$ and set $B_i=A\/u_i (M)$. Intersection gives precisely $L^i$ at each place.

For a given class of $Sel_(L^i) (F,M)$ choose a single representative cocycle. It is admissible at every active factor. In each such factor choose a geometric $m$-torsion lift, correcting by an element of $M$ so that its differences agree with the specified cocycle pointwise. Use zero elsewhere. The resulting tuple gives a rational $m$-torsion representative in $B_i$. For the dual claim project to $A_i$ and pass to the quotient. The resulting diagram of isogenies induces the identity on kernels, so its dual transports the dual representatives for factor $i$ to those for the product. Their geometric lifts remain killed by $m$.

#sub[Change of condition]
If $i≤j$, projection onto the factors indexed by $k≥j$, extended by zero, carries $u_i$ to $u_j$. It induces a map $B_i→B_j$ and the resulting map on rational point quotients is precisely
$ Sel_(L^i) (F,M) ↪ Sel_(L^j) (F,M). $
Dually one obtains the reverse inclusion. For strict chains these maps compose as claimed since the active sets are nested. Use the identity for each identity arrow. There is no assertion that the same construction works with bounded dimension for infinitely many coefficient modules.

#pagebreak()

#head[14   /   THE K3 MODULE][The invariant correction cancels]
#set text(size:12.78pt)
Resume the notation of §2. Geometric Kummer theory for K3 surfaces gives divisibility of $cA$, with Tate module the quotient of $H^2_et (Xb,ZZ_p (1))$ by the geometric divisor lattice tensored with $ZZ_p$. Indeed the geometric degree-three group vanishes and the degree-two lattice is torsion free. The divisor lattice is saturated by the geometric Kummer injection modulo $p$. Write $M_n=cA[p^n]$. Define $L_(v,n)$ to be the inverse image of $H_f^1 (F_v,cA)$ under
$ H^1 (F_v,M_n)→H^1 (F_v,cA). $
At good places away from $p$ this is exactly the unramified subgroup. The image of the rational unramified group is the entire discrete unramified subgroup by right exactness of Frobenius coinvariants. In the other direction the coefficient injection induces an injection on inertia Hom groups. At all other places take the stated inverse image without alteration.

By #link(sz)[Skorobogatov–Zarhin, Theorem 1.2], $H=cA^(G_F)$ is finite. The sequence for multiplication by $p^n$ on $cA$ gives
$ 0 → H\/p^n H → Sel_(L_n) (F,M_n) → D_p [p^n] → 0 . $
Surjectivity holds precisely because each local condition is the inverse image. This argument includes the real places at two.

#sub[The exact ratio]
Take either §9 or Theorem A for $M_n,L_n$. By §12 the order of this Selmer group is the torsion ratio in Theorem B times $abs(M_n^(G_F))$. But
$ abs(M_n^(G_F))=abs(H[p^n])=abs(H\/p^n H) $
by finiteness of $H$. Cancellation proves the formula with no exclusion of the primes dividing the discriminant of the geometric divisor lattice. #endproof

One may take the $p$-primary parts of the full torsion subgroups in the ratio since the isogeny has $p$-power degree.

#pagebreak()

#head[15   /   A FINITE CHAIN][All lower levels on the same variety]
#set text(size:12.72pt)
Fix any top level $n$ and its embedding $M_n↪A_n$ from §14. Put $B_(n,k)=A_n\/M_k$ for $0≤k≤n$, using $M_0=0$. The local condition for the restricted kernel $M_k$ is the inverse image of $L_(v,n)$ and hence equals $L_(v,k)$. Every global class satisfying these local conditions maps into $Sel_(L_n) (F,M_n)$, so it dies in $H^1 (F,A_n [m])$ with $m=p^n$. No injectivity on global degree one is needed. By §6 it has a rational point representative killed by $p^n$. The count in §14 gives
$ q_k=frac(abs(B_(n,k) (F)_tor),abs(A_n (F)_tor)) quad (0≤k≤n). $
In fact §9 gives a second expression, with $V=A_n [p^n]$,
$ q_k=frac(abs((V\/M_k)^(G_F)),abs(V^(G_F))). $
Here $M_k^(G_F)$ cancels exactly as before. Only the forward conclusion is asserted for the lower levels. Every consecutive arrow of this chain has kernel isomorphic to $M_1$ via multiplication by $p^(k-1)$ on $M_k$.

#sub[Successive growth]
The group $D_p [p]$ is finite by §14 and finite ramification. The Pontryagin dual $D_p^∨$ is finitely generated over $ZZ_p$ by compact Nakayama. Write
$ D_p^∨ ≃ ZZ_p^d ⊕ ⨁_j ZZ_p\/p^(a_j), quad a_j>0. $
Then
$ log_p frac(q_k,q_(k-1))= d+abs({ j : a_j≥k }). $
These nonnegative integers decrease weakly to $d$. A single zero proves finiteness and supplies the order. Conversely finiteness gives a zero after the largest exponent. This proves Theorem B. #endproof

#note[On the chosen finite chain a zero means equality of the rational torsion orders at two consecutive varieties. The varieties for a higher top level can differ. The numbers $q_k$ do not depend on that choice. No bound on the necessary top level follows.]

#pagebreak()

#head[16   /   THE BSD COMPARISON][Which ratio does the analytic formula see?]
#set text(size:12.65pt)
Apply the simultaneous version of Theorem A at the top level. Abbreviate $A=A_n$, $B=B_n$. For $V$ an abelian variety let $t(V)=abs(V(F)_tor)$, let $c(V)$ be the product of its finite Tamagawa numbers, and put
$ q_n=t(B)\/t(A), quad q_n^"dual"=t(A^∨)\/t(B^∨). $
By §12 the two ratios are the appropriate Selmer orders divided by the orders of the invariant kernels. In the forward case the invariant correction cancels by §14.

Take the leading-coefficient statement of #link(bsdlink)[OpenAI, Theorem 1.1, equation (1.1)] as an external input for this comparison. Use that paper’s period $Omega_F$ and regulator defined by pairing the free groups of a variety and its dual. The two isogenous varieties have identical finite Euler products. Their regulators agree because $f$ and $f^∨$ are isomorphisms modulo torsion and the Poincaré height is functorial. Their Tate–Shafarevich groups agree by §12. Hence
#note[$ frac(q_n,q_n^"dual")=frac(Omega_F (B)c(B),Omega_F (A)c(A)). $]
Thus even on pairs with no change in these groups, comparing the two abelian leading terms keeps a second torsion ratio. Estimating the forward order requires further information. Neither a rank equality nor finiteness of each individual Tate–Shafarevich group bounds the growth in §15.

#sub[The original K3 question]
The expected K3 statement at $s=2$ concerns a pole of order $rk NS(Xb)^(G_F)$, with functional equation center $3\/2$. The arithmetic group studied here is one ingredient of its conjectural leading coefficient. The field and subgroup constructions do not produce a K3 regulator or identify that leading coefficient. Theorems A and B are independent of the analytic comparison on this page.

#pagebreak()

#head[17   /   A FINITE ALTERNATIVE][Computing the comparison by fixed groups]
#set text(size:12.56pt)
When only the order is wanted there is a direct finite-group construction. Fix $n$, put $M=M_n$, and take $T$ as in §3. Let $K=F(M)$ and let $C$ be the maximal abelian extension of $K$ of exponent dividing $p^n$ unramified outside the places above $T$. It is finite by class field theory, or by finiteness in §3 for the constant cyclic module over $K$. It is Galois over $F$ by maximality. Put $G=Gal(C\/F)$. All classes in $H^1 (G_(F,T),M)$ factor through $G$ since they restrict to homomorphisms over $K$.

For each $v in T$ let $H_v subset G$ be a decomposition group. Pull $L_(v,n)$ back under inflation to $H^1 (H_v,M)$ and make the module $N_v$ of §7 using generators of that inverse image. Embed $M$ diagonally by adjunction into
$ V=Coind_1^G (M|_1) ⊕ ⨁_(v in T) Coind_(H_v)^G N_v . $
Here the first component uses the identity on the underlying group. This $V$ is an auxiliary module, with no assertion that it is a Tate module reduction.

Inflation of the first summand is $Coind_(G_C)^(G_F) M$. By Shapiro the first component kills precisely the classes trivial over $C$. They are inflated from $G$, hence unramified off $T$. On these classes the other components test exactly the required restrictions by finite-group Shapiro and injectivity of inflation. Thus the kernel on degree one is the required Selmer group. Restricting to $M_k$ for $k≤n$ gives the same argument since $Hom(G_C,M_k)→Hom(G_C,M)$ is injective and the conditions are inverse images. Taking invariants and cancelling as in §14 proves
#note[$ q_k=abs((V\/M_k)^G)\/abs(V^G) quad (0≤k≤n). $]
This still requires class field data and the actual local finite conditions at exceptional places. It gives an alternative to constructing the abelian varieties.

#pagebreak()

#head[18   /   CONTEXT AND CHECKS][Related work and limits of the calculation]
#set text(size:12.62pt)
#sub[Background]
#link(visible)[Agashe and Stein, Visibility of Shafarevich–Tate Groups of Abelian Varieties, §1.3], use restriction of scalars to make a given degree-one class visible in an abelian variety. In §§5–9 the auxiliary fields are chosen to control local Kummer images at every place while making all classes in a prescribed Selmer group visible on finite torsion.

For the category of finite Galois modules with local conditions and its relation to isogenies, see #link(rmg)[Morgan and Smith, The Cassels–Tate pairing for finite Galois modules, §§1 and 6.1]. For the local orthogonality used throughout see #link(cesh)[Česnavičius, Appendix B]. For nondegeneracy after dividing by divisible subgroups see #link(psha)[Poonen and Stoll, §1]. For the invariant theorem in §14 see #link(sz)[Skorobogatov and Zarhin, Theorem 1.2]. These references supply background results. No claim of priority for the realization statements is made here.

#sub[Finite checks]
The accompanying Python script checks the connecting cocycles for cyclic actions, the sign in the dual obstruction and the fixed-group calculation on finite examples. It also tests the effect of the finite invariant correction and successive torsion ratios. None of the finite examples is presented as a computation of a K3 Selmer group.

#sub[What would advance the global question]
The finite chain in §15 reduces the desired vanishing of the corank to a repeated rational torsion order. Such a repetition must be proved for some chain of sufficient length. Neither the geometric isogeny class nor the prime-to-$p$ torsion gives that information. The construction makes the arithmetic dependence on the local subgroups and splitting fields explicit. A uniform control theorem for this dependence is still needed.