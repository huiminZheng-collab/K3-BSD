// Typst 0.15. Self-contained. Compile with typst compile K3-Diagonal.typ
#set document(title:"An exact leading coefficient for diagonal K3 surfaces",author:"Research note",keywords:("K3 surfaces","Tamagawa numbers","complex multiplication","special values"))
#let ink=rgb("#192B40")
#let teal=rgb("#266650")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces over number fields #h(1fr) Special values
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Leading coefficients of diagonal double planes #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.9pt,fill:ink)
#set par(leading:0.80em,spacing:1.03em,justify:true)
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
#let oa="https://github.com/openai/math/tree/main/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026"
#let tiny(body)=block(above:6pt,below:6pt)[#set text(size:11.3pt,fill:secondary);#set par(leading:0.56em);#body]
#let tb = (x,y)=>(bottom:if y==0 {0.8pt+teal} else {0.35pt+linecol})
#let lead(t) = text(size:14pt,fill:secondary,t)

#tag[01   /   RESEARCH NOTE]
#v(9pt)
#text(size:23pt,weight:"bold")[An exact leading coefficient \ for diagonal K3 surfaces]
#v(5pt)
#lead[Class numbers, a CM period and a local test at 139]
#v(8pt)
Let $D=4389=3 dot 7 dot 11 dot 19$. We evaluate the finite part of the degree-two cohomological $L$-function, with every bad prime included, of the K3 surface
$ X: quad w^2=D x^6+D y^6-z^6 $
in weighted projective space of weights $(3,1,1,1)$ over $Q$. This is the surface used in the preceding note on locally trivial Brauer classes.

#note[*Main calculation.* The pole at $s=2$ has order three. With the positive class number factor $A_D$ defined on page 2 and $Omega$ the least positive real period of $d x\/y$ on #box[$y^2=4 x^3-1$],
$ lim_(s -> 2) (s-2)^3 L(H^2(X),s)
 = A_D dot 3336/1463 dot Omega^2/root(3,D). $
Every term on the right is specified by number fields, an elliptic integral and rational arithmetic. No unevaluated $L$-value or unspecified rational multiple occurs.]

*Method.* Nine two-dimensional divisor representations are expressed as differences of permutation representations. The remaining two dimensions give a weight-three Hecke theta series. Its critical value is a finite sum of torsion coordinates. Integrality turns a rigorous interval into an exact rational coefficient.

*Arithmetic interpretation.* The coefficient has valuation one at 139. Pages 11–12 give a deduction about the order of a Bloch–Kato Selmer group using Han’s stated theorem for Hecke characters. The computation of the leading coefficient is independent of that input.

#small[*Scope.* This special family has geometric Picard number 20. We do not identify every prime of the rational coefficient with an integral Tamagawa factor. The general number-field K3 problem, including higher regulators, remains outside the theorem.]

#pagebreak()

#head[02   /   THE FORMULA][The number fields in the answer]
For a number field $L$ put
$ kappa(L)=(2^(r_1) (2 pi)^(r_2) h_L R_L)/(w_L sqrt(abs(Delta_L))). $
Here $r_1,r_2$ are the signature, $h_L$ is the class number, $R_L$ the ordinary unit regulator using twice the logarithm at complex places, $w_L$ the number of roots of unity, and $Delta_L$ the field discriminant. Take the rank-zero regulator to be one. This is the residue of the Dedekind zeta function at one. Extend $kappa$ multiplicatively to products of fields.

Set $F=Q(sqrt(-3))$, $H=Q(sqrt(D))$, $C=Q(root(3,D))$ and $J=Q(root(3,2 D))$. Juxtaposition denotes compositum, so $C H$, $J H$ and $J(i)$ each have degree six. Use real cube roots and $i^2=-1$.

