// Typst 0.15. Self-contained. Compile with typst compile K3-Exponential.typ
#set document(title:"Integral Bloch–Kato exponentials over tamely ramified fields",author:"Research note",keywords:("K3 surfaces","Tamagawa numbers","Fontaine–Laffaille theory","ramification"))
#let ink=rgb("#192B40")
#let teal=rgb("#266650")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) Local Galois representations #h(1fr) Research draft
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Integral exponentials #h(1fr)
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

#let bl="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let df="https://arxiv.org/pdf/1508.06031"
#let ab="https://github.com/huiminZheng-collab/K3-BSD/blob/cf9b1fc8eb3c6ce0961c2512ba94f0570bbac6b1/K3-Abelian.pdf"
#let diag=math.op("diag")
#let gr=math.op("gr")
#let kerl=math.cal("L")
#let vv=math.op("v")
#let id=math.op("id")
#let rk=math.op("rk")
#let Dm=math.cal("M")
#let Frac=math.op("Frac")
#let nuu=math.nu
#let invt=math.op("inv")
#let infi=math.upright("inf")
#let torus=math.upright("tors")
#let Gm=math.cal("G")

#let GL=math.op("GL")

#tag[01   /   RESEARCH DRAFT   •   PROOF FOR REVIEW]
#v(8pt)
#text(size:21pt,weight:"bold")[Integral Bloch–Kato exponentials \ over tamely ramified fields]
#v(8pt)
#lead[A lattice formula for crystalline representations, with a K3 application]
#v(10pt)
Let $k\/Q_p$ be finite unramified and $K\/k$ totally ramified of degree $e>1$. Let $T$ be a crystalline lattice over $k$ with weights in $[0,m]$ in the convention that $Z_p (1)$ has weight one. Assume $m>=1$ and
$ p>(m+1)e. $
Write $V=T[1\/p]$. Let $D ⊂ D_cris (V^∨)$ be the Fontaine–Laffaille lattice corresponding to $T$, with filtration degrees $r_i in [0,m]$. Put $t=(Fil^1 D)^∨ [1\/p]$ and $I=ker(Tr_(K\/k):OO_K -> OO_k)$. Use the exponential with values in $H^1_f (K,V)$. A class is integral if it comes from $H^1 (K,T)$.

#note[*Theorem 1.* On $(I ⊗_(OO_k) t)$ the exponential is injective. The inverse image of integral cohomology is
$ I ⊗_(OO_k) kerl, quad kerl={x in (Fil^1 D)^∨ : x(Fil^s D) ⊂ p^(s-1) OO_k " for " 1<=s<=m}. $
In an adapted basis the positive degrees $r_i$ therefore carry factors $p^(r_i-1)$. No splitting of the Frobenius matrix along the filtration is assumed. The extension need not be Galois.]

#sub[K3 surfaces]
For the geometric transcendental lattice in $H^2 (2)$ of a K3 surface with good reduction, only filtration degree two contributes an index on this part. Its determinant exponent is $[k:Q_p](e-1)$, the valuation of the absolute discriminant. Page 13 gives the signs in the local special-value convention. The formula applies at ordinary and supersingular reduction alike.

#small[The method uses interpolation over a uniformizer tower and an obstruction to divisibility in its field of norms. This is a local result. No global regulator, leading coefficient or priority claim is part of the theorem.]

#pagebreak()

#head[02   /   CONVENTIONS][Crystalline lattices over the unramified field]
Write $k_0$ for the residue field, $O=OO_k=W(k_0)$ and $sigma$ for its Frobenius. Throughout the proof duals of filtered lattices are taken over $O$ and duals of Galois lattices over $Z_p$. Use #link("https://arxiv.org/pdf/1905.08018#page=4")[Gao, Definition 2.5 and Theorem 2.8(1)(b)], for the contravariant equivalence in the range $[0,p-2]$. In an adapted $O$-basis $d_1,…,d_b$ of $D$, the submodule $Fil^s D$ has basis the $d_i$ with $r_i>=s$. Strong divisibility is the assertion
$ phi d_i=p^(r_i) sum_l P_(i l) d_l, quad P in GL_b (O). $
In particular $P$ may mix all weights. The dual lattice has degrees $-r_i$.

#sub[Evaluation coordinates]
Write $A=A_cris$, $B=B_cris$ for Fontaine’s rings. We use
$ T=Hom_(Fil,phi) (D,A), quad
 V=Hom_(Fil,phi) (D[1\/p],B). $
