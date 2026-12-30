// Typst 0.15. Self-contained. Compile with typst compile K3-CMCharacters.typ
#set document(title:"An integral formula from CM characters",author:"Research note",keywords:("K3 surfaces","Selmer groups","Hecke characters"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) Periods and Selmer groups #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 An integral formula from CM characters #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.45pt,fill:ink)
#set par(leading:1.02em,spacing:1.65em,justify:true)
#show math.equation.where(block:true): set block(above:1.20em,below:1.20em)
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
#let QQ=math.bb("Q")
#let tops(s)=text(size:12.8pt,fill:secondary,s)
#let endproof=box[#text(fill:teal)[□]]
#let im=math.op("im")
#let NS=math.op("NS")
#let id=math.op("id")
#let op=math.op("op")
#let source="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/"
#let two=source+"Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/paper.pdf"
#let three=source+"Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/paper.pdf"
#let Hom=math.op("Hom")

#let ZZ=math.bb("Z")
#let CC=math.bb("C")
#let RR=math.bb("R")
#let Fil=math.op("Fil")
#let Ind=math.op("Ind")
#let cC=math.cal("C")
#let dx=math.upright("dR")
#let cL=math.cal("L")
#let cris=math.upright("cris")
#let Gal=math.op("Gal")
#let Tr=math.op("Tr")
#let fib=math.op("fib")
#let vee=math.or
#let cone=math.op("cone")
#let dd=math.upright("d")
#let vol=math.op("vol")

#let cO=math.cal("O")

#let pp=math.op("pro")

#let Nm=math.op("N")
#let Len=math.op("length")
#let fa=math.frak("a")
#let ff=math.frak("f")
#let fp=math.frak("p")
#let Hdg=math.upright("Hdg")
#let Art=math.op("Art")
#let RG=math.op("RΓ")
#let dual=math.op("RHom")
#let Km=math.op("Km")
#let fc="https://arxiv.org/pdf/1907.10868"
#let ka="https://www.numdam.org/article/AST_2004__295__117_0.pdf"
#let jl="https://arxiv.org/pdf/0804.2828"
#let bf="https://arxiv.org/pdf/2206.09874"
#let och="https://www.ochiai.math.sci.titech.ac.jp/lind.pdf"
#let adt="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"

#let FF=math.bb("F")
#tag[01   /   ARITHMETIC GEOMETRY     +     RESEARCH DRAFT]
#v(9pt)
#text(size:24pt,weight:"bold",hyphenate:false)[An integral formula from CM characters]
#v(4pt)
#tops[Singular K3 surfaces without a rational model]
#v(8pt)
#set text(size:12.21pt)
Let $X$ be a smooth projective K3 surface over a number field $F$ with geometric Picard number twenty. Write $N=NS(overline(X))_QQ$ and let $T$ be the untwisted transcendental plane. Let $K$ be its imaginary quadratic Hodge endomorphism field and $H=F K$. We impose a condition at just one coefficient prime $ell$,
$ (A) quad Ind_(G_H)^(G_K) T_ell " has abelian image." $

#note[*Theorem A.* Under (A) the two rational Bloch–Kato groups for $T_p (1)$ and $T_p (2)$ vanish in degree one for every $p$. In the determinant convention of pp. 2–4 the full finite-place leading coefficient is
$ lim_(s→2) (s-2)^(rho_F) L_F (H^2 (X),s)=C_F (N) D_F (z) ∏_p p^(e_(F,p) (z)), $
where $rho_F=dim N^(G_F)$. The product has finite support. Page 17 gives a formula by local lattices and finite groups.]

The method uses algebraic correspondences, elliptic units and a two-variable main conjecture. The coefficient fields of the Hecke characters can be strictly larger than $K$. We keep their full trace duals at all primes. No real subfield of index two in $H$ is required.

The hypothesis holds for many CM self-products. We give an example over a nonnormal cubic field whose geometric isomorphism class has no model over any abelian number field. The formula is scalar. It does not identify an integral motivic complex or treat arbitrary K3 surfaces. This is a research draft for independent verification.

#pagebreak()

#head[02   /   REAL NORMALIZATION][The period in the identity]
#set text(size:12.11pt)
Choose one embedding of the algebraic closure in $CC$. Write
$ H^2 (X)=N(-1)⊕T, quad V=T^vee ≃ T(2), quad C=V^vee (1)=T(1). $
The splittings are rational. Use ordinary evaluation for $V$ and the cup product for the indicated isomorphism. A Betti subscript $sigma$ uses an embedding $sigma:F↪CC$. On the restriction of scalars take
$ B_F^+=(⊕_sigma V_(B,sigma))^(c=1), quad
 S_F=Fil^2 T_dx, quad t_F=V_dx\/Fil^0. $
Here $c$ is the Betti map of complex conjugation, exchanging conjugate embeddings. The last two spaces are regarded over $QQ$. In particular $t_F=S_F^vee$ over $QQ$ using the trace from $F$. The trace is part of the choice of rational coordinates.

Comparison followed by projection gives an isomorphism
$ beta_F:B_F^+⊗RR → t_F⊗RR. $
Indeed the plane has only types $(2,0),(0,2)$. At a real embedding conjugation exchanges the two lines. An invariant functional is determined by its value on the first. At a complex pair the two values test both lines at one embedding. These spaces have dimension $[F:QQ]$.

#note[Put $Delta_F=det^(-1) B_F^+ ⊗ det t_F$. Take a rational basis wedge $b$ of the first space and $a$ of the second. For $z=b^(-1)⊗a$ define $D_F (z)=abs(det beta_F)$ in those bases. Thus $D_F (r z)=D_F (z)\/abs(r)$ for $r in QQ^×$.]

After scalar extension to $QQ_p$, use Betti to étale comparison at infinity and filtered de Rham comparison at the places over $p$. No integral comparison of periods at infinity is implicit in the choice of $z$.

#pagebreak()

#head[03   /   COMPACT SUPPORT][The integral exponent]
#set text(size:12.11pt)
Let $Sigma$ contain $p$, all bad and ramified primes needed, and any auxiliary primes. Write $v∣Sigma$ for the finite places above it. Given a stable full lattice $U⊂V_p$ put
$ R_c (U)=fib(RG(G_(F,Sigma),U)→ ⊕_(v∣Sigma " or " v∣infinity) RG(F_v,U)). $
Use ordinary continuous cochains also at infinity. The complex is perfect by global finiteness and high-degree localization. Write $cL_p=det R_c (U)$ inside $det R_c (V_p)$. Our determinant of a complex uses direct determinants in even degrees.

Let $F_v^bullet$ denote the rational finite local complex for $V_p$. Use invariants at infinity. At finite places away from $p$ use inertia invariants in degrees zero and one with differential one minus geometric Frobenius. Over $p$ use
$ D_cris (V_p) → D_cris (V_p) ⊕ t_v, quad x↦((1-phi)x,x mod Fil^0), $
where the period modules use $F_v$ and $t_v$ is the corresponding tangent space. Use the Bloch–Kato maps to local cochains. The global finite complex is the fiber of global cochains plus these complexes mapping by differences to local cochains.

