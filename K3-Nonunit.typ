// Typst 0.15. Self-contained. Compile with typst compile K3-Nonunit.typ
#set document(title:"Nonunit Euler factors and growing Selmer groups for a Kummer surface",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Beilinson–Flach classes","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#693D73")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  IX #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Nonunit Euler factors and growing Selmer groups #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.45pt,fill:ink)
#set par(leading:0.80em,spacing:0.92em,justify:true)
#show math.equation.where(block:true): set block(above:0.76em,below:0.76em)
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
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#F6EDF7"),stroke:(left:2pt+teal),breakable:false)[#body]
#let small(body)=block(above:7pt,below:5pt)[#set text(size:10.7pt,fill:secondary);#set par(leading:0.52em);#body]
#let ref(n)=text(fill:teal,size:9.6pt,weight:"bold")[#box[\[#n\]]]
#let thin = (x,y)=> if y==0 {(bottom:0.8pt+teal)} else {(bottom:0.35pt+linecol)}
#let th(body)=text(size:10.7pt,weight:"bold",fill:teal,body)
#let Q=math.bb("Q")
#let Z=math.bb("Z")
#let RR=math.bb("R")
#let NN=math.bb("N")
#let NS=math.op("NS")
#let Br=math.op("Br")
#let End=math.op("End")
#let ord=math.op("ord")
#let im=math.op("im")
#let rk=math.op("rank")
#let Sel=math.op("Sel")
#let Sym=math.op("Sym")
#let len=math.op("len")
#let fib=math.op("fib")
#let coker=math.op("coker")
#let Gal=math.op("Gal")
#let Res=math.op("Res")
#let CH=math.op("CH")
#let Xb=math.overline("X")
#let dR=math.upright("dR")
#let dual=math.op("Hom")
#let Sha=math.cal("S")
#let HC=math.cal("C")
#let BB=math.cal("B")
#let ff=math.upright("fr")
#let tor=math.upright("tors")
#let mot=math.upright("mot")
#let tr=math.upright("tr")
#let alg=math.upright("alg")
#let et=math.upright("ét")
#let loc=math.upright("loc")
#let TNC=math.upright("TNC")
#let gal=math.upright("Gal")
#let cris=math.upright("cris")
#let Ar=math.upright("Ar")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]

#let Pic=math.op("Pic")
#let CHH=math.op("CH")

#let Fr=math.upright("Fr")
#let Km=math.op("Km")
#let Tr=math.op("Tr")
#let cc=math.bb("C")
#let GL=math.op("GL")
#let SL=math.op("SL")
#let divi=math.op("div")
#let Sig=math.op("sgn")
#let gg=math.op("gcd")
#let an=math.upright("an")
#let expi=math.op("exp")
#let RF=math.upright("Reg")
#let rt=math.op("Re")
#let lcm=math.op("lcm")

#let FF=math.bb("F")
#let SO=math.op("SO")
#let PGL=math.op("PGL")
#let MT=math.op("MT")
#let Aut=math.op("Aut")
#let adm=math.cal("F")
#let nr=math.upright("ur")
#let Nm=math.op("Nm")
#let cl=math.op("cl")
#let O=math.cal("O")
#let ch=math.op("char")
#let red=math.upright("red")
#let sl=math.frak("sl")
#let Ad=math.op("Ad")
#let diag=math.op("diag")
#let DT=math.op("disc")
#let Rt=math.op("res")
#let spn=math.op("span")
#let Hdg=math.upright("Hdg")
#let wt=math.op("wt")
#let trc=math.op("tr")
#let bad=math.upright("bad")
#let sat=math.upright("sat")
#let vdet=math.op("det")
#let Uc=math.cal("U")
#let Gm=math.bb("G")
#let jline=math.cal("L")
#let sing=math.upright("sing")
#let vol=math.op("vol")
#let KS=math.upright("KS")
#let Per=math.cal("P")
#let Reg=math.cal("R")
#let absN=math.op("N")
#let Gd=math.cal("D")
#let Gc=math.cal("G")
#let Bsd=math.cal("B")
#let alt=math.upright("alt")
#let cm=math.upright("CM")
#let src=math.upright("src")
#let num=math.upright("num")
#let cok=math.op("coker")
#let AG=math.cal("A")
#let wd=math.op("wd")
#let pr=math.op("pr")
#let Id=math.op("Id")
#let Ltr=math.cal("L")
#let imt=math.upright("Im")
#let wp=math.op("℘")
#let cp=math.upright("cp")
#let varp=math.pi.alt
#let shaT=math.cal("S")
#let val=math.op("v")
#let AJ=math.op("AJ")
#let BK=math.upright("BK")
#let std=math.upright("std")
#let RegN=math.upright("Reg")
#let clgp=math.upright("cl")
#let md=math.upright("mod")
#let divs=math.upright("div")
#let LT=math.upright("LT")
#let cyc=math.upright("cyc")
#let cor=math.op("cor")
#let res=math.op("res")
#let Iw=math.upright("Iw")
#let Kum=math.op("Kum")
#let HH=math.cal("H")
#let inv=math.upright("inv")
#let idn=math.upright("id")
#let ab=math.upright("ab")
#let prim=math.upright("prim")
#let piG=math.pi.alt
#let FFg=math.cal("F")
#let GG=math.cal("G")
#let LL=math.cal("L")
#let DD=math.cal("D")
#let Sigm=math.op("rec")
#let Log=math.op("log")
#let BF=math.upright("BF")
#let aug=math.op("aug")
#let ev=math.op("ev")
#let In=math.op("Inf")
#let Fro=math.op("Frob")
#let CY=math.cal("Y")
#let SelC=math.cal("S")
#let TA=math.cal("T")
#let tX=math.frak("t")
#let mj=math.frak("m")
#let dd=math.upright("d")
#let Dv=math.cal("D")
#let KK=math.cal("K")
#let act=math.op("act")
#let invp=math.op("inv")
#let pres=math.op("pr")
#let cu=math.op("cur")
#let cond=math.op("cond")
#let ur=math.upright("ur")
#let Frb=math.op("Frob")
#let Adj=math.op("adj")

