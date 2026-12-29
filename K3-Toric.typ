// Typst 0.15. Self-contained. Compile with typst compile K3-Toric.typ
#set document(title:"A leading coefficient formula for K3 surfaces of elliptic self-product type",author:"Research note",keywords:("K3 surfaces","Waldspurger formula","Picard rank","Birch and Swinnerton-Dyer"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXVII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) K3 leading coefficients and toric periods #h(1fr)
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


#let Fil=math.op("Fil")
#let calU=math.cal("U")
#let diag=math.op("diag")
#let eg=math.upright("ét")
#let cst="https://msp.org/ant/2014/8-10/ant-v8-n10-p05-p.pdf"
#let bsd="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf"
#let fh="https://www.math.iitb.ac.in/~dprasad/comp2013.pdf"
#let fhorig="https://annals.math.princeton.edu/1995/142-2/p04"
#let blg="https://arxiv.org/pdf/1010.2561"
#let sol="https://arxiv.org/pdf/1006.5752"
#let sz="https://arxiv.org/pdf/0911.2261"
#let orth="https://github.com/huiminZheng-collab/K3-BSD/blob/2e9fae67935349bdbdc4282cd88f8cc9dc29751c/K3-Orthogonal.pdf"
#let fisher="https://www.dpmms.cam.ac.uk/~taf1000/papers/desc11.pdf"
#let manin="https://arxiv.org/pdf/1703.02951"
#let mass="https://jvoight.github.io/quat/quat-book-v0.9.14.pdf#page=408"
#let Sym=math.op("Sym")
#let ad=math.op("Ad")
#let GL=math.op("GL")
#let KM=math.op("Km")
#let Ind=math.op("Ind")
#let NN=math.op("N")
#let FrakN=math.frak("N")
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calH=math.cal("H")
#let calP=math.cal("P")
#let calT=math.cal("T")
#let calR=math.cal("R")
#let calE=math.cal("E")
#let Sha=math.upright("Ш")
#let ttors=math.upright("tors")
#let dR=math.upright("dR")
#let Cl=math.op("Cl")
#let PGL=math.op("PGL")
#let loc=math.upright("loc")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:21.4pt,weight:"bold",hyphenate:false)[#set par(justify:false)
A leading coefficient formula for K3 \ surfaces of elliptic self-product type]
#v(5pt)
#tops[Quadratic twists, definite quaternion algebras and abelian BSD]
#v(7pt)
Let $K$ be totally real and $E\/K$ a non-CM elliptic curve. Assume that $[K:Q]$ is even or that $j(E)$ is nonintegral. Consider the Kummer surface of its square. More generally we allow a K3 surface with a geometric algebraic correspondence identifying its transcendental part with the symmetric square of $H^1 (E)$, subject to the real sign condition in §2.

#note[We express the full finite degree-two leading coefficient at $s=2$ by class number residues, an archimedean period and a positive rational number. The latter is a product with integral exponents of explicit quantities involving definite quaternionic heights and arithmetic of rank-zero elliptic curves over CM fields.]

We first obtain an exact identity with auxiliary elliptic central values by potential modularity, Solomon induction and two applications of quadratic nonvanishing. For the arithmetic substitution we assume the analytic rank-zero cases, including rank equality, of #link(bsd)[OpenAI, _The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields_, Theorem 1.1] at the linked revision. We have not independently verified that preprint.

The proof keeps all bad Euler factors. At conductor eleven it gives $1\/22$ for the transcendental value divided by the specified comparison determinant. An independent period calculation checks this constant. Sections 19–21 give a comparison outside finitely many primes, using a separate Selmer input.

#small[The formula uses auxiliary elliptic Tate–Shafarevich groups. Identifying its arithmetic factor with the intrinsic integral Bloch–Kato determinant of the surface is a further question. No claim of priority or peer review is made.]

#pagebreak()

#head[02   /   STATEMENT][The coefficient and the auxiliary fields]
#set text(size:11.74pt)
Write $T_X$ for the orthogonal complement of the divisors in geometric degree two, without twist. Suppose a correspondence over $overline(K)$ with rational coefficients induces an isomorphism from $Sym^2 H^1 (E)$ to $T_X$ on Betti cohomology. We require that the quadratic or trivial character $chi$ on its line of maps be totally even. Section 3 constructs the character and shows that the condition is intrinsic. This includes $KM(E times E)$ with $chi=1$.

All global $L$-functions in the statement include every finite factor and omit the archimedean ones. Write $rho_K=rank NS(Xb)^(G_K)$. Use $C_"div"$ from §4 and a nonzero invariant differential $omega$ on $E$. Set
$ calP_K = (2 pi)^([K:Q]) product_(tau: K arrow.r.hook RR) Omega_tau, quad
 Omega_tau = integral_(E_tau (cc)) |omega|_cc , $
with complex measure $2 d x d y$ in a coordinate with differential $d x+i d y$.

#note[*Theorem.* With the rank-zero BSD input in §1, the leading coefficient is
$ lim_(s arrow.r 2)(s-2)^(rho_K) L_K (H^2 (X),s)
= C_"div" calP_K product_i calA_(F_i)^(m_i). $
The fields $F_i$ and signed integers $m_i$ are chosen in §5. Each positive rational factor $calA_F$ is given in §6. The formula holds for any choices satisfying the construction.]

