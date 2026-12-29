// Typst 0.15. Self-contained. Compile with typst compile K3-Quadratic.typ
#set document(title:"Quadratic twists and real regulators for K3 surfaces of Picard rank nineteen",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","Rankin-Selberg method"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XXXIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Quadratic twists and real regulators #h(1fr)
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


#let RR=math.bb("R")
#let ad=math.op("ad")
#let Sym=math.op("Sym")
#let GL=math.op("GL")
#let SL=math.op("SL")
#let Km=math.op("Km")
#let fin=math.upright("fin")
#let et=math.upright("ét")
#let dR=math.upright("dR")
#let Fil=math.op("Fil")
#let calOZ=math.cal("O")
#let calS=math.cal("S")
#let calV=math.cal("V")
#let calJ=math.cal("J")
#let calM=math.cal("M")
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calE=math.cal("E")
#let calY=math.cal("Y")
#let calF=math.cal("F")
#let calH=math.cal("H")
#let Frob=math.op("Frob")
#let gg="https://github.com/huiminZheng-collab/K3-BSD/blob/"
#let forms=gg+"5d94a2a3db2ea34580270347b7bb98077b70070e/K3-Forms.pdf"
#let dfg="https://www.numdam.org/article/ASENS_2004_4_37_5_663_0.pdf"
#let modref=gg+"115ce5f9e684d3e2ab372338b96c3f37709e3e22/K3-Modular.pdf"
#let llz="https://arxiv.org/pdf/1212.4056"
#let dia="https://wstein.org/msri06/refs/Diamond-Im-Modular_forms_and_modular_curves.pdf"
#let limref="https://pure.mpg.de/rest/items/item_2243034_1/component/file_2243033/content"
#let bc="https://arxiv.org/pdf/1503.04626"
#let Hom=math.op("Hom")
#let Ad=math.op("Ad")
#let reg=math.op("reg")
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:21pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Quadratic twists and real regulators \ for K3 surfaces of Picard rank nineteen]
#v(5pt)
#tops[A modular unit at an inert prime]
#v(7pt)
#set text(size:11.73pt)
Let $Y\/Q$ be a projective K3 surface of geometric Picard rank nineteen. Write $T$ for its untwisted transcendental realization, $V=T(2)$ and $delta=det(T_ell (1))$. We use the algebraic comparison of #link(modref)[Modular descent, Theorem A]. Put
$ t_V=V_dR \/Fil^0, quad Delta_V=det^(-1) V_B^+ ⊗ det t_V. $

#note[*Theorem.* The finite value $l=L_fin (T,2)$ is regular and nonzero. The following determinants divided by $l$ belong to $Delta_V$ over $Q$ and are nonzero.

*Even $delta$, including the trivial character.* Use the determinant of real comparison from $V_B^+$ to $t_V$.

*Odd $delta$.* Use the same comparison with one additional column given by the real regulator of a rational class in $CH^2 (Y,1)_Q$ integral at every finite place in Scholl’s sense. Such a class exists.]

The statement is a rational special-value formula. In the odd case it selects a line of motivic classes with the predicted regulator. It gives no upper bound on the full motivic group. Sections 10–11 restore the pole from divisors and give an example. The argument also works directly for the twisted adjoint of any non-CM weight-two newform, with its field of coefficients.

#small[We use the Rankin method of Beilinson. We give the calculation because the two forms are twists of one another and the relevant product of characters is trivial. This lies outside the nontrivial-character hypothesis in #link(bc)[Brunault–Chida, Theorem 0.1]. We claim neither priority nor independent peer review. No integral Tamagawa formula is asserted here.]

#pagebreak()

#head[02   /   THE FOUR-DIMENSIONAL PRODUCT][Which factor needs a regulator]
#set text(size:11.65pt)
Let $f$ be the weight-two newform of #link(modref+"#page=5")[the preceding paper], with character $epsilon$ and modular plane $H_f$ in degree one. That paper gives
$ V ⊗ E ≃ (ad^0 H_f)(1) ⊗ delta $
by correspondences over $Q$, with coefficients in a number field $E$. If $delta=1$, #link(dfg+"#page=41")[Diamond–Flach–Guo, Theorem 2.10] gives the theorem by #link(modref+"#page=6")[the same paper, §6]. Assume from now on that $delta$ is a nontrivial quadratic character and let $g=f ⊗ delta$ be the primitive twist.

