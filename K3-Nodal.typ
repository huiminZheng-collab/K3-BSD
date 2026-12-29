// Typst 0.15. Self-contained. Compile with typst compile K3-Nodal.typ
#set document(title:"A primitive higher Chow boundary on quartic K3 surfaces of Picard rank one",author:"Research note",keywords:("K3 surfaces","higher Chow groups","Picard rank","vertical divisors"))
#let ink=rgb("#192B40")
#let teal=rgb("#00685E")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XIX #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Primitive boundaries #h(1fr)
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

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:22.8pt,weight:"bold")[A primitive higher Chow boundary on quartic K3 surfaces of Picard rank one]
#v(5pt)
#tops[Prescribed primes over $Q$ and a dense family over $Q(sqrt(2))$]
#v(7pt)
Let $h$ be the hyperplane class of a quartic surface. At a good prime $p$ the localization boundary sends a function cycle in $CH^2 (X,1)$ to a divisor class on the special fiber $X_p$. Products of divisors and constants give old divisor classes. We construct a cycle with a primitive new boundary and control its integrality at every other finite place.

#note[*Theorem.* For every prime $p>=5$ the construction in §2 gives a smooth quartic K3 surface $X\/Q$ and a class $xi in CH^2 (X,1)$ with the following properties.
#v(3pt)
+ $NS(Xb)=ZZ h$ and $End_Hdg (T(X)_Q)=Q$ for the transcendental Hodge structure.
+ $X$ has good reduction at $3$ and $p$. The boundary $partial_p xi$ is the class of a smooth conic. Its image generates a direct summand of rank one in $Pic(X_p)\/ZZ h$, even after extending the residue field to its algebraic closure.
+ Away from $p$ the rational motivic class of $xi$ and its transcendental projection are integral in the sense of Scholl, including at bad reduction primes.]

*An exact example at three.* With different congruences we obtain all three properties at $p=3$ and a split surjection onto the full $Pic(X_3)$ from cycles integral away from three. This fiber over $FF_3$ has trivial Brauer group. See §§12–14. Over $Q(sqrt(2))$ quartics with this splitting at the place over three are Zariski dense by §§15–18.

The boundary splits off an infinite cyclic summand in a quotient of the higher Chow group by products and their norms. Section 9 allows several prescribed primes in the support of a single relation. The surface varies with the prescribed support. We do not obtain a positive density of such places on any one fixed surface.

#pagebreak()

#head[02   /   THE EQUATION][Two congruences on a quartic]
Choose $t$ from $\{p,-p\}$ by requiring $t equiv 1 mod 3$. In homogeneous coordinates $[Y:V:W:H]$ put
$ Z=Y+V, quad R=V^2+W^2-V W, quad S=(t+1)V+W. $
Use the integral model $calX$ given by
$ F=R^2-S R Y+V W Y^2 + H Z^3
  + H^2 Q_2 + H^3 L + lambda H^4=0. $
Here $Q_2$ and $L$ are forms in $Z,V,W$ of degree two and one. Choose integer coefficients by the Chinese remainder theorem.
#v(4pt)
#table(columns:(1.45fr,1fr,1fr,1.35fr),stroke:thin,inset:7pt,
 [#th[Modulus]],[$Q_2$],[$L$],[$lambda$],
 [$9$],[$V W$],[$W$],[$3$],
 [$p$],[$0$],[$0$],[$c_p$])
#v(4pt)
In §3 we give a nonzero integer $d_1$ and the rule $c_p=1$ if $p$ does not divide $d_1$, and $c_p=2$ otherwise. The model is smooth at both specified primes. For example, for $p=5$ one may take
$ t=-5, quad Q_2=10 V W, quad L=10W, quad lambda=21. $

#sub[Two special fibers]
At $p$, the section $H=0$ is the union of the two conics
$ C_1 : R=V Y, quad C_2 : R=W Y. $
Both are smooth by differentiation. At $3$ the surface contains the line $D$ given by $Z=W=0$. The point count in §§4–5 and an obstruction modulo nine in §6 use just this second fiber and its first thickening. The generic fiber is a smooth quartic by properness and smooth reduction. In particular it is a K3 surface.

#pagebreak()

