// Typst 0.15. Self-contained. Compile with typst compile K3-FixedPrime.typ
#set document(title:"K3 Selmer classes at every fixed prime",author:"Research note",keywords:("K3 surfaces","Bloch–Kato","Kuga–Satake","Selmer groups"))
#let ink=rgb("#192B40")
#let teal=rgb("#22634C")
#let secondary=rgb("#465F73")
#let linecol=rgb("#B7CACD")
#let fontname="Libertinus Serif"
#set page(paper:"a4",margin:(x:22mm,top:22mm,bottom:21mm),
 header:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #text(fill:teal,weight:"bold")[ARITHMETIC GEOMETRY] #h(6pt) / #h(6pt) K3 surfaces and special values  /  XV #h(1fr) Research note #h(4pt) · #h(4pt) December 2026
 #v(3pt)#line(length:100%,stroke:0.5pt+linecol)],
 footer:[#set text(font:fontname,size:9.2pt,fill:secondary)
 #line(length:100%,stroke:0.5pt+linecol)#v(2pt)
 K3 surfaces #h(4pt) / #h(4pt) Semistable evaluation at every prime #h(1fr)
 #context [#text(fill:teal,weight:"bold",counter(page).display("1")) #h(3pt) / #h(3pt) #counter(page).final().first()]]
)
#set text(font:fontname,lang:"en",size:12.45pt,fill:ink)
#set par(leading:0.82em,spacing:1.37em,justify:true)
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
#let note(body)=block(above:8pt,below:7pt,width:100%,inset:(x:11pt,y:8pt),fill:rgb("#E9F4EE"),stroke:(left:2pt+teal),breakable:false)[#body]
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
#let GL=math.op("GL")
#let divi=math.op("div")
#let an=math.upright("an")

#let SO=math.op("SO")
#let diag=math.op("diag")


#let bk="https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf"


#let cmon="https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf"




#let sz="https://arxiv.org/pdf/math/0605351"
#let Lie=math.op("Lie")



#let rank=math.op("rank")

#let Z=math.bb("Z")
#let End=math.op("End")
#let Res=math.op("Res")
#let et=math.upright("ét")
#let loc=math.upright("loc")
#let Tr=math.op("Tr")

#let FF=math.bb("F")

#let O=math.cal("O")

#let Hd=math.upright("Hdg")

#let mil="https://www.jmilne.org/math/Books/ADTnot.pdf"
#let coker=math.op("coker")
#let Fr=math.op("Frob")
#let vol=math.op("dens")
#let dualP=math.upright("D")

#let okref="https://github.com/huiminZheng-collab/K3-BSD/blob/76800801acb978177a61673fed40bea6dcc8f996/K3-OddKernel.pdf"
#let OKR=link(okref)[OddKernel]
#let Spin=math.op("GSpin")
#let prim=math.upright("prim")
#let divs=math.upright("div")
#let idn=math.op("id")
#let rat=math.upright("rat")
#let intg=math.upright("int")
#let reg=math.upright("reg")
#let mm=math.cal("M")
#let Hom=math.op("Hom")
#let res=math.op("res")
#let pr=math.op("pr")

#let spref="https://github.com/huiminZheng-collab/K3-BSD/blob/0667fe202eacd293b52cf4c6f5f2cac30b485949/K3-SpinResidues.pdf"
#let SPR=link(spref)[SpinResidues]
#let ASref="https://math.dartmouth.edu/~auel/papers/docs/AS_refinedAT.pdf"
#let disc=math.op("disc")
#let cont=math.op("cont")
#let cris=math.upright("cris")
#let dR=math.upright("dR")
#let MT=math.op("MT")
#let tors=math.upright("tors")
#let dist=math.op("dist")
#let SL=math.op("SL")
#let PGL=math.op("PGL")
#let ord=math.op("ord")
#let pro=math.op("Pr")
#let PI=math.op("Pic")
#let Tlat=math.cal("T")

#let scref="https://github.com/huiminZheng-collab/K3-BSD/blob/a5819b986a4e0d059c5b09d66ebeb9f6008013bc/K3-SpinContent.pdf"
#let SCR=link(scref)[SpinContent]
#let kza="https://arxiv.org/pdf/2103.09945"
#let kzb="https://arxiv.org/pdf/2505.02165"
#let oam="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Milnes-rationality-conjecture-for-abelian-varieties-October-7-2026/paper.pdf"
#let lift=math.upright("lift")
#let Nm=math.op("N")
#let cov=math.op("covol")
#let lat=math.cal("I")
#let LL=math.cal("L")
#let ZZ=math.cal("Z")
#let ash=math.op("Aut")
#let equalb=math.op("≍")
#let len=math.op("length")

#let Sel=math.op("Sel")
#let Sh=math.op("Ш")
#let MW=math.op("MW")
#let oo=math.op("O")
#let sl=math.op("sl")
#let hom=math.op("Hom")
#let shref="https://github.com/huiminZheng-collab/K3-BSD/blob/936ab4b9ae31335c8fe0d7e97c305a1bd790102d/K3-SpinHeights.pdf"
#let shar="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/paper.pdf"

#let Mat=math.op("Mat")
#let expn=math.op("exp")
#let Cl=math.op("Cl")
#let TSh=math.op("Ш")

#let sem="https://virtualmath1.stanford.edu/~conrad/mordellsem/Notes/L13.pdf"
#let ces="https://arxiv.org/pdf/1301.4724#page=7"

#let obs="https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf"
#let Mob=math.op("μ")

#let bc="https://math.stanford.edu/~conrad/papers/notes.pdf"
#let gun="https://www.numdam.org/item/10.5802/jtnb.1151.pdf"
#let vz="https://arxiv.org/pdf/0911.2474"
#let pan="https://www.kurims.kyoto-u.ac.jp/~piotr/291y_notes.pdf"
#let schol="https://www.math.uni-bonn.de/people/scholze/CDM.pdf"
#let wang="https://arxiv.org/pdf/1401.0389"
#let gal="https://arxiv.org/pdf/1710.04577"
#let psto="https://math.mit.edu/~poonen/papers/sha.pdf"
#let ds="https://github.com/huiminZheng-collab/K3-BSD/blob/main/K3-DivisionSelmer.pdf"
#let st=math.upright("st")
#let Div=math.op("Div")
#let corank=math.op("corank")
#let Fil=math.op("Fil")
#let ht=math.upright("H")
#let newt=math.upright("N")
#let un=math.upright("ur")
#let ab=math.upright("ab")
#let val=math.op("val")
#let Ann=math.op("Ann")
#let alg=math.upright("alg")
#let Tor=math.op("Tor")


#let laz="https://numdam.org/item/10.1007/s10240-001-8189-x.pdf#page=9"
#let ct="https://math.mit.edu/classes/18.783/2022/LectureNotes20.pdf#page=1"
#let ev=math.op("ev")
#let tg=math.op("tg")
#let resq=math.op("res")
#let Rsel=math.cal("R")
#let hsel=math.cal("S")
#let ram=math.upright("bad")

#let tamm="https://msp.org/ant/2015/9-4/ant-v9-n4-p06-p.pdf#page=3"

#tag[01   /   RESEARCH DRAFT   ·   FOR VERIFICATION]
#v(6pt)
#text(size:23pt,weight:"bold")[K3 Selmer classes at every fixed prime]
#v(6pt)
#tops[Semistable evaluation, scalar actions and growth in division fields]
#v(5pt)
Let $X\/K$ be any polarized K3 surface over a number field, with $r=22-rank NS(Xb)$. Fix a prime $p$, including $2$ or $3$. Put
$ D=H^1_f (K,Br(Xb)[p^infinity]). $
Choose a fixed extension $J\/K$ and a Kuga–Satake abelian variety $A\/J$ as in §2. Write $N=2 dim A$. For a finite extension $L\/J$ write
$ S(L)=Sel_(p^infinity)(A\/L), quad c(L)=corank_(Z_p) S(L), $
$ C(L)=Sh(A\/L)[p^infinity] \/ Sh(A\/L)[p^infinity]_divi. $
Here the subscript $divi$ denotes the maximal divisible subgroup. Write $ell$ for $Z_p$-length.

