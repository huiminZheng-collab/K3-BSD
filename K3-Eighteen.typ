// Typst 0.15. Self-contained. Compile with typst compile K3-Eighteen.typ
#set document(title:"Full real regulator rank on quartic K3 surfaces over the rationals",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Selmer groups","regulators"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  L #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Eighteen higher cycles #h(1fr)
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
#let FF=math.bb("F")
#let CH=math.op("CH")

#let et=math.upright("ét")

#let sa="https://ems.press/content/serial-article-files/26173"
#let mo="https://arxiv.org/pdf/math/0212109"
#let sch="https://www.dpmms.cam.ac.uk/~ajs1005/preprints/k1.pdf"
#let PP=math.bb("P")

#let cV=math.cal("V")
#let RR=math.bb("R")
#let CC=math.bb("C")
#let bbkt="https://arxiv.org/pdf/2006.12403"
#let tg(t)=text(weight:"bold",fill:teal,t)

#let cW=math.cal("W")
#let rk=math.op("rank")
#let res=math.op("res")
#let asak="https://arxiv.org/pdf/1310.2810"
#let fuj="https://www.math.kyoto-u.ac.jp/~fujino/on-kodaira3.pdf"
#let bru="https://arxiv.org/pdf/2110.09173"
#let del="https://publications.ias.edu/sites/default/files/Number40.pdf"
#let dw="https://www.jmilne.org/math/Documents/DeligneWeilI.pdf"
#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(7pt)
#text(size:23pt,weight:"bold",hyphenate:false)[#set par(justify:false)
Full real regulator rank on quartic \ K3 surfaces over the rationals]
#v(6pt)
#tops[Eighteen higher cycles and nine independent local obstructions]
#v(7pt)
#set text(size:13.04pt)
We construct a four-parameter family with three fixed split plane quartics. On a Zariski dense set of rational members, the geometric Picard number is one and eighteen rational higher cycles span the primitive real Deligne regulator target. The same cycles admit simultaneous tests modulo any prescribed finite list of primes, including two. A local calculation separates this assertion from the finite condition in the special-value conjecture.

#note[*Main result in brief.* On suitable rays and for all sufficiently large exponents the ranks on the displayed cycles are
$ rk r_infinity = 18, quad rk r_p = 18, quad
rk (res_(I_q) r_p) = 9 quad (p≠q). $
Here $r_p$ takes values in unrestricted Galois cohomology. The étale ranks are over $Q_p$, and the threshold may depend on $p$. The prime $q$ is fixed along the ray.]

Localization on a six-dimensional incidence variety computes eighteen independent extension classes, even with finite coefficients. Monodromy converts their independence into a real rank assertion. Siegel's theorem transfers the tests to powers of one prime. At that prime the two branches at each node meet different rulings of a quadric, which detects the defect.

#sub[Relevance to a leading term]
For the untwisted weight-two $L$-function the symmetry point is $3\/2$. Divisor classes contribute poles at two. The primitive real regulator here concerns the higher motivic group for the twist by two. An exact leading term would require the correct integral domain, a determinant with its comparison factors and an analytic identity. None follows from real rank alone.

#pagebreak()

#head[02   /   STATEMENT][The quantifiers and the local conditions]
#set text(size:12.94pt)
Let $h$ be the hyperplane class of a smooth quartic $X\/Q$. Use
$ U_p = (H^2_et (Xb,ZZ_p (1))\/ZZ_p h)(1), quad
 V_p=U_p ⊗ Q_p. $
Write $r_p$ for the projected étale regulator in $H^1 (Q,U_p)$ and $r_infinity$ for the real regulator modulo the polarization, with real structure as in §13. At two keep this quotient lattice. Let $H^1_(f,T)$ denote classes in rational cohomology satisfying the Bloch–Kato finite condition at every finite place outside $T$.

#sub[Theorem]
Use §§3–4 to define $X_L$ and the nine loop and nine crossing symbols. Take any nonzero integral linear form $D$ whose direction lies in the real open set of §16 and the Zariski open set of §14. There is a finite set of primes $T_0 (D)$. For every prime $q$ outside it take
$ L=L_star+ q^n D, quad n=1,2,… $
with the center of §14. For all sufficiently large $n$ the surface is smooth with geometric Picard rank one. Its real locus has Euler number $-16$. The eighteen symbols have linearly independent real regulators spanning the primitive target over $RR$.

Fix a finite set of coefficient primes. For all sufficiently large $n$ the eighteen classes at each listed $p$ are independent in $H^1 (Q,U_p\/p)$ after reduction. They span a saturated free submodule in $H^1 (Q,U_p)$. The rational classes belong to $H^1_(f,T)$ for $T=T_0 (D)∪{q}$.

#note[For $p≠q$ exactly the span of the nine crossing symbols in this eighteen-dimensional space satisfies the finite condition at $q$. Thus imposing the conditions outside $T_0 (D)$ leaves rank nine on this span.]

These members are Zariski dense in the parameter space. The set $T_0 (D)$ and $q$ may be fixed before the coefficient primes are chosen.

#pagebreak()

#head[03   /   PLANE SECTIONS][One rational curve in three planes]
#set text(size:12.97pt)
On $PP^1$ homogenize the following to degree four.
$ A(t)&=6(t^2+1)^2+25t(t^2-1), \
 B(t)&=A(-t), quad W(t)=(t^2-25)(4t^2-9). $
Let $P(a,b,w)$ be the primitive integral equation of the image $[A:B:W]$, with positive coefficient of $w^4$. The roots of $A$ are $-3,-2,1\/3,1\/2$. None is a root of $B$. Their images have respective values of $b\/w$
$ -25\/9, quad -100\/49, quad 75\/1078, quad 25\/264. $
Thus the image has degree at least four. The morphism pulls a line back to degree four and is therefore birational onto a quartic. It is the normalization. The involution $t↦-t$ gives symmetry in $a,b$.

#note[The pairs $(1,-1)$, $(5,3\/2)$ and $(-5,-3\/2)$ map to
$ [1:1:5], quad [147:22:0], quad [22:147:0]. $
They exhaust the arithmetic genus three. Each is an ordinary split node, since a two-branch singularity of delta invariant one is nodal. The intersections with each of $a=0$ and $b=0$ are transverse.]