#head[03   /   SMOOTHNESS][A certificate valid for every prime]
For $i in \{1,2\}$ specialize the polynomial $F$ to $t=0$, $Q_2=L=0$, $lambda=i$. Form a matrix $M_i$ with 220 columns indexed by degree-nine monomials. Its 336 rows are the four partial derivatives, each multiplied by every degree-six monomial. Order variables as $Y,V,W,H$, derivatives in this order, and monomials by increasing lexicographic order of their exponent vectors.

Scan the rows of $M_1$ over $FF_5$ and those of $M_2$ over $FF_7$, retaining each row that increases the current rank. Let $d_i$ be the absolute determinant of the retained square matrix over the integers. The companion program #raw("verify_nodal.py") gives the following exact results.
$ #text(size:11.5pt)[Retained rows] quad (220,220), quad gcd(d_1,d_2)=2^61 dot 3^69. $
For the auxiliary equation with $t=1$, $Q_2=V W$, $L=W$, $lambda=0$, the same matrix has rank 220 modulo three. These computations use row reduction over the indicated finite fields and fraction-free elimination for the two integer determinants.

A nonzero maximal minor in a residue field puts all degree-nine monomials in the Jacobian ideal. Thus the partial derivatives have no common projective zero over the algebraic closure. The rule in §2 always selects such a minor for $p>=5$. The model is flat there and at three since the reduction is a nonzero equation.

#note[*Why allow two choices?* For the first specialization the point $[84:150:147:1]$ in characteristic 167 lies on the surface and kills all four derivatives. A fixed choice $lambda equiv 1 mod p$ in that specialization would fail.]

#pagebreak()

#head[04   /   FROBENIUS][The rank certificate in characteristic three]
#set text(size:12.1pt)
Write $q=3^n$, $N_n=hash X_3 (FF_q)$ and $s_n=N_n-1-q^2-2q$. Here and below counts denote cardinalities. The two subtracted divisor directions are $h,D$, with intersection matrix $mat(4,1;1,-2)$.
#v(2pt)
#table(columns:(.52fr,1.35fr,.9fr,.52fr,1.55fr,1fr),align:right,stroke:thin,inset:5pt,
 [$n$],[$N_n$],[$s_n$],[$n$],[$N_n$],[$s_n$],
 [1],[15],[$-1$],[6],[532568],[$-332$],
 [2],[107],[7],[7],[4789275],[1931],
 [3],[774],[$-10$],[8],[43073603],[13759],
 [4],[6755],[31],[9],[387334116],[$-125740$],
 [5],[59880],[344],[10],[3486535322],[$-367178$])
#v(3pt)
On the orthogonal complement of these divisors in $H^2$ let $P(u)=det(1-u Fr_3\/3)=sum c_j u^j$, using geometric Frobenius and étale cohomology away from three. The trace formula and Newton identities give $c_0=1$ and
$ j c_j = -sum_(a=1)^j c_(j-a) s_a \/ 3^a. $
The normalized operator is orthogonal in dimension 20. Since $c_10=1$, its reciprocity sign is positive. Hence $c_(20-j)=c_j$ and
$ 3(c_0,dots,c_10)=(3,1,-1,0,0,-1,0,0,-1,2,3). $

If $P$ has a root of unity of order $m$, then $phi(m)<=20$ and $m<=800$ by $phi(m)^2>=m\/2$ (check prime powers). Division of $3P$ by each of the 41 possible cyclotomic polynomials gives nonzero remainder. The program supplies these integer divisions. Since geometric divisors are defined over finite extensions and the rational cycle map for divisors is injective, the geometric Picard number is exactly two. No converse to the cycle map is needed.

#pagebreak()

#head[05   /   REPRODUCIBILITY][Counting the points]
#set text(size:12.1pt)
In characteristic three let
$ B(x)=1-x-x^2-x^3, quad C(x)=x+x^2-x^3+x^4. $
At $H=0$ there are three points on $V W=0$. For $V=1$, $W=x != 0$ count the roots of $x Z^2+B(x) Z+C(x)=0$.