#note[Once the global finite complex is rationally acyclic, its triangle gives $det R_c (V_p)≃⊗_v det^(-1) F_v^bullet$. Cancellation of the identical spaces in each model defines $iota_p:Delta_F⊗QQ_p→det R_c (V_p)$. Define $e_(F,p) (z)$ by
$ ZZ_p iota_p (z)=p^(e_(F,p) (z)) cL_p. $]

At a further unramified place away from $p$ localization inserts the integral unramified pair. Its identical underlying lattices cancel, so the exponent is unchanged. Rational scaling of $z$ adds $v_p (r)$, compensating the change on p. 2.

#pagebreak()

#head[04   /   LATTICES][Two invariances at small primes]
#set text(size:12.10pt)
*Lattice change.* The compact lattice on p. 3 is independent of $U$. For a finite coefficient quotient $A$ of two nested lattices write $e$ for alternating length in degrees zero through two. The global and local Euler formulas give
$ e_"global"=∑_(v∣infinity) Len A^(G_v)-[F:QQ] Len A, $
$ ∑_(v∣Sigma) e_v=-[F:QQ] Len A. $
The archimedean terms satisfy $e_v=Len A^(G_v)$, by periodicity and equal orders of the two Tate groups at a real place. In degrees at least three global cohomology localizes isomorphically at infinity. Thus the ordinary compact fiber has Euler length zero. Apply this to the cone on the inclusion and intersect lattices for the general case. See \[M\], I.2, I.4 and I.5. This argument includes $p=2$. It does not assert invariance of individual integral Selmer groups.

*Finite pushforward.* For a finite extension use induction on an integral lattice and ordinary Shapiro at all places. Betti invariants are those of the direct sum over embeddings. Tangent spaces use restriction of scalars. The real comparison commutes with these identifications, since the trace in the tangent dual is transitive.

At a finite place of residue degree $f$ away from $p$, induced inertia invariants are $f$ copies of the upstairs invariants. Geometric Frobenius cycles them with the upstairs action on return. Eliminating $f-1$ identity blocks in the differential gives the upstairs pair with the same cancellation, up to sign. Over $p$ the period-ring projection formula for induction and evaluation at the identity identify crystalline and de Rham modules as $QQ_p$-spaces with the upstairs modules. The identification respects Frobenius and the exponential boundary. Thus the rational finite comparison commutes with Shapiro. This proves compatibility of the exponents and real determinants for transported bases, without inverting extension degrees in integral cohomology.

#pagebreak()

#head[05   /   THE QUADRATIC STEP][Why we can work over the CM field]
#set text(size:12.11pt)
In a rational orthogonal basis of $T_B$ let its form have diagonal $a,b$. The two Hodge lines are the isotropic lines. Their ordered stabilizer algebra in the endomorphism ring is generated by the matrix $mat(0,-b;a,0)$, giving $K=QQ(sqrt(-a b))$. We embed $K$ by its action on the holomorphic line. Each Hodge endomorphism comes from an algebraic correspondence over $overline(QQ)$ by \[FV\], proof of Proposition A.10, as detailed on p. 6.

The action of $G_F$ on this algebra is the usual action on $K$. Indeed conjugate the correspondences and evaluate on the de Rham holomorphic line. Its scalar is conjugated, and the scalar map is faithful. Hence for $K⊈F$, a nonzero trace-zero endomorphism gives an isomorphism in all realizations
$ T⊗delta_(H\/F) ≃ T, $
where $delta_(H\/F)$ is the quadratic character of $H\/F$. One can tensor the class with the sign part of the permutation motive, then average over a finite field of definition. Its conjugation rule holds in cohomology, which is sufficient.

#note[By p. 4, the pushforward of $T_H$ to $F$ can therefore be replaced by $T⊕T$. The integral permutation lattice can be replaced by a split lattice even at two. For transported rational bases the finite exponent doubles and the real determinant squares. Acyclicity over $H$ implies acyclicity over $F$.]

The finite $L$-function over $H$ is the square of that over $F$ by Artin formalism. Positivity on the real ray to the right of two fixes the sign, as checked on p. 15. If $K⊆F$ we already have $H=F$. It suffices in either case to prove the transcendental formula for the finite pushforward from $H$ to $K$. The divisor contribution is handled over $F$ itself.

#pagebreak()

#head[06   /   ALGEBRAIC CORRESPONDENCES][A common target for all conjugates]
#set text(size:12.08pt)
Denote the last pushforward by $D$, with $d=[H:K]$. At the chosen embedding of $K$ its Betti space is
$ D_B=⊕_(tau:H↪overline(QQ) \/ K) T_B^tau. $
The superscript uses the conjugate variety. This is the direct sum over the geometric components of the variety viewed over $K$. Use the algebraic projection off divisors, defined by the inverse intersection matrix, averaged if needed.

Let $R_0=K(ff_0)$ be a ray field for a modulus separating the units. Take Kato's marked CM elliptic curve $(Y,alpha)$ there, with the indicated embedding on differentials \[Ka\], §15.3. Put
$ P=H^1 (Y)⊗_K H^1 (Y). $
The separability idempotent selecting equal embeddings makes this a rational summand of the ordinary tensor. It is the transcendental plane of the square, by its types and the Lefschetz theorem on divisor classes.

An oriented $K$-linear identification from the plane at the initial embedding to $P$ exists by p. 5. It is algebraic. Indeed pass to the Kummer surface by the blowup and degree-two quotient. The Hodge conjecture for a product of two K3 surfaces of Picard number twenty follows as in the proof of \[FV\], Proposition A.10. Pull back the correspondence and project. To take it over $overline(QQ)$ spread the cycles on the constant product over a connected parameter space and specialize to an algebraic point. The cohomology classes are locally constant.

Conjugate this map by lifts fixing $K$ and pull back by the marked ideal isogenies to get $u_tau:T^tau→P$. These are isomorphisms in cohomology by étale comparison. Hence
$ U_0=Hom_Hdg (D_B,P_B)=⊕_tau K u_tau. $
Extend each $u_tau$ by zero on other components. Conjugation on these classes is well defined since vanishing of the projected classes is detected étale.

#pagebreak()

#head[07   /   ONE COEFFICIENT PRIME][Commuting isogeny matrices]
#set text(size:12.09pt)
Use arithmetic Artin symbols. Pair $sigma in G_K$ with an integral ideal $fa$ prime to $ff_0$ having Artin symbol $sigma|_(R_0)$. Let $lambda_fa:Y→Y^sigma$ be the marked isogeny of kernel $Y[fa]$. Define the invertible $K$-linear map
$ M(sigma,fa)u=(lambda_fa^*)^(⊗2) attach(u,tl:sigma) $
on $U_0$, using the tensor over $K$. Conjugation transports CM scalars unchanged because their action on differentials belongs to $K$. Products obey the pair law by uniqueness of the marked isogeny. Indeed a composite has the product ideal as kernel and preserves the marked point. The pullbacks and the conjugations give the same multiplication order.