#let Lv=math.op("L")
#let llz="https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n2-p06-p.pdf"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"
#let ser="https://wstein.org/sage_summer/bsd_comp/Serre-properties_galoisiennes_des_points_dordre_fini_des_courbes_elliptiques.pdf"
#let Fil=math.op("Fil")
#let Tau=math.cal("T")
#let Pg=math.cal("P")
#let DG=math.cal("D")

#let old="https://github.com/huiminZheng-collab/K3-BSD/blob/6692d525ca71a55336a888291b04e8f8aa99b413/K3-OddTower.pdf"
#let ot=link(old)[OddTower]
#let gv="https://mathweb.tifr.res.in/~eghate/examples.pdf#page=1"
#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf#page=65"
#let Jac=math.op("adj")
#let cr=math.op("cor")
#let augm=math.op("aug")
#let Rel=math.upright("rel")
#let strict=math.upright("str")
#let Lin=math.op("Hom")

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:24pt,weight:"bold")[Nonunit Euler factors and growing Selmer groups for a Kummer surface]
#v(7pt)
#tops[A two-variable calculation of the index of a higher Chow orbit]
#v(7pt)

Let $E=X_0 (11)$, $chi=chi_(-4)$, $X=Km(E times E^chi)$ and $p=61$. Use the classes, product lattices and determinant bases of #ot, §§1–4 and 15. This sequel depends on the base calculation in that research draft. We construct fields where the real determinant quotient, orbit index and dual Selmer order all have positive valuation.

#note[*Theorem.* For every $2 <= b <= 15$ put $d=2b$. There are infinitely many cyclic degree-$p$ fields $L$ ramified at exactly $b$ primes. For each constructed $L$ there are abelian $p$-extensions $K\/Q$ of arbitrarily large degree $h$, including the choice $K=Q$, disjoint from $L$. Put $F=K L$, $H=Gal(K\/Q)$ and $k=FF_p$. Then
$ D'_F ≅ k[H]^(d-1), quad D'_(F,0) ≅ k[H]^(d-2), $
with trivial action of $Gal(F\/K)$. The first group uses the discrete geometric Brauer module. The second imposes vanishing above 61. Imposing vanishing everywhere gives zero. For the integral orbit $Z_F$ of the projected Beilinson–Flach class $z_F$ inside the finite Selmer lattice $P_F$,
$ len(P_F\/Z_F)=(2d-1) h, $
$ val_p (D_F (z_F) \/ Lv_F (T,2)) = d h = len(P_F\/Z_F)-len(D'_F). $]

Here $T=Sym^2 H^1 (E) ⊗ chi$. All lengths are over $Z_p$. Definitions follow on page 2. Sections 18–19 give a more general density statement. The equality concerns the scalar comparison for the transcendental summand at 61. The argument does not give an all-prime theorem or a result for an arbitrary K3 surface.

#pagebreak()

#head[02   /   CONVENTIONS][The groups and the input over the rationals]
Use the covariant Tate module and set
$ U=Sym^2 T_p E ⊗ chi, quad W=dual(U,Z_p (1))=Ad^0 T_p E ⊗ chi, $
$ M=U\/p, quad M'=W\/p, quad A'=W ⊗ (Q_p\/Z_p). $
For a number field $J$ use $P_J=H_f^1 (J,U)$ and $D'_J=H_f^1 (J,A')$ with the preimage and image local conditions of #ot, §2. Let $D'_(J,0)$ be the kernel of localization of $D'_J$ in the local cohomology groups at the primes above $p$. Also put
$ Sha_strict (J)=ker(H^1 (J,A') arrow.r product_v H^1 (J_v,A')). $
There is a description $A' ≅ Br(X_(overline(Q)))[p^infinity]$. Indeed the primitive geometric divisor lattice in degree two with twist one has quotient the Tate module of the geometric Brauer group by Kummer theory and torsion-free cohomology. Unimodularity identifies that quotient with the dual of the orthogonal complement, with the indicated twist. The product identification is integral at 61. Thus this kernel belongs to degree one of the geometric module. It does not compute the Brauer group of $X_J$.

#sub[Inputs from the earlier draft]
Take $S={2,3,5,7,11,p,infinity}$. At squarefree indices $j$ outside $S$ use $c_j$ from #ot, §9. Write $w=c_1$. We rely on its proof in §§3–14 that
$ P_Q=Z_p w, quad D'_Q=0 . $
Thus the residual finite Selmer group on $M$ is generated by $overline(w)$ and the orthogonal one on $M'$ is zero. Indeed the former uses the reductions of the integral finite conditions, the latter the preimages of the discrete dual conditions. These are exact annihilators by local duality. Use #link(mil)[Poitou–Tate] for modifications of these conditions.

Both residual modules are absolutely simple and nonisomorphic with zero invariants. The invariants stay zero over any Galois $p$-extension. We use the residual image and cohomology vanishing of #ot, §10.

#pagebreak()