At $H=1$ and $V W=0$ use
$ Z^3+(V^3-W^3)Z+W^4+W=0. $
For $V W != 0$ put $x=W\/V$, $u=Z\/V$ and divide by $V^3$. We must count roots of $u^3+a u^2+b u+c=0$ with
$ a=x V, quad b=B(x)V, quad c=C(x)V+x\/V+x\/V^2. $
Putting $u=a v+b\/a$ gives
$ -v^3-v^2=(c+(b\/a)^3-b^2\/a)\/a^3. $
Tabulate the left side once per field. For $a=0$ and $b!=0$, write $b=delta r^2$ with $delta$ either one or a fixed nonsquare, and tabulate $-v^3-delta v$ instead. A pure cube has a unique root. All counts use distinct roots.

#sub[Running the two checks]
The C\# program represents nonzero field elements by exponents and groups the nonzero ratios $x$ into Frobenius orbits. Its output columns are $n$, the base-three encoding of the relation for a primitive element, $N_n$ and $s_n$. In PowerShell 7 run
#block(inset:8pt,fill:rgb("#F0F4F6"))[#set text(size:9.4pt)
#raw("Add-Type -Path ./QuarticCount.cs -CompilerOptions /optimize\n[QuarticCount]::Tables()\npython verify_nodal.py",block:true)]
The Python program uses polynomial arithmetic and the unexpanded quartic to enumerate all projective points independently for $n<=4$. Pass a file containing the twenty output lines in order (§§4, 12) as its optional argument to compare the full table.

#pagebreak()

#head[06   /   SPECIALIZATION][The line cannot lift modulo nine]
#set text(size:12.05pt)
Suppose the geometric generic rank were two. By specialization and §4 some positive multiple of $D$ would then be the specialization of a divisor over a finite extension of $Q_3$. Extend its line bundle over the ring of integers by closing a divisor on the regular base change. Taking the finite flat norm back to $ZZ_3$ gives a lift of another positive multiple of $D$. Indeed on the special fiber the residue conjugates all have the same class and occur with the ramification multiplicity. Descent of equality uses injectivity of Picard groups into geometric Picard groups for these fibers.

By #link("https://arxiv.org/pdf/1006.1972#page=4")[Elsenhans–Jahnel, Lemma 2.3], liftability to the formal completion is saturated since $3!=2$ and $H^1 (X_3,calO)=0$. Thus $calO(D)$ lifts modulo nine. Its defining section lifts too, since $H^1 (calO(D))=0$ by Riemann–Roch, $D^2=-2$, rigidity and $h^0 (-D)=0$.

The lifted section cuts a flat divisor by the local flatness criterion. It is a line. Indeed the two linear equations lift in its ideal by $H^1 (bold(P)^3,cal(I)_D (1))=0$ and flatness, and generate by Nakayama. Write the line as
$ Z=3a(V,H), quad W=3b(V,H) $
with $a,b$ linear. Substituting in $F$, dividing by three and reducing modulo three gives
$ ((t+2)\/3) V^4+H^4+a V^3+b(V^3+V H^2+H^3)=0. $
The $V^2 H^2$ and $V H^3$ coefficients force both coefficients of $b$ to vanish. The $H^4$ coefficient then gives a contradiction.

The geometric rank is therefore one. The class $h$ is primitive since $h^2=4$ and the K3 intersection lattice is even. #endproof

#pagebreak()

#head[07   /   THE TRANSCENDENTAL PART][The Hodge endomorphism field]
Let $T$ be the rational orthogonal complement of $h$ in the second Betti cohomology of $X$ and write $E=End_Hdg (T)$. By Zarhin, $E$ is totally real or CM. Since $dim_Q T=21$, the degree $[E:Q]$ and the relative dimension are odd. This forces $E$ to be totally real.

For $ell!=3$, let $g$ be geometric Frobenius at three on $T_ell (1)$. Some positive power $g^a$ belongs to the identity component of the algebraic monodromy group. By the Mumford–Tate theorem for K3 surfaces this component centralizes $E$ and preserves the form. See #link(dc+"#page=7")[Charles, Proposition 15 and Lemma 16].

Over an algebraic closure of $Q_ell$, the eigenspaces for the embeddings of $E$ form an orthogonal decomposition into nondegenerate spaces of odd dimension. Here total reality gives self-adjointness. The connected group acts on each summand with determinant one. Every odd-dimensional special orthogonal transformation has eigenvalue one. Thus
$ [E:Q] <= dim ker(g^a-1). $
But §4 shows that among the eigenvalues on $T_ell (1)$ just one, counted with multiplicity, is a root of unity. It comes from $D$ modulo $h$. This proves $E=Q$. #endproof