These are the kernel descriptions in #link(bl+"#page=31")[Bloch–Kato, pp. 363–364 and Theorem 4.3] applied to the dual filtered module. On columns of evaluations on the $d_i$ put
$ Phi=P^(-1) diag(p^(-r_i)) phi, quad
 A_0=⨁_i Fil^(r_i) A. $
Thus $T$ is the kernel of $1-Phi$ on $A_0$. Under the rational comparison a column with $Phi H=H$ belongs to $B^(phi=1) ⊗ V$. Its filtration-zero condition is $H_i in Fil^(r_i) B_dR$ in each coordinate.

#note[*The exponential.* A tangent functional is represented by constant entries $x_i in K$ on the positive degrees. If a fixed column satisfies $H_i-x_i in Fil^(r_i) B_dR$ there and $H_i in B_dR^+$ elsewhere, its differences $g H-H$ for $g in G_K$ give the Bloch–Kato exponential up to a common sign. This is the boundary of the fundamental exact sequence after tensoring with $V$.]

All entries of $P$ and of $O$ in the computations are in the unramified coefficient subring of $A$. In particular the Frobenius on these entries is $sigma$.

#pagebreak()

#head[03   /   THE TRACE KERNEL][Separating the ramified directions]
First suppose $mu_e ⊂ k$. Choose a uniformizer $delta$ of $K$ with $delta^e=a$ a uniformizer of $k$. Indeed for any uniformizer the quotient of its $e$-th power by $p$ has a residue lift in $O^×$. Remove the remaining principal unit by taking an $e$-th root. The polynomial $X^e-a$ is Eisenstein, and
$ OO_K=⨁_(j=0)^(e-1) O delta^j, quad I=⨁_(j=1)^(e-1) O delta^j. $
Then $C=Gal(K\/k)$ is cyclic of order $e$. On $C$-modules write
$ q=1-e^(-1) sum_(g in C) g. $
It is an integral idempotent since $p ∤ e$. On $OO_K$ it projects onto $I$. The proof uses this whole summand together, even when the individual characters are not defined over $Q_p$.

#sub[What is automatic over the fraction field?]
By crystalline base change $D_cris (V|_(G_K))=D_cris (V)$ since $K\/k$ is totally ramified. This module has trivial $C$-action. The same holds for the local invariants of $V$ by the filtered comparison. In the #link(bl+"#page=22")[Bloch–Kato fundamental sequence]
$ 0 -> H^0 (K,V) -> D_cris -> D_cris ⊕ (K ⊗_k t) -> H^1_f (K,V) -> 0 $
the two crystalline terms therefore disappear upon applying $q$. Consequently the exponential identifies the trace kernel with $q H^1_f (K,V)$. This does not require invertibility of $1-phi$ over $k$.

#note[*Integral question.* In the coordinates of page 2 the predicted lattice consists of columns
$ x_i=p^(r_i-1) sum_(j=1)^(e-1) z_(i j) delta^j, quad z_(i j) in O, quad r_i>0. $
We will construct an integral cocycle for every such column. We will then show it is primitive in the free quotient whenever at least one $z_(i j)$ is a unit.]

Page 12 removes the roots of unity assumption by unramified descent.

#pagebreak()

#head[04   /   THE PERIOD RING][Reduction modulo the divided powers]
Choose $delta_0=delta$ and compatible roots $delta_(j+1)^p=delta_j$. Put $R=OO_(CC_p^flat)$, $r=underline(delta) in R$ and normalize its valuation $v$ by $v(r)=1$, so that the tilt element of $p$ has valuation $e$. In $A_infinity=W(R)$ write
$ u=[r], quad xi=u^e-a, quad J=p A+Fil^p A. $
Then $xi$ generates $ker theta$ in $A_infinity$, by primitivity since its reduction has valuation $e$. For $1<=s<=p$ one has
$ A ∩ Fil^s B_dR=Fil^s A, quad A\/Fil^s A=A_infinity\/(xi^s), quad A\/J=R\/(r^(e p)). $
Indeed in the divided power expansion of #link(brc+"#page=129")[Brinon–Conrad, §9.1], terms of index below $s$ have unit denominators. The remaining terms are in $Fil^s A$. A truncated element in $A_infinity$ mapping into $Fil^s B_dR$ is divisible there in $A_infinity$ by $xi^s$, by applying $theta$ and dividing successively. The quotients before reduction modulo $p$ are $p$-torsion free by their successive $OO_(CC_p)$ layers. In particular the filtrations used here are saturated.

