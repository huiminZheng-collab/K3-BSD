// Typst 0.15. Self-contained. Compile with typst compile K3-Genus.typ
#set document(title:"Cyclic descent for the transcendental representation of a K3 surface",author:"Research note",keywords:("K3 surfaces","Galois cohomology","Selmer groups","Poitou–Tate duality"))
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
 K3 surfaces #h(4pt) / #h(4pt) Selmer groups in cyclic extensions #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.9pt,fill:ink)
#set par(leading:0.81em,spacing:0.98em,justify:true)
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


#let ff=math.bb("F")
#let DD=math.cal("D")
#let KK=math.cal("K")
#let UU=math.cal("U")
#let BB=math.cal("B")
#let QQ=math.cal("Q")
#let NR=math.upright("ur")
#let Gal=math.op("Gal")
#let Fr=math.op("Fr")
#let Hom=math.op("Hom")
#let divi=math.upright("div")
#let rank=math.op("rank")
#let res=math.op("res")
#let cor=math.op("cor")
#let im=math.op("im")
#let br=math.op("Br")
#let ord=math.op("ord")
#let num=math.op("#")
#let length=math.op("length")
#let lead(t)=text(size:14pt,fill:secondary,t)
#let milne="https://www.jmilne.org/math/Books/ADTnot.pdf"

#let loc=math.op("loc")

#tag[01   /   RESEARCH DRAFT   •   PROOF FOR REVIEW]
#v(8pt)
#text(size:22pt,weight:"bold")[Cyclic descent for the transcendental \ representation of a K3 surface]
#v(6pt)
#lead[Fixed classes and direct summands in the finite Selmer quotient]
#v(10pt)
Let $X$ be a smooth projective K3 surface over a number field $K$. Put $d=22-rank NS(overline(X))$. Fix any prime $p$, including two. In $H^2_(Et) (overline(X),Z_p (2))$ take the orthogonal complement $U$ of the geometric divisor classes by cup product. Set $V=U ⊗ Q_p$ and $W=V\/U$. Write
$ KK(F)=ker(H^1 (F,W) -> product_w H^1 (F_w,W)) $
for the strict kernel over a finite extension $F\/K$. Write $DD(F)$ for either this kernel or the torsion Bloch–Kato Selmer group of $W$ defined on page 2.

#note[*Theorem A.* Fix $n=p^a$ with $a>=1$, an integer $r>=1$ and finitely many places to split. There are infinitely many cyclic extensions $L\/K$ of degree $n$ splitting those places and ramified at exactly $r$ good primes, totally at each. For $G=Gal(L\/K)$ restriction is injective on $DD(K)$, and simultaneously for both choices
$ DD(L)^G = res DD(K) ⊕ (Z\/n)^(d r) $
up to a choice of splitting. The new summand can be taken in $KK(L)^G$.

*Theorem B.* For the same extensions a subgroup of $KK(L)^G$ isomorphic to $(Z\/n)^(d(r-1))$ is a direct summand of $DD(L)$ and maps isomorphically onto a direct summand of the finite quotient $DD(L)\/DD(L)_divi$. One retraction works for both and kills the image of $UU(K)$ defined on page 2.]

Both results concern the original integral lattice. We impose no residual irreducibility, vanishing of rational Selmer groups, or triviality of global torsion. Page 11 gives an equivariant retraction. Page 12 bounds the remaining $p$-rank uniformly in $r$. Pages 13–15 identify the resulting finite term for the K3 Selmer complex and its dual.

#small[*Scope.* These are arithmetic statements about one factor in a proposed special-value formula. They do not establish a leading coefficient identity or a theorem about the full Brauer group of $X$.]

#pagebreak()

#head[02   /   COEFFICIENTS][A simultaneous statement for local conditions]
Let $U$ be any finite free $Z_p$-module of rank $d$ with continuous action of $Gamma=G_K$, and retain $V,W$ from page 1. Fix a finite set $S$ containing infinity, the places above $p$, all ramified places of $U$ and the places prescribed to split. Assume for $v ∉ S$ and $m>=1$ that
$ Fr_v^m-1 " is invertible on " V. $
We use arithmetic Frobenius. The assumption implies surjectivity on $W$ and finiteness of the kernel. In particular $A=W^Gamma$ is finite. At every $w$ over such a $v$ one has
$ H^1_NR (F_w,W)=W\/(Fr_w-1)W=0. $
Thus local triviality is equivalent to vanishing on inertia there.