#note[*The divisor contribution.* In this notation
$ A_D =
(kappa(F) kappa(Q(sqrt(3))) kappa(C H)^2 kappa(J H)^2 kappa(J(i)))/
(kappa(H)^4 kappa(J)^3). $
In particular $kappa(F)=pi\/(3 sqrt(3))$ and $kappa(Q(sqrt(3)))=log(2+sqrt(3))\/sqrt(3)$.]

#sub[Normalization]
We use the geometric Frobenius convention on étale cohomology. At a prime $p$ the inverse Euler factor is $det(1-p^(-s) "Frob"_p | (H^2_ell)^(I_p))$, where $H^2_ell=H^2_Et (overline(X),Q_ell)$ and $ell !=p$. There are no gamma factors in $L$. The functional equation for weight two reflects $s$ about $3\/2$. The contribution of a Galois-invariant divisor is shifted by one and has a pole at two.

The main formula is for the cohomology of the generic fibre. Zeta functions of integral models include additional fibres. The finite kernel of restriction to all completions computed in the earlier note has order four in this example. It is a subgroup of the constants and does not by itself give the transcendental factor.

#small[*How to verify the calculation.* Pages 3–5 treat the divisor representations and Euler factors. Pages 6–10 evaluate the transcendental factor and give the certificate. Page 13 records the scope of the generalization.]

#pagebreak()

#head[03   /   DIAGONAL CHARACTERS][Twenty algebraic dimensions and two others]
For $b,d in Q^×$ define $X_(b,d)$ by $w^2=-b^3 d x^6+d y^6+b^3 z^6$. This is a smooth double plane with smooth sextic branch curve, hence a K3 surface. It is also the smooth incidence surface
$ U^2-b^3 V^2=d W^2, quad U x^3+V y^3+W z^3=0. $
Indeed the projection to $(x:y:z)$ is finite of degree two. Eliminating $V$ on $y!=0$ gives discriminant $4 y^6(-b^3 d x^6+d y^6+b^3 z^6)$. The incidence surface is smooth since each coordinate line meets the conic transversely. Both covers are therefore normal. Our example has $b=-1$, $d=D$.

Write $B=(b^3 d,-d,-b^3)$ so the equation is $w^2+sum B_j x_j^6=0$. Let $chi_t$ be the sextic Kummer character over $F=Q(omega)$, $omega=e^(2 pi i\/3)$. In formulas for Euler factors its value at a good prime ideal $frak(p)$ is $(t\/frak(p))_6$, the unique sixth root reducing to $t^((NN frak(p)-1)\/6)$. Set $P(t)=Ind_F^Q chi_t$. Inverting $t$ leaves this induced representation unchanged.

#sub[Applying the diagonal calculation]
By #link(gln+"#page=33")[Gvirtz–Loughran–Nakahara, Theorem 7.2] and #link(gln+"#page=45")[Proposition 8.8], after the Tate twist by one the paired primitive characters have the following descriptions. The digits are exponents modulo six on $x,y,z$. The omitted exponent on $w$ is three. One triple from each pair $a,-a$ suffices.
#v(4pt)
#table(columns:(1.05fr,0.61fr,1.68fr),stroke:tb,inset:5pt,
[*Triple*],[*Pairs*],[*Parameter for the pair*],
[Permutations of 135],[3],[$t=product B_j^(-a_j)$],
[Permutations of 234],[3],[$t=(-4)^3 product B_j^(-a_j)$],
[Permutations of 225],[3],[$t=-4 product B_j^(-a_j)$],
[111 and 555],[1],[Transcendental, see page 6])
The hyperplane gives one trivial line. The primitive triple 333 gives another. Indeed $product B_j=b^6d^2$ is a square, so the character on $G_F$ is trivial. On the real involution the sign from the sixth roots raised to the third power is the sign of $product B_j$, and the base sign in Theorem 7.2(6) after the Tate twist is positive.

#pagebreak()

#head[04   /   ARTIN FACTORS][A formula with no induction denominators]
For $n=2,3,6$ let $R_n (t)=Q[z]\/(z^n-t)$, a finite étale algebra. Write $Z_n (t,u)$ for its Dedekind zeta function, multiplying over its field factors.