#note[All these matrices commute. At the prime $ell$ of (A) the operator on a correspondence is
$ u ↦ ((lambda_fa^*)^(⊗2) sigma_P) u rho_D (sigma)^(-1). $
The left operator on $P_ell$ is linear over $K⊗QQ_ell$ on a free module of rank one. The right operators commute by (A). Comparison is faithful on the rational span on p. 6, proving the assertion over $K$.]

For $sigma in G_(R_0)$ the action $M(sigma,1)$ has finite image by algebraicity. It kills the closed commutator subgroup of $G_K$. Indeed every element admits an ideal partner, and commuting the products of two pairs compares the two orders with the identical ideal. Cancelling gives trivial action of the commutator. Continuity then suffices.

The resulting finite extension of $R_0$ is abelian over $K$, hence lies in a ray field $R=K(ff)$ with $ff_0∣ff$. For ideals prime to $ff$, $M(fa)=M(sigma,fa)$ is now independent of the chosen lift of the Artin symbol on $R$. Extend multiplicatively to fractional ideals.

#pagebreak()

#head[08   /   THE COEFFICIENT FIELDS][Characters and their simultaneous eigenvectors]
#set text(size:12.08pt)
For $x≡1 mod ff$ integral, the partner of $(x)$ may be the identity. Its isogeny is multiplication by $x$. Thus $M((x))=x^2 I$. The same equality for fractional generators follows by clearing denominators congruent to one at the modulus. Each matrix has a positive power that is a nonzero scalar by finiteness of the ray class group. Commutativity now gives simultaneous diagonalization over $overline(QQ)$.

The joint eigencharacters are algebraic Hecke characters of type $(-2,0)$ in \[Ka\], §15.7. They are distinct with multiplicity one. In fact the matrices are monomial on the basis $u_tau$. Their permutations are transitive, since any lift in $G_K$ can be paired with an ideal prime to $ff$. One coordinate thus determines the entire eigenvector.

Choose representatives $psi_i$ of the orbits over $K$, and put $L_i=K(psi_i)$, generated by the ideal values. This is a finite field extension since the matrix algebra is finite dimensional and the characters are evaluations on it. The ideal values also generate the finite idèle values by weak approximation at the modulus. Choose an eigenvector
$ q_i in U_0 ⊗_K L_i $
for each representative. The coefficient conjugates of all the $q_i$ over $K$ give all eigenlines, so $∑_i [L_i:K]=d$.

#note[Evaluation of the $q_i$ gives an isomorphism of rational Hodge structures at the chosen embedding
$ D_B → ⊕_i (P_B ⊗_K L_i). $
Indeed after scalar extension over $K$ the coordinate rows are the simultaneous eigenbasis.]

For any ideal $fa$ away from the modulus and embedding $tau:L_i↪CC$ the absolute value of $tau psi_i (fa)$ is $Nm fa$. This follows by taking a ray principal power. In particular the embedding conjugate to $tau$ gives the complex conjugate ideal values, without any assertion about conjugating the ideals.

#pagebreak()

#head[09   /   REALIZATIONS][The same splitting at every place]
#set text(size:12.07pt)
Increase the marking to the common $ff$ of p. 7 and pull the correspondences back along the canonical isogeny to the old marked pair. The square with each ideal isogeny commutes by the kernel and the marking, as in \[Ka\], end of §15.8. Thus the eigenvector equations persist. The modulus may also be increased for an individual calculation.

Drop the index on a summand and write $L,psi,q$. By \[Ka\], §15.8, the Betti line $B(psi)=P_B⊗_K L$ has, at $lambda∣p$ in $L$, a realization with action
$ psi(fa)^(-1) (lambda_fa^*)^(⊗2) sigma_P. $
The eigenvector equation on p. 7 says exactly that $q$ intertwines $D_p$ with this action. In particular arithmetic Frobenius acts by $psi(fa)^(-1)$ away from the modulus and $p$. The full map at $p$ uses every $lambda∣p$. It is an isomorphism by p. 8 and comparison for algebraic correspondences.

On de Rham cohomology, $q$ maps the holomorphic part to the tensor square of the differential line with coefficients extended to $L$. In a differential frame over $R$ the coefficients lie in $R⊗_K L$, since the Galois action for $(sigma,1)$ with $sigma in G_R$ is trivial. The action is on the first factor. There is no inclusion $L⊆R$ required. The eigenvector rule is precisely the semilinear descent of \[Ka\], §15.8, defining $S(psi)$. Consequently
$ Fil^2 D_dx ≃ ⊕_i S(psi_i) $
as spaces over the base $K$. Indeed the holomorphic part is the component on which the base and coefficient $K$ act equally. The map becomes an isomorphism after complex comparison by p. 8. The same equations and filtered comparison give (15.8.1) at each $lambda$.

At the other embedding of the base use the conjugate curves, correspondences and comparison. We do not replace conjugation of coefficients by conjugation of ideals. In particular no identity $psi(overline(fa))=overline(psi(fa))$ is needed.

#pagebreak()

#head[10   /   TWO TRACE DUALS][Computing the real determinant]
#set text(size:12.09pt)
On each summand fix nonzero $gamma in B(psi)$, $omega in S(psi)$ and an integral basis $(e_j)$ of $L$ over $QQ$. Write $(e_j^d)$ for its dual under the absolute trace pairing. At the chosen complex embedding of $K$ use Betti functionals
$ b_i (x gamma)=Tr_(L\/QQ) (e_i^d x). $
Pair each with its conjugate-base transport $b_i ∘ c_B^(-1)$ to give a plus vector. On the tangent space use the functional on $S(psi)$
$ a_i (x omega)=Tr_(L\/K) (e_i^d x), $
then take the trace to $QQ$ as on p. 2. These are rational bases. Use all summands to define $z_K$ for the pushforward $D$.

For $tau:L↪CC$ fixing $K$, evaluate the period map of §15.8 in the coefficient embedding $tau$. Write the image of $omega$ as $Omega_tau gamma$ in this component. These are separate periods. They are computed using the same fixed complex curve with the coefficients evaluated at $tau$.

#note[The real matrix on this summand evaluated on the differential basis $e_j omega$ has entries
$ 2 Re ∑_(tau∣K) tau(e_i^d e_j) Omega_tau. $
Its determinant in absolute value is $∏_(tau∣K) abs(Omega_tau)^2$.]

Indeed at the given base embedding only components of the holomorphic type appear. The other embedding contributes their complex conjugates by transport on Betti functionals. This produces the displayed real trace. Under $L⊗RR≃∏_(tau∣K) CC$ it is precisely the multiplication matrix of the tuple of periods in basis $(e_j)$, up to transpose. The trace pairing at the identity tuple has matrix $I$. This explains why there is no extra power of two or field discriminant.

#pagebreak()

#head[11   /   EXPLICIT RECIPROCITY][A single algebraic number]
#set text(size:12.07pt)
Enlarge $Sigma$ to contain all primes below the common modulus and the ramification under consideration. Use a modulus supported at all primes of $K$ over $Sigma$, increasing exponents as needed. A subscript $Sigma$ on an $L$-function means omission of these finite factors.