#head[03   /   RAMIFICATION][A matrix of local evaluations]
Write $J_0=mat(0,-1;1,0)$ and use the joint action on $E[p]$ and $i=sqrt(-1)$. Choose primes $r_i$ outside $S$ with arithmetic Frobenius of type $g=(J_0,-1)$. Require
$ a_(r_i)(E) ≡ p mod p^2, quad r_i ≡ 1 mod p, $
and splitting of $S$ in the degree-$p$ field at each $r_i$, cut out by an additive cyclotomic character $l_i$ with values in $k$. Use tame inertia $tau_i$ normalized by $l_i (tau_i)=1$ and an arithmetic lift $F_i$ with $l_i (F_i)=0$. In this section the number of chosen primes is variable.

At each place the fixed plane $V_i$ in $M$ is canonically identified with the coinvariants by projection along the negative eigenspace. For $M'$ we obtain the dual plane after choosing local roots of unity. A residual class is described by its projected value at $F_i$ and its value at $tau_i$. These are the unramified and tame coordinates. They pair with the opposite coordinates on the dual side by local duality.

#sub[Allowing all inertia at the selected primes]
Let $V_0=⨁_i V_i$, and let $P_Rel$ denote the residual group on $M$ with the conditions of §2 except at the selected primes, where there is no restriction. Global duality and §2 give the exact sequence
$ 0 arrow.r k overline(w) arrow.r P_Rel arrow.r^(tau) V_0 arrow.r 0. $
Choose a linear section $x$ and write the simultaneous Frobenius evaluations as
$ overline(w) ↦ w_0, quad x(I) ↦ X_0 I . $
In the dual relaxed group the inertia map identifies the group with the functionals on $V_0$ annihilating $w_0$, using the individual local pairings. These statements follow from the change of local conditions sequence. Only the one global line gives a constraint on dual inertia.

#pagebreak()

#head[04   /   A LOCAL TEST][Testing a localization at the coefficient prime]
The discrete finite condition at $p$ has $p$-torsion of dimension one. Indeed $W$ has tangent dimension one. The character $chi$ is trivial locally and $E$ is ordinary with $a_p=12$. The local rational representation is a nonsplit extension of distinct characters by Serre’s theorem for ordinary non-CM elliptic curves, recalled in #link(gv)[Ghate–Vatsal, Introduction]. Hence its trace-free centralizer is zero. By #link(bk+"#page=22")[Bloch–Kato] the rational finite dimension is one, and the image modulo the integral lattice is a copy of $Q_p\/Z_p$.

Write $LL_p=H_f^1 (Q_p,A')[p]$. Choose a residual global class $x_∗$ on $M$, finite except possibly at $p$, inducing a nonzero functional on the line $LL_p$. More precisely, compose a nonzero functional on the line with the surjection from its local preimage in $H^1 (Q_p,M')$. Local duality realizes this on the preimage by an element of $H^1 (Q_p,M)$ modulo its finite condition. The vanishing of the base residual dual group makes this local quotient accessible by global relaxation at $p$. This proves the assertion and the independence of $x_∗$ and $overline(w)$.

#sub[Fixing the first place]
Use §5 to choose $r_1$ with projected Frobenius values
$ overline(w)(F_1) ↦ e_1, quad x_∗(F_1) ↦ e_2 $
in a basis of $V_1$. By §3 there is a dual class $y$ relaxed at $r_1$ only, with inertia functional the second coordinate. The cup product of $x_∗$ with $y$ has a nonzero invariant at $r_1$. All other local invariants except possibly that at $p$ vanish. Reciprocity forces the image of $y$ at $p$ on the discrete line to be nonzero.

This class remains available as further places are added. It will be used both to choose a row of each new matrix block and to show the exact rank lost upon imposing local vanishing above $p$. Other places require a separate analysis in §14.

#pagebreak()

#head[05   /   CHEBOTAREV][Independent prescriptions]
#set text(size:12.05pt)
Put $B=Q(E[p],i)$ and $B_2=Q(E[p^2],i)$. Over $Q(mu_p)$ the group for $B$ is $SL_2 (k) times {±1}$. At level $p^2$ the elliptic image contains the full special linear group. Indeed a lift of an elementary unipotent raised to $p$ is $1+p N$ modulo $p^2$, with $N$ its nilpotent part modulo $p$. The error terms vanish by the sums of powers of degrees zero through two over $k$. The conjugates span the trace-free kernel. The determinant supplies the remaining direction and is the abelianization by elementary commutators. Thus $Q(i)$ is still disjoint. We prescribe the lift $mat(p,-1;1,0)$ and the negative sign for §3.

#sub[The cyclotomic and Kummer conditions]
Over $Q(mu_p)$ adjoin $p$th roots of all finite primes of $S$ and all previously chosen $r_i$. These radicals are independent by valuations, including valuation $p-1$ at $p$. Their Galois module is a sum of cyclotomic characters. The previous degree-$p$ fields have trivial conjugation action and are independent of $B_2$ by ramification. The maximal elementary abelian $p$-quotient for $B_2$ over $Q(mu_p)$ comes only from the determinant, hence is also trivial under conjugation. This proves the required disjointness.

We may therefore split all primes of $S$ in the new degree-$p$ field, prescribe the values of the earlier characters at the new prime and prescribe the new character on earlier primes up to common scaling. Indeed the $p$th power residue symbols computed at a prime over the new prime define its degree-$p$ quotient. Identifying $mu_p$ with $k$ chooses a generator of the character line.

#sub[The cocycles]
Independent classes for $M$ and separately for $M'$ have joint full image on $G_B$ by absolute simplicity, nonisomorphism and the degree-one vanishing in §2. Their value extension is disjoint over $B$ from all the preceding fields combined. The central sign lifts to act trivially by conjugation on the latter kernel and by minus one on all values. Chebotarev now permits arbitrary projected values together with the stated conditions.

#pagebreak()