#note[In the linked preprint, #link(dc+"#page=3")[Charles, Theorem 1(2)] assumes the Tate conjecture for the special fiber when bounding its Picard number. Here §4 computes exactly the multiplicity relevant to that bound. We use just the characteristic-zero monodromy argument.]

#pagebreak()

#head[08   /   THE CYCLE][A rational curve with two marked branches]
Use the conic $calD: x y=t z^2$ over $ZZ$. Put $s=z^2$. It maps to $H=0$ by
$ V &= x z+s, quad W=y z+(1+t)s, \
 Y &= x^2+y^2+2 x z+2(1+t)y z \
   & quad + (2+(1+t)^2)s-S. $
At $z=0$ the two sections $A=[1:0:0]$, $B=[0:1:0]$ map to $P=[1:0:0:0]$. For $z!=0$, vanishing of both $V,W$ would force $t=1+t$. Two identities on the conic are
$ R=s Y, quad s^2-S s+V W=0. $
Hence the map lands in the plane section $calC$ of $calX$. On $R Y!=0$ the inverse is given by
$ s=R\/Y, quad x\/z=V\/s-1, quad y\/z=W\/s-(1+t). $
Indeed the plane equation implies the second identity there. It gives $x y\/z^2=t$ and the first identity recovers the stated formula for $Y$. The formulas are homogeneous in the plane coordinates.

Every geometric fiber of the morphism is finite. Where $z!=0$ the monic equation for $s$ leaves at most two choices after fixing the scale of $[Y:V:W]$, and $z=0$ gives only $A,B$. The map is thus finite by properness. The omitted plane locus consists only of $P$ and $Y=R=0$. The inverse on the dense open shows that the generic section is integral and birational to the conic.

On the generic conic $f=x\/z$ has divisor $B-A$, which pushes to zero on $X$. This defines the class $xi$ in the function presentation of $CH^2 (X,1)$, with the plane curve as support.

#pagebreak()

#head[09   /   THE BOUNDARY][A primitive conic class]
#set text(size:12.2pt)
Compute the boundary by taking the vertical divisor of the function on the proper birational conic model and pushing to $X_p$. We choose the sign of the localization map corresponding to this convention. At $p$ the conic model is regular, with local equation $x y=t$ at the crossing in the chart $z=1$. The valuation of $f$ is one on $x=0$ and zero on $y=0$. On $x=0$ we have $V=s$, hence $R=V Y$. The inverse in §8 proves degree one on this component. Therefore
$ partial_p xi=[C_1] in Pic(X_p). $

The sublattice generated by $h$ and $C_1$ has Gram matrix $mat(4,2;2,-2)$ and determinant $-12$. Its index in its saturation has square dividing twelve, hence could only be one or two. None of $h\/2,C_1\/2,(h+C_1)\/2$ has even integral square. This excludes index two even over the geometric special fiber. In particular $[C_1]$ is primitive in the free group
$ L_p=Pic(X_p)\/ZZ h. $
This also follows over the ground field from geometric primitivity and the injection on Picard groups, since $h$ descends.

#sub[Several prescribed primes]
For any nonempty finite set $U$ of primes at least five, take $t=plus.minus product_(p in U) p$ with sign fixed modulo three. Impose §2 at each of these primes. Sections 3–8 are unchanged, and the same cycle gives the tuple $([C_(1,p)])_(p in U)$. Its integral support property away from $U$ follows in §10. This is a single relation across the chosen fibers. It does not furnish separate cycles with singleton support on this surface.

#pagebreak()

#head[10   /   BAD REDUCTION][An integral lift away from the support]
#set text(size:11.95pt)
Work over $ZZ[1\/t]$. The conic is smooth there, also in characteristic two. The ambient quartic is smooth over the base near the entire plane section. This follows from §8 where $R Y!=0$, since a smooth plane section gives a nonvanishing plane derivative. At the remaining points $P$ and $Y=R=0$, the derivative in $H$ is $Z^3!=0$. At the latter points $V$ cannot vanish. This argument allows singularities elsewhere in a fiber.