#note[*Lemma.* All Euler factors, including the ramified ones, satisfy
$ L(P(t),u)=(Z_6(t,u) zeta_Q (u))/(Z_2(t,u) Z_3(t,u)). $
This expression also covers a reducible binomial.]

Over a splitting field the permutation module on the roots of $z^6=t$ has six Fourier modes. The constant mode, the modes with even indices, and the modes with indices divisible by three give the permutation relation
$ P(t) = [R_6(t)]-[R_2(t)]-[R_3(t)]+[Q]. $
Indeed the two modes left over have indices $1,5$. On $G_F$ they have characters $chi_t$ and its inverse, and conjugation interchanges them even if the characters coincide. The brackets denote permutation representations on embeddings. This proves the identity by Artin formalism. Inertia invariants are exact in characteristic zero. #endproof

#sub[The complete list]
Substitution in the three algebraic rows on page 3 gives the parameters, in the same order by rows,
$ mat(1,d^2,d^2; b^3,-b^3 d,d; -4 b^3\/d,4\/d,4 b^3 d^2). $
For example the last row is indexed by the position of 5. At position one the parameter is $-4 B_1^(-5) B_2^(-2) B_3^(-2)$, which differs from $-4 b^3\/d$ by a sixth power. The equalities of representations follow from the good Frobenius calculations by Chebotarev and semisimplicity. The divisor action is finite and the two transcendental lines over $F$ are distinct.

Thus the divisor factor is $zeta_Q (u)^2 product_t L(P(t),u)$ with $u=s-1$. Its leading coefficient is
$ product_t (kappa(R_6(t)))/(kappa(R_2(t)) kappa(R_3(t))), $
because $kappa(Q)=1$. Its pole order is two plus the number of entries that are sixth powers in $F$, with repetitions. This follows by Frobenius reciprocity, or by counting the orbits of the binomial roots.

#pagebreak()

#head[05   /   THE SPECIALIZATION][The pole and all five bad primes]
For $b=-1,d=D$, the nine entries become
$ 1, quad D^2,D^2,quad -1,D,D,quad 4\/D,4\/D,-4 D^2. $
The first contributes $zeta_F$. Each $D^2$ contributes $zeta_C\/zeta_Q$. The entry $-1$ contributes $zeta_(Q(i)) zeta_(Q(sqrt(3)))\/zeta_Q^2$. For the last five entries the quadratic and cubic algebras are fields. Their pairs are $(H,C)$ twice, $(H,J)$ twice and $(Q(i),J)$ once. Indeed $(4\/D)(2 D)=8$ and $-4 D^2=-(2D)^2$. The sextic field is their compositum in each case.

#note[*After cancellation*, the complete divisor factor at $u=s-1$ is
$ (zeta_Q^3 zeta_F zeta_(Q(sqrt(3))) zeta_(C H)^2 zeta_(J H)^2 zeta_(J(i)))/
(zeta_H^4 zeta_J^3) (u), $
with every zeta function evaluated at $u$. The pole order is $3+1+1+2+2+1-4-3=3$. The degrees give $20$. Taking the leading coefficient gives exactly $A_D$ on page 2.]

#sub[Local check with $v=p^(1-s)$]
The table lists the polynomials whose reciprocals are the local factors.
#v(4pt)
#table(columns:(0.63fr,1.7fr,1fr),inset:5.5pt,stroke:tb,
[*Prime*],[*Divisors*],[*Transcendental*],
[$2$],[$(1-v)^2(1-v^2)^5$],[$1-v^2$],
[$3$],[$(1-v)^3(1+v)$],[$1$],
[$7,19$],[$(1-v)^4(1+v)^2$],[$1$],
[$11$],[$(1-v)^2(1-v^2)^2$],[$1$])
The pair $P(t)$ is the standard two-dimensional quotient of the cubic permutation module twisted by the quadratic character of $t$. This also follows from the Fourier modes. At each prime dividing $D$, a parameter whose valuation is prime to three gives no inertia invariants, since inertia acts transitively on the cubic roots. At two this removes the last three entries. The odd unit $D$ is a cube over $Q_2$ and $D equiv 5 mod 8$, so the four entries $D^2,D$ each give $1-v^2$. For $P(-1)$ the quadratic discriminants are $-4,12$. Use their local Euler factors and those of $F$ for $P(1)$. Page 6 supplies the last column.