The nebentypus of $g$ is $epsilon$. There is no self-twist by $delta$ since $f$ is non-CM. We can enlarge $E$ throughout. Use the degree-one planes $H,H'$ of $f,g$, in the copies specified in §3. Consider
#note[$ M=Hom(H,H')(1) ≃ (V ⊗ E) ⊕ E(delta)(1). $]
Indeed $H'≃H ⊗ delta$ by algebraic maps. The good Euler polynomials give this comparison on semisimple Galois representations by Chebotarev. The isogeny theorem of Faltings applied to Jacobian factors, using the quadratic twist on one side, gives it on realizations. More explicitly the space of maps with coefficients and projectors commutes with completion. Some map defined over $E$ is nonzero, hence invertible on the absolutely irreducible planes. Its inverse is available by the same argument. We use only inverses on realizations.

Write $j$ for linear complex conjugation on Betti cohomology. For $M$ the dimensions of $M_B^+$ and $t_M$ are two and three. On the Artin summand the dimensions are zero and one if $delta$ is even, one and one if it is odd. Hence exactly one additional real column occurs, and parity identifies the summand where it occurs.

#pagebreak()

#head[03   /   CHOICE OF VECTORS][Removing the ramified primes]
#set text(size:11.52pt)
Choose $N$ divisible by the levels of $f,g$ and the conductor of $delta$, with exponents sufficiently large for both depletions
$ F=sum_((n,N)=1) a_n e^(2pi i n z), quad G=sum_((n,N)=1) b_n e^(2pi i n z), quad b_n=delta(n)a_n $
to have level dividing $N$. Here $a_n,b_n$ are the original coefficients on the indicated indices. At a prime dividing $N$ apply the polynomial reciprocal to the local Euler factor to the shift $h(z) ↦ h(p z)$, raising the level by at most $p^2$. We can include $2,3$ and take $N ≥ 5$.

Choose a prime $r ∤ N$ with $delta(r)=-1$ and $a_r≠0$. We can also require good reduction of $Y$ and good spread of its fixed divisor projector at $r$. Otherwise equality of the two eigenvalue systems at almost all primes would give the excluded self-twist by strong multiplicity one. Put $m=N r$ and $G_r (z)=r G(r z)$. On the modular curve $C=X_mu (m)$ use the differentials
$ x=omega_F=2pi i F(z) d z, quad y=omega_(G_r)=2pi i G_r (z) d z. $
We use the model parametrizing an embedding of $mu_m$, so the standard expansions are at a rational Tate cusp. See #link(dia+"#page=74")[Diamond–Im, Variant 9.3.6 and §12.3]. Complex uniformization is by $Gamma_1 (m)$. Complex conjugation acts there by $z ↦ -overline(z)$. All degeneracy maps used in the shifts are defined over $Q$, by restriction of the level or quotient by the indicated subgroup of multiplicative type.

Use the images of the primitive planes under the resulting linear combinations of degeneracy pullbacks. These are $H,H'$ of §2. They are copies of the planes since the displayed differentials are nonzero. A change between dual modular conventions gives a common character twist on the two planes, since their characters agree. The Hom realization is unchanged. Write $h^*$ for conjugation of Fourier coefficients. Cup product pairs each plane perfectly with its star copy since the Petersson norm of its differential is nonzero. In particular the projections along the annihilators of these star copies are algebraic.

#pagebreak()

#head[04   /   UNFOLDING][An auxiliary prime with negative sign]
#set text(size:11.4pt)
Write $z=u+i v$, $d A=d u d v$. Use the weight-zero Eisenstein series
$ E_k (z,s)=sum_(gamma in Gamma_infinity backslash Gamma_0 (k)) op("Im")(gamma z)^s $
at infinity, with the full stabilizer. Let $I(s)$ be the integral of $E_N F overline(G) d A$ over the level $Gamma_0 (N)$ quotient. For large real part, unfolding gives
$ I(s)= Gamma(s+1)/(4pi)^(s+1) Z(s), quad Z(s)=sum_((n,N)=1) a_n overline(b_n) n^(-s-1). $
Outside $N$ multiplication of the local geometric series gives
$ Z(s)= L^((N))(Ad f ⊗ delta,s) L^((N))(delta,s) \/ zeta^((N))(2s). $
Here $Ad$ has rank three and unitary normalization. The missing local factors are restored in §5.