#sub[Divided Frobenius in the quotient]
Since $phi xi in p A$ we have $phi(Fil^p A) ⊂ p^(p-1) A$, using $l-v_p (l!)>=p-1$ for $l>=p$. Moreover
$ phi xi\/p equiv c mod J, quad c=-overline(sigma(a)\/p) in k_0^×. $
Indeed in $(xi+a)^p\/p$ the last divided power is killed by $Fil^p$ and all other terms vanish modulo $p$.

#note[For $0<=s<=m$, if $x in Fil^s A$ reduces to $X$ modulo $J$, then $X$ is divisible by $r^(e s)$. The image of $p^(-s) phi x$ is
$ c^s r^(-e p s) X^p mod r^(e p). $
Use any integral lift of $X$ divisible by $r^(e s)$. This is well-defined by $s<=p-2$.]

#pagebreak()

#head[05   /   A CORRECTION EQUATION][Surjectivity with unequal weights]
We need an integral solution of
$ (1-Phi) Z=F, quad Z in A_0 $
for arbitrary $F in A^b$. This is an additive equation. It suffices to solve modulo $p$ since $A_0$ is $p$-adically complete and the map is $Z_p$-linear. Initially work modulo $J$ of page 4. Let $P_0$ denote the reduction of $P$ and take $F_0 in R^b$ lifting the image of $F$.

#sub[An equation over the tilt]
Seek $Z_i$ with image $r^(e r_i) y_i$ modulo $J$, where $y_i in R$. By the formula on page 4 it suffices to solve in $R$
$ diag(c^(r_i)) y^([p])=P_0 (diag(r^(e r_i)) y-F_0), $
where the superscript $[p]$ means entrywise $p$-th power. Over the fraction field these polynomials after rescaling have leading monomials $y_i^p$ in any total-degree order. They are pairwise relatively prime and hence form a Gröbner basis. The quotient algebra has dimension $p^b$, by the standard monomials. Thus there is a solution since the tilt field is algebraically closed. Every solution is integral. If a minimum valuation $w$ were negative, the minimum on the left would be $p w$ while the right side has valuation at least $w$.

#sub[Removing the error]
Lift the proposed components into $Fil^(r_i) A$ using $xi^(r_i)$ times a lift of $y_i$. The error $F-(1-Phi)Z$ belongs to $J^b$. Modulo $p$ it can be represented by $B' in (Fil^p A)^b$. Since $Phi B'$ is divisible by $p$, adding $B'$ to $Z$ solves the equation modulo $p$. Iteration gives the asserted surjectivity.

#note[This construction allows every strongly divisible matrix $P$. Treating the coordinates separately as Galois characters would not justify the correction when Frobenius mixes filtration degrees. The reduced equation will appear again for the opposite inclusion.]

#pagebreak()

#head[06   /   BUILDING THE LIFT][Interpolation with a Frobenius correction]
Fix the desired $z_(i j)$ on page 3. Use coefficients $X_(i j l) in O$ and define a polynomial column by
$ (H_0)_i=sum_(j=1)^(e-1) sum_(l=0)^(r_i-1) p^(r_i-1-l) X_(i j l) u^(j+e l), $
with the empty sum zero. Put $H=H_0+Phi H_0+Phi^2 H_0$. To evaluate derivatives, use the variable $u$ with $phi u=u^p$, applying $sigma$ on $O$. We require
$ ((u partial_u)^d H_i)(delta)=cases(x_i & quad "if" d=0, 0 & quad "if" 1<=d<r_i) $
for positive $r_i$ and $0<=d<r_i$, with $x_i$ as on page 3. Every power of $u$ that occurs has exponent nonzero modulo $e$. Thus the values lie in the $k$-span of the nonconstant basis powers. This remains true when $p$ permutes the residue classes.

#sub[The principal matrix]
Take coefficients of $delta^j$ and divide the equations for row $i$ by $p^(r_i-1)$. For $H_0$ the block in $i,j$ has entries
$ (j+e l)^d (a\/p)^l, quad 0<=d,l<r_i. $
It is invertible over $O$ by the Vandermonde formula. In the system for $H_0$ alone, the last unknown $X_(i j,r_i-1)$ equals a unit times $z_(i j)$. Indeed interpolation of a polynomial of degree $<r_i$ at zero from the nodes $j+e l$ gives the required row of weights. All nodes are nonzero and distinct modulo $p$, since $e m<p$.

#note[Page 7 shows that the two other columns of functions give a $p$-divisible correction to the entire normalized system. It follows that there is a solution over $O$ and that
$ z_(i j) in O^× ==> X_(i j,r_i-1) in O^×. $
This last assertion detects divisibility without requiring the unknowns to lie in a single common weight.]

