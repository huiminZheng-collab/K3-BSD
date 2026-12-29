"""Exact analytic and finite checks for the tame exponential application manuscript.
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


def jacobi(a,n):
    value=1
    a%=n
    while a:
        while not a%2:
            a//=2
            if n%8 in (3,5):
                value=-value
        if n%4==3 and a%4==3:
            value=-value
        a,n=n%a,a
    return value if n==1 else 0

def check_primary(aa):
    # Every ideal prime to 3 has one generator alpha = 1 (mod 3).
    # For alpha=a+3j*zeta the finite part of eta is zeta^(-j):
    # on 1+3O mod 9 it is trivial on rational units, and at
    # 1+3*zeta (norm 7) the inverse cubic symbol of 3 is zeta^(-1).
    n=len(aa)-1
    out=[0]*(n+1)
    cross=[0]*(n+1)
    width=isqrt(4*n//3)
    for j in range(-(width//3),width//3+1):
        b=3*j
        span=isqrt(4*n-3*b*b)
        low=(b-span+1)//2
        for a in range(low+(1-low)%3,(b+span)//2+1,3):
            t=a*a-a*b+b*b
            x,y=a*a-b*b,2*a*b-b*b
            for _ in range((-j)%3):
                x,y=-y,x-y
            value=jacobi(t,697)
            out[t]+=value*x
            cross[t]+=value*y
    check(not any(cross) and out==aa,"Primary generator check")
    print("  Direct ideal enumeration agrees for all",n,"coefficients.")

def enclosure(d,m,n,t=1):
    check(t in (1,697), 'Only the stated quadratic twist is implemented')
    # Two simultaneous sums. A nonzero central value fixes the sign.
    aa=coefficients(d,m,n)
    if t>1:
        for j in range(1,n+1):
            for q in (17,41):
                symbol=pow(j,(q-1)//2,q)
                check(symbol in {0,1,q-1},"Quadratic symbol")
                aa[j] *= -1 if symbol==q-1 else symbol
        check_primary(aa)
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



def isolate(lo,hi):
    k=up(lo)
    check(k==down(hi) and hi-lo<F(1,10**18), "Integer not isolated")
    return k

def verify():
    (l1,h1),_=enclosure(1,3,128)
    (l3,h3),_=enclosure(3,9,256)
    a,b=cuberoot(3)
    check(isolate(36*a*l3/h1,36*b*h3/l1)==72,"Base value")
    print("L_Q(T,2)/Omega^2 = 2/9")
    for t in [17*41]:
        check(t%24==1 and t==17*41, "Field")
        m=9*t
        (lo,hi),_=enclosure(3,m,24*m,t)
        s=isqrt(t*BASE**2)
        l=F(s,BASE)
        h=F(s+1,BASE)
        z=isolate(72*t*t*l*lo/h3,72*t*t*h*hi/l3)
        check(z==869889456, "Twisted integer certificate")
        print("  sqrt(t) L_tw/L_Q =",F(z,72*t*t))
        # This final evaluation assumes the cohomological formula.
        print("  Selmer order assuming the companion comparison =",F(z,18*t))

if __name__=="__main__":
    verify()