#head[06   /   THE MATRIX][Adding a plane without controlling its diagonal]
Choose nonzero $u_i in k$ and write $l=sum_i u_i l_i$. Use the same coefficients for the auxiliary values $v_i=u_i$ of §8. Put
$ h_i=sum_(j≠i) u_j l_j (r_i), quad
 B_0=X_0-diag_i ((h_i\/u_i) 1_(V_i)). $
The desired condition is that $w_0$ be cyclic for $B_0$, meaning that its iterated images span. Changing the section $x$ adds $w_0$ times a row to $B_0$ and preserves each successive span. Use $u_1=1$.

#sub[One more prime]
Keep the old section and add a new plane. Require all earlier $l_i$ to vanish at the new prime and the new character to have value $u_i$ at each old $r_i$. Write $t$ for the new weight. Choose the new Frobenius value of $overline(w)$ equal to $e_1$ in the new plane. The new matrix, after adding $t$ times the identity, is
$ T(t)=mat(B_0,F_0;C_0,D_0+t 1_2), quad a=mat(w_0;e_1). $
Here $C_0$ can be chosen arbitrarily. Its entries are the values of the old section classes, which are independent together with $overline(w)$ by their inertia. For the new columns use classes with inertia only at the new place. We can require
$ (F_0 e_1)_(1,2) ≠ 0, $
where the subscript means the second coordinate of the first plane. Indeed pair the first new column with the dual class $y$ of §4. Only the new place and the first place can contribute. Choose the projected value of $y$ at the new prime to pair nontrivially with the new $e_1$. Reciprocity gives the assertion. All prescriptions are simultaneous by §5.

The block $D_0$ is unrestricted. No choice of the new columns changes the prescribed old columns.

#pagebreak()

#head[07   /   CYCLICITY][A polynomial with sufficiently few roots]
#set text(size:12.0pt)
For the second prime take $B_0=A$ of size two and $C_0=diag(s,1)$ with $s ≠ A_(11)-A_(22)$. Later take the first row of $C_0$ zero and the second row equal to the second coordinate functional of the first plane. In either case $C_0 w_0$ is proportional to $e_1$ and $eta=(C_0 F_0)_(21) ≠ 0$.

Over $k((1\/t))$ separate the two invariant graphs $y=L x$ and $x=R y$. They satisfy
$ C_0+(D_0+t)L=L(B_0+F_0 L), quad
 B_0 R+F_0=R(D_0+t+C_0 R). $
Solving successively in $1\/t$ gives $L=-C_0\/t+O(t^(-2))$ and $R=F_0\/t+O(t^(-2))$. In their coordinates the operators and the corresponding parts of $a$, through first order, are
$ B_0-F_0 C_0\/t, quad w_0-F_0 e_1\/t, $
$ t+D_0+C_0 F_0\/t, quad e_1+C_0 w_0\/t . $
The last vector is cyclic for the second block. If $(D_0)_(21)=0$ its two-column determinant has first-order coefficient $eta$. Otherwise it has nonzero constant term. The first block is cyclic by induction, except possibly at the initial step. There, if $A_(21)=0$, the first-order coefficient is $-eta(A_(22)-A_(11)+s)$, nonzero by construction.

The characteristic polynomials are coprime, since the second spectrum is shifted by $t$. Thus the determinant of successive iterates of $a$ is a nonzero polynomial in $t$. Its degree is at most $2n$ for old dimension $n$. Indeed in graph coordinates it is up to sign the product of the two cyclic determinants and the resultant of the characteristic polynomials, by the polynomial remainder map. The graph basis change is a unit at infinity. Both cyclic determinants are bounded there after subtracting the scalar shift. The resultant has pole order $2n$. Since $n <= 28$, fewer than sixty nonzero choices are excluded. This proves the construction through fifteen primes.

#pagebreak()

#head[08   /   BASE CHANGE][Keeping all coefficients of the orbit]
Let $m=product_i r_i$ and let $L$ be cut out by $l$ in §6. Every $r_i$ is totally ramified there. Choose a further prime $q$ of type $g_0=(1,-1)$ as in #ot, §10, with additive degree-$p$ character $l_q$ trivial at $S$ and $l_q (r_i)=u_i$. This is possible by §5. Choose $K$ as a compositum of any number of degree-$p$ fields at further primes of type $g_0$, splitting $S$ and every $r_i$. Write $j$ for its conductor and $R=k[H]$. These fields are independent by ramification. At the new primes both residual modules have zero local cohomology by the sign, local duality and the Euler formula. This also holds at $q$ after passage to $K$.

#sub[The matrix over a local group ring]
By #ot, $P_K=Z_p [H] z_K$ freely and $D'_K=0$. Use the same symbol for a cycle and its étale class. For $K$ the exact sequence on page 3 becomes
$ 0 arrow.r R overline(z)_K arrow.r P_(Rel,K) arrow.r R^d arrow.r 0 $
since the $r_i$ split. It splits as a sequence of $R$-modules. Use Shapiro coordinates, with augmentation corresponding to corestriction. Let $w_R,X_R$ be the resulting Frobenius column and matrix. Set
$ B_R=X_R-diag_i ((h_i\/u_i) 1_(V_i)). $
The augmentation of $w_R$ is a unit multiple of $w_0$ by the norm relations. The augmentation of $X_R$ differs from $X_0$ at most by $w_0$ times a row, because corestriction sums the evaluations above each split place and sends a section to a section. The invariance of the successive spans in §6 therefore gives
#note[$ w_R,B_R w_R, …,B_R^(d-1) w_R " form an " R "–basis of " R^d. $]
Indeed $R$ is local with residue given by augmentation. This step allows the argument to retain integral information as $h$ grows.