In $PP^3$ with coordinates $x,y,z,w$ let $G$ be
$ P(x,y,w)+P(y,z,w)+P(z,x,w) \
 -P(x,0,w)-P(y,0,w)-P(z,0,w)+P(0,0,w). $
For a linear form $L$ put $X_L: G+ x y z L=0$. Its three plane sections on $x,y,z=0$ respectively are copies $C_1,C_2,C_3$ of the fixed curve. Any two meet at four rational points. The common vertex is absent since $P(0,0,1)=4687500$. The appendix specifies the polynomial without elimination.

#pagebreak()

#head[04   /   SYMBOLS][An integral basis after one relation]
#set text(size:12.96pt)
Write $C=union_i C_i$. Its graph has three vertices, nine loops and twelve edges between distinct vertices. Orient the latter by increasing index. Number the four crossings on each pair in the order of the four ratios in §3, using the surviving coordinate divided by $w$. Write $e_(i j,k)$ for the corresponding edge, and orient loops by the ordered pairs in §3. The integral flow group $Lambda$ has rank $21-3+1=19$.

A flow assigns its coefficient at one branch and its negative at the other. On the normalization of each component the resulting divisor has degree zero. Take the product of $(t-a)$ to the indicated orders at all marked preimages $a$, assigning the positive sign to the initial branch. Order the two free coordinates by $x,y,z$ when using §3. The divisors push forward to zero in sum on the surface. This defines an integral symbol in $CH^2 (X_L,1)$, by the presentation using rational functions modulo tame symbols. It also defines a relative cycle over the smooth parameter locus. Changing scalar factors adds only products with $h$.

#sub[The actual list]
Take as tree $e_(12,1),e_(23,1)$. For each edge outside it, return along the tree. This includes loops, whose return path is empty. Omit the fundamental cycle with non-tree edge $e_(13,1)$. Retain nine loops and nine cycles using only crossings.

#note[The tame symbol of $brace.l x\/z,y\/z brace.r$ has flow $b$ with coefficient $±1$ on every crossing and zero on every loop. In particular the omitted coordinate is a unit. The retained flows give a basis of $Lambda\/ZZ b$, even after reduction modulo two.]

Indeed on the first two components the residues are $y\/z$ and $x\/z$ up to inversion, and on the last one the residue is a signed ratio of $x,y$. The four intersections in a pair have the same coefficient. Keeping only differences within each pair would introduce a factor of four. We next show that no further relation occurs in the projected topological extensions.

#pagebreak()

#head[05   /   INCIDENCE][Cohomology before deleting bad fibers]
#set text(size:13.14pt)
Work over $CC$ in §§5–12 with Betti coefficients $k=Q$ or $FF_p$ for any prime $p$, suppressing twists when taking ranks. Let $B_0=CC^4$, let $Y$ be the total hypersurface of §3, and write $Y^o$ for its smooth locus. This family is flat by the constant hypersurface Hilbert polynomial. On $x y z≠0$, set $z=1$ and solve for the coefficient of $z$ in $L$. The resulting open set is
$ U ≃ (CC^×)^2 × CC × CC^3. $
Along $C$ the only possible singularities of the total space are the nine nodes over the hyperplanes where the normal derivative vanishes. These are exactly the singular loci there, of dimension three in a sixfold. At crossings the derivative along the common line never vanishes.

#sub[Supports]
Let $Z=Y^o∖U$. The groups $H^2_Z (Y^o,k)$ and $H^3_Z (Y^o,k)$ are respectively $k^3$ and $Lambda⊗k$. One description uses duality with Borel–Moore homology in degrees ten and nine. The deleted loci have real dimension six and do not affect these groups, so the product with $CC^4$ gives the groups $H_2 (C,k)$ and $H_1 (C,k)$.

#note[For the second identification, remove all twenty-one double strata from the support and ambient space. This injects degree-three support cohomology into the first cohomology of the three punctured normalizations, by purity in codimensions two and one.]

Each punctured line has fourteen punctures. Its winding numbers have sum zero. The next boundary adds the two numbers over each double point, as seen by the two transverse branch Gysin maps. Their kernel is precisely the flow space. Thus the class associated to a symbol is its flow, with a consistent choice of orientation. In particular these classes exist before restriction to the smooth family.

#pagebreak()

#head[06   /   LOCALIZATION][The only relation on the total space]
#set text(size:13.17pt)
The localization sequence contains
$ H^2_Z (Y^o) → H^2 (Y^o) → H^2 (U)
 → H^3_Z (Y^o) → H^3 (Y^o) → H^3 (U). $
The torus calculation gives $H^3 (U)=0$ and $H^2 (U)=k$. A generator is the cup product of the winding classes of $x\/z$ and $y\/z$. Its residue on each open component is the winding class of the corresponding tame residue in §4, up to a common sign. This follows by taking a small oriented circle in the normal coordinate and integrating the product along it.

The boundary therefore has image $k b$ and is injective. Each component of $Z$ is a hyperplane divisor of the same class $h$. This class is nonzero even modulo two on a smooth fiber. Indeed $h^2=4$, and divisibility by two would give a vector of square one in the even K3 lattice. Odd divisibility is already excluded by the square. Smooth fibers exist by §7.

#note[Consequently
$ H^2 (Y^o,k)= k h, quad H^3 (Y^o,k) = (Lambda ⊗ k)\/k b. $
The images of the eighteen flows of §4 form a basis of the second group.]

#sub[A section with zero pullback]
Fix a point on $C_1$ outside the marked points. This gives a constant section through the smooth locus over all of $B_0$. The pullback of any degree-three class on $Y^o$ to this section is zero because $B_0$ is contractible. The hyperplane class also pulls back to zero. We use both properties after deleting the discriminant.

#small[There are two possible losses still to exclude. Restriction to a smaller base can kill cohomology. Passing from the entire second cohomology of a fiber to its quotient by $h$ can kill additional extensions. Sections 8–10 handle these operations separately.]

#pagebreak()

