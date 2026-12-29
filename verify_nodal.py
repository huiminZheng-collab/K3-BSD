"""Python 3.9+. Run without -O. No external packages.
QuarticCount.cs supplies both tables of counts. Pass its four-column output as
a text file to compare. The first four counts are also computed directly.
"""
from fractions import Fraction
from itertools import product
import sys
from math import gcd

def mons(n):
    for a in range(n+1):
        for b in range(n-a+1):
            for c in range(n-a-b+1):
                yield a,b,c,n-a-b-c

def add(u,v):
    return tuple(a+b for a,b in zip(u,v))

def quartic(lam,aux=False):
    from collections import Counter
    y,v,w,h=list(mons(1))[::-1]
    def mul(*args):
        d={(0,0,0,0):1}
        for e in args:
            f=Counter()
            for a,x in d.items():
                for b,z in e.items():
                    f[add(a,b)] += x*z
            d=f
        return d
    Y,V,W,H=({x:1} for x in (y,v,w,h))
    R={add(v,v):1,add(w,w):1,add(v,w):-1}
    L={y:1,v:1}
    F=Counter()
    for e in [mul(R,R),mul({v:-1,w:-1},R,Y),mul(V,W,Y,Y),mul(H,L,L,L),mul(H,H,H,{h:lam})]:
        F.update(e)
    if aux:
        F.update(mul(H,H,V,W))
        if aux==1:
            F.update(mul({v:-1},R,Y))
            F.update(mul(H,H,H,W))
        else:
            F.update(mul(H,H,H,{y:-1,v:-1,w:-1}))
    return {a:x for a,x in F.items() if x}

def matrix(lam,aux=False):
    col={a:i for i,a in enumerate(mons(9))}
    for j in range(4):
        der={}
        for a,x in quartic(lam,aux).items():
            b=list(a)
            if b[j]:
                der[tuple(b[:j]+[b[j]-1]+b[j+1:])] = x*b[j]
        for m in mons(6):
            row=[0]*len(col)
            for a,x in der.items():
                row[col[add(a,m)]]=x
            yield row

def independent_rows(M,p):
    pivots={}
    for i,row in enumerate(M):
        row=[x%p for x in row]
        while any(row):
            j=next(j for j,x in enumerate(row) if x)
            if j not in pivots:
                u=pow(row[j],-1,p)
                pivots[j]=[u*x%p for x in row]
                yield i
                break
            row=[(x-row[j]*y)%p for x,y in zip(row,pivots[j])]

def det(M):
    # Bareiss elimination with exact divisions.
    M=[r[:] for r in M]
    factor=sign=1
    n=len(M)
    for j in range(n-1):
        if not M[j][j]:
            i=next(i for i in range(j+1,n) if M[i][j])
            M[i],M[j]=M[j],M[i]
            sign=-sign
        u=M[j][j]
        for i in range(j+1,n):
            if not M[i][j] and u==factor:
                continue
            v=M[i][j]
            for k in range(j+1,n):
                M[i][k]=(u*M[i][k]-v*M[j][k])//factor
            M[i][j]=0
        factor=u
    return sign*M[-1][-1]

def smoothness():
    ds=[]
    for l,q in [(1,5),(2,7),(0,3)]:
        M=list(matrix(l,q==3))
        idx=list(independent_rows(M,q))
        assert len(idx)==220
        if q!=3:
            ds.append(abs(det([M[i] for i in idx])))
    assert len(list(independent_rows(matrix(0,2),3)))==220
    print("d1, d2:",*ds)
    g=gcd(*ds)
    print("gcd:",g)
    for i in (2,3):
        n=0
        while g%i==0:
            n+=1
            g//=i
        print(i,n)
    assert g==1

data = [
    (1,2,15,-1), (2,4,107,7), (3,5,774,-10), (4,4,6755,31),
    (5,5,59880,344), (6,4,532568,-332), (7,11,4789275,1931),
    (8,28,43073603,13759), (9,41,387334116,-125740),
    (10,31,3486535322,-367178)
]

conics = [
    (1,2,18,2),
    (2,4,92,-8),
    (3,5,810,26),
    (4,4,6536,-188),
    (5,5,59103,-433),
    (6,4,532982,82),
    (7,11,4778379,-8965),
    (8,28,43068944,9100),
    (9,41,387379908,-79948),
    (10,31,3486848447,-54053)
]