#pagebreak()

#head[07   /   THE ESTIMATES][Checking the two kinds of denominator]
Consider one monomial on page 6, in input row $i$ with indices $j,l$. After $s>=1$ applications of $Phi$, every output coefficient before the power of $u$ has $p$-adic valuation at least
$ r_i-1-l-r_i-m(s-1)=-1-l-m(s-1). $
The first division uses precisely the input weight. At every later step the loss is at most $m$.

#sub[Interpolation at the uniformizer]
The exponent becomes $(j+e l)p^s$. On evaluation, the power of $a$ contributes $floor(j p^s\/e)+l p^s$ to the coefficient valuation in the basis of page 3. Differentiation by $u partial_u$ only multiplies by integers. Even after dividing by $p^(m-1)$ the bound becomes
$ floor(j p^s\/e)-m s +l(p^s-1)>=1 quad (s=1,2). $
This uses $p>(m+1)e$. Frobenius on coefficients is $Z_p$-linear, so the normalized system is an automorphism of a finite free $Z_p$-module. This proves the assertion on page 6, including its conclusion modulo $p$.

#sub[In the period ring]
The divided powers give $u^(e p) in p A$ since $u^e=xi+a$. Hence each monomial of $Phi^s H_0$ lies in $p^(b_s) A$ where
$ b_s=floor(j p^(s-1)\/e)-1-m(s-1)+l(p^(s-1)-1). $
Here $b_1=-1$, $b_2>=0$ and $b_3>=1$. In particular $Phi^3 H_0 in p A^b$. For $g in G_K$ one has $g u=u v_g$ with $theta(v_g)=1$. Divided powers imply $v_g^p-1 in p A$. This offsets the possible denominator of $Phi H_0$.

#note[We have proved
$ (g-1)H in A^b, quad (1-Phi) H=H_0-Phi^3 H_0 in A^b. $
Moreover the second expression has the same reduction as $H_0$ modulo $p$. The period-ring estimate and the estimate after evaluation have different exponents.]

#pagebreak()

#head[08   /   INTEGRALITY][An integral representative on the full group]
By page 5 take $Z in A_0$ satisfying
$ (1-Phi) Z=H_0-Phi^3 H_0. $
Then $Y=H-Z$ is fixed by $Phi$. The value and derivatives on page 6 imply $H_i-x_i in Fil^(r_i) B_dR$ for $r_i>0$. Indeed $u-delta$ belongs to the first filtration step. A polynomial with the required constant value and zero Euler derivatives up to order $r_i-1$ agrees with that value modulo $(u-delta)^(r_i)$ since $delta!=0$. The coefficient extension here uses the usual algebraic embedding into $B_dR^+$. Subtraction of $Z$ preserves this congruence.

#sub[The cocycle]
By page 7 the differences $(g-1)Y$ for $g in G_K$ belong to $A^b$. They are fixed by $Phi$, as $g$ fixes $O$. In coordinate $i$ they belong to $Fil^(r_i) B_dR$ since $x_i$ is in $K$. By page 4 they belong to $A_0$ and thus to $T$. These differences form a continuous cocycle representing $exp(x)$ up to sign, by page 2. Continuity follows also by viewing the rational boundary cocycle with values in the open lattice $T$.

#sub[Choosing a lift with values in the required part]
Let $G_infinity$ fix all $delta_j$ and let $gamma in G_k$ lift a generator of $C$ such that $gamma delta_i=zeta_i delta_i$ for compatible primitive $e$-th roots $zeta_i$ with $zeta_(i+1)^p=zeta_i$. These choices give compatible maps since $X^(e p^i)-a$ is Eisenstein. In particular $gamma^e in G_infinity$.

#note[Put $q'=1-e^(-1) sum_(l=0)^(e-1) gamma^l$ on period columns. Then $q' H_0=H_0$ since $gamma u=[underline(zeta)]u$ and each exponent is nonzero modulo $e$. This operator commutes with $Phi$. Thus $q' H=H$ and we may replace $Z$ by $q' Z$. The class of the resulting cocycle in $H^1 (K,T)$ is exactly the $q$-projection of the original one, by the formula for conjugating a boundary. This only uses $q'$ as a lift of $q$ on cohomology. We retain this choice.]

#pagebreak()