For the integral of $E_m F overline(G_r) d A$ at level $m$, replace $Z$ by $r^(-s) X$, where $X$ shifts $a_n$ to $a_(r n)$ in $Z$. Write $Y_1$ for shifting only $b_n$ to $b_(r n)$. The Hecke recursion gives
$ X=a_r Z-epsilon(r)r^(-s)Y_1, quad Y_1=overline(b_r)Z-overline(epsilon(r))r^(-s) X. $
Since $epsilon(r)overline(b_r)=delta(r)a_r$, the integral equals $a_r I(s)\/(r^s+delta(r))$.

For $E_N F overline(G_r)$ integrated at level $m$, the multiplier on $I(s)$ is $delta(r)a_r$. Indeed the character-weighted trace of $G_r$ to $N$ is $epsilon(r)^(-1)T_r G$. In the weight-two slash convention the diagonal branch with first entry $r$ has coefficient one in the trace and the $r$ other branches have coefficient $epsilon(r)^(-1)$, by comparing lower right entries modulo $N$. Conjugation gives the stated multiplier.

#note[Thus the integral at level $m$ against $F overline(G_r)$ of $E_m-E_N\/(r+1)$ tends at one to $2r a_r I(1)\/(r^2-1)$.]

#pagebreak()

#head[05   /   THE KRONECKER LIMIT][A rational modular unit]
#set text(size:11.4pt)
Let $C_N (s)=product_(p ∣ N)(1-p^(-2s))$. By Möbius inversion on the two entries of a primitive bottom row with first entry divisible by $N$,
$ E_N (z,s)=N^(-s)\/C_N (s) sum_(d ∣ N) mu(d)d^(-s) E_1 (N z\/d,s). $
In particular $E_m=(r^s E_N (r z,s)-E_N (z,s))\/(r^(2s)-1)$. The finite part at one of $E_1$ is, up to a constant,
$ -3\/pi log v - 1\/(2pi) log abs(Delta(z)), $
by the #link(limref+"#page=192")[first Kronecker limit formula], with $Delta=eta^24$. Thus $E_m-E_N\/(r+1)$ is regular at one and there equals
$ -r/(2pi (r^2-1) N^2 C_N (1)) log abs(U(z)) + "constant", $
$ U(z)= product_(d ∣ N) (Delta(r N z\/d)\/Delta(N z\/d))^(mu(d) N\/d). $
Indeed all differentiated scalar coefficients multiplying residues contribute only constants. Each quotient in $U$ is a degeneracy pullback of a modular unit on $X_0 (r)$ defined over $Q$.

Write $L=L_fin (M,0)=l L_fin (delta,1)$ and $B_N=product_(p ∣ N)L_p (M,0)^(-1)$. These are the actual local factors by local compatibility for newforms and §2. They are finite and nonzero at this point by temperedness in unitary normalization. The complete finite product $L$ is regular and nonzero by Shahidi as stated in #link(llz+"#page=42")[Lei–Loeffler–Zerbes, Theorem 4.4.1], applied to $f,g^*$ at classical argument two. The two Hom directions are isomorphic by the quadratic twist.

The constant integrates to zero by Petersson orthogonality. The exponential decay at every cusp permits taking the finite part under the integral. Since $I(1)=3B_N L\/(8pi^4 C_N (1))$, §4 gives
#note[$ J= integral_(Gamma_0 (m) backslash frak(H)) log abs(U) F overline(G_r) d A =- (3N^2 a_r B_N)/(2pi^3) L. $]

#pagebreak()