#note[*Theorem A.* There are integers $h,g,C>=0$, independent of $a$, and fields
$ L_a=J(A[p^(a+h)]) J_a quad (a>=1), $
where $J_a\/J$ is cyclic of degree at most $p^(a+g)$, such that for $b_a=C+ceil(log_p (1+c(L_a)))$,
$ ell C(L_a) >= (2N\/r) ell(p^(b_a) D[p^a]). $]
The choices for $J_a$ are specified by unramified local extensions in §3. If $A$ has good reduction everywhere one can take $J_a=J$. The theorem also holds with $J$ in the definition of $D$. Sections 20–26 give a nested tower and recover the rational K3 Selmer group by descent and finitely many local conditions. Theorem F (§28) gives an exact length identity for $D[p^a]$ over $K$, retaining the local tests and all finite errors.

In particular if $1+c(L_a)=p^(o(a))$ on a subsequence, then on that subsequence
$ liminf_(a arrow.r infinity) ell C(L_a)\/a >= (2N\/r) corank_(Z_p) D. $
The estimate allows a fixed power of $p$ to be lost. It does not determine the finite correction to an exact leading coefficient.

#pagebreak()

#head[02   /   SETUP][The lattice and the fixed extension]
#set text(size:11.88pt)
Use the primitive lattice $P$ of $H^2 (X(cc),Z(1))$ for the polarization and the rational transcendental space $T$ in $P_Q$. Put
$ W=T_p Br(Xb), quad V=W ⊗ Q_p, quad B=V\/W=Br(Xb)[p^infinity]. $
Kummer theory identifies $W$ with the quotient by geometric divisor classes, so $V=T ⊗ Q_p$ by orthogonal projection. Retain the quotient lattice even at primes of the divisor discriminant. At finite places take the Bloch–Kato local conditions on $B$ to be the images of the rational finite conditions, unramified away from $p$ and defined by passage to $B_cris$ at $p$.

Use the Kuga–Satake model of #link(scref+"#page=2")[SpinContent, §2] and #link(spref+"#page=3")[SpinResidues, §3]. Thus $H^1 (A(cc),Q)$ is a sum of regular left $C^+(P_Q)$-modules, for the even Clifford algebra, and the Galois action acts through spin similitudes lifting the orthogonal action. Trivialize the divisor action and the commutant as there. The argument for the spin lift uses $dim P=21$ and is independent of $r$ and the endomorphism field of $T$. The kernel on $V$ acts by scalars on $U=T_p A$.

After a fixed enlargement take $J$ totally imaginary containing $i=sqrt(-1)$, with $A$ semistable everywhere and its Raynaud tori and period lattices split at bad places. For semistability see #link(sem+"#page=24")[Conrad, §6]. The torus and lattice split over finite unramified extensions locally. These can be attained using a global extension by weak approximation of local defining polynomials and Krasner’s lemma, followed by normal closure. The data remain split under further extension.

Take the image on $V$ open in the connected Mumford–Tate group over $Q_p$ by #link(cmon+"#page=16")[Cadoret–Moonen, Theorem 6.6]. These choices can be made before fixing $p$.

#pagebreak()

#head[03   /   FIELDS][Local control at arbitrarily high levels]
#set text(size:11.97pt)
Put $F_j=J(A[p^j])$ and $F_infinity=union_j F_j$. At any bad $v$ away from $p$, inertia on $U$ has pro-$p$ image by semistability. Indeed all elements are unipotent with square-zero difference from 1, and reduction modulo $p$ has $p$-power order by Cauchy’s theorem. Thus the image factors through tame $p$-inertia $Z_p (1)$. Fix a generator, acting by $1+B_v$ where $B_v^2=0$ and $B_v !=0$ by the good reduction criterion. Let $d_v$ be the minimum valuation of a nonzero entry of $B_v$ in a lattice basis. See #link(sem+"#page=20")[Conrad, Theorem 5.8 and proof].

Choose $d$ with $p^d>=2r N$, and take
$ h=d+max({0} union {d_v:v " bad", v∤p}), quad g=h+d. $
We allow the dimension of the representation to be enlarged for products. Over $Z\/p^j$, the $p$-part of the order of every element of $GL_(2r N)$ divides $p^(j+d)$. A $p$-element modulo $p$ is unipotent and killed by the $p^d$th power. Each successive $p$th power increases congruence depth by at least one, including for $p=2$.

#sub[The cyclic field]
If there are bad places, take $J_a\/J$ cyclic of degree $p^(a+g)$ unramified of full degree at each bad place, including those above $p$. This follows from #link(wang+"#page=7")[Grunwald–Wang, Theorem 2.3], with the exceptional case excluded by $i in J$. Otherwise take $J_a=J$.

Put $L_a=F_(a+h) J_a$. At every bad place the residue degree of each completion over the original local field is divisible by $p^(a+g)$. We require no nesting of the $J_a$. All the $L_a$ are contained in $F_infinity J^ab$, where $J^ab$ is the maximal abelian extension.

#pagebreak()

#head[04   /   AWAY FROM THE COEFFICIENT PRIME][Killing the off-diagonal action]
#set text(size:11.9pt)
Write $R_a=Z\/p^a$, $U_a=U\/p^a U$, and $rho$ for the action on $U$. For any cocycle $z$ with values in $End_(R_a)(U_a)$ the expression
$ tilde(rho)(sigma)=mat(1,z(sigma);0,1) mat(rho(sigma),0;0,rho(sigma)) $
gives a representation on $U_a ⊕ U_a$. The second matrix is read modulo $p^a$. At a bad $v∤p$ its restriction to the local Galois group over any place of $L_a$ is trivial.

Indeed the inertia image under $tilde(rho)$ is a $p$-group by projection onto the diagonal and the additive kernel. Hence it factors through the same tame $Z_p (1)$ as in §3. On inertia, trivial action on $U_(a+h)$ requires that the tame exponent be divisible by $p^(a+h-d_v)$ by the square-zero formula. This suffices to kill the action of $tilde(rho)$ by §3.

Take a lift $u$ of arithmetic Frobenius at $v$. A Frobenius lift over the completion of $L_a$ has form $sigma u^f$ with $sigma$ in inertia and $p^(a+g)$ dividing $f$. Thus $rho(u)^f$ on $U_(a+h)$ is in the inertia image and has $p$-power order. Its prime-to-$p$ part was killed by $f$ and its $p$-part is killed by the order bound of §3. Consequently $rho(u)^f=1$ at this level. The same argument gives $tilde(rho)(u)^f=1$ since the kernel over the diagonal modulo $p^a$ is a $p$-group. Now $sigma$ acts trivially on $U_(a+h)$ and thus on the extension. This proves the assertion. #endproof

At a good place away from $p$ any unramified $z$ evaluates on $t in U_a$ over $L_a$ to an unramified class. This is a local Kummer class by good reduction and Lang’s theorem.

#pagebreak()