#head[09   /   THE REVERSE INCLUSION][An exact equation from truncated data]
The field of norms of $union_i K(delta_i)$ is $k_0 ((r))$ with the chosen parameter, since $p$ is odd and the uniformizers are norm compatible. Use its standard embedding in the tilt and the action of $G_infinity$ on its separable closure. See #link(brc+"#page=8")[Brinon–Conrad, Example 1.3.3], and #link("https://webusers.imj-prg.fr/~jan.nekovar/pu/tame.pdf#page=6")[Nekovář, §2.2]. Merely knowing that a tilt element is fixed by this group would not imply that it is a Laurent series.

Let $Z in A_0$ satisfy $(1-Phi)Z equiv H_0 mod p A^b$, and suppose its image modulo $J$ is fixed by $G_infinity$. The same argument applies with $H_0=0$. Write $F$ for the reduced polynomial column in $k_0 [r]^b$, and $X$ for any lift to $R^b$ of the image of $Z$ modulo $J$. Each $X_i$ has valuation at least $e r_i$. By page 4 the equation becomes
$ X equiv F+P_0^(-1) diag(c^(r_i) r^(-e p r_i)) X^([p]) mod r^(e p). $

#sub[Unique lift]
If two columns agree to valuation $w>=e p$, their images under the right side agree to valuation at least $p w-e p m>w$. Iteration therefore gives a unique exact solution in the indicated residue ball. It is fixed by $G_infinity$ by uniqueness. Call it $X$ again.

#note[The equations
$ X_i^p=c^(-r_i) r^(e p r_i) (P_0 (X-F))_i $
define a finite étale algebra over $k_0 ((r))$. Finiteness follows by reducing powers and the Jacobian is invertible over the field. Hence $X$ lies in the separable closure of the field of norms and the fixed-point condition now gives $X in k_0 [[r]]^b$. Moreover
$ X-F in k_0 [[r^p]]^b $
by the exact equation and $v(X_i)>=e r_i$.]

Negative powers in the diagonal cause no ambiguity here. Each product $r^(-e p r_i) X_i^p$ has nonnegative valuation.

#pagebreak()

#head[10   /   TORSION][The ramified part has no integral torsion]
The reduction map on homogeneous columns
$ T\/(p T) -> (A\/J)^b $
is injective. Indeed if a coordinate of $t_0 in T$ vanishes modulo $J$, it belongs to $p Fil^(r_i) A+Fil^p A$ by saturation. If all coordinates vanish, then $Phi t_0$ belongs to $p A^b$ by page 4. Since $t_0=Phi t_0$, another use of saturation gives $t_0\/p in T$.

#sub[Application of the homogeneous equation]
Let $x in q ((T\/(p T))^(G_K))$. Its image under the reduction map is fixed by $G_infinity$. Its further image in the residue field of $R$ is zero. Indeed each element of $C$ can be lifted to inertia since $K\/k$ is totally ramified, so $C$ acts trivially on the residue image. This last assertion needs no action of $C$ on chosen lifts of the exact equation.

Take a representative in $T$. Page 9 with $F=0$ gives an exact column $X$ all of whose entries lie in $k_0 [[r^p]]$ and have zero constant term. If it were nonzero the smallest valuation $w$ would satisfy
$ w>=p, quad w>=p w-e p m>w, $
by $p-1>e m$. Thus $X=0$ and injectivity gives $x=0$.

#note[*Consequence.* Put $W=V\/T$. The idempotent $q$ kills $W^(G_K)$ since it kills its $p$-torsion. The integral cohomology torsion is a quotient of these invariants by the coefficient sequence. Therefore
$ q H^1 (K,T)_"tors"=0. $
In particular a class in the image of $q$ whose rational image is $p$ times an integral class is divisible by $p$ in $H^1 (K,T)$ itself.]

The last step follows by projecting a putative integral quotient with $q$. It explains the choice of the representative on page 8. Nonzero reduction of an arbitrary integral lift alone would not settle divisibility in the free lattice.

#pagebreak()

#head[11   /   PRIMITIVITY][The coefficient that cannot be cancelled]
Suppose some $z_(i j)$ on page 3 is a unit. Let $Y=H-Z$ be the projected lift of page 8. Assume the rational class is divisible by $p$ in the image of integral cohomology. By page 10 the class of $(g-1)Y$ is divisible by $p$ in integral cohomology. Consequently for some $t_0 in T$ the difference
$ (g-1)(H-Z-t_0) $
belongs to $p T$ for every $g in G_K$, by reducing the cocycle modulo $p$.

The group $G_infinity$ fixes $H$ itself. The column $Z+t_0$ therefore has invariant reduction modulo $J$ on that group. It belongs to $A_0$ and has the same image under $1-Phi$ as $Z$. Page 7 gives the hypothesis of page 9. Thus we have an exact column $X$ with
$ X-F in k_0 [[r^p]]^b, quad v(X_i)>=e r_i. $