#head[07   /   DISCRIMINANT][Nine fixed components and one moving one]
#set text(size:12.95pt)
Let $S⊂B_0$ be the smooth base. On the chart $z=1$, $x y≠0$, put $g=G(x,y,1,w)\/(x y)$ and write the equation as
$ g+lambda_0+lambda_1 x+lambda_2 y+lambda_3 w=0. $
The singular incidence there is the graph of the map setting the last three coefficients to $-nabla g$ and determining the first by the equation. It is irreducible. The highest possible power of $w$ in the determinant of the three-variable Hessian is ten. Its coefficient, from the term $a w^4\/(x y)$ alone, is
$ 4 a^3\/(x^5 y^5), quad a=4687500. $
This follows by extracting the monomial factors in the Hessian of $x^(-1)y^(-1)w^4$. Thus the image closure $Delta$ is a hypersurface. Its general point is smooth and all preimages there have invertible Hessian, since the other locus has dimension at most two.

#note[The tangent space to $Delta$ at such an image is
$ d lambda_0+x d lambda_1+y d lambda_2+w d lambda_3=0. $
It recovers the singular point uniquely. In particular $Delta$ is nonlinear, and a general member there has just one ordinary double point.]

On the planes only the nine nodes can give singularities. At each one the normal derivative is an affine function of $L$ with linear part a nonzero multiple of evaluation at that point. The nine hyperplanes are distinct. Along any one of them the quadratic form restricted to the plane is nondegenerate. The coefficient of the square of the normal coordinate can vary freely by varying $L$ by that coordinate. The general singularity is therefore again an ordinary double point.

Remove from $B_0$ a closed set of codimension at least two inside the discriminant to obtain $B'$ where these ten reduced divisors are smooth, disjoint and have just the stated fibers. Shrink their open parts further if needed so the nodes form sections.

#pagebreak()