#pagebreak()

#head[06   /   THE CM CHARACTER][The primitive level, including the prime three]
Let $OO=Z[omega]$. For an ideal $frak(a)$ prime to three let $pi_(frak(a))$ be the generator congruent to one modulo $3 OO$. The ring is principal and its six units map bijectively to $(OO\/3 OO)^×$. Put
$ theta(frak(a))=pi_(frak(a))^2, quad xi_d (frak(a))=(d\/frak(a))_3, quad eta_d=theta xi_d^(-1), $
where $xi_d$ denotes the cubic residue character extended as a Hecke character by reciprocity. The last formula holds away from $3d$. Use the primitive character for its $L$-function.

#sub[Identification of the two-dimensional summand]
The #link(gln+"#page=46")[111 eigenvalue] for coefficients $B_j=1$ on the twisted cohomology is $pi_(frak(p))^2\/NN frak(p)$, since the primary generator used there agrees up to sign. The diagonal twist contributes $chi_(product B_j)^(-1)=xi_d^(-1)$. Removing the Tate twist restores $NN frak(p)$. The 555 eigenvalue is the conjugate. Complex conjugation exchanges the lines. The #link(gln+"#page=44")[transcendental lattice calculation] identifies precisely these two lines. By Chebotarev the induced Hecke representation gives every local factor of $T$, the untwisted transcendental part. Thus $L(T,s)=L_F (eta_d,s)$.

#sub[Conductor calculation]
For $d=1$, $theta$ has conductor $(3)$. A unit of order three is one modulo $lambda=1-omega$ but its square is nontrivial, so no modulus dividing $(lambda)$ can define this character of infinity type two. For positive cube-free $d$ divisible by three, we claim
$ frak(f)(eta_d) = m OO, quad m=9 product_(p ∣ d, p != 3) p. $
Away from three each prime over a divisor of $d$ gives tame cubic ramification, and no other prime ramifies. At $lambda$, the normalized valuation of $d$ is 2 or 4. The cubic extension is totally ramified. A uniformizer in it is $(root(3,d))^a lambda^c$ with $a v_lambda (d)+3c=1$. A nonidentity automorphism multiplies it by a primitive cube root of unity. The difference has valuation four, so the lower break is three and the character conductor exponent is four. The exponent two of $theta$ cannot cancel it. Since $(lambda)^4=(9)$, the claim follows.

#tiny[For $D$, $m=13167$. Two is inert and $D$ is a local cube there. The ideal $(2)$ has character value four, giving $1-4 dot 2^(-2s)$ on page 5.]

#pagebreak()

#head[07   /   THE CRITICAL VALUE][A finite sum of torsion coordinates]
Take $d=1$ or $d>0$ cube-free with $3 ∣ d$. Write $m$ for the positive conductor generator on page 6, with $m=3$ for $d=1$. Define
$ phi(a) = eta_d ((a))\/a^2 quad (a in (OO\/m OO)^×). $
Use a lift coprime to $m$. This is well defined by the Hecke character property, and has values in $mu_3$. Write $wp(z;L)$ for the Weierstrass function for the lattice $L$. Let $E_0:y^2=4x^3-1$ with lattice $Omega OO$ for $d x\/y$. Its real period is
$ Omega=2 integral_(4^(-1\/3))^infinity (d x)/(sqrt(4x^3-1)). $
The lattice has this orientation because $g_2=0$ and $g_3>0$ on $OO$. Equivalently $Omega$ is twice the integral from the real branch point to infinity.