For the current summand let $rho_lambda$ denote the character on $L_lambda gamma$ of p. 9. Apply \[Ka\], Proposition 15.9, with $r=2$, $K'=K$ and $gamma$. The elliptic unit class twisted by $gamma$ and traced to $K$ gives
$ y_lambda in H^1 (G_(K,Sigma),L_lambda (rho_lambda)(1)). $
Under (15.8.1) its localized dual exponential equals $A omega$ for a number $A in L$ satisfying
$ tau(A) Omega_tau=L_(K,Sigma) (overline(psi^tau),2) quad (tau∣K). $

For clarity, the original identity at the chosen embedding determines $A$ uniquely and hence independently of $lambda$ for fixed omissions. For $tau$ fixing $K$ apply the same proposition to $psi^tau$, with coefficient maps $1⊗tau$ on the common curve and its differential space. Transport the coefficient place too. The twisting, trace and dual exponential commute with this relabeling, so the algebraic coefficient becomes $tau(A)$. This does not apply a field automorphism to a transcendental value. See also \[W\], Theorem A.4.

Each value is nonzero. Indeed $nu=overline(psi^tau)\/Nm$ and its square are unitary with nontrivial angular parts. Their Hecke functions are entire. For real $s>1$ the Euler products with common omissions give
$ zeta_(K,Sigma) (s)^3 abs(L_(K,Sigma) (nu,s))^4 abs(L_(K,Sigma) (nu^2,s)) >=1 $
by $3+4cos x+cos(2x)>=0$. A zero of the middle function at one contradicts the simple pole of the zeta function. Thus every $y_lambda$ has nonzero localization.

#pagebreak()

#head[12   /   THE MAIN CONJECTURE][An integral line before evaluation]
#set text(size:12.07pt)
Fix $lambda∣p$, put $J=cO_(L_lambda)$ and $rho=rho_lambda$. Take the lattice $J gamma$ before the Tate twist. The ray group through which $rho$ factors has a decomposition
$ Gal(K(p^infinity ff)\/K)=Delta×Gamma, quad Gamma≃ZZ_p^2, $
where $Delta$ is its finite torsion subgroup. Put $Lambda=J[[Gamma]]$. Define $xi$ to be $rho^(-1)$ on $Delta$ and trivial on $Gamma$. Its conductor divides $ff$ after increasing the powers over $p$. Inertia away from $p$ lies in $Delta$ and the exponents there already suffice.

Use the conventions of \[BF\], (36)–(37). The action on $Lambda(xi)$ is $xi^(-1)$ times the group element on $Gamma$. For
$ cC=RG(G_(K,Sigma),Lambda(xi)(1)) $
the generic cohomology is a single line in degree one. In that line \[BF\], Lemma 6 and Theorem 4.1, give the equality
#note[$ det^(-1)_Lambda cC=Lambda y_infinity, $]
with the projected elliptic unit ray element omitting the factors over $Sigma$. This uses the individual character result \[JL\], Theorem 5.2 and Corollary 5.3. It applies at two and three, with no semisimplicity hypothesis on the integral group ring of $Delta$. Finite flat extension of the coefficient integers preserves the identity. The character to which the main conjecture is applied here is finite.

Send the variable on $Gamma$ to $xi rho$ there. The resulting action on the specialized coefficient is $rho$ times the cyclotomic character. Derived base change gives
$ cC ⊗_Lambda^"L" J ≃ RG(G_(K,Sigma),J(rho)(1)). $
Use the two evaluation parameters in succession on the free coefficient as in \[BF\], (39). The complexes are perfect by the usual finiteness theorem and finite cohomological dimension over this imaginary quadratic field.

#pagebreak()

#head[13   /   SPECIALIZATION][Why a nonzero class suffices here]
#set text(size:12.07pt)
Let $fp$ be the evaluation kernel in $Lambda$. To check specialization of the class choose a degree-one prime ideal $fa$ of split rational norm away from $6 p ff$ splitting completely in the ray field $K(ff)$. Such primes exist by Chebotarev. For the smoothed units of \[Ka\], §§15.5–6 and \[JL\], Definition 3.2, Shapiro in the identity coordinate and evaluation at each finite coefficient precision give the trace of the unit class tensored with $gamma$ modulo that precision. Use a ray layer through which the reduced character factors. Norm compatibility and the projection formula identify the limit with the class defining $y_lambda$ with the same smoothing.

In this convention the natural action on units corresponds to inverse multiplication on coefficients, as in \[JL\], (14). The smoothing factor evaluates to
$ Nm fa-rho(Art(fa))^(-1)=Nm fa-psi(fa) ≠0. $
In fact $fa=(x)$ with $x≡1 mod ff$ and $x^2≠x overline(x)$ since the prime is split. The denominator is invertible in $Lambda_fp$, even when its value is a nonunit in $J$. Hence the unsmoothed class is defined in the localized cohomology and maps to $y_lambda$ over the residue field $L_lambda$.

Localize the perfect complex at $fp$. Its residue cohomology can occur only in degrees one and two by cohomological dimension and the nontrivial angular type. A minimal free representative is a $j×(j+1)$ matrix in those degrees by the generic rank. The inverse determinant basis is represented in the generic kernel by signed maximal minors, by expanding in an invertible minor. The original determinant generator $y_infinity$ differs from this vector by a local unit. This equality holds inside the localized kernel by torsion freeness. Its reduction is nonzero by p. 11, forcing $j=0$ by minimality.

Reduce the original free determinant generator itself. This proves rational concentration in degree one and the integral equality
$ det^(-1)_J RG(G_(K,Sigma),J(rho)(1))=J y_lambda. $

#pagebreak()

#head[14   /   INTEGRAL DUALITY][The trace matrix at every finite prime]
#set text(size:11.83pt)
Work over $K$ for $D$ and put $V_D=D^vee$, $C_D=D(1)$. On the untwisted summand take the lattice $cO_L⊗ZZ_p$ in coordinate $gamma$. Its $ZZ_p$-dual in $V_D$ uses the inverse different, spanned by the $e_i^d$ of p. 10. In particular the Betti functionals there are an integral basis for the complex-place term.

Write $y=(y_lambda)_(lambda∣p)$. On $C_D$ the inverse global determinant on this summand has basis $⋀_j e_j y$ over $ZZ_p$. Indeed after restricting coefficients from $J$ the determinant also records a basis of $J$ with multiplicity given by the alternating rank, here one for the inverse determinant. This follows on free modules by expanding a basis over $ZZ_p$ and a change of matrix by its norm. Assembling the local bases of the product of coefficient rings gives precisely an integral basis of $cO_L⊗ZZ_p$.

Temporarily omit infinity from the compact fiber. Integral Poitou–Tate identifies that fiber on $V_D$ with the $ZZ_p$-derived dual of the global complex on $C_D$, shifted by $-3$. The complete Tate terms at complex places vanish. Rationally the fiber is concentrated in degree two, and its direct determinant is dual to the inverse determinant just computed. Restoring the ordinary complex place adds the inverse Betti wedge.