#sub[Where a primitive tangent vector appears]
By construction the only monomials surviving from $H_0$ in row $i$ of positive weight have $l=r_i-1$. Hence
$ F_i=sum_(j=1)^(e-1) overline(X_(i j,r_i-1)) r^(j+e(r_i-1)). $
Here the coefficients on the right are the interpolation unknowns from page 6. Each exponent is strictly between zero and $e r_i$ and is less than $p$. None is a multiple of $p$, and different $j$ give distinct exponents. The valuation of $X_i$ thus forces every coefficient to vanish. This contradicts the unit assertion on page 6.

#note[We have proved that every primitive vector of the proposed lattice maps to a primitive vector in the image of integral cohomology. This is simultaneous in all tangent coordinates and in all nonconstant powers of the uniformizer.]

By page 3 the rational exponential is an isomorphism on this summand. A strictly larger inverse image lattice would contain a vector with some positive power of $p$ times it primitive in the proposed lattice. The contradiction just obtained rules this out. This proves Theorem 1 when $mu_e ⊂ k$. #endproof

#pagebreak()

#head[12   /   DESCENT][Removing the roots of unity assumption]
For general $K\/k$ choose $k'=k(mu_e)$, a finite unramified extension of degree at most $phi(e)<p$ with $phi$ here Euler’s function. Put $K'=K k'$. The totally ramified and unramified extensions are linearly disjoint, and
$ OO_(K')=OO_K ⊗_O OO_(k'), quad
 I'=ker Tr_(K'\/k')=I ⊗_O OO_(k'). $
Indeed the same Eisenstein polynomial works after this unramified extension. The Fontaine–Laffaille lattice also extends by scalar extension. This follows directly from the Hom description, since the adapted basis and the matrix $P$ give the same kernel in $A$ over $k'$.

#sub[Restriction and integrality]
Restriction is compatible with exponential by its definition as a boundary. For $x in I ⊗_O t$ integrality of $exp(x)$ can be checked after restriction to $K'$ since corestriction composed with restriction gives multiplication by the unit $[K':K]$. The proven case now says exactly that the extended vector belongs to $I' ⊗ kerl'$ with $kerl'=kerl ⊗_O OO_(k')$. By faithful flatness this is equivalent to the membership in Theorem 1. Injectivity follows as well. #endproof

#sub[The full lattice]
Assume $1-phi$ is invertible on $D_cris (V)$ and put $M_E=exp_E^(-1) (im H^1 (E,T))$ for $E=k,K$, intersecting in rational cohomology. Since $e$ is a unit, normalized trace splits $OO_K=O ⊕ I$. Corestricting the exponential of a sum returns the exponential of its trace, by the same boundary construction. Thus the integral condition implies integrality on the constant part and hence also on the complement. The converse follows from restriction and Theorem 1.

#note[In the rational tangent space over $K$ this gives
$ M_K=M_k ⊕ (I ⊗_O kerl). $
Moreover $W^(G_K)=W^(G_k)$. For the Galois case this is page 10. In general the larger invariants lie in $W^(G_(K'))=W^(G_(k'))$. Intersect with $W^(G_K)$ and use disjointness of $K$ and $k'$.]

#pagebreak()

#head[13   /   DETERMINANTS][The contribution of ramification]
Assume $1-phi$ is invertible as on page 12. Put $t_O=(Fil^1 D)^∨$ and $f=[k:Q_p]$. For $E=k,K$ define
$ det M_E=p^(-a_E) det (OO_E ⊗_O t_O), quad
 b_E=length_(Z_p) W^(G_E), quad P_E=det_(Q_p) (1-phi ∣ D_cris (V|_(G_E))). $
All determinants of lattices are over $Z_p$. At $k$ one has $a_k+b_k=v_p (P_k)$ by #link(bl+"#page=33")[Bloch–Kato, Lemma 4.5]. Indeed integral finite cohomology is the cokernel of $1-phi$ from filtration zero to the full dual filtered lattice. Its torsion has length $b_k$. The exponential on the tangent quotient is induced by $1-phi$. Hence the determinant on the free part has exponent $v_p (P_k)-b_k$.

The two terms $b_E,P_E$ do not change by pages 3 and 12. On the trace kernel Theorem 1 imposes one factor $p^(r_i-1)$ in each positive degree, repeated $f(e-1)$ times. Therefore
$ a_K+b_K-v_p (P_K)=-f(e-1) sum_(r_i>0)(r_i-1). $