#sub[The range of the theorem]
Let $UU(F)=H^1 (G_(F,S),W)$ where the quotient allows ramification only over $S$. Inflation identifies it with the classes unramified outside $S$. For extensions splitting $S$ take any subgroups of $H^1 (K_v,W)$ at $v in S$ and transport them to every place above $v$. Use these conditions on $UU(F)$ to define $DD(F)$. Transport is independent of a choice of lifts because the local inner action on cohomology is trivial. In particular
$ KK(F) ⊂ DD(F) ⊂ UU(F). $
For the Bloch–Kato choice use the image of $H^1_f (F_w,V)$ in $H^1 (F_w,W)$ at finite places and zero at infinity. Outside $S$ the image is zero by unramifiedness. For the K3 application, include the places of bad reduction in $S$. Smooth proper base change and purity give Frobenius eigenvalues on $V$ of complex absolute value $num k_v$ in our convention, as required.

#note[The same $L$ and the same subgroups work for every choice above. The upper group $UU(F)$ has finite $p$-torsion by the exact sequence of multiplication by $p$ and finiteness of $H^1 (G_(F,S),W[p])$. Its discrete subgroups are cofinitely generated over $Z_p$ by Pontryagin duality and Nakayama. Their quotients by maximal divisible subgroups are therefore finite.]

#pagebreak()

#head[03   /   GLOBAL DUALITY][Prescribing inertia at good primes]
Let $C$ be a finite $p$-primary module unramified outside $S$, killed by $b=p^h$. Write $C^D=Hom(C,mu_b)$ for its Cartier dual. Choose a finite Galois extension $E\/K$ unramified outside $S$ trivializing $C,mu_b$ and killing every class in $H^1 (G_(K,S),C^D)$. Such an extension exists by finiteness. Take the common kernel of the action and the restrictions of cocycles after trivializing the action, or use the associated finite semidirect products.

#note[*Inertia prescription.* Let $R$ be any finite set outside $S$ split completely in $E$. Choose embeddings and a generator $t_v$ of the pro-$p$ quotient of tame inertia at each $v in R$, lifted into inertia. Then
$ ker(H^1 (G_(K,S union R),C) -> product_(v in S) H^1 (K_v,C)) -> C^R, quad x mapsto (x(t_v))_v $
is onto. In particular one may prescribe a single ramified coordinate and keep all the other places outside $S$ unramified.]

#sub[Proof]
At a selected place the quotient by unramified cohomology is $C$ by evaluation on $t_v$. Indeed the residue group has $p$-cohomological dimension one and acts trivially on the indicated inertia homomorphisms since $num k_v equiv 1 mod b$. Unramified local groups for $C$ and $C^D$ annihilate one another exactly. Their cups vanish by dimension one, and the local groups have the required orders by local duality.

Apply #link(milne+"#page=65")[Milne, I.4.10(b)] for $S union R$. In the product of local degree-one groups the orthogonal complement of the global image is the dual global image. Allow adjustments by unramified classes at $R$, keeping zero at $S$. An obstruction would come from a dual global class unramified at $R$, hence in $H^1 (G_(K,S),C^D)$. It localizes to zero at $R$ by the splitting in $E$. This proves surjectivity. #endproof

#small[At real places the modified degree-one groups agree with ordinary degree one, also at two. At complex places they vanish. No full local class is prescribed at the new primes. Only its restriction to inertia is fixed.]

#pagebreak()

#head[04   /   THE CYCLIC EXTENSION][One module for all global invariants]
Let $e$ be the exponent of $A$ with $e=1$ if $A=0$. Put $N=n e$, $M=W[n]$. Choose generators $a_1,…,a_t$ of $A$ and choose $w_j in W[N]$ with $n w_j=a_j$. Introduce the finite $Gamma$-module
$ P={(y_1,…,y_t,k) in W[N]^t times Z\/N : n y_j=k a_j " for every " j}. $
Here the last coordinate is trivial as a representation. When $A=0$ take $t=0$ and $P=Z\/n$. The purpose of the last coordinate is to construct one extension in which all the remaining coordinates become useful simultaneously.

#sub[Choice of the auxiliary field]
Take a common $E$ as on page 3 for $P$ and $M$. Enlarge it, still unramified outside $S$, to trivialize $W[N]$ and $W[n^2]$ and to kill every class in $H^1 (G_(K,S),M)$. For the full conclusions include $W[e n q]$ with $q$ from page 8, and kill $H^1 (G_(K,S),W[p^b])$ for $1<=b<=a$ as on page 10. All requirements refer only to $K$ and are imposed in advance. Choose $r$ distinct places $R={v_1,…,v_r}$ outside $S$ split completely in $E$, with generators $t_i$ as on page 3. For Theorem B these places will be selected in order on page 7. No part of the proof of Theorem A needs that additional condition.

Apply the inertia prescription for $P$ with the same value $(w_1,…,w_t,1)$ at each $t_i$. Write the coordinates of a representing cocycle as $(h_1,…,h_t,k)$. Then $k$ is a continuous additive character to $Z\/N$, and $n h_j=k a_j$ as cochains. Set
$ chi=k mod n, quad H=ker chi, quad L=overline(K)^H, quad G=Gamma\/H. $
Since $chi(t_i)=1$, this cyclic extension has degree $n$ and is totally ramified at all $v_i$. It is unramified elsewhere and split at all of $S$.

