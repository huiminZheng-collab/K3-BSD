// Typst 0.15. Self-contained. Compile with typst compile K3-OddTower.typ
#set document(title:"Regulator orbits for a Kummer K3 surface in abelian extensions",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Beilinson–Flach classes","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#19685F")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  VIII #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Regulator orbits over abelian fields #h(1fr)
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
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#E8F5F1"),stroke:(left:2pt+teal),breakable:false)[#body]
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

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(7pt)
#text(size:24pt,weight:"bold")[Regulator orbits for a Kummer K3 surface in abelian extensions]
#v(6pt)
#tops[An integral calculation at 61 in unbounded regulator rank]
#v(7pt)

Let $E=X_0 (11)$ be $y^2+y=x^3-x^2-10x-20$, let $E'$ be its twist by $chi=chi_(-4)$, and put
$ X=Km(E times E'), quad T=Sym^2 H^1 (E) ⊗ chi, quad p=61. $
For a finite abelian $p$-extension $L\/Q$ of squarefree conductor $m$ prime to $p$, require at every $r ∣ m$
$ r ≡ 3 mod 4, quad a_r (E) ≢ 0 mod p. $
This includes $Q$. Write $G=Gal(L\/Q)$, $n=|G|$ and $Delta_L=|DT(L)|$. Every ramified prime satisfies $r ≡ 1 mod p$. There is no splitting hypothesis at two, eleven or $p$.

#note[*Theorem.* For the projected higher Chow class $z_L$ of §3, the conjugates form a basis of the real regulator target of $T(2)$ over $L$. Their étale images form a $Z_p$-basis of $H_f^1 (L,U)$, freely generated over $Z_p [G]$ by one orbit generator. The discrete dual Selmer group is zero. In the determinant bases of §15,
$ D_L (z_L) \/ Lv_L (T,2)=C_L in Q_(>0) ∩ Z_p^× . $
The explicit multiplier is given in §19. Every finite local correction to the scalar valuation at $p$ is zero.]

The proof combines a finite specialization, a first-order descent and an unfolded integral. The determinant compares the displayed classes with the full finite Selmer lattice at one prime. It gives neither an integral basis of the entire motivic group nor an all-prime special-value formula. Section 20 restores the divisor factors of the surface. This draft is offered for checking, without a priority claim.

#pagebreak()

#head[02   /   CONVENTIONS][The three-dimensional summand]
The two curves are isomorphic over $Q(i)$ and have no complex multiplication, as $j(E)$ is nonintegral. Their geometric Hom group has rank one with Galois character $chi$. Thus the product has geometric Picard number three. The sixteen exceptional curves on the Kummer surface raise it to nineteen. The remaining summand comes from
$ M=H^1 (E) ⊗ H^1 (E') = T ⊕ [chi](-1). $
Here $[chi]$ denotes the Artin motive. Use the untwisted geometric Frobenius convention for the finite $L$-function. Its symmetry for weight two exchanges $s$ with $3-s$. The value at two is on the right of the center. The full degree-two function has a pole there.

#sub[Coefficients and local conditions]
Use the covariant module $H=T_p E$ and the product lattices
$ U=Sym^2 H ⊗ chi, quad W=Ad^0 H ⊗ chi=dual(U,Z_p (1)). $
These realize $T(2)$ and its Tate dual. Multiplication by two is invertible for the Kummer push-pull and for the symmetric projector. Write $V=U ⊗ Q_p$, $A=V\/U$, $A'=W ⊗ (Q_p\/Z_p)$. We use
$ P_L=H_f^1 (L,U), quad D'_L=H_f^1 (L,A'). $
On rational representations use the Bloch–Kato crystalline kernel at $p$ and the unramified kernel elsewhere. Take preimages for lattices and images for divisible modules. They are exact annihilators under local Tate duality #ref("BK"). All fields $L$ are totally real.

#sub[Meaning of the determinant]
We take the absolute determinant of the real comparison with Betti plus columns and regulator columns, in a de Rham tangent basis. At $p$ this basis is integral. The assertion at $p$ concerns the scalar valuation of this determinant divided by the finite value, together with the lattice index, torsion, dual Selmer group and finite local terms in §§13–15.

#pagebreak()

#head[03   /   THE CLASS][Modular maps and the orbit generator]
Set $N=176$, $C=X_0 (N)$ and $Delta_d=Delta(d tau)$ for the discriminant modular form. Put $f=eta(tau)^2 eta(11 tau)^2$ and $g=f ⊗ chi$. These are the normalized weight-two forms of $E,E'$ with trivial character. The conductor of the twist is $11 · 4^2$ by coprimality. Write $a_j,b_j$ for their Fourier coefficients. Use $a_0:X_0 (11) arrow.r E$ based at infinity with differential $2 pi i f(tau) dif tau$ for a choice of minimal differential #link("https://arxiv.org/pdf/1703.02951#page=2")[by Česnavičius, Theorem 1.2]. On $C$ use
$ a(tau)=a_0 (tau), quad b(tau)=a_0 (tau+1\/4)-a_0 (tau-1\/4), $
writing $b$ after identification with $E$ over $Q(i)$. Translation by $±1\/4$ normalizes $Gamma_0 (N)$ since the diagonals agree modulo four and $16$ divides the lower-left entry. The expansions at infinity interchange under conjugation of $i$, giving descent to $E'$. In the untwisted coordinate the Fourier differential of $b$ has form $2 i g$. Scale the rational twist differential to give $g$.

#sub[The modified symbol]
For squarefree $h$ prime to $6 · 5 N p$, use #link(llz+"#page=18")[LLZ, Definitions 2.7.2–3] with translation index and Siegel index one and smoothing integer five. On $Y_1 (h^2 N)$ the two arguments are $tau,tau+1\/h$ on the chosen component, with modified unit $ attach(g,bl:5)_(0,1\/(h^2 N))$. Take the rational compact lift of LLZ, Proposition 2.8.5. Push along the two maps to $C$ and then by $(a,b)$ on the respective factors. Project to the mixed summand and then to $T$. Denote the result by $xi_h$. Define
$ z_L=cor_(Q(mu_m)\/L) xi_m . $
All transfers are sums. The projection is independent of the rational compact lift by §4. The projected class in $CH^2 (X_L,1)_Q$ uses the inverse rational Kummer identification.

#pagebreak()