On $calD$ minus $A,B$, the function $f$ is a unit. Push its class by the finite map to $G_1 (calC without P)$, where $P$ now denotes the whole section. By naturality of #link("https://people.math.rochester.edu/faculty/doug/otherpapers/Quillen-Higher-I.pdf#page=28")[Quillen localization], the boundary in $G_0 (P)$ is the pushforward of $[calO_B]-[calO_A]$, which vanishes. Thus there is a lift to $G_1 (calC)$. This step only requires a unit on the source open.

On the regular neighborhood of $calC$, dévissage gives a perfect $K_1$ class with support. By #link("https://gwern.net/doc/math/1990-thomason.pdf#page=76")[Thomason–Trobaugh, Proposition 3.19] it extends with support to the model. Forget support. On the generic fiber its rational Adams weight-two part is $xi$. Indeed the codimension-one term in coniveau is the given function, and the ambiguity supported at points has weight three. Purity shifts the weight of units by the codimension.

Locally at any remaining prime pull this perfect class to a proper regular alteration of the model by #link("https://www.numdam.org/item/PMIHES_1996__83__51_0.pdf#page=34")[de Jong, Theorem 6.5], and take rational weight two. By #link(sch+"#page=8")[Scholl, Corollary 1.3.4] this proves motivic integrality. The transcendental projector preserves it by #link(sch+"#page=4")[Theorem 1.1.6] there. #endproof

#pagebreak()

#head[11   /   CONSEQUENCES][What the relation gives]
#set text(size:12.12pt)
Let $B_X$ be the subgroup of $CH^2 (X,1)$ generated by products of line bundles with constants and their norms from finite extensions. Since the geometric Picard group is generated by $h$, each line bundle over any finite extension is an integral multiple of $h$. The projection formula puts all these norms among the original products. The boundary modulo $h$ therefore factors through $CH^2 (X,1)\/B_X$.

For singleton support choose any homomorphism $L_p arrow.r ZZ$ taking $[C_1]$ to one. Its composite with the boundary splits the map taking one to $xi$ in this quotient. This proves infinite order and indivisibility modulo products, even if we restrict the source to classes whose rational transcendental parts are integral away from $p$. The same boundary argument over any finite extension uses the ramification multiplicity and proves persistence of infinite order there.

#sub[The remaining divisor directions]
Let $A_p$ denote the restricted source modulo products just defined, and put $G_p=L_p\/partial_p A_p$ as in #link(Kvert+"#page=2")[Vertical relations, §2]. If $Pic(X_p)$ has rank two then $G_p=0$. In general the relation removes an entire primitive direction, giving
$ rank G_p <= rank Pic(X_p) - 2. $
The rank-two certificate in §4 concerns the fiber at three. We impose no upper bound of two on the latter rank.

#note[In this note $p$ specifies a place of support. It is independent of any prime used for a Selmer group. The theorem realizes a geometric input at one chosen prime for each surface constructed. The density hypothesis of #link(Kvert+"#page=20")[Vertical relations, Theorem C] quantifies over places of a fixed surface.]

#pagebreak()

#head[12   /   A SECOND FAMILY][Exact generation at the prime three]
#set text(size:12.1pt)
Use the equation of §2 with $t=3$ or $-3$, subject only to
$ Q_2 equiv V W, quad L equiv -Z-W, quad lambda equiv 0 quad (mod 3). $
In particular one can take equality in these three choices. Write $Y_3$ for the new special fiber. This time the conic degeneration and the rank certificate occur at the same place. The matrix in §3 has rank 220 modulo three. At $H=0$ both conics of §2 are smooth. Their intersection has length four. The two points on $Y=0$ have coalesced.

#table(columns:(.52fr,1.35fr,.9fr,.52fr,1.55fr,1fr),align:right,stroke:thin,inset:5pt,
 [$n$],[$N_n$],[$s_n$],[$n$],[$N_n$],[$s_n$],
 [1],[18],[2],[6],[532982],[82],
 [2],[92],[$-8$],[7],[4778379],[$-8965$],
 [3],[810],[26],[8],[43068944],[9100],
 [4],[6536],[$-188$],[9],[387379908],[$-79948$],
 [5],[59103],[$-433$],[10],[3486848447],[$-54053$])