The map from the local tangent spaces by exponential and boundary to degree two pairs with global classes by localization and the sum of local pairings. By Bloch–Kato duality in the normalization \[Ka\], §9.3, this is evaluation on the dual exponential followed by field trace, up to sign. To check the scale, apply the cup product projection formula to the fundamental sequence boundary. This reduces it to pairing the exponential for $QQ_p (1)$ with the logarithm of the cyclotomic character. On deep units the Kummer exponential and logarithm of the norm give the unnormalized field trace. Use $Fil^1 D_dx=Fil^2 D_dx$ after removing the Tate basis as in (15.8.1). In the bases on p. 10 and above the resulting matrix is
$ (Tr_(L\/QQ) (e_i^d e_j A))_(i j). $
It is multiplication by $A$ up to transpose. Its determinant is $Nm_(L\/QQ) A$. The inverse different and the absolute trace occur together here.

#pagebreak()

#head[15   /   LOCAL TERMS][Including the bad Euler factors]
#set text(size:12.05pt)
For any field of definition $B$ in the argument and finite place $v$ let $P_v=L_v (T,2)^(-1)$. Over $K$ for the pushforward take the product at the places upstairs. For $v∤p$ it is the determinant of one minus geometric Frobenius on inertia invariants of $V_p$ by $V≃T(2)$. For $v∣p$ it is the determinant over $QQ_p$ of $1-phi$ on the crystalline module.

Here is a check at ramification. After finite extension p. 6 realizes the plane in a square of a CM elliptic curve, which has potentially good reduction. Thus the local Weil–Deligne monodromy is zero and inertia there factors through a common finite quotient. The same conclusion holds after restriction to any of the fields in use. The traces of inertia elements times nonnegative powers of geometric Frobenius are independent of the coefficient, including the residue characteristic, by \[Oc\], Theorems 2.4 and 3.1. In the alternating trace for the K3 remove degrees zero and four and the finite divisor representation with its twist. Average the resulting traces over the finite inertia quotient. Over $p$ this gives the crystalline Frobenius polynomial with residue-degree power. Cycling the unramified embeddings identifies its determinant at one with that of $1-phi$ after restriction of scalars. Use p. 4 for pushforward.

Untwisted eigenvalues have absolute value $Nm v$ by potential good reduction of the plane and purity after finite extension. Therefore $P_v>0$, and the corresponding local factors are positive on the real ray $s>=2$.

#note[*The sign of the correction.* For the pair over $p$ on p. 3 the image of a basis of the first term followed by the tangent basis has determinant $P_v$ relative to the coordinate bases. Thus cancellation in the inverse determinant contributes $P_v^(-1)$ times the exponential wedge. Away from $p$ the tangent space is empty and the same factor occurs.]

#pagebreak()

#head[16   /   ASSEMBLY][The scalar formula over the original field]
#set text(size:12.11pt)
By p. 15 the finite local models at finite places rationally have only the tangent spaces in degree one. Their map to the degree-two compact group on p. 14 is invertible by the nonzero determinants there. At infinity the rational finite condition is the whole cohomology and cancels. Thus the rational global finite complex is acyclic. This gives both rational vanishings by global duality.

The character identity on p. 9 and Artin formalism give
$ L_(K,Sigma) (D,2)=∏_i ∏_(tau:L_i↪CC, tau∣K)
 abs(L_(K,Sigma) (overline(psi_i^tau),2))^2. $
Indeed the embeddings not fixing the specified embedding of $K$ are exactly the complex conjugates of those fixing it. On geometric Frobenius the eigenvalues are the ideal values. Hence pp. 10–11 give
$ L_(K,Sigma) (D,2)\/D_K (z_K)=∏_i Nm_(L_i\/QQ) A_i. $
In particular this quotient is positive rational. The same holds after restoring the factors on p. 15. The matrix on p. 14 evaluates the compact basis comparison using the dual generator, so that
$ e_(K,p) (z_K)=v_p ((∏_i Nm_(L_i\/QQ) A_i) (∏_(v∣Sigma) P_v^(-1))). $
This is the valuation of the full quotient, independently of auxiliary omissions. Therefore the exponents have finite support and the product formula proves the identity on the pushforward. All changes of rational bases cancel as on pp. 2–3.

Apply pp. 4–5. If a quadratic descent is needed, the upstairs function is holomorphic and nonzero near two. Its square root selected by the positive Euler product continues the downstairs function to that neighborhood from the right. Taking positive square roots gives
$ L_F (T,2)=D_F (z) ∏_p p^(e_(F,p) (z)). $
This argument uses no integral splitting of a Fourier matrix or a sign projector.

#pagebreak()

#head[17   /   THE FINITE EXPONENT][An expression by groups and lattices]
#set text(size:11.99pt)
For a lattice $U⊂V_p$ put $U'=U^vee (1)$, $A=V_p\/U$, $A'=C_p\/U'$. Denote the integral finite Selmer groups for $U,U'$ by $P,P'$ and the discrete group for $A'$ by $S'$. Use preimages of the rational conditions for lattices and images for discrete modules, including at infinity. Thus at infinity the integral condition is full and the discrete one zero. Use classes unramified outside $Sigma$.

By rational acyclicity $P=A^(G_F)$ and $P'=(A')^(G_F)$. The groups are finite. Indeed the rational global invariants vanish and all integral torsion satisfies the preimage conditions. Also $S'$ is finite by global cofiniteness and rational duality, or by the integral triangle below. Take an integral Betti plus basis for $U$ in $z$.

#note[At each finite place let $u_v$ be the index exponent in the inverse determinant of the rational local pair on p. 3 relative to the integral finite condition through degree one, keeping invariants. Use the tangent wedge of $z$ jointly for all $v∣p$. Then
$ e_(F,p) (z)=Len S'-Len P-Len P'+∑_(v∣Sigma)u_v +∑_(v " real") Len H^1 (F_v,U). $]

Indeed use local subcomplexes keeping degree zero and the degree-one cocycles with finite class. The integral global finite fiber has cohomology $P,(S')^vee,(P')^vee$ in degrees one to three by Poitou–Tate, with Pontryagin duals. The annihilators are the discrete images by local duality. Compact cohomology in degrees two and three agrees with the Tate convention at infinity. Higher groups cancel by localization. The rationally acyclic fiber is perfect, giving the stated finiteness. A finite group in degree one contributes positive length in the direct determinant lattice. Taking the triangle gives the formula, with the last term from the inverse local determinant. For a nonintegral Betti basis subtract its determinant valuation relative to the integral one.

#pagebreak()

#head[18   /   THE DIVISOR FACTOR][Class numbers and the pole]
#set text(size:11.91pt)
For any number field $B$ let
$ k(B)=frac(2^(r_1) (2 pi)^(r_2) h_B R_B,w_B sqrt(abs(d_B))). $
Use the signature, ordinary class number, regulator, number of roots of unity and discriminant. Choose a finite Galois splitting field $J\/F$ for $N$ with group $G$. By rational Artin induction write
$ m[N]=∑_j a_j [QQ[G\/G_j]], quad m>0, quad F_j=J^(G_j), $
with integral coefficients. Put
$ C_F (N)=(∏_j k(F_j)^(a_j))^(1\/m). $