The analytic formula preceding the BSD substitution is in §13. For the untwisted self-product Kummer surface, $calP_K$ is $D_K$ times the comparison determinant of §15, where $D_J=|"disc"(J)|$ denotes the absolute field discriminant. The same determinant convention with a transported basis is given in §16 for general $X$. The point $s=2$ is the right edge for degree two. The functional-equation centre is $3\/2$.

#pagebreak()

#head[03   /   GEOMETRIC DESCENT][A single quadratic character]
#set text(size:11.86pt)
In odd degree the hypothesis on $j$ guarantees potential multiplicative reduction at a place which stays potentially multiplicative in every finite extension. In even degree no local reduction condition is needed. The surface has geometric Picard rank nineteen. The source of the correspondence is the symmetric quotient of the middle Künneth term, identified rationally with the symmetric subspace by averaging. On the target use the transcendental projector. The divisor projector is given by the inverse intersection matrix over a splitting field and descends by rational transfer.

Let $f$ be the resulting isomorphism. Its Betti realization is invertible, so the same is true on all étale realizations by comparison. Choose a finite Galois field of definition. Over this field and its finite extensions, the symmetric square is absolutely irreducible with scalar commutant by Serre’s open image theorem. Thus every conjugate correspondence induces a scalar multiple of $f$ in étale cohomology.

By comparison these scalars are rational, since at a fixed complex embedding the maps are rational Betti matrices and one can divide corresponding nonzero entries. Relations on realizations are preserved by conjugation. The line therefore affords a rational character of finite order $chi$, and
$ T_(X,ell) ≃ Sym^2 H^1_eg (overline(E),Q_ell) ⊗ chi. $
The same argument compares any two such maps. Taking determinants in twist one gives $chi=det(T_(X,ell) (1))$ since $det H^1_eg (overline(E),Q_ell)=Q_ell (-1)$. Here the determinant is taken after twisting the whole ternary representation.

#sub[Examples]
For the self-product Kummer surface the Künneth splitting, blowup and quotient give the correspondence over $K$. For $KM(E times E^b)$ with $E^b$ a quadratic twist by a totally positive $b$, the same construction uses the isomorphism over $K(sqrt(b))$. Its sign is the character of that extension. These examples also explain the restriction on the real signs.

#pagebreak()

#head[04   /   THE ARTIN CONTRIBUTION][Residues without a splitting assumption]
#set text(size:11.93pt)
Put $N=NS(Xb) ⊗ Q$. Write the rational character of a positive multiple $m N$, on a finite Galois splitting group $G$, as an integer combination $sum_j a_j Ind_(J_j)^G 1$ by Artin induction. Let $B_j$ be the fixed fields of the subgroups $J_j$. Define
$ C_"div" = (product_j kappa_(B_j)^(a_j))^(1\/m), quad
 kappa_B=frac(2^(r_1) (2 pi)^(r_2) h_B R_B, w_B sqrt(D_B)). $
Here $h_B,R_B,w_B$ denote class number, regulator and number of roots of unity. The signature is $(r_1,r_2)$. Take the positive real root.

Indeed $L_K (N,s-1)^m= product_j zeta_(B_j)(s-1)^(a_j)$ by Artin formalism. The exponent of the pole is $sum_j a_j=m rho_K$ by Frobenius reciprocity. The analytic class number formula gives the stated coefficient. Meromorphy follows from Brauer induction and the sign is fixed by positivity for real $s>2$, since the character is rational and Frobenius has finite order on inertia invariants.

#sub[The self-product]
In this case the two factors and the diagonal are independent and span the divisors of the square rationally since $End(overline(E))=ZZ$. Blowing up and passing to the Kummer surface adds the permutation representation on $E[2] times E[2]$. If $K_j$ are the fields of definition of one representative from each orbit of these sixteen points, then
$ C_"div"=kappa_K^3 product_j kappa_(K_j), quad
 rho_K = 3 + "#" "orbits". $
There is no need to assume rational two-torsion. For every surface of §2 the direct sum decomposition in degree two gives $L_K (N,s-1)L_K (T_X,s)$ also at bad places by taking inertia invariants on both summands.

#pagebreak()

#head[05   /   GLOBAL DESCENT][Integral exponents and modular fields]
#set text(size:11.8pt)
Write $S_E=Sym^2 H^1 (E)$. If $chi=1$, start with the single field $K$ of multiplicity one. Otherwise let $K_chi$ be its totally real quadratic field and start with $K_chi$ of multiplicity one and $K$ of multiplicity $-1$. Indeed
$ L_K (S_E ⊗ chi,s) = L_(K_chi)(S_E,s) \/ L_K (S_E,s) $
in the nontrivial case. This is the projection formula for induction, valid for every finite local factor.

For each starting field $J$, take a finite totally real Galois extension $L\/J$ over which $E$ is modular. For instance use #link(blg+"#page=74")[BLGGT, Corollary 5.4.2] for the regular weight-one system $H^1 (E)$ with alternating pairing and multiplier $epsilon_ell^(-1)$, where $epsilon_ell$ is cyclotomic. Irreducibility over finite extensions follows from the open image theorem.