#head[06   /   THE MOTIVIC CLASS][Keeping track of the algebraic line]
#set text(size:11.29pt)
On the diagonal in $C times C$ take the function $U$. Apply $T_b-(b+1)$ on the first factor for a prime $b ≡ 1 mod m$. This kills the divisor of the chain, supported on pairs of cusps, since every branch fixes each cusp with total multiplicity $b+1$. See #link(modref+"#page=8")[Modular descent, §8]. Project in the middle Künneth term using cup product on the source side and the projectors of §3. In endomorphism notation the result is restricted to $H$ on the source and projected onto $H'$ on the target. Divide by $a_b (f)-(b+1)$, nonzero by the Weil bound. The dual Hecke operator has the same eigenvalue here.

This gives an element $xi$ with coefficients in $E$ projecting to $M$. To identify the Beilinson class, work first at full level and transfer. The multiplicative model is a quotient there via the Weil pairing. Let $w$ be the open diagonal class away from cusp pairs and $z_0$ the compact class after applying the Hecke difference. With the Hecke-equivariant retraction $s$ to the middle summand of #link(sch+"#page=13")[Scholl, §2.2.8],
$ s(z_0 |_"open")=(T_b-b-1)_1 s(w). $
The left side is the compact middle projection. Only now select the two copies on the compact product and divide by the eigenvalue. This gives exactly #link(sch+"#page=14")[Scholl’s construction, §2.3.3].

#sub[Integrality]
For the transcendental part apply #link(sch+"#page=15")[Scholl, Theorem 2.3.7(i)]. The source contributes the dual representation, the target its quadratic twist relative to the original plane. The two factors are twists and are not mutually contragredient by the absence of a self-twist. Thus the transcendental projection is Scholl integral everywhere. We use the integrality assertion alone. The comment on the vanishing of Deligne cohomology in Remark 2.3.8 does not apply to our odd case, as the dimensions in §2 show.

The algebraic line requires a separate argument. It corresponds to the negative eigenspace of $K^times ⊗ E$ for the quadratic field $K$ of $delta$, by the trace projection using the isomorphism of §2. This projection to units uses algebraic correspondences. We need the negative eigenspace of global units.

For the surface there is also a direct check at $r$. Send the class to $Y$ and apply its fixed transcendental projector last. On $T(1)$ at $r$ the eigenvalues are $-1,-alpha_r \/beta_r,-beta_r \/alpha_r$ for the two Frobenius roots of $f$. None equals one since $a_r≠0$. The projected boundary has invariant cycle class in this space, hence is zero by injectivity on the rational Picard group of the good K3 fibre. Localization gives integrality at $r$. Section 7 handles every other prime independently.

#pagebreak()

#head[07   /   TWO LOCAL CHECKS][Valuations and the real regulator]
#set text(size:11.4pt)
At every prime $s≠r$ the entire class is Scholl integral. Apply the local proof of #link(sch+"#page=19")[Scholl, Lemma 2.5.1] as in #link(modref+"#page=9")[Modular descent, §9]. Each factor of $U$ is the ratio of discriminants for an $r$-isogeny up to a power of $r$. On a dominating open full-level model every vertical generic point has integral $j$-invariant, also after all intermediate isogenies. After finite extension the two elliptic curves have good reduction there. The $r$-isogeny identifies their invariant differentials integrally since $r$ is a unit. Thus the valuation is zero and normality gives an open unit, even at $s ∣ N$. The argument applies also after adding the auxiliary Hecke level. Push forward off the cusp sections on a regular alteration. The obstruction on these sections is zero by the generic cancellation and injectivity on $K_0$ of the semilocal sections. Transfer gives integrality downstairs.

Consequently the projection to the algebraic line has zero valuations away from $r$. There is only one prime over $r$ in $K$. Its valuation is Galois invariant, so vanishes on the negative eigenspace. This proves the global unit assertion, including at the auxiliary prime.

#sub[The logarithmic pairing]
Identify the complex tangent quotient with matrices modulo maps killing $x$ with image in the line of $y$. Use the ordered bases $(x,j x)$ and $(y,j y)$. The real regulator has representative $a I_2$ with
#note[$ a=J \/ norm(G_r)^2, quad norm(G_r)^2=integral_(Gamma_0 (m) backslash frak(H)) abs(G_r)^2 d A, $]
up to an overall choice of sign. Indeed integration of the logarithm on the chain pairs only with type $(1,1)$, giving a diagonal representative. The representative commutes with $j$ since the class is defined over $Q$. This gives equal diagonal entries. We explain the normalization next.