#head[08   /   DELETING FIBERS][No loss in degree three]
#set text(size:12.98pt)
Over $B'$ remove the relative singular points and call the remaining space $Y'$. The restriction $H^i (Y^o)→H^i (Y')$ is injective for $i≤3$ and bijective for $i≤2$. Indeed the preimage of the deleted base set has codimension at least two by flatness, and the relative nodes have codimension three. Use purity on a smooth stratification. Write $D'$ for the discriminant in $B'$ and $J$ for its inverse image in $Y'$.

#sub[The required degree-one statement]
Each component of $J$ fibers over the corresponding component of $D'$ with fiber a quartic minus its unique node. Blow up the node section in the family over that component. The nondegenerate quadratic term gives a smooth proper family of resolved K3 surfaces with smooth exceptional conic bundle. This is checked in blowup charts by the nonvanishing derivative of the projective tangent conic. Adjunction and rational double point resolution give the K3 assertion. The smooth proper pair is locally differentiably trivial by the relative form of Ehresmann's theorem. Its open complement is therefore also locally trivial.

In a resolved fiber the exceptional curve $E$ has square $-2$, so its class is primitive. By Gysin the complement is connected with $H^1=0$ over every $k$. Thus $H^1 (J)=H^1 (D')$ by pullback.

#note[The kernel of $H^3 (Y')→H^3 (Y_S)$ is the Gysin image of $H^1 (J)$, hence is pulled back from $H^3 (B')$. This uses transverse base change since the map on $Y'$ is smooth.]

If a class from $H^3 (Y^o)$ lies in this kernel, the section of §6 shows its representing base class is zero. The first injection on this page therefore gives
$ H^3 (Y^o,k) ↪ H^3 (Y_S,k). $
This argument uses local triviality of the open fibers. Vanishing of their individual first cohomology alone would not justify the assertion for an arbitrary nonproper family.

#pagebreak()

#head[09   /   THE POLARIZATION][A residue test valid at two]
#set text(size:12.95pt)
Write $f:Y_S→S$ and $cW=R^2 f_∗ k$. The section gives split pullback on cohomology from $S$. The fibers have vanishing first and third cohomology. In degrees two and three Leray thus gives
$ H^2 (Y_S)\/f^* H^2 (S) &≃ H^0 (S,cW), \
 H^3 (Y_S)\/f^* H^3 (S) &≃ H^1 (S,cW). $
Indeed the only possible outgoing differentials from the indicated terms land in the base row, which survives by the section. The terms have no incoming differentials.

For any degree-two class on $Y_S$ subtract its section pullback lifted from the base. Its residues in $H^1 (J)$ are then zero. This follows by naturality for the section, which induces the inverse to pullback on $H^1 (J)$ by §8. Thus the difference extends to $Y'$ and comes from $H^2 (Y^o)$. We obtain $H^0 (S,cW)=k h$.

#sub[Testing a degree-three product]
Suppose $f^*theta ∪ h$ for $theta∈H^1 (S,k)$ extends to $Y'$. At any component of $D'$ its residue equals the scalar residue of $theta$ times the restriction of $h$ to $J$. The latter is nonzero on each punctured fiber. In fact, on the resolution the classes $h,E$ have intersection matrix $"diag"(4,-2)$. They are independent modulo every odd prime. At two the prospective halves of $h,E,h+E$ have squares $1,-1\/2,1\/2$, all excluded by the even integral lattice. Use Gysin to pass to the complement of $E$.

#note[Every residue of $theta$ therefore vanishes. Hence $theta$ extends to $B'$ and is zero since $H^1 (B')=0$ by codimension. This test needs no division by four.]

#pagebreak()

#head[10   /   EXTENSIONS][Eighteen nonzero independent classes]
#set text(size:12.99pt)
Let $cV=cW\/k h$. If $theta h=0$ in $H^1 (S,cW)$, §9 puts $f^*theta ∪ h$ in the base summand. The section kills this product, so the product vanishes. The residue test gives $theta=0$. The coefficient sequence now gives $H^0 (S,cV)=0$.

If a linear combination of the eighteen classes projects to zero in $H^1 (S,cV)$, its edge in $H^1 (S,cW)$ equals $theta h$ for some $theta$. Section pullback is zero for both the product and the combination. Thus they agree in $H^3 (Y_S)$, by §9. The product extends to $Y'$ since the combination does. Again $theta=0$. Sections 6 and 8 imply every coefficient is zero.

#sub[The extension used below]
Write $j:Y_S∖(C×S)→Y_S$ for the open inclusion. Fiberwise localization, with the twists restored, gives local systems
$ 0 → cV(2) → R^2 (f j)_∗ k(2) → Lambda ⊗ k → 0. $
In this formula $cW$ and $cV$ began untwisted. The image of degree-two supports is precisely $k h$. The degree-three support quotient is the flow space since the fiber has zero third cohomology. The pair is locally topologically trivial, for example by blowing up the nine node sections and using the resulting proper family with relative normal crossing boundary.

#note[Pull back along the eighteen columns of §4. Their connecting classes are the projected edges just proved independent. This holds for $Q$ and for every $FF_p$.]

We give the identification in detail on the next page. It also fixes the integral convention for the arithmetic specialization. In degree one local system cohomology agrees with group cohomology of the fundamental group by the simply connected universal cover.

#pagebreak()

#head[11   /   REALIZATIONS][From supported classes to cocycles]
#set text(size:12.20pt)
Use the relative cochain triangle of supports, full space and open complement. A flow lifts to an absolute supported class in degree three by §5. Its restriction to the smooth stratum of the support is the tuple of unit classes. In étale cohomology over a number field use Kummer classes with coefficients $ZZ\/p^a (1)$ and Gysin, with the extra twist from the divisor. The next boundary records exactly the sums of the orders at the double points. Purity in codimension two gives existence and uniqueness of this lift with supports. These are the usual symbol cycle classes, from the unit and divisor description of the cycle map.

#sub[The connecting calculation]
Over contractible base opens let $s$ denote a supported cocycle and $i s$ its image in full cochains. Choose primitives $u$ of degree two with $d u=i s$, possible since the fiber has $H^3=0$. In a mapping cone convention the pair $(s,u)$ gives a closed open-complement class lifting the flow. On overlaps its differences are represented by the differences of the primitives modulo degree-two supports. These same differences compute the first Leray edge of $i s$, up to the overall convention for the connecting sign.

For a field the identical computation in the Hochschild–Serre double complex uses a geometric primitive $u$ and the degree-one Galois component $s_1$ of the supported cocycle. If $d s_1 (sigma)=sigma s-s$, the difference is represented by $sigma u-u-i s_1 (sigma)$ modulo the image of supports. This proves the projected identification with the étale connecting map as well.

#note[One may equivalently define the integral projected regulator on these symbols by this boundary. The localization groups of the punctured curve are free in the relevant degrees over $ZZ_p$. The quotient by $h$ is free too. Write $E_p$ and $E_[a]$ for the middle terms. The two rows
$ 0 → U_p → E_p → ZZ_p^18 → 0, \ 0 → U_p\/p^a → E_[a] → (ZZ\/p^a)^18 → 0 $
are related by coefficient reduction. The outer identifications imply $E_p\/p^a ≃ E_[a]$, compatibly with the connecting cocycles.]

After blowing up the nodes, smooth proper base change on the strata of the relative normal crossing pair and localization give base change for the finite systems. Comparison for the pair identifies the geometric finite systems with their Betti versions. The marked points and branches are rational, so the flow quotient after twist two is constant also arithmetically.

#pagebreak()

#head[12   /   MONODROMY][One reflection orbit and all translations]
#set text(size:12.80pt)
At a general moving singularity the critical value has a simple zero transversally by §7. A meridian acts by a reflection in a vanishing vector of square $-2$, by #link(dw+"#page=14")[Picard–Lefschetz]. At a fixed node choose normal coordinate $u$ to its plane and transverse parameter $s$. The equation varies by $s u b$ with $b(0)≠0$. If $H$ is the invertible spatial Hessian at the central point, the nearby critical value has leading term
$ -s^2 b(0)^2 (H^(-1))_(u u)\/2. $
The cofactor is the nonzero plane Hessian determinant. Thus this meridian acts by the square of a reflection, hence trivially on degree two.

Meridians normally generate since the affine base is simply connected, by transversality of bounding disks. All moving meridians are conjugate by irreducibility. Hence the pure image is generated by one orbit of reflections. Over $Q$ or any odd residue field identify the quotient with the nondegenerate orthogonal complement. The vectors span it by §10 since their orthogonal complement is fixed. Every nonzero invariant subspace contains a reflection vector by taking differences, hence contains the orbit. This proves absolute irreducibility.

#sub[The rational mixed image]
The pure Zariski closure is the orthogonal group by #link(del+"#page=92")[Deligne, Weil II, symmetric lemma on p. 228], changing the sign of the form. Finiteness is excluded by averaging a positive definite real form and uniqueness up to scale, since the signature is $(2,19)$.

Split the eighteen-column extension of §10 as vector spaces with kernel $V$. The translation kernel of the mixed Zariski closure in $V^18 ⋊ "O"(V)$ is a submodule, hence $V ⊗ W$ for some $W⊂Q^18$. If proper, a nonzero combination annihilates it. The corresponding extension then factors through the reductive pure group and splits by complete reducibility. This contradicts §10. Thus every translation occurs in the closure.

#pagebreak()

#head[13   /   THE REAL REGULATOR][Measuring independence in a real chamber]
#set text(size:12.81pt)
Over $Q$ in Betti theory let $E$ denote the pulled-back extension of §10, with $V=H^2 (X,Q(2))\/Q h$ in a fiber, writing $Q h$ for the twisted line. Its quotient is $Q(0)^18$. This is an extension of mixed Hodge structures from the open surface. By #link(asak+"#page=5")[Asakura, Theorem 2.1 and (2.6)–(2.7)], pulling back by the winding vector of a symbol gives its regulator extension modulo the components of the support. In our case these components all have class $h$.

At a real point let $c$ be the linear action of geometric complex conjugation on the real cohomology, extended complex linearly. Bars denote scalar conjugation. The graph quotient is fixed by $c$ because every branch is real and the twist is two. Also $c F^0 E_CC=overline(F^0 E_CC)$. On a small real interval the operator is constant in flat coordinates, by naturality for the family of pairs. The target of the projected real regulator is
$ (V_CC \/(V_RR+ F^0 V_CC))^ι $
with the exponent $ι$ denoting fixed points for $v↦c overline(v)$. Here $F^0 V_CC$ is the holomorphic two-form line. Consequently the real dimension is $dim V^(-)-1$, where the superscript denotes the minus eigenspace. Indeed imaginary parts identify the real quotient with $V_RR$ modulo the real two-plane of the holomorphic line. The induced involution there is $-c$. The two-plane has one direction of each sign since $c$ exchanges the holomorphic line with its distinct conjugate.

#note[The eighteen values are independent over $RR$ precisely when
$ F^0 E_CC ∩ overline(F^0 E_CC)=0. $
A nonzero intersection is conjugation-stable and has a nonzero real vector. Such a vector maps to a nonzero real relation because $F^0 V_CC$ has no nonzero real vector. Conversely a relation admits a real lift in $F^0$ by the extension formula.]