#head[04   /   THE FIRST TRACE][A single function on the level curve]
Write $[a,b;v]$ for a graph symbol on $C$, pushed along $(a,b)$, completed along the boundary and projected as in §3. We claim
#note[$ xi_1=w=[a,b;v], quad v=Delta_176 \/ Delta_16. $]
The norm of the modified Siegel unit down the diagonal from level $Gamma_1 (176)$ uses forty indices, the units modulo 176 up to sign. In the two product factors each positive Fourier index therefore contributes the cyclotomic product over all units. The leading order before modification is $phi(176)\/24$. Multiplication by five permutes the indices. Möbius inversion gives, up to a constant,
$ (frac(Delta_176 Delta_8,Delta_88 Delta_16))^((5^2-1)\/24) =
 frac(Delta_176 Delta_8,Delta_88 Delta_16). $
The leading order is eighty. Constants times the graph factor through divisors and vanish on projection to $T$.

#sub[Removing the level 88 function]
The nontrivial deck transformation of $C arrow.r X_0 (88)$ is represented by $R=mat(1,0;88,1)$. It fixes $a$ and interchanges the two translated maps in $b$. Indeed, with $T_±$ the translation matrices,
$ T_+ R T_+=mat(23,6;88,23), quad T_- R T_-=mat(-21,5;88,-21). $
Both belong to $Gamma_0 (11)$. The symbol of $Delta_88 \/ Delta_8$ therefore changes sign under reparametrization while its unit is fixed. It is zero after rational projection.

Translation preserves divisibility of a reduced cusp denominator by eleven. Thus $b$ maps every cusp to zero and $a$ takes values in the rational subgroup of order five. The boundary on $E times {0}$ has degree zero and is principal after multiplication by five. This gives a correction with denominator five. Its ambiguity by a constant disappears on projection. The same argument gives independence of the compact lift for §3. All horizontal corrections map to $E times {0}$. Each vertical correction maps to ${a(c)} times E'$ for a cusp $c$, with divisor supported at zero, hence gives a constant. Differences thus reduce to constants on coordinate curves killed by projection.

#pagebreak()

#head[05   /   FINITE DETECTION][The reduction that detects the class]
We will show that the étale image $w_61$ of §4 is nonzero modulo $p$. The integral representative uses a correction divided by five and projectors integral at 61. Its reduction is well-defined because $A$ has zero global invariants by §10. We test after restriction to an unramified local group at an auxiliary prime.

Put $k=FF_21961$, so $|k^×|=360 · 61$. Identify $E'$ with $E$ over $k$ by choosing $i=5643$ with $i^2=-1$. Use scaled coordinates $y^2=x^3+A x+B$ with $A=8569,B=17618$, obtained by completing the square, removing the quadratic term and scaling by $6^2,6^3$. The two maps are $a=a_0 (tau)$ and
$ b=a_0 (tau+1\/4)-a_0 (tau+3\/4). $
Both translated maps have degree 24, the same as $a$. They arise from conjugate subgroups of the same hyperbolic covolume inside $Gamma_0 (11)$. They extend over the local ring after adjoining $i$, by good reduction and the Néron mapping property.

#sub[Why a new divisor helps]
In characteristic zero the only algebraic direction of the mixed tensor comes from the twist isomorphism. The finite field admits a further endomorphism. We will pair against the difference of two divisors built from it. This test kills the old algebraic direction. Its value belongs to the quotient of the multiplicative group by 61st powers.

Both cuspidal images on the product are rational over $k$ by §4. The correction along $E times {0}$ can therefore be kept separate from the modular unit throughout the calculation. All coordinates and modular forms used in the finite test are constructed in the accompanying script. Details of the input series are given in §22.

#pagebreak()

