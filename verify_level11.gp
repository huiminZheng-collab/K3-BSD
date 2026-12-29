\\ PARI/GP 2.15. K3-Dyadic section 17 and K3-Forms sections 12-14.
\\ Run with gp -qf -s 420000000 verify_level11.gp
\\ The precision test is numerical. It does not certify the Selmer arguments.
default(realprecision,70);
residue(pol)=polcoef(lfunrootres(pol)[1][1][2],-1);
check(a,b,eps)=if(abs(a-b)>eps*max(1,abs(b)),error("comparison failed", [a,b]),tol);
{
E=ellinit([0,-1,1,-10,-20]);
g=x^3-x^2+x+1;
h=polredabs(nfsplitting(g));
F=bnfinit(g,1);
J=bnfinit(h,1);
if(!bnfcertify(F)||!bnfcertify(J),error("class-group certification failed"));
if(F.no!=1||J.no!=1||F.disc!=-44||J.disc!=-21296,error("unexpected fields"));
if(F.sign!=[1,1]||J.sign!=[0,3]||F.tu[1]!=2||J.tu[1]!=2,error("unexpected signatures or roots of unity"));
if(subst(elldivpol(E,2),x,Mod((3*x^2-7*x+4)/2,g))!=0,error("incorrect cubic field"));
rF=residue(g);
rJ=residue(h);
sVal=lfun(lfunsympow(E,2),2);
analytic=rF^3*rJ*sVal;
\\ Real root, fundamental unit and the S3 Artin identity.
rr=polrootsreal(g)[1];
zF=-Pi*log(abs(rr))/sqrt(11);
zJ=Pi*zF^2/sqrt(11);
period=4*Pi*E.area;
rhs=zF^3*zJ*period/22;
tol=10^(-56);

check(rF,2*Pi*F.reg/sqrt(abs(F.disc)),tol);
check(rJ,4*Pi^3*J.reg/sqrt(abs(J.disc)),tol);
check(rF,zF,tol);
check(rJ,zJ,tol);
check(sVal,period/22,tol);
check(analytic,rhs,tol);
print("Splitting field polynomial = ",h);
print("r_F = ",rF);
print("r_J = ",rJ);
print("L(S,2) = ",sVal);
print("D_infty = ",period);
print("Leading coefficient from L-functions = ",analytic);
print("Leading coefficient from unit and period = ",rhs);
print("Numerical comparisons passed at tolerance ",tol);

\\ The two primes over 47 and their quartic torsor fields.
if(#polrootsmod(g,47)!=3,error("prime is not split"));
al=Mod(x,g);
pi1=-al^2-2*al+2;
pi2=al^2-4*al+2;
if(norm(pi1)!=47||norm(pi2)!=47||idealhnf(F,pi1)==idealhnf(F,pi2),error("bad generators"));
quartics=vector(2);
for(i=1,2,
  cp=charpoly(47*[pi1,pi2][i]);
  t1=-polcoef(cp,2);
  t2=polcoef(cp,1);
  if(polcoef(cp,0)!=-47^4,error("bad norm"));
  quartics[i]=x^4-2*t1*x^2-8*47^2*x+t1^2-4*t2;
  if(!polisirreducible(quartics[i]),error("quartic reducible"));
);
if(quartics!=[x^4-470*x^2-17672*x-148003,x^4-94*x^2-17672*x+46389],error("quartic mismatch"));
fields=polcompositum(quartics[1],quartics[2]);
if(#fields!=1||poldegree(fields[1])!=16,error("bad compositum"));
t=polredbest(fields[1]);
L=nfinit(t);
if(L.sign!=[4,6]||L.disc!=2^18*11^6*47^8,error("unexpected signature or discriminant"));
print("Quartics = ",quartics);
print("A reduced polynomial for L_47 = ",t);
print("Discriminant = ",L.disc);
print("Certifying the degree-16 class group and units. This can take a minute.");
B=bnfinit(t,1);
if(!bnfcertify(B)||B.no!=1||B.tu[1]!=2,error("class group or unit check failed"));
scalar=2^B.sign[1]*B.no/B.tu[1]/22;
if(scalar!=4/11,error("bad finite scalar"));
print("h = ",B.no,", w = ",B.tu[1],", finite product = ",scalar);
print("Regulator approx. ",B.reg);
print("Leading term from the class number formula approx. ",scalar*period*(2*Pi)^6*B.reg/sqrt(B.disc));
print("All tests passed.");
}