Taking invariants gives $m rho_F=∑_j a_j$. The Artin function is meromorphic by Brauer induction. The permutation identity gives the pole order at one and the displayed positive coefficient by the analytic class number formula. The sign follows from the Euler product on the right, since nonreal eigenvalues pair and real factors are positive. Thus the expression is independent of the induction relation.

#note[The divisor summand in degree two has function $L_F (N,s-1)$. Multiplying by p. 16 proves Theorem A, including all finite factors. The center in this normalization is $3\/2$. The pole order at two is the invariant divisor rank, with no transcendental zero.] #endproof

#sub[What is integral in this formula]
The exponents use actual compact cohomology lattices. One can use the orthogonal lattice for the transcendental plane, or the quotient lattice, after the rational duality identification. Page 4 shows why the answer is unchanged. The same argument on the entire compact determinant permits replacing a full degree-two lattice by commensurable split lattices. The class number expression above specifies the divisor factor directly, leaving no assertion that individual integral local conditions split. In particular Theorem A is a scalar equality and makes no assertion about an equivariant basis over a group ring.

#pagebreak()

#head[19   /   AN INFINITE CLASS][Self-products with complex multiplication]
#set text(size:12.05pt)
Let $Y\/F$ be an elliptic curve with geometric endomorphism order $cO=ZZ+f cO_K$ and #box[$cO^×={±1}$]. Put $H=F K$ and assume $H\/K$ is abelian.

#note[*Corollary B.* Theorem A applies to $X=Km(Y×Y)$. It also applies to any K3 surface whose transcendental plane over $H$ is isomorphic at one coefficient prime to that of $X$, with the same CM field.]

*Proof.* The geometric divisor rank on the product is four by the two factors and the endomorphism space. Resolution adds sixteen. The transcendental plane is the equal-embedding tensor of the first cohomology on p. 6. Over $H$ its two eigenvalues on geometric Frobenius at a good prime $w$ away from $f$ and the coefficient prime are $pi_w^2,overline(pi_w)^2$, where $pi_w in cO$ generates $Nm_(H\/K) w$. Use \[RS\], Proposition 4.1. For the two lines separately the assignment is consistent by fixing the CM action on the differential.

Consider fractional ideals of $K$ prime to $f$. On the subgroup of principal ideals with generator $x$ a local unit of the order at every prime dividing $f$, prescribe
$ psi((x))=x^2. $
Two allowed generators differ by a unit of $cO$ since their quotient is a maximal-order unit and a local order unit at the conductor. The prescription is therefore well defined. Extend it to all ideals prime to $f$ in $overline(QQ)^×$ by divisibility. The quotient is finite since the subgroup contains the ray principal group. This is a Hecke character of type $(-2,0)$, with a finite coefficient extension. At the above primes the generator $pi_w$ satisfies the local unit test.

Thus the two lines are restrictions of characters on $G_K$ by Chebotarev and the norm rule for Artin reciprocity. The actions are semisimple since the CM action separates the lines. Induction of a restricted character is its tensor with the regular representation of the abelian group $Gal(H\/K)$. This proves (A). #endproof

#pagebreak()

#head[20   /   THE FINITE OBSTRUCTION][A test with no coefficient prime]
#set text(size:12.08pt)
Take the marked CM curve of p. 6 over $R_0$ and put $M=H R_0$. Choose one algebraic isomorphism $u:T→P$ in cohomology over $overline(QQ)$. For $sigma in G_M$ put
$ attach(u,tl:sigma)=epsilon(sigma)u. $
This defines a finite character into $mu(K)$, since the ratios are Hodge endomorphisms of $P$ with trivial Galois action over $M$. It is independent of the isomorphism chosen. Write $B$ for its fixed field over $M$.

#note[*Proposition C.* Condition (A) holds precisely when $B\/K$ is abelian. In particular $H\/K$ must be abelian. The step $B\/M$ is cyclic of degree dividing $abs(mu(K))<=6$.]

*Proof.* Write $J$ for the closed commutator subgroup of $G_K$. First $J$ acts trivially on $P_ell$. In fact the operators $(lambda_fa^*)^(⊗2) sigma_P$ on p. 7 are invertible scalars over $K⊗QQ_ell$. They obey the pair law independently of $X$. Comparing opposite products with the same ideal shows trivial action of every commutator, which already fixes $R_0$.

If (A) holds, $J$ acts trivially on the induction. Its permutation of the summands is trivial, so it fixes $H$. Hence $J⊆G_M$ and the map $u$ shows $epsilon|_J=1$. This is exactly $B⊆K^"ab"$.

Conversely if $B⊆K^"ab"$, we have $J⊆G_M$ and $epsilon|_J=1$. Thus $J$ acts trivially on $T_ell$ by the same comparison. By normality it acts trivially on every summand of the induction. This proves (A) at every prime. #endproof

If a CM self-product over $H$ as on p. 19 is available, one may use it instead, with $M=H$ when $H\/K$ is abelian. The first step then follows from p. 19.

#pagebreak()

#head[21   /   A NONNORMAL BASE][The class field of discriminant minus 23]
#set text(size:12.04pt)
Put $K=QQ(sqrt(-23))$, $w=(1+sqrt(-23))\/2$. Let $j$ be the unique real root of the Hilbert class polynomial \[CM\]
$ x^3+3491750x^2-5151296875x+12771880859375. $
Write $F=QQ(j)$, $H=F K$. Then $H$ is the Hilbert class field of $K$, with Galois group $S_3$ over $QQ$ since conjugation acts by inversion on the cyclic group of order three. In particular $F$ is a nonnormal cubic field with one real place. Put
$ b=j\/(1728-j), quad Y:y^2=x^3+3b x+2b, quad X=Km(Y×Y). $
The invariant of $Y$ is $j$, so it has CM by $cO_K$. Theorem A applies by p. 19.

#sub[The coefficient extension really occurs]
The ideal $fa=(2,w-1)$ has norm two. The form $x^2+x y+6y^2$ does not represent two, so $fa$ is not principal. We have $fa^3=(1+w)$ by the norm and reduction at the two primes over two. The ideal classes are generated by $fa$ since the reduced positive primitive forms of discriminant $-23$ are $(1,1,6)$ and $(2,±1,3)$.

Each of the three extensions of the principal square rule is unramified at all finite primes, with
$ psi(fa)=root(3,(1+w)^2) $
up to a cube root of unity. The polynomial of degree three is irreducible over $K$ since a root there would generate $fa^2$. These characters are conjugate over $K$. Their restrictions to $H$ give the same oriented line by the norm rule on p. 19. The other line is obtained by complex conjugating values. A representative of the orbit has coefficient field of degree three over $K$. Splitting the whole orbit also requires the cube roots of unity. A computation which required a $K$-valued character on all ideals would fail here.

#pagebreak()