#pagebreak()

#head[09   /   A TRUNCATED CHARACTER][The first nonzero homogeneous term]
Set
$ D=R[s,t]\/(s,t)^(d+2), quad theta=(1+s)^l (1+t)^(l_q). $
This character is well-defined since $d+2 < p$. Corestrict $c_(j m q)$ to the compositum of $K,L$ and the degree-$p$ field at $q$. Apply Shapiro, reducing modulo $p$ and evaluating the last two group variables by $theta$. Denote the resulting global class by $c$ with coefficients $M ⊗ D$, acted on diagonally by the representation, the regular action for $H$ and $theta$. Use the convention in which the Shapiro module has left translation and specialization at a character gives its twist. The action on upstairs classes then uses the inverse convention. All character sums and transfers are unaveraged.

#sub[The norm on the first axis]
Recall from #link(llz+"#page=26")[LLZ, Theorem 3.4.1] and #ot, §9, the polynomial
$ A_r (Y)=Y ((r-1)(1-Y^(-2))-r P_r (r^(-1)Y^(-1))), $
where $P_r$ uses the full four-dimensional tensor. Modulo $p$ at a selected prime the polynomial is $-Y(1-Y^(-1))^2 (1+Y^(-1))^2$. At $g_0$ its value at one is $-16$. Thus when $s=0$ the norm to the remaining fields gives
$ c(0,t)= kappa t^d overline(z)_K " modulo " t^(d+1),
 quad kappa=A_q (gamma_q) product_i (-4u_i^2) in R^× . $
Here $gamma_q$ is the inverse of arithmetic Frobenius on $K$ under the left translation convention. Indeed each $r_i$ splits in $K$ and contributes $A_(r_i)((1+t)^(-u_i))$. The constant term from the remaining class is given by the norm at $q$. Hence the first nonzero degree is at most $d$.

The lowest nonzero homogeneous class has a cocycle representative with no terms of lower degree. Subtract lifted coboundaries successively. The graded coefficients are unambiguous in cohomology since all the lower quotients have zero global invariants by filtration and §2.

#pagebreak()

#head[10   /   THE TAME EQUATIONS][A cyclic vector forces the degree]
At $S$ the fields split completely. Each homogeneous coefficient of the leading term satisfies the residual finite conditions there, since the original restriction is a sum of reductions of integral finite classes with group coefficients. Coboundaries used to remove lower terms contribute only ordinary local coboundaries at these split places. At $q$ and the primes of $j$ use §8. Away from these places and $m S$ the cocycle is unramified. Thus we may write the leading class using §8 as
$ c_0 overline(z)_K + x_R (I), $
with homogeneous scalar and vector polynomials $c_0,I$, where $x_R$ is the chosen section. We now work in one degree higher.

At $r_i$ we have $F_i tau_i F_i^(-1)=tau_i^(r_i)$ in the tame quotient. Wild inertia has zero cocycle and the coefficient inertia action is scalar $T_i=(1+s)^(u_i)$. The sum $1+T_i+…+T_i^(r_i-1)$ equals one in $D$, since $r_i ≡ 1 mod p$ and the length-$p$ sum is $(T_i-1)^(p-1)=0$. The cocycle identity gives
$ (rho(F_i)-1)c(tau_i)=(T_i-1)c(F_i). $
Project to the fixed plane of the untwisted Frobenius. The linear term on the left is $h_i s + u_i t$, and on the right it is $u_i s$. Hence, as homogeneous polynomials,
#note[$ (t-s B_R) I=s w_R c_0. $]

The extra degree is visible since the leading degree is at most $d$. From now on use the full polynomial ring $R[s,t]$. Put $D_0=det(t-s B_R)$. In the basis of §8 the last coordinate of $Jac(t-s B_R) w_R$ is $s^(d-1)$ by expansion in powers of $B_R$. Therefore
$ D_0 I_"last"=s^d c_0. $
The determinant is monic in $t$, so $s$ is regular modulo $D_0$ since that quotient is free over $R[s]$. Thus $D_0$ divides $c_0$. If $c_0=0$ then $I=0$ by the adjugate and monicity. By §9 the degree is exactly $d$, $c_0=kappa D_0$ and $I_"last"=kappa s^d$.

#pagebreak()

#head[11   /   THE SECOND AXIS][An exact division in the whole lattice]
Choose $psi=zeta_p^l$, $O=Z_p [zeta_p]$ and $lambda=zeta_p-1$. Write $P_(psi,K)$ for the integral finite Selmer group over $K$ on $U ⊗ O(psi)$, with $D'_(psi,K)$ the discrete dual group. The $O$-linear Tate pairing with $W ⊗ O(psi^(-1))$ can be composed with a generator of the trace dual of $O$.

Set $t=0$ in §10 and $s=lambda$ modulo $lambda^(d+1)$. This specialization is valid since $p$ has valuation sixty. The norm at $q$ now removes the auxiliary prime by a unit of $O[H]$, with reduction $A_q (gamma_q)$ modulo $lambda$. For the character coordinate $z_psi$ of $z_F$ this proves
#note[$ z_psi=lambda^d e_psi, quad e_psi in P_(psi,K), $
and the last inertia coordinate of its reduction in the basis of §8 is $product_i (-4 u_i^2)$, a unit.]
Indeed zero reduction modulo $lambda^d$ in degree one is precisely divisibility in integral cohomology. The next layer injects by vanishing of invariants in all lower quotients, and the cocycle calculation gives its stated value. The original class is finite by #ot, §9, with one extra check. Above $r_i$ the residue degree is one. The rational invariants of $U,W$ vanish by weights for $U$ and by $chi(r_i)=-1$, $a_(r_i) ≠ 0$ for $W$. Local degree one vanishes by duality and Euler. At primes of $j$ residual degree one vanishes also upstairs by §8, so integral degree one vanishes. At the $r_i$ the ramified twist has zero rational finite group. Saturation preserves finiteness upon division.