#pagebreak()

#head[14   /   RADIAL PENCILS][A common center for all nine hyperplanes]
#set text(size:12.89pt)
Take the integral linear form
$ L_star=9999645288(x+y+z)-1653983125 w. $
For $P_1=[0:147:22:0]$ and $P_2=[0:1:1:5]$, the derivative in $x$ of $G+x y z L_star$ vanishes. The first coefficient is $-G_x (P_1)\/(147 ⋅ 22 ⋅ 169)$ and the second is $(-G_x (P_2)-2 ⋅ 9999645288)\/5$. Symmetry gives all nine equations. The affine Hessians are invertible at both representatives by §25. The center itself need not be a smooth fiber.

#sub[Projection to directions]
Set $L=L_star+M D$. The moving hypersurface $Delta$ projects dominantly and generically finitely to the direction space $PP^3$. Indeed at a general point of §7 the radial vector evaluated at the singular point $P$ is
$ (L-L_star)(P)=-(G+x y z L_star)(P)\/(x y z)(P)≠0. $
The inequality holds generically since $P$ varies over a dense open subset. Thus the radial vector is transverse.

Shrink the direction space to a nonempty Zariski open so that every nonzero discriminant point on the line is a transverse general moving point as in §7, the set of these points is finite étale over directions, and the line lies in no fixed hyperplane. This follows by generic finiteness, separability and removing closures of projected smaller strata away from the center.

#note[Over this open the smooth parameter set is a locally trivial family of punctured lines in the complex topology. The image of one fiber group is normal in $pi_1 (S)$, since passage from the restricted open to $S$ is surjective on fundamental groups.]

This image contains a moving meridian. Its pure monodromy therefore equals the full pure image, including after reduction modulo every prime. Normality is used here only after passing to the full base group.

#pagebreak()

#head[15   /   VARIATION][Independence along a real interval]
#set text(size:12.80pt)
By §14 the fiber group has no invariants on $V$ or the modular quotients in §10. Restriction of the eighteen extension classes to a radial line stays independent. Indeed a cocycle trivial on a normal subgroup after subtracting a coboundary has values fixed by that subgroup. Apply this first to the image of the fiber group. The argument of §12 then gives all mixed translations on the line over $Q$.

The Hodge filtration varies holomorphically and is admissible at the punctures. To apply #link(fuj+"#page=16")[Fujino–Fujisawa, Theorem 6.1], blow up the nine node sections over the good parameter curve. The complement is unchanged after including the exceptional divisors in the boundary. The result is a smooth proper family with relative simple normal crossings. Complete it over the projective line and resolve the boundary in characteristic zero without changing the good pair, including all missing fibers in the boundary. The theorem applies to ordinary cohomology of the complement. The Tate-normalized cup product of the two coordinate units in §6 gives a flat Hodge lift of $b$, by pullback from the torus. Thus the eighteen-column extension is even a direct summand.

#sub[The holomorphic rank test]
Fix a real open interval with $dim V^(-)=19$. In flat coordinates keep the real involution $c$ constant on the universal cover of the complex parameter curve. Write $F=F^0 E_CC$, of dimension nineteen. On the real interval §13 tests whether $(1-c)|_F$ has rank nineteen. Indeed $F∩c F$ is $c$-stable, and any vector in it with eigenvalue $-1$ would belong to $F^0 V_CC∩c F^0 V_CC=0$.

#note[If rank failed on any real subinterval, holomorphic minors would vanish on the universal cover. At the starting point they would then vanish on every monodromy translate of $F$, hence on all translates by the algebraic closure of monodromy.]

This is impossible. The holomorphic line provides one nonzero minus column. Each of the other eighteen lifts can independently be translated by any vector of $V_CC$, giving a basis of the minus space. Thus full rank holds on a dense open subset of the interval.

#pagebreak()

#head[16   /   REAL DIRECTIONS][Twenty-four simple real crossings]
#set text(size:12.96pt)
Let $D$ be close in projective direction to
$ D_0=10000 x+100 y+z-w. $
Use either orientation. The four planes $x y z D=0$ are in general position and their four triple points avoid $G+x y z L_star=0$. For $D_0$ the latter assertion follows from §3 since the three new triple points have surviving coordinate divided by $w$ in $1\/10000,1\/100,1$. On each of the three old double lines the perturbation has four simple real zeros.

#sub[The three new double lines]
At $D_0$ the additional intersections with $C_i$ come from
$ a A(t)+ b B(t)-W(t)=0, $
where the ordered pairs are $(100,1),(10000,1),(10000,100)$, using coordinates in decreasing order of coefficient. The signs in every case at
$ -5, quad -5\/2, quad 0, quad 5\/12, quad 2 $
are $+,-,+,-,+$. These are four distinct simple real roots of a quartic. None maps to a node. At the first node this uses $a+b≠5$ and at the other two it follows from positivity. The direction conditions persist on a real open set.

#note[Intersect this real open set with the algebraic open of §14. The resulting set is nonempty and contains a Zariski dense set of rational directions. We use integral representatives. The reference direction only certifies the inequalities.]

Put $tau=1\/M$. The degeneration is
$ x y z D+tau (G+x y z L_star)=0. $
At a double line away from triple points its total space is regular except at a simple zero of the perturbation. There one has analytic coordinates with equation $u v=tau s$, since the perturbation has nonzero derivative along the line. There are twenty-four such real points and no further complex points of this kind. At a triple point the perturbation is a unit, so the family is already semistable there.

#pagebreak()

#head[17   /   TOPOLOGY][The Euler characteristic of a nearby fiber]
#set text(size:13.01pt)
Resolve the twenty-four points over the origin by successively blowing up the central components in a fixed order, using their proper transforms. A component already Cartier is unchanged locally in the ambient blowup. For $u v=tau s$, blowing up $(u,tau)$ gives charts
$ tau=u a, quad v=a s, quad "and" quad u=tau b, quad s=b v. $
The total space becomes smooth with reduced normal crossing central fiber. One of the two planes is blown up at the point and the other stays unchanged. The double curve maps isomorphically to the old one. No extra component is introduced.