def direct(n,rel,line):
    # Polynomial-basis multiplication and enumeration of normalized tuples.
    q=3**n
    def digits(i):
        return [(i//(3**j))%3 for j in range(n)]
    def encode(d):
        return sum((a%3)*3**i for i,a in enumerate(d))
    def mul(a,b):
        c=[0]*(2*n-1)
        for i,x in enumerate(digits(a)):
            for j,y in enumerate(digits(b)):
                c[i+j]+=x*y
        for i in reversed(range(n,2*n-1)):
            for j,y in enumerate(digits(rel)):
                c[i-n+j]+=c[i]*y
        return encode(c[:n])
    A=[[encode([x+y for x,y in zip(digits(i),digits(j))]) for j in range(q)] for i in range(q)]
    M=[[mul(i,j) for j in range(q)] for i in range(q)]
    assert all(len(set(r))==q for r in M[1:])
    minus=M[2]
    def van(y,v,w,h):
        R=A[A[M[v][v]][M[w][w]]][minus[M[v][w]]]
        S=A[minus[v] if line else v][w]
        z=A[y][v]
        a=A[M[R][R]][minus[M[M[S][R]][y]]]
        b=M[M[v][w]][M[y][y]]
        c=M[h][M[M[z][z]][z]]
        L=w if line else minus[A[z][w]]
        d=M[M[h][h]][A[M[v][w]][M[h][L]]]
        return A[A[a][b]][A[c][d]]==0
    return sum(van(*([0]*k+[1]+list(t))) for k in range(4)
               for t in product(range(q),repeat=3-k))

def totient(n):
    return sum(gcd(i,n)==1 for i in range(1,n+1))

def frobenius(rows):
    c=[Fraction(1)]
    ss=[]
    for j,rel,count,tr in rows:
        q=3**j
        assert count-1-q*q-2*q==tr
        ss.append(Fraction(tr,q))
        c.append(-sum(c[-k-1]*u for k,u in enumerate(ss))/j)
    assert c[-1]!=0
    c=c+c[-2::-1]
    expected=([3,1,-1,0,0,-1,0,0,-1,2,3] if rows==data
              else [3,-2,2,-2,3,-1,1,1,-1,3,-2])
    assert [3*i for i in c]==expected+expected[-2::-1]
    if rows==conics:
        assert sum(c)==4 and sum(c[::2])-sum(c[1::2])==Fraction(16,3)
    # Compute Phi_m by monic division over the integers.
    def div(f,g,exact=False):
        assert g[-1]==1
        r=f[:]
        out=[0]*(len(f)-len(g)+1)
        while len(r)>=len(g):
            j=len(r)-len(g)
            u=r[-1]
            out[j]=u
            for i,x in enumerate(g): r[i+j]-=u*x
            assert r.pop()==0
        if exact:
            assert not any(r)
            return out
        return r
    cycl={}
    for m in range(1,801):
        if totient(m)>20: continue
        f=[-1]+[0]*(m-1)+[1]
        for d in range(1,m):
            if m%d==0: f=div(f,cycl[d],True)
        assert len(f)==totient(m)+1
        cycl[m]=f
        assert any(div([int(3*i) for i in c],f))
    print("No cyclotomic divisor among",len(cycl),"possibilities.")

def obstruction():
    # Coefficients of V^4, V^3H, V^2H^2, VH^3, H^4.
    a=[[1,0,0,0,0],[0,1,0,0,0],[1,0,1,1,0],[0,1,0,1,1]]
    for t in range(3):
        assert len(list(independent_rows(a+[[t,0,0,0,1]],3)))==5

def dominance():
    # Rows are coefficient vectors on the plane H=0, in mons(4) order.
    def mul(*args):
        d={(0,0,0,0):1}
        for e in args:
            out={}
            for a,x in d.items():
                for b,y in e.items():
                    k=add(a,b)
                    out[k]=out.get(k,0)+x*y
            d=out
        return d
    def sumdiff(*args):
        d={}
        for sign,f in args:
            for a,x in f.items():
                d[a]=d.get(a,0)+sign*x
        return d
    y,v,w,h=list(mons(1))[::-1]
    Y,V,W=({x:1} for x in (y,v,w))
    R=sumdiff((1,mul(V,V)),(1,mul(W,W)),(-1,mul(V,W)))
    S={v:4,w:1}
    P=sumdiff((1,mul(R,R)),(-1,mul(S,R,Y)),(1,mul(V,W,Y,Y)))
    U=sumdiff((2,R),(-1,mul(S,Y)))
    Z={y:1,v:1}
    pol=[]
    for j in range(3):
        d={}
        for a,x in P.items():
            b=list(a)
            if b[j]:
                b[j]-=1
                d[tuple(b)]=x*a[j]
        pol.extend(mul(d,l) for l in (Y,V,W))
    pol.extend([mul(U,V,V),mul(U,V,W),mul(V,R,Y,{(0,0,0,0):-1})])
    pol.extend(mul(Z,Z,Z,l) for l in (Y,V,W))
    M=[[d.get(a,0) for a in mons(4) if a[3]==0] for d in pol]
    assert len(M)==len(M[0])==15
    assert abs(det(M))==1300
    print("Absolute determinant of the plane differential:",abs(det(M)))

if __name__=="__main__":
    if not __debug__: raise SystemExit("Use Python without -O.")
    if len(sys.argv)>1:
        with open(sys.argv[1],encoding="utf-8-sig") as fin:
            assert [tuple(map(int,l.split())) for l in fin if l.strip()]==data+conics
        print("Point-count output matches.")
    smoothness()
    for rows in (data,conics):
        for n,rel,count,tr in rows[:4]:
            assert direct(n,rel,rows==data)==count
        frobenius(rows)
    print("Direct enumeration agrees in degrees 1 to 4.")
    obstruction()
    dominance()
    print("All checks passed.")