#sub[The residual upper bound]
At every $r_i$ the twisted integral finite condition consists of torsion. The discrete invariants are exactly the $lambda$-layer of the fixed plane, since inertia acts by a primitive root. Their boundaries modulo $lambda$ give tame value $u_i v$ and unramified value $h_i v$ for an arbitrary $v$ in this plane. The untwisted Frobenius difference on a lift of a fixed vector is divisible by $p$, hence by $lambda^2$. Thus the twisted residual condition on a global class $a overline(z)_K+x_R (I)$ is precisely
$ B_R I + w_R a=0 . $
All other residual conditions match those of §8 by splitting, vanishing, or good unramified descent. The displayed map $R^(d+1) arrow.r R^d$ is onto by the cyclic basis. Its kernel is free of rank one with last inertia coordinate a parameter.

#pagebreak()

#head[12   /   FOURIER COORDINATES][An integral lattice and its dual group]
The residual twisted Selmer group in §11 has dimension $h$ over $k$. The finite Greenberg–Wiles formula gives dimension difference $h$ with the dual group. Indeed at the split primes use the base calculation, with two tangent dimensions and one real plus dimension per embedding. At the ramified primes of $m$ the residual condition and the invariants both have dimension two. Elsewhere the unramified condition has dimension equal to the invariants. Global invariants vanish. Local duality identifies the dual residual group with $D'_(psi,K)[lambda]$, hence $D'_(psi,K)=0$. The generator detected in §11 now gives
$ P_(psi,K)=O[H] e_psi $
freely, since reduction of the lattice injects into the residual group by saturation and the reduced orbit spans it.

#sub[Comparing the two coordinates over the integers]
Put $C=Gal(F\/K)$ and choose a generator with character value $zeta_p$. The map $Z_p [C] arrow.r Z_p ⊕ O$ evaluating at one and at $zeta_p$ has image the pairs agreeing modulo $p,lambda$. Indeed multiples of the norm element give $(p,0)$ and the augmentation ideal gives $0 ⊕ lambda O$. Tensor the exact sequence with $U$. Since $H^0 (K,M)=0$, global degree one is identified with the kernel of the residual difference. Rational Shapiro and the preimage definition impose exactly the finite conditions on both coordinates.

The first residual image is unramified above the $r_i$. The other maps injectively to their inertia by §11. Thus the two images intersect trivially. The integral image of $P_F$ is exactly
#note[$ p P_K ⊕ lambda P_(psi,K). $]
For the dual module apply the same evaluation map, now with inverse character, to $W[C]$ and tensor with $Q_p\/Z_p$. The resulting surjection has kernel $M'$ embedded as the norm line at level $p$, since this line is killed and has the required order. The induced maps preserve the discrete finite conditions by rational functoriality.

#pagebreak()

#head[13   /   THE DUAL GROUP][All classes come from the relaxed group]
Since both target dual groups vanish, §12 shows that every class of $D'_F$ comes by restriction from $H^1 (K,M')$. Indeed the norm-line inclusion in Shapiro is the constant function inclusion. The lift is unique by vanishing of global invariants. At $S$ use splitting, and at good primes outside $m$ inertia is unchanged in $F\/K$. The discrete finite condition there is the unramified group, since rational Frobenius coinvariants surject onto divisible coinvariants. The injection on inertia homomorphisms gives the residual unramified condition. At the $r_i$ all residual classes become unramified because local inertia has index $p$ upstairs. Thus the exact preimage is the group relaxed above $m$.

#sub[Counting the independent inertia values]
By §8 and duality its inertia tuples are the annihilator of the orbit of $w_R$ in the dual of $R^d$. This follows from the same change of local conditions as §3, now with zero base dual group over $K$. The cyclic basis splits off $R w_R$, and the $k$-dual of the regular representation is regular. Therefore
$ D'_F ≅ R^(d-1) $
with trivial $C$-action. At $p$ the classes restrict to the diagonal copies over $F$ of the $h$ local lines above $p$ over $K$. Their target identifies with $R$. The image surjects onto it. In fact the corestriction of the relaxed dual group over $K$ to the relaxed dual group over $Q$ is onto. In inertia coordinates it sums over $H$ above each split prime. Pair regular modules by the coefficient of the identity in $x iota(y)$, with $iota$ induced by group inversion. To see surjectivity, identify the annihilator using the basis of §8, taking the dual basis and summing its coefficients. Its augmentation is the annihilator in the augmented basis by §8.

Now apply §4. The image of localization has nonzero augmentation, hence equals $R$ since $R$ is local. The kernel is free of rank $d-2$ over $R$. This proves the formula for $D'_(F,0)$. At other good primes, unramified classes can still have nonzero localizations.

#pagebreak()