#note[*Corollary 2.* For any K3 surface with good reduction over $k$, take $T$ to be the geometric transcendental lattice in $H^2_(Et) (2)$. If $p>3e$, then
$ a_K+b_K-v_p (P_K)=-v_p (disc(K\/Q_p)). $
On the trace kernel the quotient of $I ⊗_O t_O$ by the inverse lattice is isomorphic to $(ff_p)^(f(e-1))$.]

Indeed good reduction gives crystallinity. Purity excludes one as an eigenvalue of the residue-degree power of Frobenius on the double twist. Over the rationals, geometric divisors remove classes in degree one of the dual filtration. Its remaining degrees are zero and two once each and one with multiplicity $20-rank NS(overline(X))$. The tame different has exponent $e-1$. Use the filtered lattice of $T$ itself. The statement does not assume an integral splitting of divisors. Using a differential lattice from a model instead would require a separate index comparison.

#pagebreak()

#head[14   /   A GLOBAL APPLICATION][Removing a splitting condition for diagonal surfaces]
For this page use the notation of #link(ab)[_Exact leading terms of diagonal K3 surfaces over real abelian fields_], a companion research draft. Take squarefree $b>0$ prime to six, $D'=3b$, and $X: w^2=D'(x^6+y^6)-z^6$. Let $L\/Q$ be totally real abelian of degree $n$, with primes dividing $6b$ split completely. Require $p>3e$ for each ramified prime $p$ of full index $e$. No congruence modulo three is imposed at these primes.

#note[*Consequence of the companion comparison.* Let $T'$ be the untwisted transcendental plane and $S$ the discrete Selmer group of its double twist. Using the global comparison of that draft, one has
$ (L_L (T',2))/(L_Q (T',2)^n)=(num S(L))/(num S(Q)^n Delta_L^(3\/2)). $
If all primes dividing $b$ are at least eleven, let $r'$ count those congruent to one modulo three. Then, with $Omega$ as in that draft,
$ L_L (T',2)=((Omega^2 3^(r'))/(9 b))^n (num S(L))/Delta_L^(3\/2). $]

For the first statement replace the ramified local calculation on page 19 there by Corollary 2. At these primes the double plane has good reduction and the maps of the companion draft, page 3, are integral in both directions at $p$. Apply #link("https://www.numdam.org/item/AST_2002__279__81_0.pdf#page=12")[Breuil–Messing, §3.2], in torsion-free degree two of the good elliptic product, and use duality. The CM projector has denominator three, a unit. After unramified extension to define the CM action if needed, $omega ⊗ omega$ generates $Fil^2 D$ on the plane. Thus the dual tangent coordinate is integral and primitive. The rest of the global argument does not use the residue class of a ramified prime.

For the second statement take $p ∣ b$ and $delta^3=D'$ locally. Over $Q_p (delta)$ the tensor square becomes that of $E_1$ and the tangent basis becomes $delta$ times the good basis, as on page 31 there. The good plane has degrees zero and two. Theorem 1 with $e=3$ applies to $delta$, also when $p$ is inert. Restriction detects integrality by corestriction. In the normal closure take the maximal unramified subfield as base. The good torsion invariants over the closure already descend there by page 12. A generator of cubic inertia on them now acts after twisting by a CM rotation with no fixed vector modulo $p$. Thus the twisted plane has no torsion invariants. Its nontrivial inertial type gives $P_p=1$. Hence the local exponent is $-1$. For the term at three, the line $mu_3$ at primes of $b$ has invariants exactly at split primes, giving $r'$.

#pagebreak()

#head[15   /   EXAMPLES][Two checks of the lattice statement]
#sub[The Tate line]
Let $T=Z_p (s)$ for $1<=s<=m$. The lattice on the trace kernel in the usual cyclotomic basis is $p^(s-1) I$. For $s=1$ the unit logarithm gives a direct check. The exponential and logarithm identify the maximal ideal of $K$ with the principal units since $e<p-1$. The trace kernel in $OO_K$ lies in the maximal ideal, since modulo it the trace is $e$ times reduction. For $s=2$ the theorem gives $p I$. In a ramified quadratic extension of $Q_p$, for instance, the index on this one direction is $p$ for $p>=7$. It does not depend on which ramified quadratic field is used.

#sub[Inert ramification in the global application]
Take $L=Q(sqrt(d))$ for $d=17 dot 41=697$, a squarefree discriminant congruent to one modulo 24. Both primes are two modulo three and each has ramification index two. The places two and three split. Thus page 14 applies for $b=1$ and the combined local exponents at seventeen and forty-one are $-1$ each.