#note[*Torsion formula.* Write $x_a=wp(Omega overline(a)\/m; Omega OO)$. Then
$ L_F (eta_d,2) = (Omega^2)/(6m^2) sum_(a in (OO\/m OO)^×) phi(a) x_a . $]

*Proof.* First take real $s>2$, where the series is absolutely convergent. Each ideal prime to $m$ has six generators, so its series is the sum over the indicated residue classes of $phi(a)\/6$ times
$ sum_(alpha equiv a mod m) alpha^2 abs(alpha)^(-2s). $
Subtract from each inner sum the analogous sum over nonzero multiples of $m$. The latter is zero by the rotation by $omega$. Pair the terms $a+m u$ and $m u$ for $u!=0$, and keep the term at $u=0$ separately. For large $u$ the differences are $O(abs(u)^(-3))$ uniformly for $2<=s<=5\/2$, by the mean value bound. At two the summand becomes $1\/overline(alpha)^2$. The subtracted series is precisely $m^(-2) wp(overline(a)\/m;OO)$. Homogeneity proves the identity. #endproof

#sub[Base value]
For $d=1$, the six residues are units, the summands coincide and $x_1=1$. Indeed the nonzero three-torsion has $x=0$ or $x^3=1$ by the duplication formula, and $Omega\/3$ gives a real point. Consequently $L_F (theta,2)=Omega^2\/9$.

#pagebreak()

#head[08   /   RATIONALITY AND DENOMINATORS][An integer that can be recovered exactly]
Put $delta=root(3,d)>0$ and $Q_d=delta L_F (eta_d,2)\/Omega^2$. Let $A=sum_a phi(a)x_a$ denote the torsion sum on page 7. We give the Galois argument because an unspecified algebraic factor would prevent exact recovery.

#sub[The action on the torsion sum]
At good primes $frak(p) ∤ 6m d$ of $F$, arithmetic Frobenius on the torsion of $E_0$ of order $m$ acts as multiplication by $±pi_(frak(p))$. Indeed the reduction Frobenius commutes with $OO$, hence belongs to it by the centralizer in the elliptic endomorphism algebra. Its norm is $NN frak(p)$ and its differential is zero, so it generates $frak(p)$ for the CM action on the differential. All three-torsion $x$-coordinates lie in $F$. A linear map preserving all pairs $±P$ on $E_0[3]$ is $±1$, so the generator is $±1$ modulo three.

Write $pi_0=pi_(frak(p))$. Since $wp$ is even, Frobenius replaces $x_a$ by $x_(overline(pi_0) a)$. It fixes $phi(a)$, and $phi(overline(pi_0))=xi_d (frak(p))$. Reindexing gives
$ "Frob"_(frak(p))(A)=xi_d (frak(p))^(-1) A, quad
"Frob"_(frak(p))(delta)=xi_d (frak(p)) delta. $
Chebotarev implies $delta A in F$. Conjugation fixes $delta A$ by reindexing $a$ to $overline(a)$. Thus $Q_d$ is rational.

#sub[The denominator for the example]
For any unit $epsilon$ one has $phi(epsilon a)=epsilon^(-2) phi(a)$ and $x_(epsilon a)=epsilon^2 x_a$. Thus the summand is constant on each unit orbit. The unit action is free, so $A\/6$ is a sum over orbits. Each point has exact order $m$. On the integral equation $Y^2=X^3-16$ with $X=4x$, $Y=4y$, nonintegrality of $X$ at a place above $p$ implies membership in the formal group, which has no nontrivial prime-to-$p$ torsion. If $m$ has two distinct prime divisors this is impossible at any place.

#note[For integral $d$ and such $m$, $4 delta A\/6$ is both rational and an algebraic integer. In particular $4 m^2 Q_d in Z$. We use this for $d=D$ only.]

#pagebreak()