#head[06   /   AN EXTRA ENDOMORPHISM][A degree-six divisor test]
For a short cubic with coefficients $A,B$ consider maps
$ (x,y) ↦ (R(x),R'(x)y), quad
 R(x)=x+frac(t,x-r)+frac(u,(x-r)^2). $
On the first curve use $(r,t,u)=(6967,2445,0)$, then on the image curve use $(15586,3455,3296)$. The two successive target pairs are $(18305,3682)$ and $(1030,15726)$. These formulas follow by substitution in the cubic, as checked by the script. Both maps preserve the origin and have degrees two and three by their rational abscissae. Divide the final coordinates by $d^2,d^3$ with $d=6954$. This returns to the original model and defines an endomorphism $phi$ over $k$.

Its differential multiplier is $d$ and $d^2=-6$ in $k$. Consequently its trace is zero. Indeed $phi^2-[t_0]phi+[6]=0$ for the integral trace $t_0$ with $|t_0|<=2sqrt(6)$. Taking differentials gives $t_0=0$ modulo $21961$.

#sub[Two choices of fiber]
For $j=0,1$ take the degree-two divisor $S_j$ of the points above $x=j$. Both ordinates are nonrational. On the product put
$ l_±(P,Q')=Q' ± phi(P), quad G_j=l_+^∗ S_j-l_-^∗ S_j. $
Negation in either factor changes the sign of $G_j$, so it lies in the mixed summand in geometric cohomology. Under the mixed identification with endomorphisms its class is a multiple of $phi$ or its dual, by the pullback of the polarization. Hence it is orthogonal to the original algebraic line of the product, which corresponds to the identity. Its pairing tests precisely the specialization of the characteristic-zero transcendental summand.

On $E times {0}$ the two pullbacks coincide by symmetry, so the correction contributes zero. The test avoids all boundary points since the images of cusps are rational after adjoining $i$. Equivalently the intersection with the diagonal is proportional to $deg(1+phi)-deg(1-phi)=2 t_0=0$.

#pagebreak()

#head[07   /   SPECIALIZATION][From a global class to two finite norms]
#set text(size:12.05pt)
Write $h_±=b±phi a$ and $D_(±,j)=h_±^∗ S_j$. Their common length is 368. Here are the degree calculations. Translation by $1\/4$ normalizes $Gamma_0 (176)$, using the congruences in §3. Thus the degree of $b$ is that of $a_0 (tau)-a_0 (tau+1\/2)$. The second term has differential
$ f(tau+1\/2)=-f(tau)+2a_2 (f)f(2 tau)-4 f(4 tau). $
For the maps at $2 tau$ and $4 tau$ the ratios of their cross products with $a$ to $deg a$ are respectively $a_2\/3$ and $(a_2^2-3)\/6$. Indeed the traces at levels 22 and 44 are the cyclic Hecke correspondences of degrees three and six. The latter omits the multiplication-by-two subgroup from the iterated correspondence, whose three backtracking branches give $3$ times the identity. Further pullback multiplies both products by the same degree. The cross ratio for translation is therefore $-1+4\/3-1\/6=1\/6$. Hence $deg b=40$. The cross maps between $a$ and $b$ vanish over $Q$ by nonisogeny and remain zero after reduction. Thus $deg h_±=40+6 · 24=184$.

#sub[The specialization formula]
The unit has horizontal divisor at 21961 by the leading Fourier coefficient and irreducibility of the smooth fiber. Scale the cusp correction on $E times {0}$ to have vertical order zero. This changes only a projected-out constant. The horizontal boundaries still cancel on the model, since the prime-to-residue-characteristic torsion sections are disjoint when distinct.

Off those sections take the proper pushforwards of the Kummer classes of the functions modulo 61. Purity identifies the boundary with the cancelled divisors, and support in codimension two gives uniqueness in degree three #ref("Gy"). The lift thus specializes compatibly. Smooth proper base change and the degree-one projectors identify it with the unramified restriction of $w_61$ modulo 61. By the projection formula, cup with $G_j$ followed by trace gives
$ Nm_(D_(+,j)\/k)(v) \/ Nm_(D_(-,j)\/k)(v) in k^×\/(k^×)^61. $
Indeed one can push by $l_±$ first, off the images of the boundary. On the modular curve this is the finite flat norm for $h_±$, evaluated at $S_j$. It counts all multiplicities. The correction cancels by symmetry. Inflation from $k$ injects into local degree one by good reduction.

#pagebreak()

#head[08   /   THE EXACT CERTIFICATE][The residual pairing is nonzero]
#set text(size:12.45pt)
The index at 176 is 288. There are twelve cusps, no elliptic points and the genus is 19. Write $M_m$ for sections of $jline_m=Omega^1 ("cusps")^(⊗ m\/2)$, of degree $24m$. For even $m>=4$ its dimension is $24m-18$. For each sign and $j$ put $R=1\/(x(h_±)-j)$, with polar divisor $D=D_(±,j)$. Work at infinity in the Fourier trivialization. Compare the two maps for $d=16,176$
$ M_18 arrow.r (k⟦q⟧\/(q^1110)) \/ M_30, quad s ↦ R Delta_d s. $
The restriction of $M_18$ to $D$ is onto since $432-368>36$. Principal parts identify $H^0 (jline_30 (D))\/M_30$ with sections on $D$ of the twisted bundle, since $H^1 (jline_30)=0$. This quotient embeds in the displayed target since $1110>720+368$. Consequently the change from the first map to the second on the common image has determinant the norm of $v$, including on nonreduced fibers.

#table(columns:(1fr,1fr,1fr,1fr,1fr),stroke:thin,align:center,inset:(x:4pt,y:5pt),
 th[Fiber],th[Rank],th[$Nm_+$],th[$Nm_-$],th[Ratio],
 [$0$],[368],[18712],[9453],[4725],
 [$1$],[368],[6347],[17770],[4725])
#v(3pt)
#note[$ 4725^360 ≡ 19520 ≠ 1 mod 21961. $]
Both choices detect a nonzero class since $k^×$ is cyclic of order $360 · 61$. Hence $w_61$ is primitive in global degree one.

The script uses a right nullspace for $M_30$ and compares the resulting maps by common independent rows and columns. It checks the full row identity. Its modular spaces use Eisenstein differences, oldforms, $g$, the difference of the translates of $E_2$ by $±1\/4$ and its dilation by eleven, and holomorphic eta products #ref("E"). The translation difference is modular because the two nonholomorphic corrections cancel. Successive products achieve the dimensions above. See §22 for the coordinate calculation.

#pagebreak()

#head[09   /   GLOBAL CLASSES][An integral norm relation]
#set text(size:12.04pt)
Set $p=61$ and $S={2,3,5,7,11,p,infinity}$. For squarefree $m$ (temporarily any such index) outside $S$ use the affine classes of Lei, Loeffler and Zerbes #ref("LLZ") at $N=176$ with smoothing parameter five, translation and Siegel indices one. Their integral regulator has coefficients in the tensor of two open degree-one groups with twist two. Trace each to $Y_0 (176)$, apply $(6-T_5)\/5$, then push to $E,E'$ by $a,b$ on compact cohomology. Project to $U$ to obtain
$ c_m in H^1 (Q(mu_m),U). $
Indeed $T_5$ acts by six on the cusp quotient. Both orientations preserve every cusp label since five is one modulo four, and the labeling moduli divide four. The two compact pushforwards have eigenvalue $a_5 (f)=a_5 (g)=1$. Thus the operation kills the boundary and gives the usual compact pushforward on compact classes. Hecke operators away from $S$ act after projection by the two elliptic traces and diamonds act trivially.

On restricting a rational completion to the open product, the cusp corrections disappear and the pure degree-two factors restrict to zero. The two retractions recover exactly its mixed image. Thus $c_m$ represents $xi_m$, with $c_1=w_61$ integrally by §§4 and 10. The proof of LLZ Proposition 6.5.4 uses a smooth proper lift at $p$ and gives the finite condition here, since $p$ does not divide the level or index. See also #ref("Ni"). The classes are unramified outside $m N p$. We use this geometric argument because $f$ at level 176 need not be an eigenform at two.

Use arithmetic Frobenius $F_q$ in the descent. For $q$ outside $m S$ write $sigma_q$ for its restriction to $Q(mu_m)$, and put
$ P_q (X)=det(1-X F_q ∣ H ⊗ H ⊗ chi). $
Here $H=T_p E$ and the tensor contains $U$ and the line $Z_p (1)⊗chi$. By Theorem 3.4.1 and Proposition 6.1.5 of #ref("LLZ"), after the traces of this section one has
$ cor_(m q\/m) c_(m q)=A_q (sigma_q)c_m, $
$ A_q (X)=X ((q-1)(1-X^(-2))-q P_q (q^(-1) X^(-1))). $
The coefficients from powers one through minus three are $-1,a_q b_q,q+1-a_q^2-b_q^2,a_q b_q,-q$, with the two elliptic traces. This uses the geometric relation before any division by a group-ring element. Projection of coefficients to $U$ does not divide the polynomial by its fourth factor.



#pagebreak()

#head[10   /   RESIDUAL IMAGE][Two Frobenius types]
Write $k_0=FF_p$, $U_1=U\/p$, $W_1=W\/p$ and $K=Q(E[p],i)$. By #link(ser+"#page=52")[Serre, §5.5.2], the image on $E[p]$ is $GL_2 (k_0)$. Its maximal abelian quotient is the determinant. Thus $Q(i)$ is disjoint since $Q(mu_p)$ is unramified at two. Over $Q(mu_p)$ the joint group is $SL_2 (k_0) times {±1}$. Both residual modules are simple and have vanishing degree-one group cohomology for $Gal(K\/Q)$ by the central sign. Simplicity follows from the irreducible symmetric square for $SL_2 (k_0)$, and the sign annihilates the cohomology since its difference from one is a unit. In particular $A,A'$ have zero invariants, even over any $p$-extension by the fixed vector property. The same holds over cyclotomic fields by the special linear subgroup. They are nonisomorphic by scalar matrices and the Tate twist.

Use the elements
$ g_0=(1,-1), quad g=(mat(0,-1;1,0),-1). $
On the full tensor $g_0$ acts by minus one. On $U_1$ the eigenvalues of $g$ are $1,1,-1$, on the extra line $-1$. Write $J$ for projection to the fixed plane. At these two Frobenius types the reduction $-X P_q (X^(-1))$ is respectively a unit at one and has a double zero there.
#sub[The contradiction to be proved]
Suppose the discrete dual Selmer group $D'_Q$ is nonzero. Its subgroup killed by $p$ identifies with the group on $W_1$ with conditions annihilating the reductions of the integral conditions on $U$, by zero global invariants and local duality. Choose a nonzero class $b'$ in it. We give the first-order form of a tame character descent. In §§10–12 only, $L$ denotes an auxiliary field.

Let $D=Q(mu_p,l^(1\/p):l in S " finite")$. Then $K ∩ D=Q(mu_p)$ because $Gal(K\/Q(mu_p))$ has no quotient of order $p$. Choose arbitrarily many primes $r$ split in $D$ with image $g_0$ in $K$. Write $M$ for their product and $L$ for the compositum of the degree-$p$ fields in $Q(mu_r)$. Each finite place of $S$ splits in $L$, and every nontrivial subfield ramifies at some $r$. Write $S'=S union {r:r ∣ M}$.


At such $r$ both residual modules have zero local cohomology in every degree. This follows from the sign, local duality and the Euler characteristic. It holds for successive extensions of the same modules as well.

#pagebreak()

#head[11   /   A TAME CHARACTER][Lifting a putative dual class]
For $lambda:Gal(L\/Q) arrow.r k_0$ additive, the obstruction to lifting $b'$ to the inverse twist by $1+epsilon lambda$, $epsilon^2=0$, with unchanged local classes at $S$, is linear in $lambda$. Indeed it is represented up to sign by $(lambda union b',0)$ in degree two of
$ fib(C(G_(Q,S'),W_1) arrow.r ⨁_(v in S " finite") C(Q_v,W_1)). $
The cup vanishes locally at $S$. A primitive in the fiber supplies exactly the first-order cocycle correction and the local coboundaries. The dimension of this group is bounded independently of $M$ by localization, since Frobenius minus one on $W_1 (-1)$ at each $r$ is invertible. Equivalently the vanishing of the local groups in §10 gives identical global degree-one groups for $U_1$ with either set of places, and Poitou–Tate bounds the displayed group. Thus for enough primes there is a nonzero $lambda$ with zero obstruction.

Put $O=Z_p [zeta_p]$, $pi_0=zeta_p-1$, $theta=zeta_p^lambda$, and $B=U ⊗ O(theta)$. The lift now has coefficients in the inverse twist of $W$ modulo $pi_0^2$, since $O\/pi_0^2=k_0 [epsilon]\/epsilon^2$. Twist $c_M$ over $L$ after corestriction there and corestrict again to get $C in H^1 (Q,B)$. Its reduction $z'$ is $overline(c)_1 product_(r ∣ M) A_r (1)≠0$ by §§8–10.

#sub[Separating the two residual classes]
The joint values of $z',b'$ on $G_K$ fill $U_1 ⊕ W_1$ by §10 and inflation–restriction. Their extension over $K$ is disjoint from $K D L$ over $K$. Indeed the central sign extends trivially on $D L$ and acts trivially by conjugation on $Gal(K D L\/K)$, but by minus one on both value modules. Here $K D$ is disjoint from $L$ by ramification. Choose by Chebotarev a prime $q$ outside $S'$ split in $D$, with Frobenius $F$ of type $g$, $theta(F)=1+pi_0 u$ with $u$ a unit, and
$ ⟨J z'(F), b'(F)⟩ ≠ 0. $
The last condition is possible by independent variation of the values. We may vary $F$ in its fiber over the joint finite group before using Chebotarev. The fixed plane in $U_1$ pairs perfectly with the corresponding dual plane since $q ≡ 1 mod p$.

#pagebreak()

#head[12   /   CYCLIC DERIVATIVE][A nonzero tame value]
#set text(size:12.15pt)
#set par(leading:0.74em,spacing:0.84em)
Let $L_q$ be the degree-$p$ field at $q$. As for $C$, twist the corestriction of $c_(M q)$ over $L L_q$ and descend to $L_q$ by corestriction. The resulting $C_q$ has norm $lambda_q C$ with $lambda_q=A_q (theta(F)^(-1))$ by projection. Its valuation in $pi_0$ is exactly two by §10 since $p$ has valuation sixty.

Let $B_F=theta(F) rho_U (F)$. Then $B_F-q$ is rationally invertible and $pi_0 (B_F-1)^(-1)$ is integral with reduction $overline(u)^(-1) J$. Split off the residual fixed plane and divide its rows by $pi_0$. Off-diagonal blocks were divisible by $p$, proving both claims. Thus a cocycle $f$ for $C_q$ vanishes on inertia over $L_q$, by tame equivariance. Choose $F$ fixing $L_q$ and a tame generator $sigma$ inducing a generator there. Let $S_sigma$ act by conjugation on cochains, $N=sum_(i=0)^(p-1) S_sigma^i$, $D'=sum_(i=0)^(p-1) i S_sigma^i$. Then for a representative $c$ of $C$,
$ N f=lambda_q c|_(G_(L_q))+dd x, quad (B_F-1)x=p f(F)-lambda_q c(F). $
Here $dd x(h)=(h-1)x$. All conjugates agree at $F$ by inertia vanishing. Since $f(sigma^p)=0$ gives $S_sigma^p f=f$, modulo $pi_0^2$ we have $(S_sigma-1)D'f=-dd x$. Inflation–restriction descends $D'f$ to $kappa$ since $B\/pi_0^2$ has no $G_(L_q)$-invariants. Match representatives on this subgroup by subtracting a coboundary. Then $S_sigma D'f-D'f=dd(kappa(sigma))$, giving $kappa(sigma)=-x$ by absence of invariants. The term $p f(F)$ still vanishes modulo $pi_0^2$ after applying the inverse. Hence
$ kappa(sigma)=pi_0 overline((lambda_q \/ pi_0^2)) overline(u)^(-1) J z'(F) " mod " pi_0^2. $

Pair $kappa$ with the lift of §11. At $S$ both auxiliary fields split, so $kappa$ is locally a sum of reductions of integral finite corestrictions by §§9 and 13. Indeed on any such decomposition group the derivative is a weighted sum over places of $L L_q$ of the local transfers from the cyclotomic field. The prescribed dual restriction annihilates them. At each $r$ the residual local groups vanish by duality and the Euler formula, hence so do the twisted ones by filtration. Elsewhere away from $q$ both classes are unramified. At $q$ the tame value computed above pairs nontrivially with $b'(F)$. Local duality pairs the tame inertia edge with unramified Frobenius coinvariants. This contradicts reciprocity in $O\/pi_0^2$, coefficient by coefficient, proving $D'_Q=0$ #ref("PT").



#pagebreak()

#head[13   /   DESCENT TO THE BASE][The local conditions without splitting]
#set text(size:12.1pt)
Return to $L$ in §1. Each $r ∣ m$ satisfies
$ A_r (1)=-4a_r^2 in Z_p^×, $
by $b_r=-a_r$. Thus $P_r (r^(-1))$ is a unit and $r ≡ 1 mod p$. Both residual modules have zero invariants and zero local degree one at $r$ by local duality and the Euler formula. In particular $H^1 (Q_r,A')=0$ by passage through the torsion levels. The same vanishing holds over $L_w$ for $U_1,W_1$ by the fixed vector property and local duality.

At two the unramified tensor is twisted by the nontrivial inertia sign. At eleven the Tate transvection has entry five, a unit at $p$. Its invariant line lifts at every torsion level, with arithmetic Frobenius $-121$ on $U$ and $-11$ on $W$. After any unramified local extension both rational degree-zero groups are still zero. Duality and Euler give zero rational degree one. For residue degree a power of $p$, the invariants of $A'$ also vanish, since $-11$ is distinct from one modulo $p$.

#sub[The crystalline place]
For an unramified completion $F\/Q_p$, write $D$ for the strongly divisible module of $U$ in filtration degrees $[-2,0]$. Integral Fontaine–Messing comparison applies to the good product in degree $2 <= p-2$ #ref("BK"). Take the mixed and symmetric direct factors and twist by two. This identifies the geometric lattice and filtration used here. By #link(bk+"#page=34")[Bloch–Kato, Lemma 4.5(c)] the integral finite condition is computed by
$ D_F \/ (1-phi) Fil^0 D_F, quad D_F=O_F ⊗ D . $
Here the unramified extension acts on coefficients, with semilinear Frobenius. Restriction is base change and is injective on degree one by inflation–restriction and purity. Summing conjugates gives the coefficient trace on this quotient. The trace $O_F arrow.r Z_p$ is onto by unramifiedness, hence corestriction on the integral finite condition is onto. By duality the discrete dual condition descends.

Consequently $(D'_L)^G$ injects into $D'_Q$. Indeed a fixed class has a unique global antecedent by §10. At two and eleven use injectivity on $A'$-cohomology from vanishing invariants. Elsewhere away from $m p$ inertia is unchanged and the good unramified condition descends. Now §§10–12 and the fixed vector property on $p$-torsion give $D'_L=0$.

#pagebreak()

#head[14   /   ASCENT][An integral orbit and local volumes]
#set text(size:11.8pt)
#set par(leading:0.73em,spacing:0.8em)
The rational rank difference for the two finite Selmer groups is $n$. Indeed global duality #ref("PT") gives the sum of tangent dimensions at $p$ minus the sum of real plus dimensions. The global invariants vanish, each real plus space has dimension one and the tangent dimension per embedding is two. Thus $P_L$ has rank $n$ and is torsion free by §10. For the residual conditions induced from $U$, the orthogonal dual Selmer group is $D'_L [p]=0$. The local dimension difference at $p$ is the same, since the torsion in integral degree one accounts for the residual invariants. The finite Euler formula thus gives dimension $n$ on $U_1$. Hence $H_f^1 (L,A)[p]$ also has dimension $n$. Indeed if a residual local class has discrete image from a rational finite class $v$, then $p v$ lifts to an integral finite class. Its reduction differs from the given class by a boundary from local $A$-invariants, itself the reduction of integral torsion. The converse is immediate. It already contains the $p$-torsion of the divisible subgroup from $P_L$, so $H_f^1 (L,A) ≅ (Q_p\/Z_p)^n$.

Write $z$ for the étale image of $z_L$. By §9 and the local checks it lies in $P_L$. In $H^1 (L,U_1)$
$ sum_(sigma in G) sigma overline(z) = (product_(r ∣ m) A_r (1)) res_(L\/Q) overline(c)_1 ≠ 0 $
by §§8, 10 and 13. Local saturation gives $P_L/p ↪ H^1 (L,U_1)$. Restriction is injective by vanishing invariants. Every nonzero ideal of $FF_p [G]$ contains the invariant line generated by the group sum. Hence the orbit map to $P_L\/p$ is injective and therefore bijective. Nakayama gives the claimed integral basis.

#sub[Local terms in the scalar comparison]
At eleven in residue degree $h$, the length of the local $A$-invariants equals $val_p (1-(-121)^(-h))$ by §13. It cancels the geometric Euler valuation. At two both terms vanish and good unramified places have unit correction. At $p$, use the tangent lattice in §15. With $F=L_v$ and $h=[F:Q_p]$, #ref("BK"), Theorem 4.1(iii) gives $abs(P_F (V,1))_p mu(H_f^1 (F,U))=1$. Indeed $a_61=12$. For the unit root $alpha$, the crystalline eigenvalues of $phi^h$ are $(alpha^2\/p^2)^h,p^(-h),alpha^(-2h)$. The last is distinct from one modulo $p$. Thus $val_p P_F (V,1)=-3h$ and the raw volume is $p^(-3h)$. Real component factors are units. Global torsion and the degree-three dual correction vanish by §10.

#pagebreak()

#head[15   /   REAL DETERMINANT][Fixing the two determinant bases]
#set text(size:11.94pt)
#set par(leading:0.72em,spacing:0.85em)
At a real place, for a symbol with function $u$ on its supporting curve, use the pullbacks of the normalized forms of §3 and put
$ R=frac(1,2 pi i) integral log abs(u) overline(omega) ∧ omega'. $
Sum over the supports. This functional on real classes kills the removed Artin direction, whose real Deligne quotient is zero. Complete each differential by a de Rham vector $nu,nu'$ of cup trace one, chosen integral at 61. On $M$ take the tangent basis $omega nu',nu omega',nu nu'$ modulo $omega omega'$ and the full integral Betti plus lattice twisted by two.

Write $omega=A_0 e_+ + i B_0 e_-$ and similarly with primes in integral eigenline generators. Both real curves are connected by the discriminant sign. Each pair has absolute cup product two, so each period determinant has modulus $2 pi\/2$. In bases exchanged by conjugation the two same-sign products have index two in the invariant tensor lattice, being sum and difference of its orbit sums. A real regulator lift has imaginary representative $i(c e_+ e'_- + d e_- e'_+)$. Pairing the current $2 pi i log abs(u)$ with the mixed form #ref("AJ") gives
$ (2 pi)^2 |R|=4 |A_0 B'_0 d-B_0 A'_0 c|. $
Adjoin $omega omega'$ to the three columns. Their absolute Betti determinant is $(2 pi)^4 |A_0 B'_0 d-B_0 A'_0 c|\/2$. Dividing by the tensor period determinant $(2 pi\/2)^4$ gives $2(2 pi)^2 |R|$.

Cancel the Artin line with its Betti sign generator and the de Rham generator from $i$ times the Tate basis. Its determinant after twisting is $2 pi$. The resulting quotient bases give $4 pi |R|$ per embedding. They are integral at 61 by §3, good reduction, the unit $i$ and the trace pairing two on the identity.

Expand the two tangent vectors in an integral basis of $O_L$, dividing by $Delta_L$. The orbit matrix has entries $R(sigma tau z_L)$. Diagonalizing after a column permutation gives, for the unaveraged character sums $R_psi$,
#note[$ D_L (z_L)=(4 pi)^n Delta_L^(-1) product_(psi in hat(G)) |R_psi|. $]

#pagebreak()

#head[16   /   THE REAL REGULATOR][Unfolding at a composite level]
#set text(size:12.05pt)
View $psi$ as a primitive Dirichlet character of conductor $t ∣ m$, including $t=1$. Index the Fourier sums of §15 so that translation by $a\/m$ has weight $psi(a)^(-1)$. This is allowed by LLZ Proposition 2.7.5(3), with inversion only permuting the characters. The transfer in §3 counts every unit modulo $m$ once. By parts (4)–(5) of the same proposition the modification contributes a factor of modulus $|25-psi(5)^2|$ as both diamonds are trivial. For the unmodified unit put
$ J=m^2 N, quad h(tau)=sum_(a in (Z\/m Z)^×) psi(a)^(-1) g(tau+a\/m). $
Write $tau=x+i y$. The absolute value of the unmodified sum is
$ 4 pi abs(integral_(Gamma_1 (J) backslash bb(H)) overline(f) h log abs(g_(0,1\/J)) dif x dif y). $
Here $bb(H)$ denotes the upper half-plane. This follows directly by pullback as in #link(llz+"#page=59")[LLZ, Theorem 4.3.7]. Corrections supported on axes pair trivially. To record the constants, replace the logarithm by the Eisenstein series
$ E(tau,w)=J^(2w) pi^(-w) Gamma(w)
 sum_((c,d) ≡ (0,1) mod J) frac(y^w,|c tau+d|^(2w)). $
At $w=0$ the limit formula gives twice the logarithm up to sign #ref("KL"). Denote the resulting integral without its $4 pi$ by $I(s)$ with $w=s-1$.

#sub[The row multiplicity]
For $gamma in Gamma_0 (J)$ with bottom-right entry $d$, moving a translation through $gamma$ changes its numerator to $a d^2$ modulo $m$, so $h|_2 gamma=psi(d)^2 h$. Group rows by positive gcd $k$. The primitive bottom row is $(0,k^(-1))$ modulo $J$. Fix $gamma_k in Gamma_0 (J)$ with this bottom-row congruence. Such rows are enumerated once by $Gamma_infinity^+ backslash Gamma_1 (J) gamma_k$, where $Gamma_infinity^+$ consists of integral translations. The matrix $gamma_k$ normalizes $Gamma_1 (J)$. Change variables by $gamma_k$ to obtain $psi(k)^2$ and unfold to the strip. The opposite row is excluded since $J>2$. There is no factor two.

#pagebreak()

#head[17   /   FOURIER COEFFICIENTS][The missing Euler factors]
#set text(size:12.08pt)
Put $e(x)=exp(2 pi i x)$ and $tau_j=sum_(a in (Z\/m Z)^×) psi(a)^(-1)e(a j\/m)$. Integrate first over $0 <= x < 1$ and then against $y^(s-1) exp(-4 pi j y)$. For large real part and hence by continuation this gives
$ I(s)=frac(J^(2s-2) Gamma(s-1) Gamma(s), 2^(2s) pi^(2s-1)) Lv^((J))(psi^2,2s-2)
 sum_(j>=1) a_j b_j tau_j j^(-s). $
The superscript deletes primes dividing $J$. By the Chinese remainder theorem,
$ tau_j=tau(overline(psi)) psi(j) product_(r ∣ m\/t) psi(r)^(-1) c_r (j), $
where the primitive Gauss sum has modulus $sqrt(t)$ and $c_r (j)$ is $r-1$ for $r ∣ j$ and $-1$ otherwise. Use value one for the trivial Gauss sum. At primes outside $J$ the Hecke recurrence absorbs the displayed Dirichlet factor, giving the Euler product of $M ⊗ psi$. For good unramified $r$ the raw series is
$ S_r=sum_(j>=0) a_(r^j) b_(r^j) X^j=frac(1-r^2 X^2,P_r (X)), quad X=psi(r)r^(-s). $

At two both factors are one, as $b_2=0$ and inertia acts by the sign on $M$. At eleven the raw factor is $(1+psi(11)11^(-s))^(-1)$. The full tensor has eigenvalues $-1,-11$ on the kernel of monodromy, leaving the correction $1+psi(11)11^(1-s)$. At $r ∣ t$ both factors are one. Finally for $r ∣ m\/t$ the raw factor divided by the full Euler factor is
$ psi(r)^(-1) ((r-1)S_r-r) P_r (X). $
At $s=1$ this equals $A_r (psi(r)^(-1))$ by §9. Its modulus equals that of $A_r (psi(r))$. This accounts for every imprimitive character, including the trivial one.

#pagebreak()

#head[18   /   FUNCTIONAL EQUATIONS][Moving from the derivative to the value]
The Rankin product pairs $f$ with the primitive twist $g ⊗ psi$. They are distinct even up to contragredience since the second representation is ramified at two. The completed product is holomorphic and nonzero on $rt(s)=2$ by #link(llz+"#page=60")[LLZ, Theorem 4.4.1] and #ref("GL"). Write $Gamma_cc (s)=(2 pi)^(-s) Gamma(s)$, suppressing a constant common to both sides. The product has infinite part
$ Gamma_cc (s) Gamma_cc (s-1), $
as both forms have weight two. Its finite conductor is $176^2 t^4$. At two an unramified four-dimensional tensor is twisted by a character of conductor four. At eleven the two special factors give two independent monodromy blocks, hence conductor exponent two. At primes of $t$ the scalar ramified character has exponent one on four unramified dimensions.

It follows by reflection in $s ↦ 3-s$ and the simple gamma pole that the finite product has a simple zero at one. Taking absolute values and using the residue of the gamma factor gives
$ abs(Lv'(M ⊗ psi,1))= frac(176 t^2,4 pi^2)
 abs(Lv(T ⊗ overline(psi),2) Lv(chi overline(psi),1)). $
The primitive character $chi psi$ is odd of conductor $4t$. Its Dirichlet functional equation gives
$ abs(Lv(chi overline(psi),1))=frac(pi,2 sqrt(t)) abs(Lv(chi psi,0)). $

#sub[The logarithm and the pole cancel]
By §16 the modulus before modification is $2 pi |I(1)|$. In §17 the gamma pole contributes $1\/(4 pi)$ times the derivative of the product including its finite corrections. Thus
$ |R_psi|=frac(sqrt(t),2) abs((25-psi(5)^2)(1+psi(11)) Lv'(M ⊗ psi,1)) product_(r ∣ m\/t) abs(A_r (psi(r))). $
This identity is insensitive to the sign convention for the Siegel function logarithm.

#pagebreak()

#head[19   /   THE MULTIPLIER][A rational unit in every degree]
For each character write $t_psi$ for its conductor. Substitution of §18 in §15 gives a factor $44 t_psi^2$ before the finite corrections and the basis change. The conductor–discriminant formula gives $product_psi t_psi=Delta_L$. Artin formalism gives
$ product_psi Lv(T ⊗ overline(psi),2)=Lv_L (T,2)>0. $
Indeed conjugate pairs contribute positive products. The trivial character contributes a nonzero value by §18, positive by approach from the Euler product on the right. Hence
#note[$ D_L (z_L)=C_L Lv_L (T,2), $
$ C_L=44^n Delta_L abs(product_(psi in hat(G)) B_psi), $
$ B_psi=(25-psi(5)^2)(1+psi(11)) Lv(chi psi,0)
 product_(r ∣ m\/t_psi) A_r (psi(r)). $]

#sub[Reduction at the coefficient prime]
The product is rational since automorphisms of the character field permute its factors. At a place above 61 each character value on units reduces to one. The first two factors reduce to 24 and two. Section 13 treats the final factors. For $t=t_psi$ use the generalized Bernoulli formula
$ Lv(chi psi,0)=-frac(1,4t) sum_(j=1)^(4t) j chi(j) psi(j). $
Reduction gives the imprimitive value for $chi$ with the primes of $t$ removed. This equals
$ Lv(chi,0) product_(r ∣ t)(1-chi(r)) = 2^(omega(t)-1), $
where $omega(t)$ counts the prime divisors. Thus every factor is a unit. Also $p ∤ 44 Delta_L$. This proves that the determinant is nonzero and its quotient by the finite value has valuation zero. Together with §§13–15 this proves the theorem. #endproof

For $L=Q$ the constant is $44 · 24 · 2 · (1\/2)=1056$. Changing the cycle or the determinant bases changes the constant. In particular we do not identify quotient determinant bases with intrinsic intersection lattices at two.

#pagebreak()

#head[20   /   THE WHOLE SURFACE][Seven polar factors and a finite value]
The sixteen exceptional curves are permuted as $E[2] times E[2]$, since twisting by the sign fixes the two-torsion representation. The cubic
$ 4 x^3-4 x^2-40 x-79 $
for the nonzero abscissae is irreducible modulo three and has negative discriminant. Write $B$ for a root field and $D$ for the splitting field. Thus the group is $S_3$, unchanged over $L$ by coprimality. There are five orbits. The origin is fixed. Three orbits have size three, indexed by $(x,0),(0,x),(x,x)$ for nonzero points. The ordered pairs of distinct nonzero points make one free orbit of size six.

Besides these divisors the two elliptic factors are rational and the mixed algebraic line transforms by $chi$, still nontrivial over $L$. Thus $rk NS(X_(overline(Q)))^(G_L)=7$. With $u=s-1$ we get
$ Lv_L (H^2 (X),s)=zeta_L (u)^2 zeta_(L B)(u)^3 zeta_(L D)(u)
 zeta_(L(i))(u) Lv_L (T,s). $
Here the character factor is $zeta_(L(i))\/zeta_L$, cancelling one of the three trivial factors. The formula uses all finite places. Writing $kappa_F$ for the residue of the Dedekind zeta function of $F$ at one gives
#note[$ lim_(s arrow.r 2) (s-2)^7 Lv_L (H^2 (X),s)
 = kappa_L^2 kappa_(L B)^3 kappa_(L D) kappa_(L(i)) frac(D_L (z_L),C_L). $]

#sub[Unbounded rank]
Infinitely many primes have type $g_0$ of §10 by Chebotarev. They are inert in $Q(i)$, are one modulo 61 and have trace two modulo 61. The degree-61 subfields of their cyclotomic fields are independent by ramification. Composita of the first $d$ such fields have regulator rank $61^d$, while the order of the pole remains seven.

#pagebreak()

#head[21   /   A NONSPLIT EXAMPLE][The degree-61 field of conductor 367]
Let $L$ be the unique degree-61 subfield of $Q(mu_367)$. A direct count gives $a_367=-17$, so $A_367 (1)=-1156$. The numbers $2,5,11,61$ all have nontrivial image in $G$, as their sixth powers are distinct from one modulo 367. In particular the unramified extension at the coefficient prime has degree 61. Every nontrivial character has conductor 367. Thus
$ Delta_L=367^60, quad product_psi (25-psi(5)^2)=25^61-1, $
$ product_psi (1+psi(11))=2. $
This last factor cancels $Lv(chi,0)=1\/2$. The only imprimitive correction is for the trivial character.

#sub[A norm of Bernoulli values]
Choose $j(a)$ modulo 61 by $a^6 ≡ 5^(6 j(a)) mod 367$. Form the integral polynomial
$ B(X)=-sum_(1<=a<1468, gg(a,1468)=1) a chi(a) X^(j(a)). $
Use representatives from zero to sixty. Then
$ N_367=product_(psi ≠ 1) Lv(chi psi,0)
 =frac(Res(Phi_61,B),1468^60). $
The companion script computes the resultant and separately the integral multiplication matrix of $B(zeta_61)\/1468$ in the power basis. The two methods give
#block(width:100%,inset:6pt,fill:rgb("#E8F5F1"))[#align(center)[#text(size:11.55pt)[74371670530133324403258740548827592264668056845813035618726313984]]]
Consequently the determinant multiplier of §19 is
#note[$ C_L=44^61 · 367^60 · (25^61-1) · 1156 · N_367
 ≡ 2200 mod 61^2 . $]
Its residue modulo 61 is four. This calculation checks the finite arithmetic of the formula. It uses no numerical approximation to periods or special values.

#pagebreak()

#head[22   /   REPRODUCIBILITY][Replicating the calculation at 21961]
#set text(size:12.18pt)
#set par(leading:0.77em,spacing:0.88em)
Run #raw("python verify_odd_tower.py") with Python 3.10 or later, assertions enabled and #raw("python-flint==0.9.0"). The script is self-contained. It works over the prime field and needs no downloaded tables.

#sub[Coordinates from the expansion at infinity]
Before scaling by six, write $a,b$ for the short coefficients. The modular unit $H=eta(tau)^12 \/ eta(11 tau)^12$ has a unique pole of order five at infinity by the eta criterion #ref("E"). It is a linear combination of $1,x,y,x^2,x y$ on $X_0 (11)$. Match the principal part and constant term. With $s=integral f(q) dif q\/q$ of leading term $q$ the required initial terms follow from
$ x=s^(-2)-a s^2\/5-b s^4\/7+O(s^6), quad y=(d x\/d s)\/2. $
Only small integers are inverted here. Solve the cubic and the equation for $q^5 H$ simultaneously in $q^2 x,q^3 y$ by Newton iteration. At $(1,-1)$ the Jacobian has determinant $±5$, a unit. Check both equations and the differential through the full precision, then scale. The script independently verifies the identities of the rational functions of §6 by clearing denominators. The two fiber tests share these input series.

#sub[Scope of the certificate]
The script builds forms by multiplication and uses exact row reduction over $FF_21961$ to obtain 414 independent forms in weight 18 and 702 in weight 30. It verifies the two norms in each fiber using a common quotient as explained in §8. It also checks the order at one of the two residual polynomials in §10. A separate calculation over the integers verifies §21.

The computations certify the finite equalities used in the proof. The identifications with étale classes, the local duality argument and the analytic comparison are mathematical arguments independent of the linear algebra code.

#pagebreak()

#head[23   /   REFERENCES][Results used in the comparison]
#set text(size:11.65pt)
#set par(leading:0.72em,spacing:0.84em)
#let citekey(key,body)=block(above:8pt,below:6pt)[#grid(columns:(40pt,1fr),ref(key),body)]
#citekey("LLZ")[A. Lei, D. Loeffler and S. L. Zerbes, #link("https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n2-p06-p.pdf#page=26")[Euler systems for Rankin–Selberg convolutions of modular forms], #emph[Annals of Mathematics] 180 (2014), 653–771. Definitions 2.7.2–3, Theorem 3.4.1, Corollary 6.1.4, Proposition 6.1.5, #link("https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n2-p06-p.pdf#page=74")[Corollary 6.4.5] and the proof of Proposition 6.5.4.]
#citekey("KL")[C. L. Siegel, #link("https://mathweb.tifr.res.in/Documents/Publications/Lectures/tifr23.pdf")[On Advanced Analytic Number Theory], Kronecker limit formulas. For the Siegel units see K. Kato, #link("https://www.numdam.org/article/AST_2004__295__117_0.pdf#page=6")[$p$-adic Hodge theory and values of zeta functions of modular forms], §1.]
#citekey("AJ")[A. Lei, D. Loeffler and S. L. Zerbes, #link("https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n2-p06-p.pdf#page=56")[Euler systems for Rankin–Selberg convolutions of modular forms], Theorem 4.3.1. See also M. Kerr, J. D. Lewis and S. Müller-Stach, #link("https://arxiv.org/pdf/math/0409116")[The Abel–Jacobi map for higher Chow groups], §§5.3–5.6.]
#citekey("GL")[S. Gelbart and H. Jacquet, #emph[A relation between automorphic representations of $GL(2)$ and $GL(3)$], 1978. F. Shahidi, #link("https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1981%2C%2059pp%5D---On%20certain%20L-functions.pdf#page=58")[On certain L-functions], Theorem 5.2.]
#citekey("Gy")[U. Jannsen, S. Saito and K. Sato, #link("https://epub.uni-regensburg.de/13658/1/MP7.pdf#page=12")[Étale duality for constructible sheaves on arithmetic schemes], §1.1 on Gysin and boundary maps.]
#citekey("Ni")[W. Nizioł, #link("https://webusers.imj-prg.fr/~wieslawa.niziol/imagereg.pdf")[On the image of p-adic regulators], #emph[Inventiones Mathematicae] 127 (1997), 375–400.]
#citekey("PT")[J. S. Milne, #link("https://www.jmilne.org/math/Books/ADTnot.pdf#page=38")[Arithmetic Duality Theorems], second edition, chapters I–II, for duality, the Euler formula, localization and reciprocity.]
#citekey("BK")[S. Bloch and K. Kato, #link("https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf")[$L$-functions and Tamagawa numbers of motives], §§3–5, especially Theorem 4.1(iii) and Lemma 4.5(c). See also C. Breuil and W. Messing, #link("https://www.numdam.org/item/AST_2002__279__81_0.pdf#page=12")[Torsion étale and crystalline cohomologies], §3.2, and Y. Min, #link("https://perso.imj-prg.fr/wp-content/uploads/min-pub/Integral%20p-adic%20Hodge%20theory%20of%20formal%20schemes%20in%20low%20ramification.pdf#page=3")[Integral p-adic Hodge theory of formal schemes in low ramification], Theorem 0.3.]
#citekey("E")[LMFDB, #link("https://www.lmfdb.org/EllipticCurve/Q/11/a/2")[11.a2 (11a1)], for the elliptic data. The eta criterion is recalled in K. Ono, #link("https://uva.theopenscholar.com/files/ken-ono/files/011.pdf#page=4")[Parity of the partition function in arithmetic progressions], Theorems 1–2.]
#citekey("Se")[J.-P. Serre, #link(ser+"#page=52")[Propriétés galoisiennes des points d’ordre fini des courbes elliptiques], §5.5.2, on the residual image for the curve of conductor eleven.]