#head[22   /   THE CUBIC EXAMPLE][The pole and its arithmetic coefficient]
#set text(size:12.07pt)
Let $delta$ be the nontrivial character of $H\/F$. On the product the two factors and the symmetric homomorphism direction give three trivial characters. The remaining homomorphism direction is trace zero in the CM field, so gives $delta$. This follows directly from the description of product divisors by the two degrees and a homomorphism to the dual elliptic curve, using the principal polarization.

The prime two splits in $K$. As a module for $cO_K\/2≃FF_2×FF_2$ the geometric two-torsion is free of rank one. Every endomorphism is defined over $H$ since the action on the differential detects it. Thus $G_H$ acts through the units of this ring, which are trivial. The other coset exchanges the two one-dimensional factors. It fixes two of the four points, hence four of the sixteen ordered pairs. The remaining pairs give six orbits of length two.

The resolution curves are permuted as the points, contributing ten copies of the trivial character and six of $delta$. Together this gives
$ N≃bold(1)^13 ⊕ delta^(⊕7), quad rho_F=13. $

#note[*Specialization of Theorem A.* In the notation of p. 18,
$ lim_(s→2) (s-2)^13 L_F (H^2 (X),s)=k(F)^6 k(H)^7 D_F (z) ∏_p p^(e_(F,p) (z)). $]

Indeed the divisor factor is $zeta_F (s-1)^6 zeta_H (s-1)^7$ by Artin formalism. The transcendental factor is the product of the three Hecke functions on p. 21 over $K$. To see this, the two lines over $H$ are exchanged by the nontrivial element over $F$, since complex conjugation exchanges the CM eigenspaces at the real place, also étale by Betti comparison. Induce one line from $H$ to $F$ and apply transitivity of induction to $QQ$ through $K$. The proof of the formula applies also at two and at three, where dividing a lattice into the two signs or the three class characters integrally would require care.

#pagebreak()

#head[23   /   THE GEOMETRIC CLASS][Why the example requires a larger scope]
#set text(size:12.12pt)
#note[*Proposition D.* The geometric surface on p. 21 has no model over any finite abelian extension of $QQ$.]

*Proof.* Suppose a model exists over such an extension $A$. Then $H∩A K=K$, since the maximal abelian subfield of the $S_3$ extension is $K$. Choose a rational prime $q$ split completely in $A K$ whose Frobenius in $H\/K$ is nontrivial. Chebotarev allows this since the prescribed automorphisms agree on the intersection. Avoid all exceptional primes for the surfaces, the curve, and a fixed extension realizing the isomorphism. Let $fp$ be a prime of $K$ over $q$. Its ideal class has order three and the residue degree in $H\/K$ is three.

At a place $v$ of $H$ over $fp$ the two geometric Frobenius eigenvalues on the plane are $pi_v^2$ and its conjugate, with $(pi_v)=fp^3$ by p. 19. At a compatible place of $A$ the two eigenvalues on the hypothetical model have degrees at most two over $QQ$. Indeed the good reduction polynomial of degree-two cohomology is rational and the geometric divisor polynomial removed from it is rational as well.

Over a common field of isomorphism of residue degree $3m$ over $q$, one such eigenvalue $lambda$ must satisfy, up to conjugating $fp$,
$ lambda^(3m)=pi_v^(2m). $
The right side belongs to $K$ and is nonrational by its ideal. Thus $QQ(lambda)=K$. Taking ideals gives $(lambda)=fp^2$, impossible. #endproof

This proof uses only the CM eigenvalues and the dimension of the transcendental plane. The field-of-definition issue for singular K3 surfaces also has a separate literature, including \[Sc\]. Here it distinguishes the example from abelian base changes of a surface defined over the rational numbers.

#pagebreak()

#head[24   /   A LIMIT OF THE THEOREM][A twist that fails the test]
#set text(size:12.14pt)
Let $K=QQ(sqrt(-7))$, $F=QQ(sqrt(2))$, $H=F K$. Take an elliptic curve $Y\/QQ$ with $j=-3375$, so that its geometric endomorphism ring is $cO_K$ by \[CM\]. Take $a=5+sqrt(2)$ and use the quadratic twist $Y^a$. Consider
$ X=Km(Y×Y^a) $
over $F$. Geometrically this is the Kummer surface of the square. On the transcendental plane the comparison to the square acquires the quadratic character of $a$, since the involution on the second curve is minus one on its first cohomology. This calculation is unaffected by the resolution divisors.

Use the last paragraph of p. 20 with the self-product over $H$. Its obstruction field is $B=H(sqrt(a))$. The norm of $a$ down to $QQ$ is 23, unramified in $H$. At a prime of $H$ over the ideal $(a)$ the valuation of $a$ is one and that of $a'=5-sqrt(2)$ is zero. Thus $a$ and $a'$ have distinct square classes over $H$. Their conjugate quadratic extensions differ. Consequently $B\/K$ is not normal and (A) fails.

#note[This is a failure of the abelian induction criterion. The leading coefficient conjecture for this surface is not contradicted. In particular, the rational Selmer vanishing criterion over totally real fields from the earlier Laurent-test draft is a different question.]

#sub[What was used]
The proof of Theorem A needs the individual finite-character main conjecture over an imaginary quadratic field, the weight-two reciprocity law, and the algebraicity of the CM comparisons. It uses no implication from the ordinary BSD formula of the auxiliary elliptic curve. For a general K3 surface neither a CM plane nor the vanishing of the ordinary rational groups is available by this argument.

#pagebreak()

#head[25   /   AN EXAMPLE OVER THE RATIONALS][An eighteenth-order leading term]
#set text(size:12.01pt)
For $X\/QQ$ of geometric Picard number twenty, (A) is automatic. Here $H=K$, and the endomorphisms on p. 5 commute with $G_K$. Their action makes $T_ell$ free of rank one over $K⊗QQ_ell$. More generally, base change from $QQ$ to $F$ with $F K\/K$ abelian still satisfies (A) by the projection formula for induction.

Take the relatively minimal elliptic surface over $QQ$ given by
$ y^2+(1-t)x y-t(t+1)y=x^3-t(t+1)x^2, quad t=1\/(u^2-9). $
On the original line $Delta=t^6 (t+1)^3 (9t+1)$ and $c_4=1+12t+30t^2+12t^3+9t^4$ in degrees twelve and four. These have no common zero. After substitution the finite discriminant is $u^2 (u^2-8)^3 (u^2-9)^2$ in degree 24. Thus by \[SS\] we have a K3 surface with geometric fibers $I_12,3I_2,2I_3$. The fiber, section and nonidentity components span rank twenty with absolute determinant $864=6·12^2$. The discriminant of the orthogonal plane has the same square class up to taking absolute values by unimodularity. Hence $K=QQ(sqrt(-6))$.

The $I_12$ at infinity is split by the tangent cone #box[$y(y+x)$] at $t=0$. Each $I_2$ has its unique nonidentity component fixed. The $I_3$ pair lies over $±2sqrt(2)$ and splits there by the tangent cone #box[$y(y+2x)$] at $t=-1$. Hence $N=bold(1)^18⊕chi_8^(⊕2)$ with $chi_8$ the character of $QQ(sqrt(2))$.