#head[09   /   THE ANALYTIC CERTIFICATE][Two exponentially convergent sums]
By the #link(sc+"#page=3")[Hecke–Shimura theorem, as stated by Schütt, Theorem 1.4], the primitive character gives a weight-three newform $f$ of level $N=3m^2$. Its coefficients $a_n$ are real because the values on conjugate ideals are conjugate. In fact they are integers. Write $u=2pi\/sqrt(N)$ and $r=exp(-u)$. The completed function
$ Lambda(s)=u^(-s) Gamma(s) L_F (eta_d,s) $
satisfies $Lambda(s)=epsilon Lambda(3-s)$ with $epsilon=±1$. Let $g(t)=f(i t\/sqrt(N))=sum_(n>=1) a_n r^(n t)$. Mellin inversion gives $g(1\/t)=epsilon t^3 g(t)$. Thus a certified nonzero value of $g(1)$ forces $epsilon=1$.

#sub[Splitting the Mellin integral]
Integrate on $[1,infinity)$ and transform the lower interval by $t mapsto 1\/t$. At two the weights are $t$ and $epsilon$. Termwise integration gives
$ L_F (eta_d,2)=sum_(n>=1) a_n r^n (1+(1+epsilon)u n)/n^2. $
The script first bounds $g(1)$ away from zero in both cases used here. This removes any root number assumption.

#sub[Generating the coefficients]
At $p ∣ m$, all positive prime powers have coefficient zero. At $p ∤ m$ use $a_1=1$ and $a_(p^j)=a_p a_(p^(j-1))-chi_(-3)(p)p^2 a_(p^(j-2))$ for $j>=2$, with multiplicativity on coprime indices. For inert $p$, $a_p=0$. For split $p$ find $pi_0=a+b omega$ of norm $p$ with $3 ∣ b$. A change of sign does not affect the square. In the field modulo $pi_0$ use $omega=-a\/b$ to read $k=d^((p-1)\/3)$ as a cube root of unity. Then
$ a_p=Tr_(F\/Q)(pi_0^2 k^(-1)). $
The determinant sign follows from the two conjugate roots at split primes and the single degree-two ideal of value $p^2$ at inert primes. The latter has trivial cubic symbol on rational units.

#tiny[*Elementary estimate.* Each ideal of norm $n$ contributes at most $n$ in absolute value. There are at most as many such ideals as divisors of $n$. Thus $abs(a_n)<=n^2$.]

#pagebreak()

#head[10   /   EXACT ARITHMETIC][Recovering the rational multiplier]
The companion program #raw("check_diagonal.py") uses integer interval arithmetic at scale $10^42$ and exact fractions. The input $m=3$ first supplies $Omega^2=9 L_F (theta,2)$. The second input uses $m=9 dot 7 dot 11 dot 19=13167$. We give the verification details so that the calculation can be repeated without a library of modular forms.

#sub[Truncation and rounding]
For the first omitted index $k$, let $B_j=sum_(n>=k)n^j r^n$. Then
$ B_0 = r^k/(1-r), quad B_1 = B_0 (k+r/(1-r)), quad
 B_2=B_0 (k^2+(2 k r)/(1-r)+(r(1+r))/(1-r)^2). $
Page 9 bounds the error of the central sum by $B_2$ and that of the value sum by $B_0+2u B_1$. We use upper endpoints for $r,u$ in these positive expressions. Both central sums exclude zero, so the plus sign is valid in the value sum.

For $N=520109667$ the decay is slow, so we retain 280000 terms. The program encloses $pi$ by the alternating arctangent series in Machin’s identity, $sqrt(3)$ by integer square root, and $r$ by consecutive Taylor polynomials of degrees 65 and 66. It uses outward rounding in Horner evaluation, including for negative coefficients. Bisection encloses $root(3,D)$.

#v(3pt)
#table(columns:(0.52fr,0.67fr,2.35fr),stroke:tb,inset:5pt,
[*Twist*],[*Last term*],[*Enclosure for the value at two*],
[$1$],[128],[$[1.04033749133671213721, 1.04033749133671213722]$],
[$4389$],[280000],[$[1.30399706748883851056, 1.30399706748883851057]$])