#note[*The fixed module does not grow.* As $Gamma=I_(v_1) H$ and $I_(v_1)$ acts trivially on $W$, one has $W^H=A$. A class over $K$ restricting to zero over $L$ is inflated from $Hom(G,A)$. If it belongs to $DD(K)$ it vanishes on $I_(v_1)$, hence is zero. This gives the asserted injectivity.]

#pagebreak()

#head[05   /   DESCENT][Reading the obstruction on inertia]
Normalize $chi$ by page 4 and let $[g] in {0,…,n-1}$ be its integer representative. Put
$ C(g,g')=([g]+[g']-[g g'])\/n. $
For any class in $H^1 (H,W)^G$ one can choose a continuous cochain $f:Gamma -> W$ representing it on $H$, with
$ d f(g,g')=g f(g')-f(g g')+f(g)=C(g,g') b, quad b in A. $

#sub[Why this choice exists]
Represent the class by $z$ on $H$. For each coset representative $s$ choose $f(s)$ with $s z(s^(-1) h s)-z(h)=(h-1) f(s)$ by invariance, taking $f(1)=0$. Define $f(h s)=z(h)+h f(s)$. Then $d f$ vanishes whenever one argument is in $H$. The cocycle identity for $d f$ makes it constant on cosets in both entries with values in $A$. Every class in $H^2 (G,A)=A\/n A$ is represented by the displayed carry cocycle. Change $f$ by an inflated cochain to reach this form.

#sub[The value of the cochain]
For a class in $DD(L)^G$, the restriction of $f$ to $I_(v_i) ∩ H$ is zero, since inertia acts trivially and the class is locally zero. Thus $f(t_i^n)=0$ and $n f(t_i)=b$. Define
$ QQ={(u_i) in W^r : n u_i=b " for a common " b in A} \/ Delta A, $
where $Delta A$ is diagonal. Evaluation on the $t_i$ defines a homomorphism $DD(L)^G -> QQ$. Indeed two choices differ on $H$ by a coboundary. Subtract that global coboundary, which is zero on inertia. The remaining difference vanishes on $H$, and its differential vanishes with one input in $H$. Hence it factors through $G$ with values in $A$ and changes the tuple by a diagonal element.

#note[Subtract the first coordinate from the others and retain the first modulo $A$. This identifies $QQ$ with $M^(r-1) ⊕ (W\/A)[n]$. The latter torsion factor is free of rank $d$ over $Z\/n$, since the preimage of $A$ in $V$ is another full lattice.]

#pagebreak()

#head[06   /   EXACTNESS][Realizing every tuple at its actual exponent]
The kernel of the evaluation map is $res DD(K)$. One inclusion follows by taking a global cocycle unramified at $R$. Conversely, if all $f(t_i)=b_0$ for the same $b_0 in A$, then $b=n b_0$. Subtracting $[g] b_0$ from $f(g)$ gives a cocycle. At $v_i$ it vanishes on $I_(v_i) ∩ H$ and on $t_i$, hence on all inertia. Outside $S union R$ inertia is already in $H$. At $S$ the decomposition groups lie in $H$ and the chosen conditions are unchanged. This proves the kernel assertion.

#sub[Ordinary cocycles]
All tuples in $M^r$ are realized by the prescription on page 3 for $M$. Map the resulting cocycles to $W$ and restrict to $H$. At a ramified place, inertia in $H$ is killed since the homomorphism on pro-$p$ tame inertia has exponent dividing $n$ and the inertia index is $n$. The restricted classes are therefore in $(KK(L)^G)[n]$ by page 2.

#sub[The remaining tuples]
There is a section of sets $Z\/n -> Z\/N$ given by least representatives. In $Z\/e$ put $q(g)=(k(g)-[g])\/n$. This is well defined, with $d q=-C mod e$. The cochains
$ f_j (g)=h_j (g)-q(g) a_j $
satisfy $d f_j=C a_j$, $n f_j (g)=[g] a_j$ and $f_j (t_i)=w_j$. On $H$ these are invariant cohomology classes killed by $n$. Invariance follows from $d f_j$ vanishing on mixed pairs. At $S$ the character $k$ is zero and $h_j$ is a local coboundary. At $v_i$ an inertia element in $H$ has tame coordinate divisible by $n$, so the two terms cancel by $n w_j=a_j$. Elsewhere they vanish on inertia. These classes too lie in $(KK(L)^G)[n]$.

#note[Subtract combinations of the constant tuples $(w_j)_i$ to reduce any tuple to $M^r$. Hence evaluation is onto even from $(KK(L)^G)[n]$. Lift a basis of the free $Z\/n$-module $QQ$ there. This gives one splitting valid for every $DD$, proving Theorem A. #endproof]

#pagebreak()

#head[07   /   CHOICE OF PRIMES][Reading earlier inertia as later Frobenius]
Fix a $Z\/n$-basis $e_1,…,e_d$ of $M$. Start with any $v_1 ∉ S$ split in $E$. Once $v_i$ has been chosen, for $i<r$ use page 3 with the singleton $ {v_i} $ to obtain
$ x_(i j) in H^1 (G_(K,S union {v_i}),M), quad x_(i j) (t_i)=e_j, quad loc_S x_(i j)=0 $
for every $j$. Here $loc_S$ denotes simultaneous localization at $S$.

#sub[The recursion]
Take a finite Galois extension $E_i$ containing $E$ through which all cocycles $x_(k j)$ with $k<=i$ factor. Use the homomorphisms to the semidirect product of $M$ with its finite action group. The image of $t_i$ in $Gal(E_i\/K)$ is trivial on $E$. By Chebotarev choose a fresh $v_(i+1)$ outside $S$, unramified in $E_i$, with this Frobenius conjugacy class. Choose a place above it giving this element itself. Then $v_(i+1)$ splits completely in $E$, and
$ x_(k j) (Fr_(v_(i+1)))=cases(e_j & k=i,0 & k<i). $
The earlier cocycles are unramified at $v_i$ when $k<i$. All readings are independent of coboundaries since the local actions on $M$ are trivial. This constructs $R$. Only now choose the cocycle for $P$ on page 4 and form $L$. Infinitely many distinct ramification sets are possible.

#note[*Candidate subgroup.* Map the $d(r-1)$ classes to $W$ and restrict them to $H$. By page 6 their images belong to $(KK(L)^G)[n]$. Their inertia tuples have last coordinate zero, so their classes are independent in $QQ$. The next page proves the stronger independence modulo $n UU(L)$. This distinction is essential when passing from fixed classes to the finite quotient of the full group.]

#small[For $r=1$ no $x_(i j)$ are required. Theorem B then asserts only the existence of the zero summand. Theorem A still has all $d$ new factors of order $n$.]

#pagebreak()

#head[08   /   CORESTRICTION][Detecting divisibility modulo old classes]
In choosing $E$ on page 4 impose one more condition. Take a power $q$ of $p$ divisible by $n$ and killing $UU(K)\/UU(K)_divi$. Require $E$ to trivialize $W[n q]$ as well. This still precedes the choice of primes.

Let $x$ be a $Z\/n$-combination of the $x_(i j)$. Suppose its restriction in $W$ is $n beta+res z$ for $beta in UU(L)$ and $z in UU(K)$. Absorb the divisible part of $z$ into $n beta$ so $q z=0$. Then $n q beta=0$. Lift $z,beta$ to $Z_0 in H^1 (K,W[q])$ and $Y in H^1 (L,W[n q])$. The lifts are unramified outside $S$ since the inclusion into $W$ is injective on inertia homomorphisms there.

View $x$ in $W[q]$. In $H^1 (L,W[q])$ we have
$ n Y=res (x-Z_0)+delta_(q,L) (b), quad b in W^H=A, $
where $delta$ is the boundary for multiplication by $q$ on $W$. Replacing $Z_0$ by $Z'=Z_0-delta_(q,K) (b)$ absorbs the boundary. The correction is unramified outside $S$. Consequently
$ n (cor Y+Z')=n x=0 quad "in" H^1 (K,W[q]) $
with $Z'$ included in $W[n q]$ before multiplication. By exactness $cor Y+Z'$ comes from some $alpha in H^1 (K,M)$.

The corestriction is unramified outside $S$ even at the ramified places. The double coset formula restricts to inertia through intersections on which conjugates of $Y$ vanish. By injectivity on inertia again, $alpha in H^1 (G_(K,S),M)$, so it localizes to zero at $R$ by the choice of $E$.

#note[*Test.* Suppose $x$ is unramified at $v in R$. Let $w$ be the unique place above it. The action on $W[n q]$ is trivial locally. An unramified homomorphism upstairs extends downstairs with the same Frobenius value since residue degree is one. Hence $cor res=n$ gives
$ 0=(cor Y+Z')(Fr_v)=n Y(Fr_w)+Z'(Fr_v)=x(Fr_v). $
The last equality uses $n Y=res(x-Z')$ and the common residue field.]

#pagebreak()

#head[09   /   THE FINITE QUOTIENT][Actual direct factors and an integral bound]
At $v_r$ all terms of $x$ are unramified. Pages 7–8 force its last block of coefficients to be zero. At $v_(r-1)$ the remaining terms are now unramified and the same argument kills the preceding block. Descending to $v_2$ gives $x=0$ coefficient by coefficient. Thus the indicated subgroup $B$ maps injectively into $UU(L)\/(n UU(L)+res UU(K))$.

#sub[Splitting]
The ring $Z\/p^a$ is self-injective. A homomorphism out of $(p^j)$ sends $p^j$ to a multiple of $p^j$ and therefore extends to the ring. By the ideal criterion and finite direct sums the free $Z\/n$-module $B$ is injective. Retract $UU(L)\/(n UU(L)+res UU(K))$ onto the image of $B$ and compose with reduction. This retraction of $UU(L)$ restricts to every $DD(L)$ and kills every divisible subgroup as well as every class from $UU(K)$. This proves Theorem B. #endproof

Even for a divisible group, taking invariants under a finite group can produce torsion of bounded exponent. For example the involution acting by negation on $Q_2\/Z_2$ has two fixed points. The corestriction argument rules out this source for the classes in $B$.

#note[*Unconditional consequence.* Write $D_F=DD(F)\/DD(F)_divi$. Then
$ length_(Z_p) (D_L\/im(D_K -> D_L)) >= a d(r-1). $
For K3 surfaces the right side is $a (22-rank NS(overline(X)))(r-1)$. Moreover at least $d(r-1)$ elementary divisors of $D_L$ have order exactly $p^a$. The induced restriction $D_K -> D_L$ has kernel killed by $n$, since corestriction preserves the local conditions by splitting at $S$ and page 8 elsewhere. Thus $length D_L >= a d(r-1) + length(n D_K)$.]

#sub[The fixed group and the full group]
In Theorem A the index of restriction into the fixed group is exactly $n^(d r)$. Killing the maximal divisible subgroup of the fixed group preserves the new summand. Taking invariants after dividing the full group by its divisible subgroup is a different operation. Theorem B gives information in that order too. It makes no claim of an exact size for $D_L$.

#pagebreak()

#head[10   /   INTERMEDIATE FIELDS][All steps of the cyclic tower]
Write $L_b$ for the intermediate field of degree $m=p^b$ over $K$ with $1<=b<=a$. The preceding statements hold simultaneously for $L_b$, with $m$ in place of $n$. We verify this without choosing a fresh extension. In the fixed-class quotient the description can be made compatible with restriction.

#sub[The fixed classes]
Use $k mod m$ as the quotient character, with $k$ as on page 4. Reduce $k$ modulo $m e$ in the auxiliary module and use $(n\/m) h_j$ for its other coordinates. Multiplication by $m$ gives $k a_j$. The inertia values are $(n\/m) w_j$. This supplies all constant tuples needed on page 6. For the ordinary tuples any values in $W[m]^r$ are provided by the original prescription for $M$ followed by multiplication by $n\/m$, since $M -> W[m]$ is onto in these coordinates.

If a cochain for degree $m$ has differential the carry times $b_0 in A$, its pullback to degree $n$ differs from a normalized cochain by an inflated $A$-valued cochain. Explicitly add $floor([g]\/m) b_0$, using the degree-$n$ representative. The differential of this correction is $(n\/m)$ times the degree-$n$ carry minus the degree-$m$ carry, multiplied by $b_0$. Since $[t_i]=1<m$, the values of the cochain on the selected generators do not change. Thus restriction on the fixed-class quotients is inclusion of the corresponding torsion layers of
$ W^(r-1) ⊕ (W\/A). $

#sub[The finite direct factors]
Use $(n\/m)x_(i j)$ on page 7. The images of these cocycles have the same triangular readings with the corresponding basis of $W[m]$. The test on page 8 requires vanishing of $H^1 (G_(K,S),W[m])$ on restriction to $E$. For this purpose include those finitely many groups in the original choice of $E$ for all $b$. The same $q$ works. The selected subgroups then restrict to the $m$-torsion in the subgroup at the top.

#small[Pages 11 and 16 show how to choose compatible retractions on the whole tower. The splittings over the original field must be distinguished from relative splittings between intermediate fields.]

#pagebreak()

#head[11   /   EQUIVARIANCE][A retraction through coinvariants]
We strengthen Theorem B. Enlarge $E$ once more before choosing the primes so that it trivializes $W[e n q]$, with $q$ as on page 8. Let $sigma$ generate $G$. Then the same subgroup $B$ injects into
$ UU(L)\/((sigma-1) UU(L)+res UU(K)). $
This quotient has trivial action and is killed by $n$. Indeed the group norm differs from $n$ by a multiple of $sigma-1$, and the norm is restriction after corestriction. The latter preserves unramifiedness by page 8. The splitting argument of page 9 now gives a $G$-equivariant retraction, zero on the image of $UU(K)$.

#sub[Proof of the stronger injection]
Let $c=res x in B$ satisfy $c=(sigma-1) beta+res z$ for $beta in UU(L)$ and $z in UU(K)$. Taking norms gives $n res z=0$, hence $n z=0$ by page 4. The class $u=c-res z$ is fixed and killed by $n$. Thus $sigma^j beta=beta+j u$ and
$ res cor beta=n beta+binom(n,2) u. $
We may subtract from $beta$ the restriction of a divisible class to arrange $q cor beta=0$. In fact $cor beta$ is a sum of a divisible element and a class killed by $q$, and the former is an $n$-multiple inside the divisible subgroup. The displayed equation gives $n q beta=0$, without dividing by two.

Lift $beta$ to $Y$ with coefficients $W[n q]$ and $z$ to $Z_0$ with coefficients $M$. Both lifts are unramified outside $S$. In the larger coefficients,
$ (sigma-1)Y=res (x-Z_0)+delta_(n q,L) (b), quad b in A. $
At $v in R$ the boundary is zero locally by the enlarged splitting condition. The class $Z_0$ is locally zero by page 4. The left side is locally zero as well. A lift of $sigma$ in inertia acts trivially on the coefficients and on the unramified quotient of the local subgroup, where $Y$ is read. Thus $res x$ is locally zero over $v$, so $x(Fr_v)=0$ whenever $x$ is unramified there. The same descending elimination proves the injection. #endproof

#pagebreak()

#head[12   /   UNIFORM BOUNDS][The size of the complement at every level]
Write $s_j (F)=length_(Z_p) DD(F)[p^j]$. For the same extensions and all $j>=1$,
$ 0 <= s_j (L)-min(j,a) d(r-1) <= j (n s_1 (K)+(n-1)d). $
In particular for fixed $n$ the corank over $L$ is bounded independently of the number of ramified places. The finite quotient has $p$-rank $d(r-1)+O(1)$, with the same uniformity. There is no error term in the calculation of the fixed part in Theorem A.

#sub[Proof]
Use page 11 to write $DD(L)=B ⊕ J$ as $G$-modules. The group $B$ is fixed. Theorem A at each finite level gives
$ length_(Z_p) (J[p^j]^G) = s_j (K)+d min(j,a). $
On $J[p]$, the operator $sigma-1$ has $n$-th power zero, since $n$ is a power of $p$. Every Jordan block has length at most $n$, and the number of blocks is $s_1 (K)+d$. The number of blocks of size $n$ is the rank of $(sigma-1)^(n-1)$, the norm in characteristic $p$. It is at most $s_1 (K)$ by corestriction on $DD$ and page 9. Hence $dim_(ff_p) J[p] <= n s_1 (K)+(n-1)d$. For $j>1$ the successive quotients $J[p^j]\/J[p^(j-1)]$ inject into $J[p]$ by multiplication by $p^(j-1)$. This proves the estimate. #endproof

#note[*A finite-level prediction for arithmetic computations.* For each $j>=1$, take the difference $s_j (L)-s_(j-1) (L)$ with $s_0=0$. It is the number of cyclic factors of order at least $p^j$ in the reduced group, plus the corank. Its difference from $d(r-1)$ for $j<=a$, or from zero for $j>a$, lies between zero and $n s_1 (K)+(n-1)d$. This estimate requires no bound on regulators.]

This argument bounds the number of remaining factors. It does not give a uniform bound on their exponents. For instance, a nontrivial cyclotomic lattice modulo growing powers of $p$ can have a fixed group of order $p$ throughout. Controlling such elementary divisors is a separate issue in an exact value formula.

#pagebreak()

#head[13   /   THE SELMER COMPLEX][The finite factor in degree two]
We specialize to the Bloch–Kato choice of $DD$. For a field $F$ under consideration take the saturated inverse image $L_w$ of $H^1_f (F_w,V)$ in $H^1 (F_w,U)$ for $w$ over $S$. At infinity take all of degree one. Let $C_w$ be the fibre of the map from ordinary local cochains with canonical truncation $tau_(<=1)$ to $(H^1 (F_w,U)\/L_w)[-1]$. Let $C_f$ be the fibre of
$ R Gamma(G_(F,S),U) ⊕ ⨁_w C_w -> ⨁_w R Gamma(F_w,U) $
by restriction minus inclusion. Write $P_F=H^1 (C_f)$ and $Y_F=H^2 (C_f)$. These are finitely generated by global and local finiteness. All cochains here use continuous cohomology.

#note[*Proposition.* There is a natural exact sequence
$ 0 -> P_F ⊗ Q_p\/Z_p -> DD(F) -> (Y_F)_"tors" -> 0. $
Thus the finite reduced group $D_F$ of page 9 is canonically $(Y_F)_"tors"$, compatibly with the action of the Galois group.]

#sub[Proof by derived reduction]
Tensor the fibre sequence with $Z\/p^j$ in the derived sense. Locally the reduced inclusion is an isomorphism on degree zero since $L_w [p^j]=H^1(F_w,U)[p^j]$. It is injective on degree one with image $L_w\/p^j$ by saturation and the vanishing of $H^2 (C_w)$. Hence degree one of the reduced fibre consists of global classes with coefficients $U\/p^j$ satisfying those local conditions. The coefficient sequence gives outer terms $P_F\/p^j$ and $Y_F [p^j]$.

Take the filtered colimit with coefficient maps multiplication by $p$ on $U\/p^j$, identified with inclusions $W[p^j] -> W[p^(j+1)]$. These maps induce multiplication by $p$ on $P_F\/p^j$ and inclusion on $Y_F [p^j]$. The local images are exactly the images from the rational finite subspaces since $L_w$ spans those subspaces. At infinity the integral degree-one groups are finite, hence give zero in the limit. The global term is therefore $DD(F)$. The left term is divisible and the right finite. #endproof

#pagebreak()

#head[14   /   THE DUAL COEFFICIENT][The geometric Brauer group in the formula]
For a K3 surface put $U'=Hom(U,Z_p (1))$, $V'=U' ⊗ Q_p$ and $W'=V'\/U'$. The pairing on second cohomology is unimodular. The geometric divisor lattice is primitive by the Kummer sequence and torsion-freeness of the Tate module of the geometric Brauer group. Its orthogonal complement is primitive too. Thus restriction to $U$ gives
$ U' ≃ H^2_(Et) (overline(X),Z_p (1))\/(NS(overline(X)) ⊗ Z_p), quad W' ≃ br(overline(X))[p^infinity]. $
Indeed $H^3_(Et) (overline(X),Z_p (1))=0$ for K3 surfaces. Hence the finite Kummer sequences identify $U'\/p^j$ with $br(overline(X))[p^j]$, compatibly with the transition maps. This uses the quotient lattice also at discriminant primes.

#sub[Duality in degree two]
Write $(-)^D$ for Pontryagin duality. Then
$ Y_F^D ≃ H^1_f (F,W'), quad ((Y_F)_"tors")^D ≃ H^1_f (F,W')\/H^1_f (F,W')_divi, $
using the image convention on the right. Indeed $Y_F$ is the cokernel of the map from $⨁_w L_w$ to compactly supported degree two for $U$. Its dual is the annihilator of these local conditions in $H^1 (G_(F,S),W')$ by Poitou–Tate. For compatibility of the connecting map with local duality see #link("https://arxiv.org/pdf/1104.1484#page=32")[Lim, Theorems 4.2.5–6]. At real places replacing ordinary cochains by Tate cochains in compact support leaves degree two unchanged since the two local theories agree in degrees one and two.

At finite places over $S$, local Tate duality identifies the annihilator of $L_w$ with the image of the orthogonal rational subspace. Indeed $L_w$ contains torsion and is saturated, so a character of the quotient lifts to a rational functional vanishing on its span. Apply #link("https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=22")[Bloch–Kato, Proposition 3.8]. At $w ∣ p$ the K3 representation is de Rham by smooth proper comparison and stability under subquotients. At infinity the annihilator of all of degree one is zero. Outside $S$ the rational unramified classes map onto the discrete unramified classes by right exactness of Frobenius coinvariants. This proves the first identification. Dualizing the free quotient of $Y_F$ gives the second.

#small[Thus the classes of Theorem B give equally many direct factors of order $n$ on the dual reduced side. The dual subgroup is obtained by dualizing a retraction. It is not asserted to consist of everywhere locally zero classes.]

#pagebreak()

#head[15   /   THE ARITHMETIC TERM][A growing factor with unchanged invariants]
For the K3 lattice let $b_F=length H^0 (F,W')$. This length is finite by #link("https://arxiv.org/pdf/math/0605351")[Skorobogatov–Zarhin]. It measures geometric Brauer invariants. Over the extensions constructed here,
$ (W')^(G_L)=(W')^(G_K) $
because inertia at one selected prime acts trivially on $W'$ and maps onto $G$. By page 14 the dual reduced Selmer group nevertheless has at least $d(r-1)$ factors of order $n$.

#note[*Exact contribution of the constructed summand.* Define
$ y_F=length (Y_F)_"tors", quad J_0=ker(D_L -> B) $
using the retraction on page 11 for the Bloch–Kato choice. Then
$ y_L-b_L=a d(r-1)+length J_0 - b_K, $
$ dim_(ff_p) J_0 [p] <= n s_1 (K)+(n-1)d. $
Indeed $D_L=B ⊕ J_0$ and $J_0$ is the reduced quotient of the complement on page 12. The $p$-rank of a reduced quotient is bounded by that of the whole cofinitely generated group, since divisible subgroups split abstractly.]

#sub[Determinant convention]
In the ordinary determinant a torsion group of length $h$ in degree two contributes $p^(-h) Z_p$ by a two-term resolution. In degrees one and three the sign reverses. Compact degree three is dual to $H^0 (F,W')$, since ordinary and Tate local cochains agree in degrees two and three. Higher degrees cancel by Milne I.4.10(c) and passage to limits. The local conditions end in degree one, so the same holds for $C_f$ in degrees at least three.

Degree zero vanishes by page 2. Since all local conditions on $U$ contain torsion, $(P_F)_"tors"=W^(G_F)$ by $0 -> U -> V -> W -> 0$. Thus $C_f$ is perfect over $Z_p$ and the torsion contribution to its inverse determinant, relative to the free cohomology lattices, is
$ p^(y_F-b_F-length W^(G_F)) Z_p. $
Both invariant terms are unchanged, so the exponent difference from $K$ to $L$ is exactly $y_L-y_K$. By page 9 this is at least $a d(r-1)-length D_K [n]$.

#small[This bound is for the torsion terms alone. The free lattices, real regulator, local comparisons and a global special-value identity are still required. No bound on the valuation of the analytic leading coefficient is asserted.]

#pagebreak()

#head[16   /   RELATIVE DESCENT][A compatible family and a nonsplit sequence]
Let $B_c$ denote the chosen subgroup in degree $N'=p^c$ on page 10. Fix the top retraction $rho_a$ from page 11. For $y in UU(L_c)$,
$ N' rho_a (res y)=rho_a (res_(L\/K) cor_(L_c\/K) y)=0 $
by equivariance, trivial action on $B_a$, and vanishing on restrictions from $UU(K)$. As $B_c$ maps isomorphically onto $B_a [N']$, this defines a retraction $rho_c$ by restriction to the top followed by the inverse on that image. These retractions commute with restriction by construction and with corestriction by the norm identity. They restrict to each $DD$ and descend to each reduced quotient.

#sub[Relative invariants]
For $0<=b<c<=a$ put $m=p^b$, $L_0=K$, $t=N'\/m$, $H'=Gal(L_c\/L_b)$. Then
$ 0 -> DD(L_b) -> DD(L_c)^(H') -> (Z\/t)^(d r) -> 0 $
is exact. Indeed apply the evaluation and kernel argument on pages 4–6 over $L_b$. The selected inertia generators are now $t_i^m$ and the fixed module is still $A$. No new prime selection is needed. The relative map on classes invariant over $K$ is multiplication by $m$ from $QQ_(N')$ to $QQ_t$, where subscripts denote the exponent in the definition on page 5. This follows from the carry formula restricted to multiples of $m$ and $f(t_i^m)=m f(t_i)$. Multiplication is onto by the coordinates on page 5, proving exactness.

#note[*Failure of splitting.* Assume $b>0$, $r>1$ and $d>0$. Take a basis element $z$ of $B_c$ supported in one of the first $r-1$ inertia coordinates. Its relative image has order $t$. Every lift of this image projects under $rho_c$ into $z+t B_c$ by compatibility with restriction. All these elements have order $N'>t$. A section would produce a lift killed by $t$. Thus the relative sequence cannot split, even as abelian groups.]

#pagebreak()

#head[17   /   LITERATURE][Relation to earlier growth theorems]
#sub[Global duality and Selmer conditions]
For the global orthogonality on page 3 see J. S. Milne, #link(milne+"#page=64")[_Arithmetic Duality Theorems_, second edition, I.4.9–10], especially Theorem 4.10(b) in degree one. For the compact support triangle see M. F. Lim, #link("https://arxiv.org/pdf/1104.1484#page=32")[_Poitou–Tate duality over extensions of global fields_, §4.2]. The local rational comparison uses S. Bloch and K. Kato, #link("https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf")[_L-functions and Tamagawa numbers of motives_, §3], in particular orthogonality of finite local conditions. For the geometric Brauer group see A. Skorobogatov and Y. Zarhin, #link("https://arxiv.org/abs/math/0605351")[_A finiteness theorem for the Brauer group of abelian varieties and K3 surfaces_].

#sub[Growth in finite extensions]
The method of relaxing local conditions and controlling the dual obstruction has close precedents. See K. Česnavičius, #link("https://arxiv.org/pdf/1408.1151")[_p-Selmer growth in extensions of degree p_, Theorems 4.2, 5.2 and 5.6]. For fine Selmer groups see D. Kundu, #link("https://kundudeb.github.io/JRMS_March21.pdf")[_Growth of p-fine Selmer groups and p-fine Shafarevich–Tate groups_]. For cyclic growth of Tate–Shafarevich groups of abelian varieties, including the fine version, see Y. Ouyang and J. Xie, #link("https://doi.org/10.1112/S0010437X22007734")[_The growth of Tate–Shafarevich groups in cyclic extensions_, Compositio Math. 158 (2022), 2014–2032].

For example, applying the argument to the Tate module of an abelian variety with the Kummer local images gives a finite reduced quotient equal to the $p$-primary Tate–Shafarevich group modulo its maximal divisible subgroup. This follows directly from the global Kummer sequence, since the global point term is divisible. Growth in that setting has an established literature.

#note[*Scope of the comparison.* We give the calculations for a general lattice under the Frobenius assumption on page 2. The features to compare are the exact fixed quotient with nonzero $A$, the number of ramified places, the equivariant summand of specified exponent and the relative descent sequence. We make no claim of priority. This draft has not undergone external peer review.]