#head[14   /   DETECTION AWAY FROM THE CONDUCTOR][Why the everywhere local kernel vanishes]
In fact let $J\/Q$ be any finite Galois $61$-extension. We claim
#note[$ Sha_strict (J)=0 . $]
The residual group on $E[p]$ and $i$ remains $GL_2 (k) times {±1}$, since this group has no nontrivial $p$-group quotient. By vanishing of global invariants it suffices to detect the images of nonzero classes in $H^1 (J,M')$. Indeed any nonzero subgroup of the discrete cohomology contains a nonzero element of order $p$ and the first layer maps isomorphically onto this torsion.

A cocycle representing a nonzero class restricts to a surjective homomorphism on $G_(J B)$ by the central sign and simplicity, with $B$ as in §5. Prescribe as Frobenius type a pair consisting of $diag(1,2)$ and the positive sign. By varying a lift by $G_(J B)$ one can prescribe a nonzero projection of the cocycle value to the trace-free diagonal. Chebotarev realizes this in the finite extension defined by the residual action and the cocycle at infinitely many good places of $J$, avoiding any finite set. Conjugacy changes neither the nonvanishing nor its meaning in Frobenius coinvariants.

#sub[Passing from finite to divisible coefficients]
There the two elliptic eigenvalues lift to distinct $p$-adic units with unit difference by Hensel’s lemma. The corresponding eigenlines split the integral lattice. As $chi$ is locally trivial, the trace-free diagonal of $W$ in this basis is a direct summand with trivial local action, reducing to the tested line. On the associated divisible summand the projection of the unramified class remains nonzero. It is a nonzero character of the unramified quotient with values in the subgroup of order $p$ of $Q_p\/Z_p$.

Thus every nonzero class killed by $p$ is detected at infinitely many good places. In particular the kernel above $p$ in §13 can be arbitrarily large even though its everywhere locally trivial subgroup is zero.

#pagebreak()

#head[15   /   THE INDEX][Measuring the actual higher Chow classes]
Let $Z_F=Z_p [H times C] z_F$. By the norm relation and splitting of every $r_i$ in $K$, the two coordinates of $z_F$ under §12 are
$ (A_m z_K, lambda^d e_psi), quad A_m=product_i A_(r_i)(1). $
Here $A_m$ denotes only this product. Each $A_(r_i)(1)=-4 a_(r_i)^2$ has valuation two by §3. Thus $val_p (A_m)=d$. Both coordinates have nonzero determinant.

The index of $Z_p [H times C]$ in the product of the two coefficient rings has length $h$ by §12. Multiplication by the coordinates contributes $d h$ in each factor, since $O\/lambda=k$. The image of the full finite Selmer lattice has index of length $2h$ in the same ambient product by §12. Hence
#note[$ len(P_F\/Z_F)=h + d h + d h -2h=(2d-1)h. $]

#sub[The elementary divisors over the smaller group]
One can also recover the quotient as a $Z_p [H]$-module. In the bases $p z_K,lambda e_psi$, absorb the unit of the first coordinate. The relations on $Z_p [H] ⊕ O[H]$ have form
$ (p^(d-1) a, lambda^(d-1) b), quad overline(a)=overline(b) in k[H]. $
First impose the separate relations $p^d$ and $lambda^d$. The second summand becomes a free $k[H]$-module of rank $d$ with basis $1,lambda,…,lambda^(d-1)$ since $d<60$. The remaining relation identifies its last basis element with the negative of $p^(d-1)$ in the first summand. Thus
$ P_F\/Z_F ≅ (Z\/p^d Z)[H] ⊕ k[H]^(d-1). $
This decomposition is asserted only after restricting to $H$. In particular the second term has the same length as $D'_F$ and the first term accounts for the nonunit in the determinant.

#pagebreak()

#head[16   /   ANALYTIC COMPARISON][No unit assumption on the two axes]
Use the finite value, determinant bases and unaveraged orbit convention of #ot, §§15–19. The evaluation there up to the unit test uses only squarefree conductor outside $S$, odd degree and the local types at two and eleven. For a character $rho$ of $H times C$ of primitive conductor $t$ it contributes the factor
$ (25-rho(5)^2)(1+rho(11)) Lv(chi rho,0)
 product_(r ∣ j m\/t) A_r (rho(r)) $
to the rational absolute product, with outside multiplier $44^(p h) Delta_F$. The latter is a unit at 61. All primes of $j m$ are inert in $Q(i)$, so the generalized Bernoulli argument of #ot, §19, still gives units. The factors from primes of $j$ are units even for imprimitive characters by their residual type $g_0$.

For a character nontrivial on $C$, every $r_i$ divides $t$. For each of the $h$ characters trivial on $C$, no $r_i$ divides $t$ and $rho(r_i)=1$ by splitting in $K$. Thus the entire nonunit contribution is $A_m^h$ up to sign. No factor is zero. With §§13 and 15 this gives
#note[$ val_p (D_F (z_F) \/ Lv_F (T,2))= d h
 =len(P_F\/Z_F)-len(D'_F). $]
All finite local corrections are zero in the Euler-normalized convention. At $S$ use splitting and #ot, §14. The other primes have good unramified coefficients over $F$, including those over $j m$. There is no global torsion on the two lattices by §2. This proves the theorem. #endproof

#sub[Scope]
For $b=2$, $K=Q$, the three lengths for the orbit quotient, dual group and kernel above 61 are seven, three and two. Their construction is existential by Chebotarev. The full degree-two function has the same seven polar factors as in #ot, §20. Identifying all integral factors at other primes and treating general K3 surfaces remain open in this argument.

#pagebreak()

#head[17   /   INTERPRETATION AND CHECKS][Three different groups]
The arithmetic Brauer group gives a further distinction. For the fields $J$ of §14,
$ (Br(X_J)\/Br_0 (X_J))[61^infinity]=0, $
where $Br_0$ is the image of the field Brauer group. Indeed $A'$ has zero invariants by §14. The geometric Picard group is a free lattice and the action on it factors through a group of order dividing twelve. Twisting by the sign fixes the two-torsion representation. Over the two-torsion splitting field and $Q(i)$ the exceptional divisors, the factor divisors and the mixed line are all defined, giving the assertion first rationally and hence on the lattice. Continuous homomorphisms from the remaining profinite subgroup to this lattice vanish. The algebraic quotient injects by Hochschild–Serre into degree one of this Picard group, killed by twelve by transfer. This proves the displayed vanishing.

Thus the large correction on page 16 counts the full finite Selmer group of a discrete geometric module. Replacing it with the arithmetic Brauer quotient or the everywhere local kernel would miss $(d-1)h$ in the valuation.

#sub[Finite stress tests]
Run #raw("python verify_nonunit.py") with Python 3.10 or later and #raw("python-flint==0.9.0"), with assertions enabled. The script uses four fixed families of test matrices, including scalar and triangular new blocks. It checks all 61 shifts in each of 56 steps, tests the degree of the interpolating polynomial by finite-field power sums, and checks the last adjugate coordinate by the characteristic polynomial recurrence. The matrices test the linear algebra in §§7 and 10. They do not stand for computations in specific Chebotarev fields.

#sub[Dependence on other work]
The input #ot is the linked research draft at revision #raw("6692d52"). Its geometric certificate, arithmetic descent and archimedean calculation are dependencies of the theorem. The norm relation is that of #link(llz+"#page=26")[Lei–Loeffler–Zerbes]. For cohomological conventions see #link(bk)[Bloch–Kato, §§3–5] and #link(mil)[Milne, Arithmetic Duality Theorems, Chapter I]. This note makes no claim to priority or external peer review.

#pagebreak()

#head[18   /   A GENERAL LOCALIZATION TEST][How often does a good place detect a class?]
#set text(size:12.05pt)
Let $Y$ be a K3 surface over a number field $J$, now with an arbitrary odd prime $p$. Set $W=T_p Br(Y_(overline(J)))$, $A=W ⊗ (Q_p\/Z_p)$, $k=FF_p$ and let $Gamma$ be the compact Galois image on $W$. Assume $W\/p$ is absolutely irreducible and nontrivial and $H^1 (Gamma,W\/p)=0$ for continuous cohomology. Write $e(g)=dim_(Q_p) ker(g-1 ∣ W ⊗ Q_p)$, and give $Gamma$ probability Haar measure.

#note[*Proposition.* For any finite subgroup $B_0$ of $H^1 (J,A)$ the good places where some class in $B_0$ has nonzero localization have natural density
$ 1-integral_Gamma abs(B_0)^(-e(g)) dif g . $
The same formula applies to every subgroup of $B_0$.]

Write $B_0$ as the direct sum of cyclic groups with generators $b_i$ of orders $p^(a_i)$. These classes lift uniquely in cohomology to $W\/p^(a_i)$ by zero invariants. Restrict their cocycles to the kernel of the action on $W$. The resulting joint homomorphism is onto $⨁_i W\/p^(a_i)$. Indeed the reductions represent $p^(a_i-1)b_i$ and are independent even on the kernel by inflation–restriction. A proper submodule of the direct sum modulo $p$ would give a linear relation by absolute simplicity. Now apply Nakayama. Hence the joint Galois image has uniform independent values on the coefficient groups over each element of $Gamma$.

At all but finitely many primes the classes and the module are unramified. For arithmetic Frobenius $g$ the local test is projection to
$ A\/(g-1)A=(W\/(g-1)W) ⊗ (Q_p\/Z_p). $
The finite torsion of the integral quotient disappears and its free quotient has rank $e(g)$. The values modulo $p^(a_i)$ project surjectively to the $p^(a_i)$-torsion of this divisible quotient. Consequently the conditional probability of simultaneous vanishing is exactly $abs(B_0)^(-e(g))$.

#pagebreak()

#head[19   /   PASSAGE TO DENSITY][The exceptional set and an exact proportion]
#set text(size:12.03pt)
To justify the density limit, take the algebraic Zariski closure of $Gamma$ in the general linear group. On each geometric component the rank of $g-1$ is maximal off a proper closed subset. Its intersection with that component of the compact group has measure zero. Indeed the intersection with the identity component is Zariski dense there, by the finite component decomposition. Translate back to this subgroup. If a proper closed subset had positive measure, choose an irreducible one of smallest dimension. Its distinct translates intersect in smaller dimension, hence in sets of measure zero. There can only be finitely many translates of positive equal measure. The stabilizer then has finite index and is Zariski dense by connectedness. This contradicts properness.

Off that null set the local test is locally constant. In a fixed-rank neighborhood choose independent columns of $g-1$ and a nonzero minor to describe their rational span as a graph. After a fixed change of integral basis at the point, this graph varies continuously with integral entries nearby. Projection to its complementary free quotient modulo any fixed power of $p$ is therefore locally constant. The detection set is invariant under conjugacy, since coboundaries die in coinvariants. Its boundary has measure zero. Approximate it from inside and outside by unions of cosets of open normal subgroups, taking conjugacy-stable unions. Finite Chebotarev yields the formula of §18. #endproof

#sub[Application to the surface in §1]
For any $J$ as in §14 the hypotheses hold. The joint $p$-adic image on the Tate module of $E$ and $i$ contains the pure central sign. Indeed $E$ has good reduction at two and adjoining the odd-degree field $J$ cannot introduce $i$ over the $p$-power torsion field. The sign acts by minus one on $W$, killing degree-one group cohomology. The elliptic image is open by #link(ser)[Serre’s theorem]. Since $det Ad^0=1$, the determinant on $W$ records the sign, with each half of measure one half. On the positive half the trace-free centralizer has dimension one off the scalar locus. On the negative half a fixed vector requires trace zero. Both exceptional loci have measure zero by openness. Therefore the density for any $B_0$ is
#note[$ (1-abs(B_0)^(-1))\/2. $]
In particular each nonzero class of order 61 is detected at a set of good places of natural density $30\/61$.