#note[Using unrounded interval endpoints, the program proves
$ abs(4m^2 Q_D-1581304032) < 10^(-14). $
By page 8 this is an integer difference. Thus $Q_D=1581304032\/(4 dot 13167^2)=3336\/1463$. Together with page 5 this proves the main calculation. #endproof]

#small[*Independent trace test.* In 896 good reductions of twenty coefficient pairs, direct counts on the double plane agree with $1+p^2+p "Tr"("Frob" | NS_Q)+a_p$. The program counts polynomial roots for the permutation traces. These tests do not establish the bad factors.]

#pagebreak()

#head[11   /   FROM THE VALUE TO A SELMER GROUP][The CM square and its integral realization]
Let $p>3$ split in $F$ and $p ∤ D$. In $H^2_Et (overline(X),Q_p (2))$ take the orthogonal complement $V_p$ of the divisor subspace, and let $U_p$ be its intersection with the integral cohomology lattice. Put $W_p=V_p\/U_p$. Define
$ Sel_p = ker (H^1(Q,W_p) -> product_v (H^1(Q_v,W_p))/(im H^1_f (Q_v,V_p))). $
The image is taken under the quotient map. At finite places use the Bloch–Kato finite condition, unramified away from $p$ and crystalline at $p$. This specifies the torsion condition even where it can differ from other integral conventions.

#sub[Identify the two-dimensional representation]
Consider $E_D:y^2=4x^3-D$ with CM by $OO$ over $F$. For $c^6=D$ the map to $E_0$ is $(x,y) mapsto (x\/c^2,y\/c^3)$. On the torsion representation an arithmetic Frobenius at $frak(q) ∤ 6 p D$ therefore acts by the Frobenius of $E_0$ times $(D\/frak(q))_6^(-1)$. Indeed the conjugate of the map is its composite with the CM automorphism of differential multiplier $(D\/frak(q))_6$. Squaring removes the sign ambiguity on page 8. For the CM character $psi_D$ we get $psi_D^2=eta_D$ as primitive characters.

Because $H^1_Et (overline(E_D),Q_p)(1)$ identifies with the rational Tate module, the two equal-character tensor squares in its tensor square give Han’s $M_(2,0)$ realization. On $G_F$ its characters are the two $p$-adic squares, exchanged by conjugation. Page 6 and the twist by two identify this induction with $V_p$. In these comparisons one uses arithmetic Frobenius on the Tate module and geometric Frobenius on untwisted cohomology.

#sub[Why an integral index cannot change the test]
At $p$ the curve has good ordinary reduction. On inertia the two summands of the Tate module have characters $1$ and the cyclotomic character. Their squares are distinct modulo $p$. The induced residual representation is absolutely irreducible since conjugation exchanges the lines. All stable lattices are homothetic, by scaling one into the other and reducing modulo $p$. Hence they give isomorphic torsion Selmer groups. The global invariants of both $W_p$ and its dual-lattice analogue twisted by one vanish.

#pagebreak()

#head[12   /   PRIME-BY-PRIME INTERPRETATION][The arithmetic consequence at 139]
#note[*Deduction using an external theorem.* Use the split-prime assertion of #link(hh+"#page=15")[Bing Han, Main Theorem, §2.2] for $M_(2,0)$, including its finiteness assertion and local normalization. With this input and the primes on page 11,
$ ord_p (Q_D) = "length"_(Z_p) Sel_p . $
In particular $Sel_(139) ≃ Z\/139 Z$, and the other good split primes outside six give the zero group. This deduction uses Han’s theorem as stated. We have not independently verified its Iwasawa-theoretic proof.]