#sub[Compactly supported Euler numbers]
By #link(bru+"#page=4")[Brugallé, Proposition 2.1], in a totally real semistable degeneration the open stratum of multiplicity $j$ contributes $2^(j-1)$ times its compactly supported real Euler characteristic. All four components here are real. Before modifications, each open plane is a projective plane with three lines removed in general position, of Euler characteristic $1-3 ⋅ 0+3=4$. Each real blowup lowers the component Euler number by one and leaves its boundary incidence unchanged. Each double line minus the two triple points has Euler characteristic $-2$. There are four triple points.

#note[For all sufficiently small nonzero real $tau$ the result is
$ chi(X(RR))=(4 ⋅ 4-24)+2 ⋅ 6 ⋅ (-2)+4 ⋅ 4 = -16. $]

By the topological Lefschetz formula conjugation on untwisted degree two has trace $-18$, since degrees zero and four contribute two. This involution has a twenty-dimensional minus eigenspace. The twist by two preserves its sign, and $h$ has sign minus. On $V$ we obtain $dim V^(-)=19$. By §13 the real primitive target over $Q$ has dimension eighteen.

#small[The intersections of the three deleted lines on each plane contribute three to its open Euler characteristic. Omitting them would change the dimension prediction by six.]

#pagebreak()

#head[18   /   THE LIMIT][The rank persists for all large parameters]
#set text(size:13.12pt)
Fix a direction as in §16. For sufficiently small positive $tau$ the fibers are smooth, the interval is connected and §17 applies. Section 15 gives independence on a dense open subset there. We now rule out an infinite sequence of exceptional parameters tending to zero.

After a power base change $tau=v^m$ the local monodromy of the admissible geometric variation is unipotent. Let $N$ denote its nilpotent logarithm, with sign chosen according to the flat trivialization. The untwisted Hodge filtration extends to a holomorphic subbundle of the canonical extension by #link(bbkt+"#page=10")[Bakker–Brunebarbe–Klingler–Tsimerman, Proposition 4.3]. Thus on the positive interval a frame for $F^0 E_CC$ in flat coordinates has the form
$ exp((log v) N\/(2 pi sqrt(-1))) Z(v), $
where $Z$ is a matrix holomorphic at zero. The involution in §15 is constant on the interval in these coordinates.

#note[Every maximal minor after applying $1-c$ is a polynomial in $log v$ with coefficients holomorphic at zero. At least one is not identically zero on the interval.]

For such a minor choose the minimum Taylor order $j$ among its nonzero coefficients. After division by $v^j$ it has the form
$ R(log v)+O(v(1+abs(log v))^a) $
with $R$ a nonzero polynomial and $a$ an integer. The leading term of the polynomial dominates the remainder near zero. This proves real independence for every sufficiently large positive $M$, in particular for all sufficiently large $q^n$. #endproof

#sub[What is effective]
The signs in §16 certify an open chamber. This proof supplies neither an explicit lower bound on $M$ ensuring independence nor the value of the determinant of the real regulator. Its use of analytic continuation stays within the one real interval when drawing conclusions about ranks there.

#pagebreak()

#head[19   /   SPECIALIZATION][A finite-cover lemma for powers]
#set text(size:12.82pt)
Let $B$ be the multiplicative line over $Q$ with finitely many further points deleted. For a finite quotient $Gamma$ of its arithmetic fundamental group, let $N$ be the image of the geometric closed normal subgroup generated by meridians around all the deleted points inside the multiplicative line. This subgroup is normal also in $Gamma$, since it is the image of the geometric kernel of filling those punctures. Fix an integer $q>1$.

#note[*Lemma.* For all sufficiently large $n$, the specialization image in $Gamma$ at $M=q^n$ contains $N$.]

For each subgroup $H⊂Gamma$ not containing $N$, form the finite étale cover with fiber $Gamma\/H$. A specialization image in a conjugate of $H$ gives a rational point in this cover. Compactify by normalization over the projective line. Over a finite number field split the geometric components and the points above zero and infinity.

Each geometric component ramifies somewhere over the multiplicative line. Otherwise its orbit of sheets is fixed by all conjugates of all those meridians. Then $N$ fixes a sheet, which implies $N⊂H$ by normality. Here the covers in characteristic zero may be tested by complex loops.

#sub[Applying Siegel]
On one such component let $g$ be the genus, $r$ the number of geometric points above zero and infinity, and $b$ the total ramification excess away from these two values. Riemann–Hurwitz gives
$ 2g-2+r=b>0. $
Thus the affine curve obtained by removing the $r$ points has positive genus or at least three punctures. It is finite over the multiplicative line. Choose a fixed finite set of places containing the archimedean places and those over $q$, enlarging it so that lifts of $q^n$ are integral outside the set. Indeed affine generators satisfy monic equations over the Laurent polynomial ring after clearing fixed denominators.

By #link("https://people.math.rochester.edu/faculty/ttucker/Upstate2012.dir/Slides.dir/Levin.pdf#page=6")[Siegel's theorem] only finitely many such lifts occur. There are finitely many components and subgroups. This proves the lemma. #endproof

#pagebreak()

#head[20   /   FINITE COEFFICIENTS][From the line to the arithmetic fiber]
#set text(size:12.84pt)
Take $B$ to be the smooth radial line in §14 with its center deleted. Fix a coefficient prime $p$. Take the finite image on the eighteen-column extension in §10 with coefficients $FF_p$, now using étale cohomology over $Q$ as in §11. Write $N$ for the subgroup of §19.

#sub[Independence on the subgroup]
On the pure module $U_p\/p$, the image of $N$ equals the pure geometric image of the line. Indeed the geometric group of the line is generated topologically by meridians at zero and the nonzero punctures. More directly, the image of the line group is normal in the full geometric base group by §14, and surjects onto its pure image. A moving meridian is among the nonzero punctures. All conjugates of its pure reflection by the full pure image are consequently obtained inside the pure image of $N$. These generate that image by §12, also after reduction at two.