To reproduce the counts adapt §5 with
$ B(x)=-1+x-x^3, quad C(x)=-1-x-x^3+x^4. $
There are again three axis points at infinity. In the affine chart the equation on the axes is
$ Z^3+(-V^3-W^3-1)Z-V^4+W^4-W=0. $
Off the axes use $a=x V$, $b=B(x)V-1\/V^2$ and $c=C(x)V+x\/V-x\/V^2$. These are the second ten lines of the C\# computation.

Remove $h,C_1$ and apply §4. Now the polynomial $P$ satisfies
$ 3(c_0,dots,c_10)=(3,-2,2,-2,3,-1,1,1,-1,3,-2). $
The middle coefficient is nonzero and all 41 cyclotomic remainders are nonzero. Thus the geometric rank is two.

#pagebreak()

#head[13   /   THE DOUBLE POINT][An obstruction on a scheme of length four]
#set text(size:12.2pt)
If the geometric generic rank were two, §6 applied to $C_1$ would lift its line bundle modulo nine. The complementary class $h-C_1=C_2$ would lift too. The sections cutting out these two rational curves lift by the same Riemann–Roch argument. Their product cuts out a plane section, since restriction identifies linear forms with sections of the hyperplane bundle over $ZZ\/9$. Normalize its plane equation to $H=3 ell(Y,V,W)$ with $ell$ linear.

The first lifted conic is flat and is contained in this plane. Its ideal in the plane reduces to $calO(-2)$ by flatness. A quadratic generator lifts since $H^1 (bold(P)^2,calO)=0$ after twisting the ideal by two, and generates by Nakayama. Hence the restricted quartic factors into two quadratic forms lifting the two components, up to rescaling. Writing their equations as $R-V Y+3A$ and $R-W Y+3B$, comparing the product to $F$ and dividing the first-order difference by three gives
$ ell (Y+V)^3-(t\/3)V R Y=0 $
on the *scheme* $R=V Y=W Y$ over $FF_3$.

At $[1:0:0]$ this kills the coefficient of $Y$ in $ell$. On $Y=0$ the scheme contains the length-two subscheme $(V+W)^2=0$. Since $V$ is a unit in the chart $V=1$, the restriction of $ell$ vanishes on this double point. A linear form in $V,W$ vanishing there is identically zero. Thus $ell=0$. Evaluation at $[1:1:1]$ now contradicts $t\/3=plus.minus 1$. Using just the reduced set of intersection points would lose a condition.

This proves geometric generic rank one. Section 7 gives $E=Q$ with the extra eigenline now coming from $C_1$ modulo $h$. #endproof

#pagebreak()

#head[14   /   AN INTEGRAL SPLITTING][The full boundary at three]
#set text(size:12.1pt)
The construction in §§8–10 works unchanged with $t=plus.minus 3$. The conic $C_1$ maps to a primitive generator modulo $h$, since the lattice computation in §9 still has determinant $-12$ and the geometric rank of $Y_3$ is two. Thus
$ Pic(Y_3)=Pic(overline(Y)_3)= ZZ h ⊕ ZZ [C_1]. $
The first equality is by pullback, as both generators descend.

Let $M_U subset.eq CH^2 (X,1)$ consist of classes whose full rational motivic image is Scholl integral at every finite place outside $U$. The subgroups themselves are defined with integer coefficients. Localization gives a split exact sequence
$ 0 arrow.r M_(∅) arrow.r M_(\{3\}) arrow.r^(partial_3) Pic(Y_3) arrow.r 0. $
Indeed $h dot 3$ (product with the constant three) and $xi$ lift this basis. The former is integral off three by the hyperplane bundle and the unit three on the model there, using the alteration argument of §10. At the smooth place three, rational weight-two localization has target $K_0 (Y_3)_Q^((1))=Pic(Y_3)_Q$ by purity. The divisor boundary computes this component. Hence its vanishing is equivalent to Scholl integrality there, since the Picard group is torsion free. In particular $G_3=0$ in §11.

#sub[The finite-field special value]
The normalized Frobenius determinant is $(1-u)^2 P(u)$ with $P(1)=4$. The #link("https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf#page=6")[Artin–Tate formula, as recalled by Auel–Shaikh, §2] gives
$ 3 P(1)=abs(det NS(Y_3)) dot hash Br(Y_3)=12 dot hash Br(Y_3). $
Thus $Br(Y_3)=0$. This calculation concerns the finite-field fiber only. The number-field leading coefficient is a separate problem.