#pagebreak()

#head[08   /   DETERMINANTS][The comparison in matrix coordinates]
#set text(size:11.43pt)
Pair the image of $x$ against $overline(y)$. The projection in §6 preserves this test by the choice of star copy. The formula for higher Chow regulators in #link(llz+"#page=40")[Lei–Loeffler–Zerbes, Theorem 4.3.1] gives the integral of $log abs(U) x ∧ overline(y)$ divided by $2pi i$. The cup pairing on the curve also divides by $2pi i$. Taking the ratio cancels both this factor and the common covering degree from level $Gamma_1$ to $Gamma_0$, proving §7. Here $x,y$ are rational de Rham vectors over $E$ on our chosen model.

Let $P,P'$ be the determinants of $(x,j x)$ and $(y,j y)$ in Betti bases of signs $+,-$. Write $D,D'$ for their determinants in de Rham bases beginning with $x,y$, respectively. All statements are simultaneous over the embeddings of $E$. Write $∼_E$ for equality up to a single element of $E^times$ acting at those embeddings. Since $det H≃det H'$ by §2,
$ P\/P' ∼_E D\/D'. $

#sub[The three columns]
Write $x=(u_1,u_2)$, $y=(v_1,v_2)$ in the Betti bases. The plus space of $M$ uses the two maps interchanging signs. In the complex bases of §7, omit the upper right entry as required by the filtration. In order $11,21,22$, the columns before the Tate factors are
$ u_1/(2 v_2) (1,-1,-1)^t, quad u_2/(2 v_1) (1,1,-1)^t, quad a(1,0,1)^t. $
The determinant is $a P\/P'$. The first two columns acquire $2pi i$ each. To express the result in de Rham coordinates multiply by $(D')^2 \/D$. Indeed use evaluation on $x$ for the first two coordinates, then the induced map on the remaining quotient coordinate for a map killing $x$. The two successive determinants are $D'$ and $D'\/D$.

#pagebreak()

#head[09   /   THE PERIOD FORMULA][Separating the two summands]
#set text(size:11.58pt)
We have $j y=overline(omega_((G_r)^*))$ by the action on $z$ in §3. Pair this vector against $omega_((G_r)^*)$. The latter is rational over the coefficients and annihilates $y$ under cup product. The resulting coordinate of $j y$ is a nonzero $E$-multiple of $D'$. The integral of the wedge divided by $2pi i$ gives, up to sign, $4pi$ times the Petersson norm squared at level $Gamma_1 (m)$. Conjugating coefficients preserves the norm by reflection. Thus
$ D' ∼_E pi norm(G_r)^2. $
For simultaneous rationality one may take $E$ normal, with the star coefficients defined by the dual newform. At every embedding this gives complex-conjugate coefficients on the depleted indices by $overline(a_n)=epsilon(n)^(-1) a_n$ for $(n,N)=1$.

Let $c(M,xi)$ be the determinant in §8. We now have
#note[$ c(M,xi) ∼_E (2pi i)^2 a D' ∼_E pi^3 J ∼_E L. $]
The last equivalence uses §5 and the nonvanishing of $a_r B_N$. The local factors at the omitted primes are equivariant over $E$ by the compatible local parameters of the newforms, including their monodromy. All formulas are recomputed at each embedding.

#sub[The Artin determinant]
Write $d$ for the fundamental discriminant of $K$. For $delta$ odd the Artin column is the comparison $2pi i\/sqrt(d)$ up to rational factors, with de Rham generator $sqrt(d)$. This agrees with $L_fin (delta,1)$ up to rational factors by the quadratic class number formula.

For $delta$ even the Artin column is from the anti-invariant unit class in §7. It must be nonzero since the two comparison columns then lie in the other summand and the determinant is nonzero. Its coordinate is an $E^times$-multiple of $log abs(e_K)\/sqrt(d)$ for a fundamental unit $e_K$. Again this is $L_fin (delta,1)$ up to the stated factors.

