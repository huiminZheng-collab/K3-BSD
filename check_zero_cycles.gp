\\ PARI/GP, exact modular-symbol lattice and certified class groups.
\\ Run with gp -qf -s 1100000000 check_zero_cycles.gp
sc(P,N,cert=0)={
 my(b=bnfinit(P,1),T=concat([idealprimedec(b,q)|q<-Vec(factor(N)[,1])]),h=bnfsunit(b,T)[5]);
 if(cert,if(!bnfcertify(b),error("certification failed")));
 [b.no,h[1],h[2]]
};
row(v,cert=0)={
 my(E=ellinit(v),N=abs(E.disc),f=elldivpol(E,2),k=polredbest(f),l=polredbest(nfsplitting(k)),x=sc(k,N,cert),y=sc(l,N,cert));
 [N,v,E.disc,x,y]
};
dyadic(v)={
 my(E=ellinit(v),D=E.disc,N=abs(D),a=E.b2,b=E.b4,c=E.b6,P=x^3+a*x^2+8*b*x+16*c,K=bnfinit(P),Q=Vec(factor(N)[,1]),A=concat([idealprimedec(K,q)|q<-Q]),S=select(r->r.e==1,A),R=select(r->r.e==2,A),U=bnfunits(K,S)[1],u,bits,C=List(),z,fail);
 if(!bnfcertify(K)||K.no%2==0,error("odd class number required"));
 if(D>0 && (nfeltsign(K,x)!=[-1,-1,1]||nfeltsign(K,x+2)!=[-1,1,1]),error("embedding order"));
 if(#U!=6||#S!=#Q||#R!=#Q,error("wrong splitting"));
 u=[nffactorback(K,s)|s<-U];
 print([D,K.pol,K.no,#U]);
 for(i=0,2^#u-1,
  bits=binary(2^#u+i);z=1;
  for(j=1,#u,if(bits[j+1],z=nfeltmul(K,z,u[j])));
  fail=0;for(j=1,#R,if(!nfislocalpower(K,R[j],z,2),fail=1;break));
  if(!fail && D>0 && nfeltsign(K,z)[2]<0,fail=1);
  if(!fail,listput(C,i)));
 print(Vec(C));#C
};

mink(v)={
 my(E=ellinit(v),N=abs(E.disc),l=polredbest(nfsplitting(elldivpol(E,2))),b=bnfinit(l,1),H=56000,P,A=idealprimedec(b,2)[1],J,t,n=0);
 if(poldegree(l)!=6||b.r1!=6||abs(b.disc)*720^2>=H^2*6^12,error("Minkowski bound"));
 forprime(q=2,H,if(N%q==0,next);P=idealprimedec(b,q)[1];if(q^P.f>H,next);
 J=idealhnf(b,P);
 if(bnfisprincipal(b,J,0)!=[0]~,J=idealmul(b,J,A));
 t=bnfisprincipal(b,J,7);
 if(idealhnf(b,nffactorback(b,t[2]))!=J,error("bad certificate at ",q));
 n++);
 if(n!=951,error("Minkowski count"));
 print("exact principal witnesses, one per rational prime ",n);
};
verifyExample(v,D,q2,q,w,m0,order)={
 my(E=ellinit(v),N=abs(D),M,A,m,h,t,R,pol=elldivpol(E,2));
 if(E.disc!=D||N%6||!issquarefree(N)||!polisirreducible(pol),error("curve"));
 if(N%q2==0||#polrootsmod(pol,q2)||N%q==0||ellap(E,q)!=w,error("trace"));
 for(i=1,3,my(p=[3,5,7][i]);if(q==p||kronecker(w^2-4*q,p)!=-1,error("residual witness")));
 if(D>0 && (!ellisoncurve(E,[-1,2])||subst(pol,x,0)>=0),error("component"));
 if(dyadic(v)!=2,error("unexpected dyadic group"));
 if(D<0,
  R=row(v,1);print("certified fields ",R);
  if(R[4][2]!=1||R[5][2]!=1,error("localized ideal groups")),
  if(sc(polredbest(pol),N,1)[2]!=1,error("localized cubic"));mink(v));
 M=msinit(N,2);
 t=if(D>0,13,11);
 A=matker(mshecke(M,t)-ellap(E,t));
 if(D>0,if(matsize(A)[2]!=6,error("first dimension"));A=A*matker((mshecke(M,11)-ellap(E,11))*A));
 if(matsize(A)[2]!=2,error("eigenrank"));
 m=abs(mspetersson(M,mslattice(M,A))[1,2]);
 h=m/2^(omega(N)-1+(D>0));
 if(m!=m0||h!=order||h%2==0,error("order"));
 print("Delta ",D,"  modular degree ",m,"  predicted order ",h);
};
runExamples()={
 verifyExample([1,1,1,1,-1],-714,5,23,-2,40,5);
 verifyExample([1,1,0,-4,-2],5898,7,59,-13,920,115);
 print("All checks passed.");
};
runExamples();