In particular $(U_p\/p)^N=0$ by §10. The eighteen geometric connecting classes stay independent on the line by §15. They factor through its finite geometric image on the extension, and remain independent on $N$ by the normal subgroup argument of §15. By §19 the specialized image contains $N$ for every sufficiently large $n$. A relation after specialization would be a coboundary on the specialized image, hence on $N$, which is impossible.

#note[Thus there are no invariants modulo $p$ and the eighteen specialized cocycles are independent modulo $p$. The exact coefficient sequence for multiplication by $p$ gives torsion freeness of $H^1 (Q,U_p)$. Dividing a hypothetical nonzero integral relation by a maximal common power of $p$ would now give a nontrivial residual relation. The span is also saturated. Explicitly, if $p x$ is a combination, every coefficient is divisible by $p$ and cancellation is valid.]

Use the same argument at three irrespective of the prescribed list. Absolute irreducibility there by §12 implies irreducibility over $Q_3$ by reduction of a saturated invariant lattice. A nonzero projected geometric divisor space would be Galois stable and have dimension at most nineteen. Thus the geometric Picard number is one.

#pagebreak()

#head[21   /   INTEGRAL MODELS][A fixed exceptional set along each ray]
#set text(size:12.71pt)
Fix an integral direction. Enlarge $T_0 (D)$ to include two and three and all primes needed to spread the split marked curves, their finite parametrizations, disjoint preimages of all marks, simple branches and the functions with their precise horizontal divisors. Further require unit values of the nine nonzero normal slopes from $x y z D$, nonzero Hessian determinants at the nine central nodes in the corresponding affine charts, and distinct reductions of these nodes. These conditions hold after finitely many exclusions.

Over the punctured $M$-line in characteristic zero every fiber is smooth or has a single ordinary double point off $C$, by §14. This persists in geometric residue fields outside a further finite set. For example, the locus of degenerate singularities or two distinct singularities or a singular point on $C$ is constructible by incidence and projection. Its image in the prime spectrum misses the generic point and hence is finite. At $M=q^n$ all places outside $T=T_0 (D)∪{q}$ are thus controlled.

#sub[Integrality of the symbols]
At such a place take the proper flat quartic model. At $q$ itself use the same model but consider only the nine crossing symbols for now. Resolve the threefold by #link("https://arxiv.org/pdf/1412.0868#page=3")[Cossart–Piltant, Theorem 1.1], keeping its regular locus unchanged. Take the component dominating the model. It is regular, proper and flat over the local integer ring. For each normalization $PP^1$ over this ring take the closure of its graph into the resolved model. It is unchanged near every zero and pole section, since these map to relatively smooth points. At $q$ this uses the fact that crossings avoid the nodes.

#note[On the graph each function is a unit off the stated horizontal sections, being pulled back from the normalization. In particular at $q$ the crossing functions are units above both branches at every node, even if the two unit values differ.]

After deleting the marked image sections push these units properly into coherent $G_1$ on the resolved open. The localization boundary adds the horizontal divisors with their orders. They cancel exactly in $G_0$ of the sections.

#pagebreak()

#head[22   /   FINITE CONDITIONS][What the model argument supplies]
#set text(size:12.78pt)
By localization the sum lifts to $G_1$ of the regular proper model, equivalently the $K$-group of perfect complexes there. No projectivity of this resolution is needed. Pull the perfect class back to a #link(sch+"#page=4")[projective regular alteration] of this model and take rational Adams weight two there. On the generic surface the weight-two part before pullback is the desired symbol by coniveau. A contribution supported at closed points has weight three. By #link(sch+"#page=8")[Scholl, Corollary 1.3.4] the resulting lift on the alteration proves integrality.

By #link(sa+"#page=51")[Sato, Theorem 10.1 and Remark 10.2], at places of residue characteristic different from $p$ this implies the rational finite condition, including at $q$ for the nine crossing classes when $q≠p$. The geometric degree-three group vanishes. On deleting the marks the weight-two étale Chern character of a unit pushed from a smooth divisor is its Kummer class followed by Gysin, by Riemann–Roch for this immersion. The marks have no degree-three support cohomology by purity. Thus the comparison with §11 holds on the surface itself.

#sub[Matching residue characteristic outside $T$]
Here $p≥5$, so $i=r=2$ satisfies $2≤p-2$. We check the weight hypothesis for the alteration used in Sato's argument. Good reduction already suffices. For a node, work after unramified extension and a ramified quadratic extension. By the formal Morse lemma in odd characteristic the completed equation is a unimodular ternary quadratic form plus a unit times $pi^(2a)$, for a uniformizer $pi$ and $a≥1$. The order is finite by generic smoothness.

Blow up the closed singular point. The uniformizer chart lowers the exponent by two. The spatial charts have reduced crossing components meeting along the smooth tangent conic. A remaining singularity is the vertex in the uniformizer chart, away from this conic. Repetition gives a projective strictly semistable model without triple intersections. All double curves have genus zero.

#note[In degree two the outer weight terms vanish by the #link(mo+"#page=14")[weight spectral sequence], since there are no triple intersections and the double curves have zero first cohomology. This verifies the weight input. The rational finite condition descends by trace and is preserved by projection.]

#pagebreak()