#pagebreak()

#head[10   /   DESCENT][A class on the original surface]
#set text(size:11.58pt)
Take the direct sum of §2 in the comparison determinant. In the odd case any component of the regulator in the Artin direction can be removed using the Artin comparison column. Dividing by the determinant just computed proves that the remaining determinant for $V$ is $l$ times a nonzero element of $Delta_V ⊗ E$.

For even $delta$ the remaining determinant is independent of the class. In a rational basis the ratio to $l$ has identical coordinates at all embeddings, so belongs to $Q^times$. This proves the assertion in this case.

For odd $delta$ carry the projected class to $Y$ by the correspondences of §2 and #link(modref+"#page=5")[Modular descent, §§5–6], projecting off the geometric divisors. Scholl integrality and regulators are functorial under these operations. Choose a rational basis of $Delta_V$ and divide this class by the nonzero scalar in $E$ just obtained. Apply the normalized coefficient trace $E arrow.r Q$. The determinant depends linearly on its last column, and in our basis the normalized determinant equals $l$ at every embedding. The resulting rational class has determinant $l$, as desired. For the modular statement over the original coefficient field one uses the same argument with the relative trace to that field. #endproof

#sub[Full degree two]
Let $A=NS(overline(Y))_Q$ and $rho=dim A^(G_Q)$. With $C(A)=lim_(s arrow.r 1)(s-1)^rho L_fin (A,s)$ we have
#note[$ lim_(s arrow.r 2) (s-2)^rho L_fin (H^2(Y),s)=C(A) l ≠ 0. $]
This follows by the divisor projector, Artin formalism and the class number formula, as in #link(forms+"#page=9")[Kummer forms, §9]. The order here is a pole order. The comparison above gives the transcendental contribution over $Q$ in both parities.

#small[The argument does not identify a primitive integral generator, prove the expected motivic dimension or give simultaneous vertical lifts for a nontrivial determinant character. The unit used here is chosen for its real regulator. Its transcendental projection is integral at every finite place.]

#pagebreak()

#head[11   /   A FAMILY WITH POLE ORDER SEVEN][A Kummer surface with either parity]
#set text(size:11.55pt)
Let $P\/Q$ be a non-CM elliptic curve with full Galois group $S_3$ on its three nonzero points of order two. For instance take
$ P: y^2=x^3-x-1. $
The cubic is irreducible with discriminant $-23$, and $j(P)=-6912\/23$ is nonintegral. For any nontrivial quadratic character $delta$ let
$ Y=op("Km")(P times P^delta). $
Use the newform of $P$ in §§3–5. Denote the cubic field of one nonzero point by $K_3$ and the splitting field by $K_6$. Put $R_i=op("Res")_(s=1) zeta_(K_i) (s)$.

The geometric homomorphisms between the elliptic factors span a one-dimensional rational vector space with character $delta$. Thus the product has geometric Picard number three and its Kummer surface has nineteen. Its transcendental part is $Sym^2 H^1 (P) ⊗ delta$. This follows from the Künneth decomposition, with the alternating line accounting for the homomorphism. In particular the determinant character after twisting by one is exactly $delta$.

The old divisor representation of the product is $1^2 ⊕ delta$. The exceptional curves give the permutation representation on $P[2]^2$ since the twist acts trivially on two-torsion. There is one fixed pair, three orbits of length three from a single nonzero point, and one free orbit from two distinct nonzero points. The corresponding fields are $Q$, three copies of $K_3$, and $K_6$. Hence the pole has order seven. Combining §§5 and 10 gives an exact identity with the displayed analytic normalization of $J$,
#note[$ lim_(s arrow.r 2) (s-2)^7 L_fin (H^2 (Y),s)= - (2pi^3 R_3^3 R_6)/(3N^2 a_r B_N) J. $]
Here the divisor factor $L(delta,1)$ is already included in §5. For the displayed cubic and the characters of discriminants $-4$ and $5$, seven is inert in both fields. Modulo seven there are three affine points $(3,±3),(5,0)$ and the point at infinity, giving $a_7=4$. Thus seven meets the analytic test when omitted from $N$. The formula leaves the index of a motivic lattice undetermined.