#pagebreak()

#head[15   /   VARYING THE SURFACE][Density over one fixed number field]
Let $K=Q(sqrt(2))$. Three is inert, with unique place $w$ and residue field $FF_9$. Write $O$ for the ring of integers of $K$ and $U$ for the group of units congruent to one modulo three. This group is infinite, as it contains all powers of $(1+sqrt(2))^8$.

#note[*Theorem.* In the projective space of quartic equations in four variables, there is a Zariski dense set of smooth quartics over $K$ with geometric Picard rank one, $E=Q$, and good reduction at $w$ on a suitable model. On each of these models the split exact sequence of §14 holds at $w$ with target the full rank-two Picard group of the special fiber. In particular the quotient by new boundary relations at $w$ vanishes.]

Use the modified equation
$ R &= a V^2 + b V W + W^2, quad S=(1+t)V+W, \
 F_0 &= R^2-S R Y+V W Y^2, \
 F &= F_0+H G(Y,V,W)+H^2 Q_2+H^3 L+lambda H^4. $
Take $a in U$, $b in -1+3O$, $t in 3 U$. Choose $Q_2,L,lambda$ arbitrarily over $O$ subject to §12. The cubic $G$ will satisfy
$ G equiv Z^3 mod 3, quad G(1,0,0) in O^times, $
and $G(0,1,r)$ will be a unit in the quadratic algebra
$ O[r] = O[d]\/(d^2+b d+a), quad r=d mod (d^2+b d+a). $
In particular this last condition includes all residue characteristics and all roots of the quadratic. Section 17 constructs a dense set of these choices.

#pagebreak()

#head[16   /   THE ARITHMETIC CONDITIONS][The same boundary over the quadratic field]
#set text(size:12.1pt)
At $w$ the reduction is $Y_3$ from §12 over $FF_9$. The geometric Picard basis is unchanged. The nonlifting argument of §13 works over $O_w\/9$, using the completed local integers $O_w$. In the plane $H=0$ the product $(R-V Y)(R-W Y)$ with the *varying* $R$ accounts for every change of $a,b$. The remaining first-order term is $-(t\/3)V R Y$ and the plane variation contributes $ell Z^3$. The double-point argument still applies since $t\/3$ is a unit.

For clarity, saturation in §6 over this unramified ring follows directly from the formal logarithm. For the formal completion of the smooth model let $calO$ denote its structure sheaf. The logarithm identifies $1+3 calO$ with $3 calO$ additively, since the uniformizer is three. The obstruction to lifting a special line bundle lies in $H^2 (3 calO)$, which is torsion free. Indeed $3 calO≃calO$, and formal functions and the quartic hypersurface sequence give $H^2 (calO)≃ O_w$. The same finite flat norm argument now applies. Thus §§6–7 give rank one and $E=Q$.

The parametrization in §8 retains $V,W$ and uses
$ Y &= a x^2+y^2+2a x z+2(1+t)y z \
 & quad +(a+(1+t)^2-b)s+b S. $
Then $R=s Y$ and the same inverse works. The coefficient $a$ is a unit, so both marked branches still map to $P$ everywhere. At $P$ and $Y=R=0$ the derivative in $H$ is a unit by §15. All the hypotheses used in §§8–10 are preserved. This gives the two lifts $h dot 3,xi$ and the integral splitting at $w$ by §14. By §12, $P(-1)=16\/3$. Frobenius is squared, so Artin–Tate gives Brauer group order $9P(1)P(-1)\/12=16$ for this fiber.

#pagebreak()

#head[17   /   CUBIC COEFFICIENTS][Units at the exceptional points]
#set text(size:12.25pt)
For $n$ a nonnegative multiple of six, write $r^n=A_n+B_n r$ in the free quadratic algebra of §15. The element $r$ is a unit, since the constant term $a$ is a unit. Modulo three we have $(r+1)^2=0$, hence $r^6=1$. Put
$ G=u Y^3+v(A_n V^3+B_n V^2 W)+3J, quad u,v in U. $
Here $J$ is any integral homogeneous cubic vanishing at $P$ and satisfying $J(0,1,r)=0$ in the quadratic algebra. These choices meet §15 since $Z^3 equiv Y^3+V^3 mod 3$ and the two evaluations are $u,v r^n$.