By #link(sol)[Solomon induction, as stated by T. Dokchitser], on $G=Gal(L\/J)$ we have
$ 1_G=sum_H n_H Ind_H^G 1, quad n_H in ZZ, $
with quasi-elementary, hence solvable, $H$. The curve is modular over each $F=L^H$ by #link(blg+"#page=35")[BLGGT, Lemma 2.2.2]. Give $F$ multiplicity $n_H$ times the starting multiplicity. This yields the list $(F_i,m_i)$ and the identities
$ L_K (T_X,s)= product_i L_(F_i)(S_E,s)^(m_i), quad
 sum_i m_i [F_i:K]=1. $
The second equality follows by dimensions. Artin formalism for the first includes ramified factors, since permutation representations are induced from the trivial representation and induction commutes with the local Euler product. The equality begins in the region of absolute convergence. Section 13 shows every factor is regular and nonzero at two.

#pagebreak()

#head[06   /   THE ARITHMETIC FACTOR][What must be computed over each field]
#set text(size:11.6pt)
Fix $F$ in §5, $d=[F:Q]$. Choose a twist $E'=E^a$ over $F$ with conductor $FrakN$ and a CM quadratic extension $M\/F$ as in §7. Thus $L(E'\/M,1) != 0$. Choose $omega'$ with $phi^*omega=sqrt(a) omega'$ for the twist isomorphism $phi:E' arrow.r E$. Define
$ b_M=product_(w " finite") |omega'\/omega'_w|_w, quad U=[calO_M^×:calO_F^×], $
where $omega'_w$ generates the Néron differential line over $M_w$, and a uniformizer has absolute value $q_w^(-1)$. Put
$ calB_M = frac("#" Sha(E'\/M) product_(w " finite") c_w (E'), ("#" E'(M)_ttors)^2). $
Here $c_w$ counts residue-field points of the component group. Let $n_v=ord_v FrakN$. All conductor places split in $M$ except possibly one inert place of exponent one. With $q_v$ the residue cardinality define
$ C_F = product_(v|FrakN) (1+eta_v (ϖ_v) q_v^(-1))
 product_(n_v>=2) L_v (S_E,2), $
where $eta$ is the character of $M\/F$ and $ϖ_v$ is a uniformizer. The local factors use the full inertia-invariant symmetric square. Sections 8–9 define a positive rational number $calH_F$ by a toric sum and an averaged norm.

#note[With $h_F$ the ordinary class number, our factor is
$ calA_F=frac(|zeta_F (-1)| h_F^2 U^2 C_F, 2^d D_F^2 calH_F)
 frac(b_M, |NN_(F\/Q) (a)|) calB_M . $]

The rationality of $zeta_F (-1)$ is the classical Klingen–Siegel theorem. All other quantities are algebraic counts, norms or rational local values. For potential multiplicative reduction the symmetric square loses the quadratic twist and its inertia-fixed line has geometric Frobenius one. In the potentially good case compute traces on inertia invariants by averaging over the finite inertia image. The traces on elliptic cohomology of the resulting Frobenius lifts and their powers are rational by the good reduction model after extension, where they are traces of endomorphisms of the reduced curve.

#pagebreak()

#head[07   /   AUXILIARY CHOICES][Two nonvanishing twists]
#set text(size:11.85pt)
If $d$ is even take $E_0=E_F$. For odd $d$ the degree of $K$ is odd too. In this odd case choose a place $t$ of $F$ with nonintegral $j$. By Tate uniformization and weak approximation take a quadratic twist $E_0$ having multiplicative reduction at $t$. Write $N_0$ for its conductor.

For an elliptic curve $A$ here and a quadratic character $xi$ unramified at all primes of the conductor $N$ of $A$, the global root number satisfies
$ w(A^xi)=w(A)(-1)^r product_(v|N) xi_v (ϖ_v)^(ord_v N), $
where $r$ counts odd real signs. Indeed unramified twisting multiplies each bad epsilon sign by the indicated conductor power. At good finite places the ratio is $xi_v (-1)$ by the quadratic Gauss sum identity, including at dyadic places. The real discrete series is unchanged by the sign twist. Global reciprocity supplies $(-1)^r$.

In both cases prescribe $xi$ trivial on $N_0$ and odd at zero or one real place according as $w(E_0)=1$ or $-1$. Weak approximation gives an initial character of root number $+1$ for the twist. We may require ramification at a further good place. By #link(fhorig)[Friedberg–Hoffstein], in the form of #link(fh+"#page=29")[Anandavardhanan–Prasad, Theorem 10.6], some character with these prescriptions has nonzero central value. Write $E'=E_0^xi=E^a$.

Now prescribe $eta$ odd at all real places and trivial at all places dividing the new conductor $FrakN$, with one exception if $d$ is odd. In odd degree prescribe the nontrivial unramified character at $t$, which still has exponent one. Since $w(E')=1$, the same two steps give $L((E')^eta,1) != 0$. The field $M$ of $eta$ is CM. By quadratic base change
$ L(E'\/M,1)=L(E'\/F,1) L((E')^eta\/F,1) != 0. $

#pagebreak()

#head[08   /   TORIC DATA][The definite quaternionic vector]
#set text(size:11.92pt)
Let $sigma$ be the unitary cuspidal representation of $GL_2 (bb(A)_F)$ of the curve $E'$, of parallel weight two and trivial central character. Its Jacquet–Langlands transfer $pi_B$ to the quaternion algebra $B$ ramified at all real places and also at $t$ if $d$ is odd exists. Indeed the number of these places is even and in the latter case $sigma_t$ is an unramified twist of Steinberg. The field $M$ embeds in $B$, being nonsplit at every ramified place.

Use the trivial character on the torus. At split torus places the quaternion algebra is split. At nonsplit finite places away from $FrakN$ the representation is spherical. At a division place the transfer is an unramified quadratic or trivial character of the reduced norm, trivial on the unramified quadratic field by the parity of its norm valuations. At infinity the transfer is trivial. These are precisely the local signs for the Waldspurger formula, by the split case, the unramified case and the special representation case of #link(cst+"#page=35")[Cai–Shu–Tian (CST), Lemma 3.1] or the Tunnell–Saito criterion.

#sub[Local orders]
Choose an order $R$ in $B$ containing $calO_M$ with the following completions. At a split conductor place use an Eichler order of level $ϖ_v^(n_v)$ with the torus diagonal. At a division place take the maximal order. Elsewhere use a maximal order containing the regular action of $calO_(M,v)$ on itself. Such choices can agree with one fixed order almost everywhere and then intersect to give $R$.

Take a nonzero vector $f$ in the finite level $hat(R)^×$-fixed line of $pi_B$, with its trivial infinity type. This line is one-dimensional by newform theory and the division-place description. It is a pure tensor. These choices agree with #link(cst+"#page=16")[CST, Definition 1.7] for ring conductor one.

#pagebreak()

#head[09   /   FINITE SUMS][Averaging before taking the quotient]
#set text(size:11.9pt)
Let $Z=B^× ∖ hat(B)^× \/ hat(R)^×$, with hats denoting finite adelic objects. For $g in Z$ set
$ w_g = |(B^× inter g hat(R)^× g^(-1)) \/ calO_F^×|. $
Choose representatives in this expression. The weights are well-defined, positive and finite by definiteness. Regard $f$ as a function on $Z$. Our normalization uses
$ P=sum_(x in Cl(M)) f(x), quad
 A=frac(sum_(g in Z) |f(g)|^2 \/w_g, sum_(g in Z) 1\/w_g), quad
 calH_F=frac(|P|^2,A). $
The argument $x$ is mapped to $Z$ by the fixed embedding of finite ideles. We use the entire ordinary class group, counting multiplicities. We prove $P != 0$ in §13.

#sub[Rationality]
The eigenline can be taken over $Q$. On the finite set the spherical double cosets away from the conductor act by integral matrices. Include the trivial central character condition. The prescribed degree-one Hecke eigenvalues are the rational elliptic traces in the integral normalization. The common eigenspace is a line by multiplicity one, Jacquet–Langlands and the local dimensions of §8. One-dimensional automorphic characters of $B^×$ cannot share the cuspidal eigenvalues, for example by the good-place size bound. Thus a rational generator exists and $calH_F$ is rational and independent of scaling.

#sub[The two volumes]
Use #link(cst+"#page=23")[CST, §2, equation (2-1)] with their measures. On the quaternionic quotient of volume two, the integral of $|f|^2$ is $2A$. Indeed the orbits before quotienting by the finite idele centre have relative weights $1\/w_g$ by orbit integration. Passing through the compact central class quotient preserves the average of a central-invariant function. Indeed, if $H_g$ is the stabilizer in $Cl(F)$, the quotient stabilizer has size $w_g |H_g|$. Before quotienting the orbit has total weight $h_F \/ (w_g |H_g|)$. The common factor cancels.

#pagebreak()

#head[10   /   WALDSPURGER][A formula with fixed measures]
#set text(size:11.7pt)
Write $L^c$ for the product including archimedean local factors, without conductor powers. Thus $zeta_F^c (2)=pi^(-d) zeta_F (2)$. On $M^× bb(A)_F^× ∖ bb(A)_M^×$ the volume is $2 L^c (1,eta)$. The integral of $f$ is
$ 2 L^c (1,eta) P \/ h_M. $
Indeed the finite quotient relevant to the function is a quotient of $Cl(M)$ by the image of $Cl(F)$. The pushforward of uniform probability is uniform whatever the size of the capitulation kernel.

Let $L^c_M$ denote the central base-change value of $sigma$ and $L^c_"ad"$ the adjoint value at one. Put $I_v$ equal to the integral over $M_v^× \/F_v^×$ of the matrix coefficient of $f_v$ paired with itself and divided by its squared norm. Use multiplicative measures formed from self-dual additive measures multiplied by the local zeta factor at one and divided by the absolute value. At a split place take the product measure on the two factors and then the quotient. These are #link(cst+"#page=24")[CST’s measures, pp. 2543–2544]. Put
$ beta_v=frac(L_v (1,eta) L_("ad",v),L_(M,v) zeta_v (2)) I_v . $
By Waldspurger’s formula in the normalization of #link(cst+"#page=23")[CST (2-1)] we obtain
$ frac(2 L^c (1,eta)^2 calH_F,h_M^2)
= frac(L^c_M zeta_F^c (2), 2 L^c_"ad") product_v beta_v . $

#note[We evaluate this identity directly. It avoids converting between Petersson norms on different quotients. In particular all class sums below are absolute sums and the quaternionic norm in $calH_F$ is an average.]

#pagebreak()

#head[11   /   FINITE PLACES][A split torus]
#set text(size:11.65pt)
At a finite place put $q=q_v$ and
$ d_v=frac(product_(w|v) D_(M,w)^(-1\/2),D_(F,v)^(-1\/2)), $
using norms of the local differents over the prime field’s completion. Thus $product_v d_v=sqrt(D_F \/D_M)$ over finite places. The quotient of unit groups has volume $d_v$, since the zeta factors cancel the residue-unit fractions.

Suppose $M_v$ is split. Use the Kirillov model of $sigma_v$ with additive character of conductor zero. Normalize its newvector on the diagonal to have value one at the identity. Write $W_j$ for its value at $diag(ϖ_v^j,1)$. The vector is constant on unit shells, zero for $j<0$ and
$ sum_(j>=0) W_j = L_v (1\/2,sigma), quad
 I_v = d_v frac(L_(M,v),sum_j |W_j|^2). $
Indeed the first identity is the newvector zeta integral. The second follows by using the invariant Whittaker pairing with unit volume one and summing its translates. The numerator is the square of the real sum. Absolute convergence follows from temperedness. See #link(cst+"#page=24")[CST, §2A] for the local pairing.

If $n_v=0$, with Satake parameters $alpha,alpha^(-1)$,
$ W_j=q^(-j\/2) sum_(i=0)^j alpha^(j-2i), quad
 sum_j |W_j|^2=frac(zeta_v (1)L_("ad",v),zeta_v (2)). $
The second identity follows by summing geometric series, with repeated roots by continuity. If $n_v=1$ we have $W_j=(± q^(-1))^j$ for $j>=0$, giving squared norm $zeta_v (2)=L_("ad",v)$. If $n_v>=2$ the standard factor is one since the central character is trivial, so only $W_0$ remains. Therefore $beta_v\/d_v$ is respectively $1$, $1+q^(-1)$ or $(1+q^(-1))L_("ad",v)$.

#pagebreak()

#head[12   /   LOCAL FACTORS][Fields and real places]
#set text(size:11.75pt)
At an inert place outside $FrakN$ the torus modulo the centre fixes the test vector, so $I_v=d_v$. For the spherical parameters $alpha,alpha^(-1)$ the base-change factor is
$ L_(M,v)=((1-alpha^2\/q)(1-alpha^(-2)\/q))^(-1). $
Substitution gives $beta_v=d_v$. At the possible inert conductor place $I_v=d_v$ as well, by §8. Here $L_(M,v)=L_("ad",v)=zeta_v (2)$, giving $beta_v=d_v (1-q^(-1))$.

At a ramified quadratic place $sigma_v$ is spherical by construction. There are two cosets modulo units and the centre, represented by one and a uniformizer of $M_v$. The latter acts on the integral lattice with elementary divisors $1,ϖ_v$. The normalized spherical coefficient there is $q^(1\/2)(alpha+alpha^(-1))\/(q+1)$ by averaging over the $q+1$ neighbours. Put $z=(alpha+alpha^(-1))\/sqrt(q)$ and $h=1+q^(-1)$. Then
$ I_v=d_v (1+z\/h), quad L_(M,v)=(h-z)^(-1), quad
 frac(L_("ad",v),zeta_v (2))=frac(h,h^2-z^2). $
Since $L_v (1,eta)=1$, we get $beta_v=d_v$, also at dyadic ramification.

#sub[The real factors]
The representation on the compact group modulo its centre is trivial. The measure on $cc^× \/RR^×$ has total mass two by the quotient of $2 d x d y\/(pi |z|^2)$ by $d x\/|x|$. The four local factors $L_(M,v)$, $L_("ad",v)$, $L_v (1,eta)$ and $zeta_v (2)$ are $pi^(-2)$, $1\/(2 pi^3)$, $pi^(-1)$ and $pi^(-1)$, respectively. Thus $beta_v=1\/pi$ and altogether
$ product_v beta_v=pi^(-d) sqrt(D_F \/D_M) C_F. $

#pagebreak()

#head[13   /   THE ANALYTIC IDENTITY][Cancelling regulator and measure factors]
#set text(size:11.76pt)
The Rankin–Selberg simple pole for $sigma times sigma^∨$ and its factorization by $zeta_F$ show that the adjoint value is regular and nonzero. The adjoint and $S_E$ have the indicated shift since $End^0 (H^1 (E')) ≃ S_E (1)$, where $End^0$ denotes trace zero here. Quadratic twisting cancels. Local compatibility with the elliptic Weil–Deligne representations, including monodromy (#link(blg+"#page=33")[BLGGT, Theorem 2.1.1(2)], using an auxiliary prime away from the place), gives
$ L^c_"ad"=(2 pi^3)^(-d) L_F (S_E,2), quad
 L^c_M=pi^(-2d) L(E'\/M,1). $
All local products in §12 are nonzero. Thus §7 and the period formula imply $P != 0$.

#sub[The quadratic character value]
The analytic class number formula gives
$ L^c (1,eta)=pi^(-d) kappa_M \/ kappa_F
=2^(d-1) sqrt(D_F \/D_M) frac(h_M,h_F U). $
Indeed the CM logarithm of a real unit is twice its real logarithm. The index of real units times roots of unity in $calO_M^×$ is $2U\/w_M$, and so $R_M \/R_F=2^(d-1) w_M\/(2U)$. This also covers $d=1$.

Solving §10 with the local product gives
$ L_F (S_E,2)=frac(zeta_F (2), (2 pi)^d) sqrt(D_M \/D_F)
 frac(h_F^2 U^2 C_F,calH_F) L(E'\/M,1). $
Using the Dedekind functional equation at two replaces $zeta_F (2)$ by $2^d pi^(2d) |zeta_F (-1)| D_F^(-3\/2)$. Consequently
#note[$ L_F (S_E,2)=frac(pi^d sqrt(D_M),D_F^2)
 frac(|zeta_F (-1)| h_F^2 U^2 C_F,calH_F) L(E'\/M,1). $]
This identity has used no BSD assertion.

#pagebreak()

#head[14   /   ARITHMETIC SUBSTITUTION][The use of abelian BSD]
#set text(size:11.94pt)
At this step only we invoke the analytic rank-zero input of §1. Since $L(E'\/M,1) != 0$, that input gives rank zero, finiteness of the Tate–Shafarevich group and
$ L(E'\/M,1)=D_M^(-1\/2) b_M calB_M
 product_(w " complex") integral_(E'_w (cc)) |omega'|_cc. $
The regulator of the zero lattice is one. There is one complex place over each real embedding $tau$ of $F$. By the convention $phi^*omega=sqrt(a) omega'$ in §6, the corresponding complex integral is $Omega_tau \/ |tau(a)|$, where $Omega_tau$ is evaluated using restriction to $K$. Hence
$ sqrt(D_M) L(E'\/M,1)=
 frac(b_M calB_M, |NN_(F\/Q)(a)|)
 product_(tau:F arrow.r.hook RR) Omega_tau . $
No sign condition on $a$ is needed, since the squared complex modulus of the square root is $|tau(a)|$. The factors at finite places are necessary even in the absence of a global minimal differential. Replacing $a$ by $a c^2$ replaces $omega'$ by $omega'\/c$ and multiplies $b_M$ by $|NN_(F\/Q)(c)|^2$ by the product formula. The expression is unchanged.

#sub[Descent of the real factor]
Substitute into §13 to get exactly
$ L_F (S_E,2)= calP_F calA_F, quad
 calP_F=calP_K^([F:K]). $
Every real embedding of $K$ extends to $[F:K]$ real embeddings of $F$. Taking the signed product in §5 therefore leaves a single copy of $calP_K$. Section 4 supplies the full Artin coefficient including the pole. This proves the theorem. #endproof

#note[No descent of a chosen elliptic point or of a Tate–Shafarevich group is involved. Different auxiliary fields and twists give the same product because each application of §13 is an identity of nonzero values.]

#pagebreak()

#head[15   /   THE REAL COMPARISON][The integral quotient on the Kummer surface]
#set text(size:11.73pt)
For the Kummer surface of $E^2$ use the Betti lattice $H^2_B \/ NS$ with the geometric divisor lattice. Pullback to the blowup and projection to the square identify it integrally with $Sym^2 H^1_B (E)$ in the quotient convention. Indeed #link(sz+"#page=5")[Skorobogatov–Zarhin, Proposition 1.3] gives an isomorphism on geometric Brauer groups. Taking Tate modules, the Kummer sequence identifies the map of these quotient lattices after tensoring at every prime and twisting by one. Betti comparison proves the integral assertion, including at two. On the square one quotients the middle Künneth term by the alternating line.

Take $theta$ in de Rham cohomology with $omega dot theta=1$. Use the images of $omega theta, theta^2$ as a basis modulo the top Hodge line and expand over $Q$ by an integral basis of $calO_K$. Compare with $(2 pi i)^2$ times a basis of the Betti plus lattice at each real place. Denote the absolute determinant by $D_(infinity,K)$.

At a real embedding choose an integral symplectic Betti basis $x,y$ with $c x=x$ and $c y=k x-y$, using primitivity of the fixed line. A plus basis on the symmetric quotient is $x^2,y^2-k x y$. Write $I omega=a_0 x+b_0 y$ for de Rham to Betti comparison. Then $overline(b_0)=-b_0$, $overline(a_0)=a_0+k b_0$ and $|det I|=2 pi$. Adjoining the top column $(I omega)^2$ gives the local determinant
$ frac((2 pi)^4 |2a_0 b_0+k b_0^2|, (2 pi)^3)
 = 2 pi Omega_tau , $
since $Omega_tau=2|"Im" (overline(a_0)b_0)|$. The denominator is the determinant of the symmetric square comparison. The two copies of the embedding matrix of the integral basis contribute $D_K$ in the denominator. Thus $D_(infinity,K)=calP_K \/ D_K$.

#pagebreak()

#head[16   /   THE GENERAL CORRESPONDENCE][Transporting rational bases]
#set text(size:11.87pt)
For the general correspondence in §3 fix its normalization, without assuming it is an isometry. Take $b in K^×$ totally positive with $chi$ the character of $K(sqrt(b))$, using $b=1$ for trivial $chi$. This parameter is independent of the auxiliary twists of §7.

The de Rham map $f_dR$ is defined over a finite extension and transforms under $chi$. To see this, the equalities of conjugate maps on Betti realizations in §3 hold also on de Rham realizations by comparison over a fixed complex embedding. Therefore
$ g=f_dR \/ sqrt(b) $
is defined over $K$. Choose $g(omega theta),g(theta^2)$ as tangent basis as in §15. At each real place transport the two Betti basis vectors of §15 by the corresponding Betti map of $f$, choosing any extending complex embedding. The image lies in the plus space by total evenness. A change of extension changes at most a common sign. These are rational bases. We make no assertion of integral transport under $f$.

Compared with §15, the de Rham columns have each been divided by the local square root, so the absolute determinant in these bases is
$ D_(infinity,K) (X,f,b)=frac(|NN_(K\/Q)(b)|,D_K) calP_K. $
Thus the transcendental arithmetic multiplier relative to these bases is
$ frac(D_K, |NN_(K\/Q)(b)|) product_i calA_(F_i)^(m_i). $

#sub[Intrinsic question]
The rational multiplier depends on the comparison bases. An integral conjecture uses local determinant lattices and their transition factors. The #link(orth)[companion Selmer draft, §§17–19] concerns finiteness and localization in this sign range. Those conclusions alone give neither the lengths of exceptional primary groups nor their equality with the valuations of this multiplier.

#pagebreak()

#head[17   /   CONDUCTOR ELEVEN][A two-point calculation]
#set text(size:11.91pt)
Let $K=F=Q$ and take
$ E=X_0 (11): quad y^2+y=x^3-x^2-10x-20 $
with its minimal differential $omega=d x\/(2y+1)$. See #link(fisher)[Fisher, _Descent Calculations for the Elliptic Curves of Conductor 11_]. Set $a=1$, $M=Q(sqrt(-3))$. The prime eleven is inert, the conductor exponent is one and the local test conditions of §§8–12 hold without needing §7. We will deduce nonvanishing from the toric sum.

The order is maximal in the definite quaternion algebra of discriminant eleven. The #link(mass)[Eichler mass formula] gives $sum 1\/w_g=10\/12$. Each unit group of a left order is finite and cyclic here. Indeed at eleven reduction into $FF_(11^2)^×$ has pro-eleven kernel, and units of a rational definite order have norm one and integral trace of absolute value at most two. Their possible orders are $1,2,3,4,6$. Thus $w_g$ is one, two or three. The mass forces precisely two classes of weights two and three. The unique ideal class of $M$ goes to the class of weight three since its order contains all six roots of unity.

The cusp line is the orthogonal complement of constants. Take values $2,-3$ in weight order. Then
$ P=-3, quad A=(4\/2+9\/3)\/(5\/6)=6, quad calH_F=3\/2. $
Thus §10 gives nonvanishing. Here $C_F=10\/11$, $U=3$ and $|zeta_Q (-1)|=1\/12$. Section 13 gives the exact equality
$ L_Q (S_E,2) = (2 pi) frac(5,22) sqrt(3) L(E\/M,1). $
In particular the average in §9 cannot be replaced by the unnormalized weighted sum with the same constant.

#pagebreak()

#head[18   /   AN INDEPENDENT CHECK][The modular curve period]
#set text(size:11.86pt)
Write $g$ for the normalized weight-two newform at level eleven and $J=integral_(Gamma_0 (11) ∖ calU) |g(z)|^2 d x d y$, with $calU$ here denoting the upper half-plane. The optimal parametrization has degree one since $E=X_0 (11)$. Its Manin constant has absolute value one by #link(manin)[Česnavičius]. Hence $Omega_tau=8 pi^2 J$ and §15 gives $D_(infinity,Q)=16 pi^3 J$.

For completeness unfold the Eisenstein series at infinity, with width one and residue $3\/(12 pi)$ at one. For $lambda_n=a_n (g)\/sqrt(n)$ the unfolded integral is
$ frac(Gamma(s+1),(4 pi)^(s+1)) sum_(n>=1) |lambda_n|^2 n^(-s). $
The Dirichlet series equals
$ frac(zeta(s) L_Q (S_E,s+1),zeta(2s)(1+11^(-s))). $
The good factors follow by the geometric series in §11. At eleven $|lambda_(11^r)|^2=11^(-r)$ and the adjoint factor is $(1-11^(-1-s))^(-1)$. Equating residues gives
$ L_Q (S_E,2)=frac(8 pi^3,11)J=frac(D_(infinity,Q),22). $
Together with §17 this gives $sqrt(3)L(E\/M,1)=Omega_tau \/5$, independently of the BSD input.

The discriminant is $-11^5$. The curve has split multiplicative reduction of type $I_5$ at eleven and good reduction elsewhere. Thus $b_M=1$ and the Tamagawa product is five. The point $(5,5)$ has order five by addition. Reduction at places over three and seven gives groups of orders five and ten respectively, so prime-to-residue-characteristic injection gives exactly five torsion points. With the BSD input one recovers $"#" Sha(E\/M)=1$. This check tests the rational-field normalization only.

#pagebreak()

#head[19   /   INTEGRAL CONSEQUENCE][A comparison outside finitely many primes]
#set text(size:11.74pt)
Here we assume both the arithmetic input in §1 and the conclusions of the #link(orth)[companion research draft, §§16–18]. The analytic identity of §13 and the arithmetic calculation of §14 are independent of that companion draft.

Write $V=T_X (2)$ and $B^+$ for the direct sum over the real places of the rational Betti plus spaces in this twist. Let $t$ be the de Rham quotient by filtration zero, viewed over $Q$. Put
$ Delta=det^(-1) B^+ ⊗ det t, quad z=b_0^(-1) ⊗ t_0, $
using the two basis wedges in §§15–16, with their Tate factors on the Betti side. Write $D_infinity$ for the absolute comparison determinant and $r=L_K (T_X,2)\/D_infinity$. By §16, $r$ is a positive rational number. With the direct compact determinant convention the normalized element is $r^(-1) z$ up to sign. Indeed $z$ maps to $1\/D_infinity$ in the absolute real trivialization.

#note[*Corollary.* For all sufficiently large primes $ell$, the image of $r^(-1) z$ generates the integral compactly supported determinant of $V_ell$ under the comparison in §20. The assertion is independent of any rational changes of the two bases outside finitely many primes.]

This is an assertion about the realization determinant in the critical case, with no motivic regulator columns. It leaves the exceptional prime set ineffective. In particular the proof does not compare two nonzero valuations at any exceptional prime.

#sub[The lattice]
Use the orthogonal integral transcendental lattice $T$ in twist two at $ell$, and $T'=dual(T,ZZ_ell (1))$. Away from the Picard discriminant these are the lattices of the companion draft in the two complementary twists, since projection is integral. We can also identify $T$ with the symmetric-square lattice in twist two tensored with $chi$, outside a fixed finite set, by comparison with the Betti isomorphism of §3.

#pagebreak()

#head[20   /   THE DETERMINANT MAP][Global cohomology and local models]
#set text(size:11.47pt)
Take odd $ell$ and let $S$ consist of infinity, the places over $ell$ and the fixed bad places of the data. Use the mapping fibre of global cochains over $G_(K,S)$ to the sum of ordinary local cochains as $C_c$. Locally let $F_v$ be the truncation through degree one with degree-one cohomology restricted to the integral preimage of the Bloch–Kato finite condition. This means taking the fibre of the map from the truncation to the quotient of degree-one cohomology placed in degree one. At infinity keep the invariants. Let $C_f$ be the fibre of global cochains plus $⊕ F_v$ mapping to local cochains by the difference of the two maps. Thus
$ C_c arrow.r C_f arrow.r ⊕_v F_v arrow.r C_c [1]. $

The companion result applies since $det(T_X (1))=chi$ is totally even. For large $ell$, $C_f$ is acyclic. Indeed both residual global invariant spaces vanish by the companion §3. Integral finite $H^1$ has rank zero by its §17 and has no torsion by residual invariants. Poitou–Tate identifies the dual of $H^2 (C_f)$ with the finite Selmer group for $T' ⊗ (Q_ell \/ ZZ_ell)$, using discrete propagation. Local duality gives this condition because the integral preimage is saturated and contains all torsion. This Selmer group vanishes by the companion §§16–17. The dual of $H^3 (C_f)$ is the global discrete invariant group, likewise zero. There are no other groups by cohomological dimension.

Hence $det C_c = ⊗_v det^(-1) F_v$. For rational finite models away from $ell$ use the pair $V_ell^I$ twice with differential $1-"Fr"$. At $v|ell$ use
$ D arrow.r D ⊕ t_v, quad x mapsto ((1-phi)x, x " mod " Fil^0), $
where $D=D_"cris" (V_ell)$. Cancel identical factors by the identity, retaining the Euler factors. Together with Betti comparison at infinity this maps $Delta_(Q_ell)$ to $det C_c (V_ell)$.

#pagebreak()

#head[21   /   LOCAL UNITS][Verification of the corollary]
#set text(size:11.6pt)
At a fixed bad finite place $v$ away from $ell$ the inverse Euler factor at the point in question is an $ell$-unit for large $ell$. Also $H^0 (K_v,T\/ell)=0$ there for large $ell$. To check both claims, pass locally to a fixed extension killing $chi$ and giving good or split multiplicative reduction. In the good case all Frobenius eigenvalues on the twisted symmetric square have absolute value less than one and come from a fixed polynomial. In the split multiplicative case the integral Tate curve description gives a nontrivial unipotent inertia block on degree one also modulo $ell$, excluding divisors of the Tate parameter valuation. The symmetric square then has one inertia-fixed line in either characteristic. Geometric Frobenius acts there in twist two by the inverse square of the extended residue cardinality. For the Euler factor over the original field the corresponding Frobenius power on inertia invariants is the restriction of this extended Frobenius. This proves both claims. Thus the rational finite condition is zero, its integral preimage has no torsion and identity cancellation has unit determinant.

At $v|ell$ exclude ramification of $K$, bad reduction, primes at most three and the finitely many denominators of the comparison bases and projectors. The good integral de Rham lattice on $V$ is strongly divisible and corresponds to $T$ by Fontaine–Laffaille comparison. One can use the smooth proper degree-two comparison on the K3 surface and its divisor projector after a fixed unramified local extension splitting divisors, then descend. The filtration is full at $-2$ and zero at one, giving width $1-(-2)=3<ell$ in the theorem below. The crystalline Euler polynomial is nonzero at one by purity.

By #link("https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=30")[Bloch–Kato, Theorem 4.1(iii)], the exponential volume of the finite lattice (including torsion) times the absolute value of the crystalline Euler polynomial at one equals one. This is exactly the cancellation in §20. The real comparison is integral for large $ell$. Finally $r$ is a unit outside finitely many primes by §16. This proves the corollary. #endproof