#note[In this example the companion analytic calculation gives $L_Q (T',2)\/Omega^2=2\/9$. The absolute formula of page 14 reads
$ L_L (T',2)\/Omega^4=(num S(L))/(81 dot 697^(3\/2)). $
The companion calculation of pages 21–22 extends to the quadratic character of conductor $d$. Its pullback to the CM field has conductor $d OO_F$ since the unramified local norms are surjective on residue units. The coefficients are twisted by the product of the two Legendre symbols.]

#sub[An integer certificate]
Write $R_d=L_Q (T' ⊗ chi_d,2)\/L_Q (T',2)$. The Weierstrass denominator argument there works for this composite conductor since the torsion points used have order $9d$, still divisible by three. Rationality after division by $sqrt(d)$ follows from the same resolvent determinant. Thus $72d^2 sqrt(d) R_d$ is an integer. The accompanying #raw("verify_exponential.py") uses integer interval arithmetic, level $3(9d)^2$ and cutoff $24 dot 9d=150552$ to isolate it, giving
$ sqrt(d) R_d=17334\/697, quad num S(L)=69336. $
The script also compares all 150552 coefficients with direct summation over primary generators in the CM field. Only the group order uses the global Selmer comparison on page 14. This is not an independent enumeration of the group. The script requires only Python 3.9 or later.

#pagebreak()

#head[16   /   BIBLIOGRAPHY][Inputs and related comparisons]
#sub[The integral and rational comparisons]
S. Bloch and K. Kato, #link(bl+"#page=22")[_L-functions and Tamagawa numbers of motives_], §§3–4. We use the exponential sequence, the integral Fontaine–Laffaille description and the unramified calculation in #link(bl+"#page=33")[Lemma 4.5].

H. Gao, #link("https://arxiv.org/pdf/1905.08018#page=4")[_Fontaine–Laffaille modules and strongly divisible modules_], §1.2, Definition 2.5 and Theorem 2.8. C. Breuil and W. Messing, #link("https://www.numdam.org/item/AST_2002__279__81_0.pdf#page=10")[_Torsion étale and crystalline cohomologies_], Theorem 3.1.3.2. The free-lattice version of the contravariant equivalence is sufficient.

O. Brinon and B. Conrad, #link(brc+"#page=129")[_CMI Summer School Notes on p-adic Hodge Theory_], §§4, 9 and 11. J.-P. Wintenberger, #link(win)[_Le corps des normes de certaines extensions infinies de corps locaux_]. For the strictly APF property of the uniformizer tower see #link("https://www.numdam.org/article/JTNB_2016__28_2_417_0.pdf#page=3")[B. Cais, C. Davis and J. Lubin, Theorem 1.1]. The successive polynomials are Eisenstein of bounded degree with vanishing intermediate coefficients.

#sub[Related results over ramified fields]
A. Iovita and A. Marmora, #link("https://irma.math.unistra.fr/~marmora/Fin_BK_Coh.pdf")[_On the continuity of the finite Bloch–Kato cohomology_], study integral finite conditions after ramified base change. See also P. Čoupek, E. Gazaki and A. Marmora, #link("https://arxiv.org/pdf/2603.26035")[_Exactness property of Breuil–Kisin functors and Bloch–Kato Selmer groups_], Theorem C, for their calculation via extensions. The proof here computes the inverse lattice directly in unramified filtered coordinates.

J. Daigle and M. Flach, #link(df)[_On the local Tamagawa number conjecture for Tate motives over tamely ramified fields_], discuss the local functional equation, including $Q_p (2)$ in a tame range. See also D. Benois and L. Berger, #link("https://arxiv.org/pdf/math/0509623#page=24")[_Théorie d’Iwasawa des représentations cristallines II_], §2.5, for the comparison involving both a representation and its Tate dual.

M. Flach, A. Krause and B. Morin, #link("https://arxiv.org/pdf/2603.21471#page=3")[_The de Rham and the syntomic logarithm_], Theorem 1.1.1, give a determinant formula for Tate twists of weight at least two over arbitrary local fields. It includes the discriminant power seen here in rank one. See also Theorem 1.2.1 for their comparison on formal schemes.

#note[*Scope.* This draft computes a single finite exponential lattice. It does not identify a full equivariant epsilon isomorphism. Page 14 states separately its dependence on a global research draft. Theorem 1 and Corollary 2 use no global conjecture.]