Fix $a,b,t$ for which $d^2+b d+a$ has distinct roots $alpha,beta$ with $alpha\/beta$ of infinite order. Over an algebraic closure the three evaluations at $P$, $(0,1,alpha)$ and $(0,1,beta)$ give a surjective linear map from cubics to triples. The kernel is spanned over the field by the integral choices of $J$, by clearing denominators in the three linear conditions over $K$.

The evaluation vectors
$ (u,v alpha^n,v beta^n) $
are Zariski dense in three-space. For fixed $n$ the two units range independently over infinite subsets, giving a dense subset of a plane. The slopes $(alpha\/beta)^n$ are infinitely many distinct values, so the union of the planes is dense. Allowing $J$ gives a dense set of cubics.

Finally, for each $a$ only finitely many $b$ are exceptional. A root of unity $alpha\/beta$ here has degree at most four over the rationals. There are finitely many such roots, and $b^2\/a=2+alpha\/beta+beta\/alpha$. Varying $a,b,t$ and the remaining unrestricted congruence classes gives density in the whole affine parameter space of §15.

#pagebreak()

#head[18   /   DOMINANCE][Moving the plane fills quartic space]
Consider the polynomial family of §15, now over characteristic zero without the arithmetic restrictions, and allow arbitrary invertible linear changes of all four coordinates. We show that the resulting morphism to the 35-dimensional vector space of quartic forms is dominant.

Variations of $G,Q_2,L,lambda$ span the 20-dimensional subspace of multiples of $H$. Modulo this subspace work on the plane $H=0$. At
$ (a,b,t)=(1,-1,3), quad G=(Y+V)^3, $
the differential contains the following 15 plane quartics. In the first and last rows the variables $i,j$ range over $Y,V,W$.
$ & j partial_i F_0, \
 & (2R-S Y)V^2, quad (2R-S Y)V W, quad -V R Y, \
 & j (Y+V)^3. $
The first nine come from linear plane coordinates, the next three from the parameters and the last three from moving $H$ by a linear form. In the degree-four monomial basis the absolute determinant is $1300$, computed by #raw("dominance()") in the checker. Hence the differential has full rank. One full-rank point in the unrestricted parameter space suffices.

The parameter choices of §§15–17 are dense even over an algebraic closure. Invertible matrices over $K$ are also dense. Their combined image is therefore Zariski dense in quartic space and remains so after projectivizing. Transport the integral model and the cycles by the generic coordinate isomorphism. No assertion is needed about the reduction of an arbitrarily rescaled equation. #endproof

#note[The quantifiers here fix the field and the prime while varying the surface. Density in the parameter space does not imply positive density of good supports on one surface.]

#pagebreak()

#head[19   /   CONTEXT][Construction and scope]
The idea of using two branches of a node to make a function cycle on a K3 surface has precedents. See #link("https://arxiv.org/abs/2401.01052")[R. Sreekantan, Indecomposable motivic cycles on K3 surfaces of degree 2] and the references there. Degenerations, decomposable classes and non-Archimedean regulators also appear in #link("https://arxiv.org/abs/1102.1701")[Sreekantan’s work on abelian surfaces]. For the use of a nonlifting divisor to control the geometric Picard group, see #link("https://arxiv.org/abs/1006.1972")[A.-S. Elsenhans and J. Jahnel].

The specific construction here combines a rational plane quartic, a conic degeneration at a chosen prime, a single auxiliary reduction in characteristic three and an integral lift at the other finite places. We make no priority claim. The finite computations in the proof are the integer minors in §3, the point counts and polynomial checks in §§4–5, the elementary linear obstruction in §6, the second table in §12 and the differential in §18.

#sub[Where the special-value problem remains]
A nonzero new vertical boundary witnesses failure of motivic integrality at that place. In particular this cycle alone cannot serve as a globally integral regulator basis. A supply of cycles on one surface with sufficiently many controlled supports would allow one to study relations between their boundaries and to form integral combinations. Zariski density in the space of surfaces leaves the distribution of supports on a single surface open. The construction provides no comparison between a real regulator determinant and the complex leading coefficient of the K3 $L$-function.

#small[The arguments through §10 and in §§12–18 are independent of the proposed Selmer comparisons in the companion notes. The source file, the point-count program and the arithmetic checker accompany this draft.]