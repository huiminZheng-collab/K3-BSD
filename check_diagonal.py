"""Exact integer certificates for a diagonal K3 leading coefficient.
Only Python 3.9+ standard library is needed. Uses no floating-point tests.
See the accompanying paper for the algebraic and analytic arguments.
"""
from math import isqrt, gcd
from fractions import Fraction as F

BASE = 10**42

def check(test, msg):
    if not test:
        raise ArithmeticError(msg)

def primes_to(n):
    sieve = bytearray(b'\x01')*(n+1)
    for p in range(2, n+1):
        if not sieve[p]:
            continue
        yield p
        if p*p <= n:
            sieve[p*p:n+1:p] = bytes(1+(n-p*p)//p)

def generators(n):
    # a + b*omega with b positive and divisible by 3, a^2 - ab + b^2 <= n.
    # Store one generator for each possible split prime. Changing sign or
    # taking the conjugate leaves the computed trace unchanged.
    out = {}
    for b in range(3, isqrt(4*n//3)+1, 3):
        width = isqrt(4*n-3*b*b)
        for a in range((b-width+1)//2, (b+width)//2+1):
            norm = a*a-a*b+b*b
            if norm % 3 == 1:
                out[norm] = (a,b)
    return out

def split_trace(p, d, gen):
    a,b = gen[p]
    check(a*a - a*b + b*b == p and b % 3 == 0, "Invalid generator")
    w = -a * pow(b,-1,p) % p
    k = pow(d, (p-1)//3, p)
    # Multiply pi^2 by the inverse of the cubic residue symbol.
    x,y = a*a - b*b, 2*a*b - b*b
    if k == w:
        x,y = y-x, -x
    elif k == w*w % p:
        x,y = -y, x-y
    else:
        check(k == 1, "Unexpected cubic residue")
    return 2*x-y

def coefficients(d,m,n):
    gen = generators(n)
    coeff = [0]*(n+1)
    coeff[1] = 1
    # Every n' > 1 is produced once at its largest prime divisor.
    for p in primes_to(n):
        if m % p == 0:
            continue
        split = p % 3 == 1
        ap = split_trace(p,d,gen) if split else 0
        det = p*p if split else -p*p
        power, prev, cur = p, 1, ap
        # Descending order at each power, with input coprime to p.
        while power <= n:
            if cur:
                for j in range(n//power,0,-1):
                    if j%p and coeff[j]:
                        coeff[power*j] = cur*coeff[j]
            power *= p
            prev,cur = cur,ap*cur-det*prev
    return coeff

def down(x):
    return x.numerator//x.denominator

def up(x):
    return -down(-x)

def atan_inv(q):
    a = sum((F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(42)), F(0))
    return a, a + F(1,85*q**85)

def pi_bounds():
    a,b = atan_inv(5)
    c,d = atan_inv(239)
    return 16*a-4*d,16*b-4*c

def cuberoot(n):
    lo,hi = 0, (n+1)*BASE
    while hi-lo>1:
        k=(hi+lo)//2
        if k**3 <= n*BASE**3:
            lo=k
        else:
            hi=k
    return F(lo,BASE),F(hi,BASE)

def exp_sum(x,n):
    # Polynomial through term n for exp(-x).
    y=F(1)
    for i in range(n,0,-1):
        y=1-y*x/i
    return y

def kernel(m):
    l,r=pi_bounds()
    s=isqrt(3*BASE**2)
    ul=down(2*l*BASE**2/(m*(s+1)))
    uh=up(2*r*BASE**2/(m*s))
    rl=down(BASE*exp_sum(F(uh,BASE),65))
    rh=up(BASE*exp_sum(F(ul,BASE),66))
    check(0<rl<=rh<BASE and 0<ul<=uh,"Invalid interval")
    return ul,uh,rl,rh

def scaled_product(a,b,l,h):
    # [a,b] times nonnegative [l,h], all scaled by BASE.
    return (a*(l if a>=0 else h))//BASE, -((-b*(h if b>=0 else l))//BASE)

def display(x,k=20):
    v=down(x*10**k)
    return f"{v//10**k}.{v%10**k:0{k}d}"

def enclosure(d,m,n):
    # Two simultaneous sums. A nonzero central value fixes the sign.
    aa=coefficients(d,m,n)
    ul,uh,rl,rh=kernel(m)
    ll=lh=fl=fh=0
    for j in range(n,0,-1):
        a=aa[j]
        z=a*BASE
        lo=a*(BASE+2*j*(ul if a>=0 else uh))
        hi=a*(BASE+2*j*(uh if a>=0 else ul))
        ll,lh=scaled_product(ll+lo//(j*j), lh-((-hi)//(j*j)),rl,rh)
        fl,fh=scaled_product(fl+z,fh+z,rl,rh)
    # Bound r^(n+1) from above by repeated upward-rounded squaring.
    power=BASE
    term=rh
    exponent=n+1
    while exponent:
        if exponent%2:
            power=(power*term+BASE-1)//BASE
        term=(term*term+BASE-1)//BASE
        exponent//=2
    r=F(rh,BASE)
    t=1-r
    k=n+1
    b0=F(power,BASE)/t
    b1=b0*(k+r/t)
    b2=b0*(k*k+2*k*r/t+r*(1+r)/t**2)
    err=up(BASE*(b0+2*F(uh,BASE)*b1))
    ferr=up(BASE*b2)
    check(fl>ferr or fh< -ferr, "Root number unresolved")
    result=(F(ll-err,BASE), F(lh+err,BASE))
    print(f"d={d}, conductor generator={m}, level={3*m*m}, cutoff={n}")
    print("  Central theta sum excludes zero. Root number +1.")
    print("  L(2) in ["+display(result[0])+", "+display(result[1]+F(1,10**20))+"]")
    return result,aa

def rational_certificate():
    (lo,hi),_=enclosure(1,3,128)
    # The base value is Omega^2/9 by the torsion identity.
    d,m=4389,13167
    (a,b),aa=enclosure(d,m,280000)
    x,y=cuberoot(d)
    left,right=4*m*m*x*a/(9*hi),4*m*m*y*b/(9*lo)
    k=up(left)
    check(k==down(right), "No unique integer in the interval")
    check(k-left < F(1,10**14) and right-k < F(1,10**14),
          "Unexpectedly wide certificate")
    q=F(k,4*m*m)
    print("  Unique integer =",k,"with radius below 1e-14")
    print("  Rational period coefficient =",q)
    check(q==F(3336,1463),"Final rational check failed")
    return aa

def parameters(b,d):
    # Equivalent representatives up to inversion and sixth powers.
    return [F(1), F(d*d), F(d*d), F(b**3), F(-b**3*d), F(d),
            F(-4*b**3,d), F(4,d), F(4*b**3*d*d)]

def trace_pair(t,p):
    v=t.numerator*pow(t.denominator,-1,p)%p
    counts=[sum(pow(x,j,p)==v for x in range(p)) for j in (2,3,6)]
    return 1+counts[2]-counts[0]-counts[1]

def double_plane(p,b,d):
    roots=[0]*p
    for j in range(p):
        roots[j*j%p]+=1
    sixth=[pow(j,6,p) for j in range(p)]
    total=roots[(-b**3*d)%p]  # (1:0:0)
    for t in sixth:
        total+=roots[(-b**3*d*t+d)%p]  # (x:1:0)
        for w in sixth:
            total+=roots[(-b**3*d*t+d*w+b**3)%p]  # (x:y:1)
    return total

def point_test(aa):
    count=0
    for d in (1,3,6,21,4389):
        a=aa if d==4389 else coefficients(d,3*d,240)
        for b in (-1,2,-5,7):
            ts=parameters(b,d)
            for p in primes_to(223):
                if (6*b*d)%p==0:
                    continue
                predicted=p*p+1+p*(2+sum(trace_pair(t,p) for t in ts))+a[p]
                actual=double_plane(p,b,d)
                check(actual==predicted, f"Trace mismatch for {b=}, {d=}, {p=}: {predicted} vs {actual}")
                count+=1
    print("Independent point counts verified:",count)
    print("Trace at 139 for d=4389:",aa[139])
    check(aa[139]%139!=0,"Expected ordinary trace")

if __name__=="__main__":
    point_test(rational_certificate())