#head[23   /   THE LOCAL DEFECT][Two rulings detect each node separately]
#set text(size:12.53pt)
Take $p≠q$ and work over the strict henselian local ring at $q$, with $pi=q$. At a chosen node take affine coordinates $u,v,w'$ centered on its section, with $u$ normal to the plane. The two branch parameters can be chosen so their tangent axes are $v,w'$. The equation is
$ pi^n a u + Q_2 (u,v,w') + "terms of degree at least three" =0, $
where $a$ is a unit, the reduced quadratic form is nonsingular and its plane restriction is a unit times $v w'$. Here the coefficients of $Q_2$ may depend on $n$. Substitute $(u,v,w')=pi^n (U,V,W')$ and divide by $pi^(2n)$. This integral affine chart has the same generic affine piece. Its special fiber is the smooth affine quadric
$ A: overline(a) U+overline(Q)_2 (U,V,W')=0. $
Its projective closure is smooth since the cofactor normal to the plane is nonzero. At infinity it has a smooth conic. The two lines $L_+,L_-$ cut by $U=0$ meet, so are opposite rulings. Their difference is twice a generator up to sign in $ "Pic"(A)=ZZ^2\/ZZ(1,1)$.

#sub[Computing the boundary]
Remove the origin of the special fiber. Along either generic line the plane curve is smooth in the chart. A uniformizing branch parameter of the original normalization has order $n$ there. Indeed on the branch tangent to $v$ it is $v$ times a unit and $v=pi^n V$ with $V$ generically a unit. The other branch uses $w'$. This computation can be made after completion along the original node. Hensel splitting of the two transverse branches identifies the chosen factor by reduction at the generic line.

#note[By compatibility of Kummer residues with divisor Gysin maps, a pair of orders $r,-r$ gives the boundary $n r ([L_+]-[L_-])$ in $H^2_et (A,Q_p (1))$. The removed point does not change this group by purity. The ruling difference is nonzero by localization on the projective quadric.]

#pagebreak()

#head[24   /   ASSEMBLY][Why the defect survives projection]
#set text(size:12.88pt)
Let $K$ be the fraction field of the strict henselization at $q$. The $p$-cohomological dimension of its Galois group $I_q$ is one for $p≠q$. This follows from the pro-$q$ wild subgroup and tame inertia. Thus the absolute degree-three class on $X_K$ identifies by Hochschild–Serre with its class in $H^1 (I_q,H^2_et (Xb,Q_p (2)))$. If its projection is unramified, this restriction comes from the hyperplane line. It is a cup product of $h$ with a class in $H^1 (K,Q_p (1))$.

That product restricts to zero on the generic affine piece of §23 since the hyperplane bundle is trivial there. Its localization boundary must vanish. In computing this boundary the other plane sections give nothing locally. Their equations have unit constant terms at the chosen section and their strict closures miss the special chart. The restriction from the original plane to the new chart gives precisely the two lines considered there. Delete the strict closures of the two other plane sections and the horizontal closures of all marked points. A different marked point has a coordinate difference which is a unit before scaling, so its closure misses this special chart. The chosen mark meets it only at the removed origin. On the remaining open the horizontal divisor is smooth along the special fiber and the Gysin calculation of §23 applies.

#note[Each of the nine charts tests only its own loop coefficient. The coefficient must be zero for an unramified combination. Conversely all nine crossing classes are finite at $q$ by §§21–22. For $p≠q$ the finite condition is unramifiedness. The local rank on the displayed span is exactly nine over $Q_p$. We do not infer detection modulo $p$ when $p$ divides $2n$.]

Together §§17–22 prove the other assertions of §2. A polynomial vanishing on the resulting members vanishes identically on each accepted radial line by infinitely many values, hence vanishes everywhere by density of the directions. This concludes the proof. #endproof

#sub[Geometric indecomposability]
A relation modulo products over the algebraic closure would descend to some finite extension. Every geometric divisor class is rationally proportional to $h$. Restriction and trace at a tested coefficient prime therefore contradict independence in projected rational cohomology.

#pagebreak()

#head[25   /   APPENDIX][Exact data for the marked quartic]
#set text(size:12.99pt)
In $P(a,b,w)$ let $p_(i j)$ denote the coefficient of $a^i b^j w^(4-i-j)$. The other entries are given by symmetry. Here is the complete list up to that symmetry.

#table(columns:(1fr,2fr,1fr,2fr),align:(center,right,center,right),stroke:thin,inset:6pt,
[$(i,j)$],[$p_(i j)$],[$(i,j)$],[$p_(i j)$],
[$(0,0)$],[$4687500$],[$(1,1)$],[$797511250$],
[$(0,1)$],[$-112890625$],[$(1,2)$],[$-3406406875$],
[$(0,2)$],[$612963125$],[$(1,3)$],[$-1714770288$],
[$(0,3)$],[$584141250$],[$(2,2)$],[$6108217932$],
[$(0,4)$],[$125505072$],[],[])

Substituting §3 gives zero. The coordinate restriction factors as
$ P(a,0,w)=(9a+25w)(264a-25w) \
 quad ⋅ (49a+100w)(1078a-75w). $
For the two representatives in §14 the homogeneous Hessian of $G+x y z L_star$ has rank three with kernel the representative itself. The three-by-three principal minor obtained by deleting coordinate $z$ is nonzero in each case. The checker evaluates these integers directly.

#sub[Verification file]
Run #raw("python check_eighteen.py") with assertions enabled. It uses only the Python standard library. In addition to substitution and differentiation it checks the signs in §16, all branch images and the determinant of the nineteen graph columns including the tame flow.

#note[The checker verifies finite polynomial and lattice identities. It does not compute a period matrix, enumerate smooth exponents, test a particular Galois image or certify a special value. Those questions are distinct from checking these identities.]

#pagebreak()

#head[26   /   INTERPRETATION][What remains for a leading term]
#set text(size:13.11pt)
The regulator considered here is defined on $CH^2 (X,1)$ over $Q$, extended to real coefficients and projected away from the polarization. The existence of many higher cycles and the real regulator problem over complex K3 surfaces have a substantial history. See #link("https://www.ms.u-tokyo.ac.jp/journal/30-3-3.pdf#page=2")[Chen–Lewis, p. 342] for the complex conjecture and known general cases. The arithmetic assertions of this draft concern specified rational symbols, a real component, specialization over $Q$ and the kernel of an inertia test. No priority claim is intended.

#sub[The rank gap in this construction]
For each tested $p≠q$ the following table concerns only the span in this paper, with rational coefficients in the corresponding realization.

#table(columns:(4fr,1fr),align:(left,right),stroke:thin,inset:6pt,
[*Test*],[*Rank*],
[Primitive real regulator],[18],
[Étale image with exceptions $T_0 (D)∪{q}$],[18],
[Inertia image at $q$],[9],
[Étale image satisfying conditions outside $T_0 (D)$],[9],
[Every finite condition imposed],[at most 9])

Every fully finite combination in this span must already avoid all nine loop directions. Additional tests at the fixed exceptional primes could reduce the rank further. Replacing scalar constants cannot cancel these obstructions since their contributions are killed by projection.

#note[To use this construction for a global leading term one would need further cycles or other corrections with the requisite opposite residues and independent real values. Even that would leave the integral index, the period and local comparison factors, and the analytic leading term to determine.]

The Kuga–Satake realization in an endomorphism representation does not identify these degree-three extension classes with rational points of the auxiliary abelian variety. A statement for its degree-one $L$-function alone does not give the missing identity.