#note[By Theorem A the coefficient of $(s-2)^(-18)$ is
$ frac(log^2 (1+sqrt(2)),2) D_QQ (z) ∏_p p^(e_(QQ,p) (z)). $
Indeed $L(1,chi_8)=integral_0^1 frac(1-x^2,1+x^4) dd x=log(1+sqrt(2))\/sqrt(2)$. This gives the integral determinant expression, without separate numerical evaluations of its Selmer indices.]

#pagebreak()

#head[26   /   AN ARITHMETIC CHECK][A determinant with the wrong basis]
#set text(size:11.75pt)
Return to p. 21 and let $beta$ be the value at $fa$ of one of the characters considered there. Then
$ beta^3=(1+w)^2=3w-5, quad beta^6+7 beta^3+64=0. $
The cubic over $K$ is irreducible and the first identity recovers $w$, so the sextic is the minimal polynomial over $QQ$. In the power basis $h_i=beta^i$ for $0<=i<=5$, put $G=(Tr_(L\/QQ) (h_i h_j))_(i j)$. Its exact determinant is
$ det G=-2^12 · 3^12 · 23^3. $
This is the power order discriminant. For the field, put $xi=beta^2\/(1+w)$ and $alpha=xi+2\/xi$. Then $xi^3=1+w$, $abs(xi)^2=2$ and $alpha^3-6alpha-3=0$. This cubic is Eisenstein at three with discriminant $3^3·23$, so $ZZ[alpha]$ is maximal and $L=K(alpha)$ by degrees.

Only 23 can ramify in $L\/QQ(alpha)$. Over 23 the cubic has one unramified linear factor and one ramified quadratic factor by tame discriminant exponent one. On the second factor adjoining the ramified quadratic $K$ gives a split or unramified extension since tame quadratic inertia is cyclic. Thus the relative discriminant norm is 23. We obtain $d_L=-3^6·23^3$ and power order index $2^6·3^3$.

Write $R(a)=(Tr_(L\/QQ) (h_i h_j a))_(i j)$. For multiplication by $a$ in the power basis, with matrix $M(a)$, we have
$ R(a)=G M(a), quad det M(a)=Nm_(L\/QQ) (a). $
For instance $det M(1+beta)=58$. The use of an ordinary basis twice in this test would add twelve to the predicted exponent at each of two and three, and three at 23. Taking the absolute trace dual, as on p. 14, removes exactly $G$. Using the maximal order instead gives raw exponents $0,6,3$ before trace duality.

#sub[Reproducibility]
Run #raw("python check_cmcharacters.py") with Python 3.9 or later. It checks the forms, irreducibility modulo 13, discriminant arithmetic, permutation multiplicities, norms, eleven trace matrices and the polynomials on p. 25.

It takes the class polynomial as input. It does not compute the global unit or $A$ on p. 11, or verify a main conjecture.

#pagebreak()

#head[27   /   REFERENCES][Geometry and class fields]
#set text(size:12.17pt)
#sub[Algebraic inputs]
#small[\[FV\] L. Fu and C. Vial, #link(fc+"#page=29")[_A motivic global Torelli theorem for isogenous K3 surfaces_], arXiv:1907.10868. The proof of Proposition A.10 gives the Hodge conjecture for the product used on pp. 5–6. We use the algebraicity of a Hodge map. A rational Hodge isometry between the two planes is unnecessary.

\[RS\] K. Rubin and A. Silverberg, #link("https://arxiv.org/pdf/0706.3711#page=9")[_Point counting on reductions of CM elliptic curves_], Proposition 4.1(i), (iii) and its proof. We use both the ideal of Frobenius and membership in the possibly nonmaximal order away from its conductor.

\[CM\] A. V. Sutherland, #link("https://math.mit.edu/classes/18.783/2022/LectureSlides21.pdf#page=6")[_The main theorem of complex multiplication_], MIT 18.783, lecture 21. For the two Hilbert class polynomials see the examples for #link("https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/cm.html")[#raw("hilbert_class_polynomial")] in the SageMath reference manual. The discriminants used here are $-23$ and $-7$.

\[Sc\] M. Schütt, #link("https://arxiv.org/pdf/math/0612396")[_Fields of definition of singular K3 surfaces_]. Background for p. 23.

\[SS\] M. Schütt and T. Shioda, #link("https://arxiv.org/pdf/0907.0298")[_Elliptic surfaces_], §§4–6, 8 and 12. These give the minimal discriminant, multiplicative fibers and elliptic surface formulas on p. 25.]
#sub[Local comparison]
#small[\[Oc\] T. Ochiai, #link(och)[_$ell$-independence of the trace of monodromy_], Theorems 2.4 and 3.1. We apply the alternating trace result to each surface before pushforward.

\[M\] J. S. Milne, #link(adt)[_Arithmetic Duality Theorems_], I.2, I.4–5. See also K. Česnavičius, #link("https://www.math.uni-bonn.de/people/kestutis/poitou-tate.pdf")[_Poitou–Tate without restrictions on the order_], Theorem 6.2, for the duality sequence.]

#pagebreak()

#head[28   /   REFERENCES][Reciprocity and determinants]
#set text(size:12.15pt)
#sub[Arithmetic inputs]
#small[\[Ka\] K. Kato, #link("https://www.numdam.org/item/AST_2004__295__117_0/")[_p-adic Hodge theory and values of zeta functions of modular forms_], Astérisque 295 (2004), 117–290. See §9.3 for the dual exponential, §§15.3–6 for the marked curves and elliptic units, and #link(ka+"#page=141")[§§15.8–9] for the realizations and reciprocity. We take $r=2$ and $K'=K$ in Proposition 15.9 on printed page 258.

\[BK\] S. Bloch and K. Kato, #link(bk)[_$L$-functions and Tamagawa numbers of motives_], in _The Grothendieck Festschrift_, vol. I, 1990. We use the finite condition and its duality.

\[JL\] J. Johnson-Leung and G. Kings, #link(jl+"#page=24")[_On the equivariant and the non-equivariant main conjecture for imaginary quadratic fields_], Theorem 5.2 and Corollary 5.3 in the linked version. The individual character statement is the relevant all-prime input.

\[BF\] A. Burungale and M. Flach, #link(bf+"#page=26")[_The conjecture of Birch and Swinnerton-Dyer for certain elliptic curves with complex multiplication_], §§4.1–3, especially Lemma 6, Theorem 4.1 and (39). The weight-two specialization is given on pp. 11–13 above.

\[W\] X. Wan, Z. Xiang and R. Xu, #link("https://arxiv.org/pdf/2611.29641#page=77")[_The Birch and Swinnerton-Dyer formula for CM elliptic curves of analytic rank one_], preprint, Theorem A.4, for the formulation of Kato's result using coefficient embeddings.]
#sub[Relation to previous work]
#small[An earlier working draft, _An integral leading term for K3 surfaces of geometric Picard number twenty_, treated abelian base change from $QQ$. Here the finite pushforward, its isogeny matrices and the coefficient fields replace descent from a rational model. The argument and notation are given independently. We do not rely on a special-value formula of Han. We make no priority claim. This AI-assisted draft has not undergone independent human peer review.]