#head[05   /   THE LOCAL PROBLEM][Evaluating a semistable extension]
#set text(size:11.96pt)
Fix $v|p$ and put $k=J_v$. Write $k'$ for a completion of $L_a$ over $k$. We use $H^1_f (k,End U)$ for the inverse image of the rational finite condition. If $z$ represents a class in this group then evaluation on $t in U_a$ gives the homomorphism
$ sigma mapsto z(sigma)t mod p^a, quad sigma in G_(k'). $
It depends only on the cohomology class because $G_(k')$ acts trivially on $U_a$.

#note[*Local lemma.* There exists $s_v>=0$ independent of $z,a,t,k'$ such that $p^(s_v)$ times this homomorphism is in the image of
$ A(k')\/p^a A(k') arrow.r H^1 (k',U_a). $
For good reduction one may take the constant in #link(vz+"#page=2")[Vasiu–Zink, Corollary 2] for $O_k$.]

Let $0 arrow.r R arrow.r G arrow.r B_0 arrow.r 0$ be the Raynaud extension over $k$, with $R$ a split torus and $B_0$ an abelian variety of good reduction. The split period lattice $Y$ uniformizes $A$ as $G^an\/Y$. Write
$ U_R=T_p R subset U_G=T_p G subset U, quad
 U_G\/U_R=T_p B_0, quad U\/U_G=Y ⊗ Z_p. $
The lattices are saturated. The torus rank $d_0$ equals $rank Y$. For good reduction $G=A$ and $Y=0$. See #link(gun+"#page=10")[Gunton, §2, (2.3), (2.13) and Proposition 2.14].

In §§6–8 we construct the same two-step filtration for the rational extension given by $z$. We then pass to a lattice, with one fixed rescaling. The unramified quotient becomes trivial modulo $p^a$ over $k'$. Removing the torus leaves a crystalline extension, where we can use finite flat groups over $O_k$ before passing to the highly ramified field $k'$.

#pagebreak()

#head[06   /   MONODROMY][The two steps for the original Tate module]
#set text(size:11.83pt)
Write $V_A=U[1\/p]$ and likewise $V_G,V_R$. Use the covariant functor $D_st$ with filtration jumps $-1,0$ on $V_A$, so $Q_p (1)$ has jump $-1$. We write $cal(D)=D_st (V_A)$ and $cal(N)$ for monodromy. We use the equivalence with weakly admissible filtered modules, exactness, and strictness for the filtration. See #link(bc+"#page=148")[Brinon–Conrad, §§8–9] for these statements with the corresponding dual conventions. The representation is semistable by semistable reduction.

#note[$ ker cal(N)=D_st (V_G), quad im cal(N)=D_st (V_R). $]
The first inclusion $D_st (V_G) subset.eq ker cal(N)$ follows since the semiabelian model gives a $p$-divisible group. Also $V_A\/V_R$ is crystalline. Indeed the period homomorphism $Y arrow.r B_0 (k)$ extends over the integers by properness. Its $p$-divisible group realizes the quotient. Concretely, for each period generator use its systems of $p^a$-division points, which form flat torsors under $B_0 [p^a]$. This is the divisible group of the integral 1-motive. Equivalently all extension classes are Kummer classes of points of $B_0$, hence crystalline by good reduction. Thus $im cal(N) subset.eq D_st (V_R)$.

Put $g_0=dim A$. The quotient of $cal(D)$ by $ker cal(N)$ is a quotient of the trivial period module. Consequently the Newton number of $ker cal(N)$ is $-g_0$. Its Hodge number is at least $-g_0$ since the negative graded piece injects into that of $cal(D)$. Weak admissibility forces equality, so $ker cal(N)$ itself is admissible. It corresponds to a crystalline subrepresentation. Any crystalline subrepresentation meets $U$ in a 1-crystalline lattice since it inherits the allowed weights. By #link(gun+"#page=39")[Gunton, Theorem 5.3], the largest such subrepresentation is $V_G$. This proves the first equality, and dimensions prove the second. #endproof

#pagebreak()

#head[07   /   AN INDEPENDENT CHECK][Why a nonzero period cannot be crystalline]
#set text(size:11.88pt)
We give a second argument for the maximality used in §6. This makes explicit the role of the valuation of the period lattice.

Let $cal(G)$ be the semiabelian extension over $O_k$ with generic fiber $G$. Properness of the abelian quotient and the vanishing of $H^1 (O_k,bb(G)_m)$ give
$ G(k)\/cal(G)(O_k) ≅ R(k)\/R(O_k) ≅ Z^(d_0). $
Use the split integral model of $R$ here. The period lattice maps injectively to this free group. Indeed it is a closed discrete subgroup and $cal(G)(O_k)$ is compact, so the intersection is finite and hence zero. Thus its valuation map remains injective over $Q_p$.

The extension of the period module by $V_G$ in $V_A$ is the Kummer extension of $Y arrow.r G(k)$, up to a uniform sign. The integral part of each period contributes a crystalline class. For an integral section, take the $p$-divisible group of the integral 1-motive as in §6. In detail, at level $n=p^a$ take pairs $(x,i)$ satisfying $n x=i P$ for a section $P$ and an integer $i$, modulo $(x,i) ∼ (x+P,i+n)$. This is finite flat since each residue of $i$ gives a torsor under $cal(G)[n]$. The inclusions are $(x,i) mapsto (x,p i)$, and multiplication by $p$ onto the preceding layer is flat locally surjective by division in $cal(G)$.

A class from $H^1 (k,V_R)$ which becomes crystalline in $H^1 (k,V_G)$ was already crystalline. Indeed the map on crystalline periods from $V_G$ to $V_(B_0)$ is surjective, so the first cohomology map after tensoring by $B_cris$ is injective. For the split torus, finite Kummer classes are exactly the rationalized units. Thus no nonzero rational period direction can give a crystalline extension. Any larger crystalline subrepresentation containing $V_G$ would give one by pullback to a line, a contradiction. #endproof

#pagebreak()

#head[08   /   THE EXTENSION][Recovering the filtration after deformation]
#set text(size:11.9pt)
Let $E_z$ be the rational extension of $V_A$ by $V_A$ given by the block matrix of §4 for the lattice cocycle $z$ of §5. By definition of the finite condition it splits over $B_cris$. Thus $E_z$ is semistable and $D_st (E_z)$ splits as two copies of $cal(D)$ compatibly with monodromy. Indeed extend the splitting to $B_st$ and take invariants. Its coefficients in $B_cris$ have zero monodromy. No compatibility of the splitting with Frobenius or filtration is being asserted.

Write $I$ and $H$ for the image and kernel of monodromy on $D_st (E_z)$. They are stable under Frobenius and $I subset.eq H$. The original maps commute with Frobenius, and the monodromy splitting gives exactness on images and kernels. Thus by §6 each is an extension of its counterpart by itself on underlying Frobenius modules. In particular $t_newt (I)=-2d_0$ and $t_newt (H)=-2g_0$. The first Hodge number $t_ht (I)$ is at least $-2d_0$ by dimension, and $t_ht (H)>=-2g_0$ by the bound on the negative graded piece. Hence both are weakly admissible.

They give subrepresentations $E_R subset.eq E_G subset.eq E_z$. On intersecting and projecting to the two copies of $V_A$ we obtain exact sequences
$ 0 arrow.r V_i arrow.r E_i arrow.r V_i arrow.r 0, quad i=R,G. $
This follows from the monodromy splitting, exactness and full faithfulness. Further, $E_z\/E_R$ is crystalline, and $E_z\/E_G$ is a crystalline extension of trivial modules with filtration jump only zero. It is therefore unramified. For instance any stable lattice of this quotient is the Tate module of a $p$-divisible group by #link(schol+"#page=30")[Scholze, Theorem 4.18]. Its dimension is zero by the Hodge–Tate sequence, so it is étale.

The order of the two steps matters. The kernel supplies the unramified quotient, while dividing by the image supplies the crystalline representation needed for the integral argument.

#pagebreak()

#head[09   /   LATTICES][A single denominator at the original place]
#set text(size:11.88pt)
Choose a $Q_p$-linear section of $E_z arrow.r V_A$ respecting both steps of the filtrations, by lifting an adapted basis through the surjections in §8. Changing the section replaces $z$ by $z'=z+partial q$ for some $q in End(V_A)$, using the corresponding sign for the coboundary. Then $z'$ preserves $V_R$ and $V_G$. Choose $u>=0$ with $p^u q$ integral. The integral cocycle $z_0=p^u z'$ represents $p^u [z]$.

For the resulting block representation $M=U ⊕ U$ take $M_i=U_i ⊕ U_i$ for $i=R,G$. These are stable by saturation. The rational block extension after scaling is isomorphic to the previous one by scaling the first coordinate, preserving the adapted steps. Therefore
$ overline(M)=M\/M_R " is crystalline rationally", quad
 M_Y=M\/M_G " is unramified". $
The latter is an extension of two copies of the constant period lattice $Y ⊗ Z_p$. If nonzero it is trivial modulo $p^a$ over $k'$ since a Frobenius lift acts by an upper triangular matrix with identity diagonal blocks and the residue degree is divisible by $p^a$. At good places $M_Y=0$.

#sub[Uniformity]
The local group $H^1_f (k,End U)$ is finitely generated over $Z_p$. It is a submodule of the finitely generated local lattice cohomology group, by local finiteness for finite coefficients and passage to the limit. Explicitly that inverse limit is compact and its reduction modulo $p$ injects into finite-coefficient cohomology. Apply compact Nakayama.

It suffices to use a finite list of representative cocycles generating this group and take the maximum of their exponents $u$. Each evaluation in §5 is linear on cohomology. Thus this finite choice works for all levels, vectors and local classes. In the good reduction case take $u=0$ since both filtration requirements are automatic.

#pagebreak()

#head[10   /   FINITE FLAT GROUPS][Using the quotient by the torus]
#set text(size:11.95pt)
In $overline(M)$ the first copy of $U_G$ modulo $U_R$ gives a saturated submodule $U_B=T_p B_0$. At level $a$ we have an exact sequence
$ 0 arrow.r U_B\/p^a U_B arrow.r overline(M)\/p^a overline(M) arrow.r Q_a arrow.r 0. $
The middle term has a finite flat model over $O_k$ since $overline(M)$ is a lattice in a crystalline representation of Tate module weights. This uses the $p$-divisible group theorem including $p=2$ as in §8. Take the schematic closure $cal(H)_a$ of the left term in that model. It is finite flat over the discrete valuation ring. The flat quotient is finite flat and models $Q_a$.

#note[For every $k'$-point of $Q_a$ the connecting class in $H^1 (k',B_0 [p^a])$, multiplied by $p^s$, is a Kummer class. Here $s$ is the constant of #link(vz+"#page=2")[Vasiu–Zink, Corollary 2] over $O_k$.]
Indeed by that result the generic identification of $cal(H)_a$ with $B_0 [p^a]$ multiplied by $p^s$ extends to a morphism over $O_k$. The point of the quotient extends over $O_(k')$ by properness. Pull back the finite flat extension, then push its torsor forward by this morphism. Its generic class is the stated multiple of the connecting class. Flat Kummer and Lang’s theorem for the good reduction abelian scheme give the assertion. See #link(ces)[Česnavičius, Propositions 2.5 and 2.7]. #endproof

There is just one use of the constant $s$. No prescribed model of the right term is needed, and no comparison of models is made over the varying ring $O_(k')$. In particular arbitrarily large ramification indices in the division fields do not enter this loss.

#pagebreak()

#head[11   /   THE LOCAL KUMMER MAP][Reinstating the torus]
#set text(size:11.92pt)
Let $t in U_a$ and lift it to $(0,t)$ in $M\/p^a M$ for the adapted, scaled cocycle of §9. Its coboundary over $k'$ lies in the first copy of $U_a$, since the action there is trivial. Its projection to $M_Y\/p^a M_Y$ is zero by §9. Thus it is a cocycle with values in the first copy of $U_G\/p^a U_G=G[p^a]$. There it is given by $sigma mapsto z_0 (sigma)t$. Let $eta$ denote this class.

On reducing modulo $M_R$, the image of $(0,t)$ defines a $k'$-point of $Q_a$ in §10. Its connecting class is precisely the projection of $eta$ to $H^1 (k',B_0 [p^a])$. Thus $p^s eta$ projects to the Kummer class of a point of $B_0 (k')$.

#sub[From the abelian quotient to the uniformized variety]
Lift that point to $G(k')$. This is possible by Hilbert 90 for the split torus $R$. Subtract its Kummer class from $p^s eta$. The difference comes from $H^1 (k',R[p^a])$ by the exact torsion sequence. Every such class likewise comes from a point by Hilbert 90. It follows that $p^s eta$ is a Kummer class of $G$.

The uniformization homomorphism $G(k') arrow.r A(k')$ respects Kummer classes, by applying it to division points over an algebraic closure. Its torsion map is the inclusion of §5. Since changing $z$ by an integral coboundary does not affect evaluation over $k'$, we obtain the local lemma with
#note[$ s_v=u+s, $]
using the maximum in §9. At a good place the torus and period steps vanish and the proof works without any requirement on the residue degree. #endproof

#pagebreak()

#head[12   /   GLOBAL RESTRICTION][A bounded kernel on the common subgroup]
#set text(size:11.8pt)
Write $D_J=H^1_f (J,B)$, $Gamma$ for the image of $G_J$ on $V$, and $N_T$ for its kernel. We claim that for $N_0=G_(F_infinity J^ab)$
#note[$ ker(H^1 (J,B) arrow.r H^1 (N_0,B)) " is killed by a fixed power of " p. $]
First, $V^Gamma=0$ and $H^1 (Gamma,V)=0$. Indeed the Lie algebra is that of the Mumford–Tate group of $T$, by §2. For totally real endomorphism field the Lie algebra is semisimple with no invariants in $V$, so apply Whitehead’s first lemma. In the CM case the unitary Lie algebra has a central element acting invertibly, given by multiplication by a nonzero purely imaginary field element. For a Lie cocycle $f$ and this element $z$, one has $z f(x)=x f(z)$, so $f$ is a coboundary. See #link(cmon+"#page=15")[Cadoret–Moonen, proof of Proposition 6.2].

To pass to the group, differentiate the graph homomorphism to $V ⋊ Gamma$. Continuous homomorphisms of $p$-adic Lie groups are analytic. After subtracting the coboundary the graph agrees with the zero section near the identity by exponentiation. Restriction and corestriction give vanishing rationally. See #link(okref+"#page=4")[OddKernel, §4] and #link(pan+"#page=96")[Pstrągowski, pp. 96–97].

Now $B^Gamma$ is finite, since finitely many $gamma-1$ are jointly injective over $Q_p$ and the inverse image of the product lattice is a lattice. The connecting map from $B^Gamma$ surjects onto $H^1 (Gamma,W)$, which is therefore finite. Also $H^1 (Gamma,B)$ is finite by the argument on the next page.

#pagebreak()

#head[13   /   DISCRETE COEFFICIENTS][Passing to all finite levels]
#set text(size:11.93pt)
The compact $p$-adic analytic group $Gamma$ is topologically finitely generated. Hence $H^1 (Gamma,W\/p^a W)$ is finite at every level. By the multiplication sequence for $B$ we have surjections
$ H^1 (Gamma,W\/p^a W) arrow.r H^1 (Gamma,B)[p^a], $
compatible with reduction on the left and multiplication by $p$ on the right. The inverse limit on the left is $H^1 (Gamma,W)$ by compactness of the finite sets of cocycles and coboundary witnesses. It surjects onto $T_p H^1 (Gamma,B)$, again by compactness. As this Tate module is torsion free it vanishes. An infinite abelian $p$-primary torsion group with finite $p$-torsion has a nonzero Tate module, by the structure theorem for cofinitely generated groups. Thus $H^1 (Gamma,B)$ is finite.

Suppose a class in §12 vanishes on $N_0$. Its restriction to $N_T$ is a conjugation-equivariant homomorphism, since $N_0 subset.eq N_T$ by §2. It factors through $N_T\/N_0$, which is central in $G_J\/N_0$. Indeed the latter embeds in the product of the division image and the abelian quotient of $G_J$, and the first coordinate of $N_T$ is scalar. Thus its values lie in $B^Gamma$. Killing this finite group gives a class inflated from $H^1 (Gamma,B)$. This proves §12. #endproof

#sub[Size of the group under study]
Both $D_J$ and $D$ are cofinitely generated. Outside a fixed finite set, coefficients are unramified, the finite condition is unramified, and a lift to $W\/p W$ of a $p$-torsion class still vanishes on inertia. Finiteness of first cohomology for finite coefficients with restricted ramification gives finite $p$-torsion. Restriction from $D$ to $D_J$ has kernel killed by $[J:K]$ by corestriction. The local conditions are preserved by restriction.

#pagebreak()

#head[14   /   THE EVALUATION VECTORS][A rational choice suffices at small primes]
#set text(size:11.92pt)
With a fixed rational volume element $omega_P$ of $P_Q$, send $x in T$ to left multiplication by $x omega_P$ on first cohomology and take the transpose on homology. This gives a rational map $j_0$ with equivariant realizations as in §2, since the volume is central and fixed. At our prime multiply by a fixed power of $p$ to obtain
$ j: W arrow.r End_(Z_p)(U). $
There is no assertion of saturation here.

Put $k_0=floor(N\/r)$. We can choose $t_i in U$ for $1<=i<=k_0$ such that
#note[$ W^(k_0) arrow.r U, quad (x_i) mapsto sum_i j(x_i)t_i $
is injective after inverting $p$. Hence there is a fixed $w$ such that its kernel modulo $p^a$ is killed by $p^w$ for every $a$.]
Indeed it suffices that a maximal minor of the rational map built from $j_0$ in the vector variables be a nonzero polynomial. To see this one can use a single large auxiliary prime as in #link(ds+"#page=23")[K3 Selmer classes in Kuga–Satake division fields, §§23–24]. We include the count below. A nonzero polynomial over $Q$ stays nonzero over $Q_p$. Choose a nonvanishing tuple and clear denominators. An integral multiple of a rational left inverse now gives $w$.

Over a sufficiently large finite field $FF_q$ of prime order at which all bases are integral and unimodular, choose the vectors independently and uniformly. For any nonzero tuple $(x_i)$ their evaluated sum vanishes with probability $q^(-d')$, where $d'=dim sum_i im j_0 (x_i)$. If the span contains a nonisotropic vector, $d'=N$. Up to common scalar, these tuples contribute at most $1\/(q-1)$ to the union bound since $r k_0<=N$.

#pagebreak()

#head[15   /   THE TRANSFER][An estimate for the kernel at every level]
#set text(size:11.86pt)
For a totally isotropic span of dimension $u$, one has $d'=N\/2$ for $u=1$ and $d'>=3N\/4$ for $u>=2$. In the ordered Clifford basis beginning with one or two such independent vectors the kernel on first cohomology of multiplication by the first consists of even monomials containing it. Indeed $omega_P$ is central and invertible. For two vectors they anticommute, and the common kernel consists of monomials containing both. These counts on each regular module give the claimed bounds by transpose.

For $u>=2$, choosing a spanning basis and then coefficients gives at most $q^(r u+u k_0)$ tuples. Since $u k_0<=N\/2$, their total contribution is at most $r q^(r^2-N\/4)$. For $u=1,r>=3$ it is at most $q^(r+k_0-N\/2)$. Both tend to zero since $N>=2^20$ and $r<=21$. For $r=2$ there are at most two isotropic lines, giving contribution at most $2\/(q-1)$ by projective counting. This proves §14. #endproof

#note[*Theorem B.* There are homomorphisms at every level
$ Psi_a:(D_J [p^a])^(k_0) arrow.r S(L_a)[p^a] $
with kernels killed by one fixed power of $p$. Any element of $G_J$ acting on $U$ by a scalar $b$ acts by $b$ on their images. One can replace $D_J$ by $D$ in the source.]

Choose lifts $c_i$ of the classes to $H^1 (J,W\/p^a W)$ by the multiplication sequence. The ambiguity is the image of $B^(G_J)\/p^a B^(G_J)$, killed by a fixed $p^e$ by §12. Write $s_0=max_(v|p) s_v$ and put, on $G_(L_a)$,
$ Psi_a ((x_i))(sigma)=p^(e+s_0) sum_i j(c_i (sigma)) t_i mod p^a. $
Here the $c_i$ also denote representative cocycles. Use the inclusion of $U_a$ into $A[p^infinity]$.

#pagebreak()

#head[16   /   THE PROOF OF THEOREM B][Local conditions and bounded loss]
#set text(size:11.92pt)
On $G_(L_a)$ the module $U_a$ is trivial, so evaluating $j$ of a coboundary gives zero. No triviality on $W\/p^a W$ is required. Together with the exponent $e$ this gives independence of choices and additivity. Under conjugation, a lift of a global cohomology class changes only by a coboundary. Thus the scalar assertion follows by acting on the $t_i$.

At a good place away from $p$, inertia is trivial on $U$, hence on $W$ by $j$. Each $c_i$ is zero on inertia because it maps into the unramified condition on $B$ and $W\/p^a W$ injects into $B$. Use §4 here and at bad places away from $p$.

At $v|p$ let $f_i$ be a rational finite local cocycle mapping to the same class in $B$ as $c_i$ under division by $p^a$. Adjust by a rational coboundary lifting the difference in $B$. Then $p^a f_i$ is integral and reduces to $c_i$ as a cocycle. Hence $j(p^a f_i)$ is an integral cocycle with rational class finite by functoriality. Apply the local lemma of §5. This proves all Kummer conditions, so the formula even gives classes in $Sel_(p^a)(A\/L_a)$ before coefficient change.

#sub[After coefficient change]
On $N_0$ the module $A[p^infinity]$ is trivial. Thus if the class in $S(L_a)$ is zero, the displayed cocycle is pointwise zero there. By §14 all restrictions of the $c_i$ to $N_0$ are killed by $p^(e+s_0+w)$. Mapping to $B$ and applying §12 shows that the $x_i$ are killed by a fixed power $p^u$ independent of $a$. For $D$ in the source, compose with restriction, increasing $u$ by $v_p ([J:K])$ if necessary, by §13. #endproof

The argument gives a uniform exponent, even when $p$ divides the polarization degree, the divisor discriminant or the degree of the fixed field enlargement.

#pagebreak()

#head[17   /   A SCALAR OF INFINITE ORDER][Controlling the divisible intersection]
#set text(size:11.93pt)
Fix a scalar $b=1+p^l$ in the image on $U$, with $l>=2$. Such an $l$ exists by the homothety theorem of Bogomolov and Serre. For example use #link(gal+"#page=7")[Galateau–Martínez, Theorem 3.1] and compactness, then openness of the power subgroup in $Z_p^times$. Choose a Galois lift and let $tau$ be its image in $Gal(L_a\/J)$. This element is central, as one sees on the division field and on the abelian field $J_a$.

Write $S=S(L_a)$, $c=c(L_a)$ and $Z_a=im Psi_a$, using $D$ in the source. Each $Z_a$ is in the kernel of $tau-b$ on $S$. We claim that
#note[$ p^(l+1+ceil(log_p (1+c))) (Z_a ∩ S_divi)=0. $]
Indeed $S$ is cofinitely generated by finite descent. Its maximal divisible subgroup has Tate module free of rank $c$. If $c=0$ the assertion is immediate. Otherwise let $e'$ be the order of $tau$ acting on this Tate module. Its action on the divisible subgroup has the same order. Write $j=v_p (e')$. If $j>0$, an eigenvalue in characteristic zero has order divisible by $p^j$. Its field over $Q_p$ contains a primitive $p^j$th root, hence
$ (p-1)p^(j-1)<=c. $
This degree follows from Eisenstein after translating the cyclotomic polynomial by one. Thus $j<=1+ceil(log_p (1+c))$ in all cases.

Every element of the intersection is killed by $b^(e')-1$, whose valuation is $l+j$ by the binomial theorem. Our choice $l>=2$ covers $p=2$. This proves the claim. #endproof

This argument only uses a fixed scalar and a finite-order action at each layer. It requires no rationality of the characteristic polynomial over $Q$ and no finiteness hypothesis on the full Tate–Shafarevich group.

#pagebreak()

#head[18   /   DUALITY][Measuring the image in the finite quotient]
#set text(size:11.9pt)
The descent sequence for $S$ has divisible point term $A(L_a) ⊗ Q_p\/Z_p$ and quotient $Sh(A\/L_a)[p^infinity]$. It splits as a sequence of abelian groups since the point term is divisible. Thus the quotient by $S_divi$ identifies canonically with $C(L_a)$. Write $P_a$ for the image of $Z_a$ in this finite group.

Choose any polarization $lambda$ over $J$ and put $d_lambda=v_p (deg lambda)$. Cassels–Tate duality gives a perfect pairing of $C(L_a)$ with the analogous quotient for $A^∨$, see #link(psto+"#page=2")[Poonen–Stoll, §1]. Compose on the second argument with $lambda$. The right kernel of this resulting pairing on $C(L_a)$ is killed by $p^(d_lambda)$ since a reverse isogeny composes to multiplication by $deg lambda$.

The pairing is Galois invariant, by naturality and permutation of local invariants in their sum. Thus on $P_a times P_a$ its values are killed by $b^2-1$. Put $w_0=v_p (b^2-1)$. Then $I_a=p^(w_0) P_a$ pairs to zero with itself. The image of $I_a$ under $lambda$ has length at least $ell(p^(d_lambda) I_a)$. Its annihilator in $C(L_a)$ has length $ell C(L_a)-ell(lambda I_a)$ by perfect duality and contains $I_a$. We deduce
#note[$ ell C(L_a) >= 2 ell(p^(w_0+d_lambda) P_a). $]
No assertion of self-dual splitting of the subgroup is required.

Combining §§16–17, the surjection $D[p^a]^(k_0) arrow.r P_a$ has kernel killed by $p^(u+l+1+ceil(log_p (1+c)))$. If a quotient has kernel killed by $p^j$, multiplication by $p^j$ factors through that quotient. Hence
$ ell C(L_a) >= 2k_0 ell(p^(b_a) D[p^a]), $
with $b_a=u+l+1+w_0+d_lambda+ceil(log_p (1+c))$.

#pagebreak()

#head[19   /   THE GROWTH BOUND][Removing the rounding loss]
#set text(size:11.92pt)
Apply the preceding proof to the product $A^r$. All choices in §3 work unchanged. The division fields are identical, the torus matrices are repeated blocks, and $2r N$ already allows for this product. The fixed scalar acts diagonally. The left side of §18 scales by $r$, the corank becomes $r c(L_a)$, and the new number of evaluation vectors is $N$. Since
$ ceil(log_p (1+r c(L_a))) <= ceil(log_p r) + ceil(log_p (1+c(L_a))), $
we may enlarge the fixed constant and divide by $r$. This proves Theorem A for $D$ and likewise for $D_J$. #endproof

#sub[A necessary condition for positive corank]
Write $d_D=corank_(Z_p) D$. Since $D$ is cofinitely generated, one has
$ ell(p^(b_a) D[p^a]) >= d_D max(0,a-b_a). $
For any unbounded subsequence with
$ limsup_(a arrow.r infinity) log_p (1+c(L_a))\/a = alpha <1 $
Theorem A gives
#note[$ liminf_(a arrow.r infinity) ell C(L_a)\/a >= (2N\/r) (1-alpha) d_D. $]
In particular the first-page consequence follows by taking $alpha=0$. A strictly smaller lower limit than $(2N\/r)(1-alpha)$ forces $D$ finite.

This applies at a fixed prime of bad reduction and at primes dividing the discriminants of the lattices used to build the Kuga–Satake representation. The proof absorbs the corresponding denominators in constants. In particular it provides no vanishing test for classes of very small exponent at those primes. The constants need not be uniform in $p$.

The comparison is one-sided. Large groups on the abelian side might arise from other representations in the division tower, even if the original K3 group vanishes.

#pagebreak()

#head[20   /   A NESTED TOWER][One auxiliary elliptic curve for all primes]
#set text(size:11.92pt)
For a second choice of fields we may enlarge $J$ once more, before fixing $p$. There is a CM elliptic curve $E\/J$ with good reduction everywhere, ordinary at every bad place of $A$, with all endomorphisms defined over $J$.

Indeed choose an imaginary quadratic field $M$ in which every rational prime below a bad place splits. Take $M=Q(sqrt(-d'))$ with a positive integer $d'$ congruent to $-1$ modulo $8$ and modulo every odd prime in this list. A CM elliptic curve for $O_M$ is defined over a number field by algebraicity of singular moduli, see #link(ct)[Sutherland, Lecture 20, p. 1]. Enlarge $J$ to define all endomorphisms and attain semistable reduction. A multiplicative place is impossible, since restriction to its torus would give a unital map from $M$ to $Q$ on rational endomorphisms. The Galois image on $T_p E$ is abelian, by the rank-one module over $O_M ⊗ Z_p$.

At a bad place of $A$ of residue characteristic $l$, the action of $O_M ⊗ Z_l ≅ Z_l times Z_l$ splits the divisible group of $E$ over the local integers into two height-one groups. Indeed the endomorphisms extend over the good reduction model and the heights can be read on the generic fiber. The dimensions sum to one. Thus one factor is étale of height one, proving ordinarity even for $l=2$.

#note[*Theorem C.* For each prime $p$ there is $H>=0$ independent of $a$ such that Theorems A and B hold, with possibly different fixed constants, for
$ L'_a=J((A times E)[p^(a+H)]). $]
Here only the fields are changed. Selmer groups and ranks on the abelian side still refer to $A$. In particular all extensions lie in the division tower of a fixed abelian variety.

#pagebreak()

#head[21   /   THE RESIDUE DEGREE][Proof of Theorem C]
#set text(size:11.94pt)
Let $v$ be a bad place of $A$. When $v∤p$, the Weil pairing on $E$ shows that $J(E[p^j])$ contains $mu_(p^j)$. A residue degree $f$ in this extension satisfies $q_v^f equiv 1 mod p^j$ for $q_v$ the size of the original residue field. When $v|p$, use the unramified rank-one Tate module of the étale factor in §20. Its Frobenius unit $alpha_v$ has infinite order. Otherwise all the points of the corresponding étale special fiber at all levels would be rational over one finite residue field, contradicting finiteness of the elliptic curve over that field. Thus $alpha_v^f equiv 1 mod p^j$.

For any fixed unit $x in Z_p^times$ of infinite order, choose a positive $n$ with $x^n equiv 1 mod p^2$. From $x^f equiv 1 mod p^j$ one gets
$ j<= v_p (x^(n f)-1)=v_p (x^n-1)+v_p (f). $
Apply this to $q_v$ or $alpha_v$. Choose $H>=h$ large enough that the residue degrees in $L'_a$ at all bad places are divisible by $p^(a+g)$ for every $a$. Use the original $h,g$ from §3, including in the proof of §4, since $F_(a+h) subset.eq L'_a$.

The argument of §§4–11 therefore applies. All $L'_a$ lie inside $F_infinity J^ab$ since the auxiliary image is abelian. The restriction argument and the scalar computation of §§12–19 apply verbatim. This proves Theorem C. #endproof

#sub[The infinite field]
Write $L_infinity=J((A times E)[p^infinity])$, $Delta=Gal(L_infinity\/J)$, $N_infinity=G_(L_infinity)$, and
$ hsel_infinity="colim"_a S(L'_a), $
with restriction as transition maps. This definition agrees with taking the direct limit over all finite subextensions by cofinality.

#pagebreak()

#head[22   /   DESCENT][Placing the limit in a space of homomorphisms]
#set text(size:11.84pt)
Use the nested fields of Theorem C. Let the finite set $Sigma$ contain the archimedean places, places over $p$ and all bad places of $A$ over $J$, with no other places needed. Write $G=G_(J,Sigma)$ for the Galois group of the maximal extension unramified outside $Sigma$, and $Pi=ker(G arrow.r Delta)$. Both $U$ and $W$ are unramified outside $Sigma$, by good reduction, §14 and the lattice injection. Thus all classes of $D_J$ factor through $G$. The extension $L_infinity\/J$ is unramified outside $Sigma$, by good reduction of $E$ and $A$ there.

By restriction we have
$ hsel_infinity ↪ Hom_"cts"(Pi,A[p^infinity]). $
Indeed finite-layer Selmer classes are unramified outside $Sigma$ by the good reduction Kummer description. They factor through the corresponding open subgroup of $G$, since the normal closure of outside inertia acts trivially on the coefficients and the cocycles vanish on these inertia groups. The module on the right has trivial $Pi$-action on coefficients. If a representative becomes zero on $Pi$, its zero set is an open subgroup containing $Pi$. It therefore vanishes at some finite layer. This proves injectivity. The same factorization argument applies to rational finite classes on $V$.

The map $j$ induces $j_B:B arrow.r Hom(U,A[p^infinity])$ by passing to quotients of rational spaces by lattices. Its kernel is finite by rational injectivity. Put $s_0=max_(v|p) s_v$ as in §15. Define
#note[$ Rsel = { f in Hom_"cts"(Pi,B)^Delta :
   p^(s_0) j_B (f(-)) t in hsel_infinity " for all " t in U }. $]
Here and below the dash denotes the argument in $Pi$. It suffices to test a lattice basis. Restriction takes $D_J$ to $Rsel$ by §§4–11 and 16, using any finite-level lift of a class. On $Pi$ such a lift is independent of choices because $Pi$ acts trivially on $B$. The extra exponent $e$ from §15 is unnecessary here.

#pagebreak()

#head[23   /   INTEGRAL RECOVERY][Two finite errors and the local tests]
#set text(size:11.87pt)
Let $tg$ be the transgression for $1 arrow.r Pi arrow.r G arrow.r Delta arrow.r 1$ on $B$. Define
$ Rsel_0=ker (Rsel arrow.r^(tg) H^2 (Delta,B)), quad I=H^1 (Delta,B), $
$ LL=⨁_(v in Sigma) H^1 (J_v,B)\/H^1_f (J_v,B). $
Inflate $I$ into $H^1 (G,B)$ and write $loc$ for the map from that group to $LL$. Every $f in Rsel_0$ lifts to $H^1 (G,B)$ by inflation–restriction. Applying $loc$ to any lift defines $delta(f) in LL\/loc I$ independently of the lift.

#note[*Theorem D.* There is an exact sequence
$ 0 arrow.r ker(loc | I) arrow.r D_J arrow.r ker(delta\: Rsel_0 arrow.r LL\/loc I) arrow.r 0. $
Both $I$ and the kernel of the map
$ Rsel arrow.r Hom_Delta (U,hsel_infinity), quad f mapsto (t mapsto p^(s_0) j_B (f(-))t) $
are finite.]

Indeed §22 gives the forward map. A lift with zero localization modulo $loc I$ can be corrected by inflation to be finite at each place of $Sigma$. Outside $Sigma$ all such lifts are unramified. For discrete coefficients we also need that unramified classes there come from rational unramified classes. This holds by the description as coinvariants of Frobenius, since $V arrow.r B$ is onto. Thus the corrected class lies in $D_J$. The kernel assertion in the sequence follows from inflation–restriction.

The group $I$ has bounded exponent by §12 since its classes vanish on $N_0$, and finite $p$-torsion by finite generation of $Delta$. The kernel in the second assertion lies in $Hom_"cts"(Pi,B[p^d])^Delta$ for fixed $d$ by §22. Its finiteness follows on the next page.

#pagebreak()

#head[24   /   GROUP COHOMOLOGY][When the descent errors disappear]
#set text(size:11.87pt)
For a finite $p$-primary $Delta$-module $M$, inflation–restriction bounds $Hom_"cts"(Pi,M)^Delta$ between a quotient of $H^1 (G,M)$ and a subgroup of $H^2 (Delta,M)$. The former cohomology is finite by restricted ramification. The latter is finite by compact $p$-adic analyticity of $Delta$, a closed subgroup of the product of the two division images. Pass to an open normal uniform subgroup acting trivially, use #link(pan+"#page=131")[Lazard’s theorem on uniform groups] for $FF_p$, filter the coefficients, and apply Hochschild–Serre. This concludes Theorem D. #endproof

#sub[For sufficiently large primes]
The projection $Delta arrow.r Gamma$ has central kernel by §2 and the abelian auxiliary image. By the argument of #link(ds+"#page=22")[DivisionSelmer, §22], $B^Gamma=0$ and $H^1 (Gamma,B)=0$ at all sufficiently large primes. Indeed for totally real odd relative dimension use #link(okref+"#page=5")[OddKernel, §§5–6] followed by filtration, and otherwise use the central $-1$ on $V$. Thus $I=0$ by inflation–restriction. Also $j$ can be taken saturated, and $s_0=0$ by good reduction and the unramified base at these primes. The second kernel in Theorem D is then zero.

When the Hodge endomorphism field is CM or the relative dimension is even, even the transgression target vanishes at large $p$. In these cases the rotation $-1$ on $T$ is realized on $W$ by adelic openness. Its lift in $Delta$ is central. Indeed $r$ is even, and the Clifford volume of $T$ lifts this rotation, fixing the primitive divisor complement of $T$ by conjugation. Every Galois lift fixes this volume by determinant one on $T$, and the preimage of the rotation differs from the volume only by scalars on cohomology. The auxiliary image is abelian. This central element acts by $-1$ on $B$, so it annihilates cohomology after subtracting the identity, and 2 is invertible.

#pagebreak()

#head[25   /   RATIONAL RECOVERY][A subspace of the ordinary Selmer module]
#set text(size:11.82pt)
Put $U_Q=U[1\/p]$, $Y_infinity=(T_p hsel_infinity)[1\/p]$. By §22 this last space embeds in $Hom_"cts"(Pi,U_Q)$, taking continuous homomorphisms with the $p$-adic topology. Let $Rsel_Q$ consist of the continuous $Q_p$-linear $Delta$-equivariant maps
$ alpha:U_Q arrow.r Y_infinity $
such that for every $n in Pi$ the operator $t mapsto alpha(t)(n)$ belongs to $j(V)$. Continuity here may be read after evaluation on $Pi$, with the uniform topology. Recover $f_alpha:Pi arrow.r V$ by applying $j^(-1)$ on this image.

#note[*Theorem E.* Each $f_alpha$ has a unique lift in $H^1 (G,V)$. Denote its localization modulo the rational finite conditions at $Sigma$ by $delta_Q (alpha)$. Then
$ H^1_f (J,V) ≅ ker (delta_Q | Rsel_Q). $]
In fact $H^i (Delta,V)=0$ for $i=1,2$. The Lie algebra of $Delta$ maps onto that of $Gamma$ with central kernel. The Lie algebra of $Gamma$ has vanishing first and second cohomology on $V$ by Whitehead’s lemmas in the totally real case. In the CM case an invertible central operator contracts the cochain complex by the Cartan homotopy formula. There are no invariants. The Lie algebra Hochschild–Serre spectral sequence gives the same vanishing for the larger Lie algebra, since exterior powers of the dual of the central kernel are trivial modules. Rational cohomology injects by restriction and corestriction into the direct limit over open subgroups, identified with Lie cohomology by Lazard. See #link(tamm)[Tamme, p. 937] and #link(laz)[Coates–Sujatha–Wintenberger, proof of Proposition 2.3].

Continuous inflation–restriction gives the unique lift. Here $G arrow.r Delta$ has continuous set-theoretic sections, obtained by recursively lifting coset representatives along a countable descending basis of open normal subgroups. Thus the usual continuous transgression construction works for $p$-adic vector coefficients as well.

#pagebreak()

#head[26   /   COMPLETION OF THE PROOF][Compatibility and the remaining estimates]
#set text(size:11.91pt)
Given a finite rational class on $J$, multiply it by a power of $p$ so that a representing cocycle $z$ takes values in $W$, using compactness of the domain. At every level $a$ the class of $p^(-a) z$ modulo $W$ belongs to $D_J$. By §22 its evaluation on $Pi$ with $t in U$ gives an element of $hsel_infinity [p^a]$ after the single fixed factor $p^(s_0)$. Multiplication by $p$ carries the evaluation at level $a+1$ to the one at $a$, by the formula on $Pi$ and injectivity in §22. We obtain an equivariant map into $T_p hsel_infinity$. Invert $p$ and undo both fixed factors. This gives exactly the operator family $j(z(n))$ with the original rational scaling.

Conversely take $alpha$ in the kernel of Theorem E. Its lift is finite at $Sigma$ by hypothesis and unramified elsewhere. The construction just given recovers $alpha$ by uniqueness on $Pi$. This proves Theorem E. #endproof

#sub[What the comparison requires]
The auxiliary elliptic curve in §§20–26 is only used to provide residue degrees in a fixed tower. Theorem E recovers a rational group over the fixed field $J$. To recover the group over $K$, take $J\/K$ Galois in the construction and take invariants on $H^1_f (J,V)$ via this identification. Restriction and corestriction give descent in characteristic zero, including the local conditions by functoriality and the degree formula.

Theorem A gives a bound in the other direction. Assuming the #link(obs)[abelian BSD statement of OpenAI, Theorem 1.1] at each layer, $c(L_a)$ becomes the central order and $ell C(L_a)$ the valuation of the normalized leading coefficient in #link(ds+"#page=20")[DivisionSelmer, §20]. That statement alone supplies no upper bound along this tower. A full formula for $h^2 (X)(2)$ also requires the transcendental regulator and the exact integral indices. No claim of such a formula is made here.

#pagebreak()

#head[27   /   FINITE DESCENT][A length formula over the original field]
#set text(size:11.78pt)
We now retain the small-prime errors at a single finite level. Assume $J\/K$ Galois, enlarging it at the outset of §20 if necessary. Use $L'_a$ as in §20, with the shift $H$ increased by a constant so that $W_a=W\/p^a W$ is trivial on $G_(L'_a)$. Indeed choose $u$ with $p^u$ times a rational linear left inverse of $j$ integral. Triviality on $U_(a+u)$ then suffices by equivariance of $j$. Let $M_a$ be the normal closure of $L'_a$ over $K$.

Take a finite set $Sigma_K$ of places of $K$ containing the infinite places, those above $p$, those ramified in $J$, those below bad places of $A$ and all places of ramification of $W$. This works simultaneously for the whole tower by good reduction outside that set. Write
$ G_0=G_(K,Sigma_K), quad Gamma_a=Gal(M_a\/K), quad
 Pi_a=ker(G_0 arrow.r Gamma_a). $
By the identification $W_a=B[p^a]$ use the local subgroups
$ F_(v,a)=ker (H^1 (K_v,W_a) arrow.r H^1 (K_v,B)\/H^1_f (K_v,B)). $
At archimedean places take $H^1_f (K_v,B)=0$, the image of the rational condition. This need not make $F_(v,a)$ zero, especially at real places for $p=2$. Write $LL_a$ for the sum over $Sigma_K$ of $H^1 (K_v,W_a)\/F_(v,a)$ and $loc_a:H^1 (G_0,W_a) arrow.r LL_a$ for localization. These are finite groups. Set $P'_a=ker loc_a$.

#note[$ 0 arrow.r B^(G_K)\/p^a B^(G_K) arrow.r P'_a arrow.r D[p^a] arrow.r 0. $]
Indeed outside $Sigma_K$ the discrete finite condition equals the unramified condition as in §23. On restriction to inertia the injection $W_a ↪ B$ remains injective on first cohomology because the action is trivial. Thus every lift of a class in $D[p^a]$ factors through $G_0$. The multiplication sequence proves the assertion.

#pagebreak()

#head[28   /   FINITE DESCENT][The three computations on torsion groups]
#set text(size:11.8pt)
Begin with $Hom_"cts"(Pi_a,W_a)^(Gamma_a)$, a finite group since $M_a$ is a number field and ramification is restricted. Take $R'_a$ to be the kernel of transgression to $H^2 (Gamma_a,W_a)$ on this group. Put $I'_a=H^1 (Gamma_a,W_a)$. Inflate $I'_a$ and localize it via $loc_a$. Every $f in R'_a$ lifts to $H^1 (G_0,W_a)$ by inflation–restriction. The localization of any lift modulo $loc_a I'_a$ defines a map
$ delta_a:R'_a arrow.r LL_a\/loc_a I'_a. $

On $R'_a$ use the evaluation map
$ e_a (f)(t)(sigma)=p^(s_0) j(f(sigma))t, quad t in U_a, quad sigma in Pi_a. $
Write $Z'_a$ for the preimage under $e_a$ of
$ Hom_(Gal(M_a\/J))(U_a,Sel_(p^a)(A\/M_a)). $
Here the Selmer group sits inside $Hom_"cts"(Pi_a,U_a)$ by triviality of the action and good reduction off $Sigma_K$. The maps $e_a (f)$ are equivariant over $J$ by construction. No $K$-structure on $A$ is required.

#note[*Theorem F.* With the local subgroups of §27 supplied, there is an exact finite-level identity
$ ell D[p^a] = ell e_a (Z'_a) + ell ker(e_a | Z'_a) - ell delta_a (Z'_a) $
$ + ell ker(loc_a | I'_a) - ell(B^(G_K)\/p^a B^(G_K)). $]
Thus the first term is the length of a subgroup of a space of homomorphisms into an ordinary finite Selmer group. The second measures the information lost on evaluation. The third imposes the remaining local tests. The last two record inflation and the ambiguity of lifting from $B$.

One must retain the transgression condition in the definition of $R'_a$. Being a Galois-equivariant family of Selmer classes alone is not the stated test.

#pagebreak()

#head[29   /   FINITE DESCENT][Exactness before taking lengths]
#set text(size:11.85pt)
We have an exact sequence
#note[$ 0 arrow.r ker(loc_a | I'_a) arrow.r P'_a arrow.r
 ker(delta_a | Z'_a) arrow.r 0. $]
To see the middle map is well defined, first restrict a class of $P'_a$ to $J$. Its image in the discrete cohomology belongs to $D_J$ by §27. On $L'_a$ evaluation of this very lift on each $t$ is locally Kummer after multiplication by $p^(s_0)$, by the proof of §16 and the field argument of §21. We do not need the ambiguity factor $p^e$ because the input here is already a class with coefficients $W_a$. Restricting to $M_a$ preserves the point conditions. The resulting family is exactly $e_a$ of the restriction to $Pi_a$. This proves it lies in $Z'_a$. Its transgression and residual localization vanish.

The kernel follows by inflation–restriction. Conversely if $f in Z'_a$ and $delta_a (f)=0$, correct any lift by an inflation from $I'_a$ to kill its localization in $LL_a$. This gives a preimage in $P'_a$. Combining the sequence with §27, taking lengths and decomposing the length of $Z'_a$ under $e_a$ proves Theorem F. #endproof

In particular $ker delta_a subset.eq Z'_a$. The Selmer test reduces the search space without discarding a solution. Its length contribution alone is insufficient, since enlarging $Z'_a$ back to $R'_a$ increases the source and the localization image by the same length.

#sub[A uniform bound on the second term]
Every $f$ in the evaluation kernel takes values annihilated by $p^(s_0+u)$ by the left inverse in §27. Also $R'_a$ is a quotient of $H^1 (G_0,W_a)$. The latter has uniformly bounded generator number as $a$ varies. Indeed it is an extension of $H^1 (G_0,B)[p^a]$ by $B^(G_K)\/p^a B^(G_K)$, with finite $B^(G_K)$ by §12 and finite $H^1 (G_0,B)[p]$ by finite coefficients and restricted ramification. Subgroups and quotients inherit this bound by the elementary divisors theorem. Thus $ell ker(e_a | Z'_a)$ is bounded independently of $a$.

#pagebreak()

#head[30   /   FINITE DESCENT][Which errors can persist]
#set text(size:11.82pt)
For fixed $p$ the lengths of $I'_a$ are uniformly bounded. Put $M_infinity=union_a M_a$ and $Xi=Gal(M_infinity\/K)$. Since $W_a$ is trivial over $M_a$, inflation embeds $I'_a$ into $H^1 (Xi,W_a)$, whose length is bounded by
$ ell(B^Xi\/p^a B^Xi)+ell H^1 (Xi,B)[p^a]. $
Indeed $Xi$ acts on $W$ since the tower trivializes every level. We show $H^1 (Xi,B)$ is finite.

Consider $Xi_J=Gal(M_infinity\/J)$. Its kernel on $W$ is central. To see this, embed $Xi_J$ into the product of the division images for all conjugates of $A$ and $E$ over $K$. The conjugate elliptic images are abelian. Since $W$ comes from $K$, the kernel on $W$ acts by scalars for each conjugate of $A$ by §2. The group $Xi_J$ is compact $p$-adic analytic as a closed subgroup of this finite product. Its image on $W$ is $Gamma$. By inflation–restriction, $H^1 (Xi_J,B)$ contains the finite group $H^1 (Gamma,B)$ with quotient a subgroup of continuous homomorphisms from the central kernel into $B^Gamma$. This latter group is finite since the kernel is compact analytic and $B^Gamma$ finite. Passing to $Xi$ preserves finiteness by finite index and finite invariants.

At all sufficiently large primes use the saturated $j$ and $s_0=0$ of §24. Then $B^Gamma=0$ and $H^1 (Gamma,B)=0$ by §24. Thus $I'_a=0$ and the last term in Theorem F vanishes. The second term vanishes too since $s_0=0$ and $j$ is saturated. In particular the identity then reads
#note[$ ell D[p^a] = ell e_a (Z'_a) - ell delta_a (Z'_a). $]
We have not included the residual localization term among the uniformly bounded errors.

#pagebreak()

#head[31   /   APPLICATION][A stopping rule for the dual Selmer factor]
#set text(size:11.92pt)
For any $p$ let $d_a$ be the full right-hand side in Theorem F and put $d_0=0$. If $d_(a+1)=d_a$, then
#note[$ D=D[p^a], quad abs(D)=p^(d_a). $]
In fact, a class of order greater than $p^a$ would have a multiple of order exactly $p^(a+1)$, impossible since the finite layers have equal size. Conversely, if $D$ is finite, equality eventually holds. More generally the limit of the nonincreasing differences $d_(a+1)-d_a$ is the corank of $D$ by the structure theorem. In particular, finiteness of the sum over all $p$ is equivalent to stabilization separately at every prime and $d_1=0$ at almost all primes.

#sub[The infinite-level transgression]
The transgression target of §23 is finite at every fixed prime. Indeed §25 gives $H^2 (Delta,V)=0$, so $H^2 (Delta,B)$ injects into $H^3 (Delta,W)$ by the continuous long exact sequence. The discrete quotient map has a continuous section as sets. The last group is the inverse limit of the finite groups with coefficients $W\/p^j W$, since the next lower cohomology groups are finite by §24 and the cochains lift through the coefficient surjections. Its quotient modulo $p$ injects into $H^3 (Delta,W\/p W)$, so it is finitely generated by compact Nakayama. Its torsion subgroup is finite and contains the image in question.

#sub[Scope of the computation]
Theorem F requires the Galois modules, transgression and localization maps, and the propagated local finite subgroups. The abelian BSD formula alone supplies none of these maps. The stopping rule does not assert that the differences vanish, and it determines only the dual Selmer factor when they do. Even in that case further input is required for the motivic regulator, local determinant factors and analytic normalization of the K3 leading term.