*Hypotheses and period.* The field $F$ has class number one. The curve is over $Q$ with full CM over $F$, so $psi_D$ has type $(1,0)$ and respects conjugation. The indices are $k=2,j=0$, with $k-j>1$. The prime $139 equiv 1 mod 3$ is split and prime to $6D$. The real period for $d x\/y$ on $E_D$ is $Omega_D=Omega\/D^(1\/6)$ by scaling. This differential generates the Néron lattice at $p$ because the equation is smooth there. Han’s real factor agrees with $Omega_D^2$ up to a $p$-unit. Dropping the good factor of the square at two under an imprimitive convention amounts to multiplying the value by $3\/4$, also a unit. At primes dividing $D$ the square is ramified.

*Finite factors.* At any prime $q!=p$ the inertia image on the CM square has order supported on two and three. The CM action over $F$ has finite inertia through units there, and $[F:Q]=2$. The kernel of the action contributes only torsion-free homomorphisms in degree one. Averaging over the finite image gives trivial $p$-part of the Tamagawa correction.

At $p$ the local representation is crystalline with weights $0,2$ in the convention that $Q_p (1)$ has weight one. #link(bg+"#page=8")[Berger, Proposition II.2], applies in the interval $[0,3]$ with no slope $-3$. The strongly divisible lattice is obtained from the good elliptic curve by the CM tensor projector, integral at $p$ since $OO ⊗ Z_p$ splits. The normalized local Tamagawa number is a unit.

#tiny[The global invariant terms vanish by page 11. Taking valuations in #link(hh+"#page=19")[Han’s (2.2.6)] with #link(hh+"#page=82")[§6.1, (6.1.8)] leaves exactly the stated Selmer length. Finally $3336=2^3 dot 3 dot 139$ and $1463=7 dot 11 dot 19$.]

#pagebreak()

#head[13   /   EXTENT OF THE RESULT][The family formula and the general problem]
For $X_(b,d)$ over $Q$ with $b!=0$ rational and $d=1$ or a positive cube-free integer divisible by three, let $cal(S)$ denote the nine-entry multiset on page 4. Define
$ r=2+sum_(t in cal(S)) bold(1)_(t in F^(×6)), quad
 A_(b,d)=product_(t in cal(S)) (kappa(R_6(t)))/(kappa(R_2(t)) kappa(R_3(t))). $
Here $F^(×6)$ is the subgroup of sixth powers of $F^×$. The unitary character $eta_d\/NN$ has nonzero angular weight. The classical nonvanishing theorem for Hecke $L$-functions on the line of real part one implies $L_F (eta_d,2)!=0$.

#note[*Exact value throughout this family.* With $m,phi,x_a$ as on pages 6–7,
$ lim_(s -> 2)(s-2)^r L(H^2(X_(b,d)),s)
 = A_(b,d) (Omega^2)/(6m^2) sum_(a in (OO\/m OO)^×) phi(a)x_a . $
The sum is finite and its entries are algebraic torsion coordinates. The formula for $D$ evaluates this sum without enumerating the residue ring.]

#sub[What is missing for a general K3 surface]
The earlier question concerns an integral formula prime by prime for a surface over an arbitrary number field. A leading term evaluated using class numbers and periods, even exactly, leaves a separate question of identifying the canonical integral determinant with this real scalar. For this example the argument on page 12 addresses good split primes. It leaves the other primes, including two, three and the ramified primes, outside that comparison.

Here the geometric Picard number is twenty by #link(cor+"#page=4")[Corn–Nakahara, Theorem 2.1]. The transcendental Hodge structure has no middle component. At smaller Picard number the real comparison can require higher Chow classes from $"CH"^2(X,1)$ and their regulators. The torsion calculation in this note supplies no such classes.

#small[*Relation to synthetic arithmetic cohomology.* The #link(oa)[OpenAI preprint on abelian varieties] treats their degree-one $L$-functions at one. Kuga–Satake places primitive degree two inside an endomorphism representation. Transferring a leading element to that tensor summand requires an additional theorem. No synthetic preprint is invoked in the numerical certificate.]