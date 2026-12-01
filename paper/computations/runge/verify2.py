# Exact integer verification (no floats) of the Runge squeeze, per m = 1..45.
import sympy as sp, json
from math import isqrt
from fractions import Fraction as F
x=sp.symbols('d')
def B(d): return 3*d*d+2*d
def C(d): return d**3+d*d+12
def D(m,d): return B(d)**2-4*m*C(d)
r,dl=sp.symbols('r delta'); p=r-dl
assert sp.expand(p**3-p**2-12-(r**3-(3*dl+1)*r**2+(3*dl**2+2*dl)*r-(dl**3+dl**2+12)))==0
print("expansion identity OK")
def coeffs(m,b):
    Q=9*x**2+(6-2*m)*x+b
    lo=sp.Poly(sp.expand(9*D(m,x)-(Q-1)**2),x).all_coeffs()
    up=sp.Poly(sp.expand((Q+1)**2-9*D(m,x)),x).all_coeffs()
    eq=sp.Poly(sp.expand(9*D(m,x)-Q**2),x).all_coeffs()
    return [int(c) for c in lo],[int(c) for c in up],[int(c) for c in eq]
def ev(c,d):
    v=0
    for a in c: v=v*d+a
    return v
rows=[];bad=[]
for m in range(1,46):
    P=9*x**4+(12-4*m)*x**3+(4-4*m)*x**2-48*m
    assert sp.expand(P-sp.expand(D(m,x)))==0
    if sp.discriminant(P,x)==0: bad.append(m)
    num=(36-36*m)-(6-2*m)**2
    for tag,b in (("floor(Lean /)",num//18),("nearest",int((F(num,18)+F(1,2))//1))):
        lo,up,eq=coeffs(m,b)
        N=40000
        lf=max([d for d in range(1,N) if ev(lo,d)<=0],default=0)
        uf=max([d for d in range(1,N) if ev(up,d)<=0],default=0)
        qf=max([d for d in range(1,N) if 9*d*d+(6-2*m)*d+b-1<0],default=0)
        zr=[d for d in range(1,N) if ev(eq,d)==0]
        assert len(lo)<=3 and len(up)<=3 and lo[0]>0 and up[0]>0  # leading coeffs positive => tails safe beyond N
        rows.append(dict(m=m,rule=tag,b=b,lower=lo,upper=up,eq=eq,lastfail_lower=lf,lastfail_upper=uf,eq_roots=zr,cutoff=max(lf,uf,qf,max(zr,default=0))))
print("disc(P_4m)=0 for m:",bad)
for tag in ("floor(Lean /)","nearest"):
    R=[t for t in rows if t['rule']==tag]
    print(tag,"max cutoff",max(t['cutoff'] for t in R),"at m",max(R,key=lambda t:t['cutoff'])['m'],"; eq integer roots:",[(t['m'],t['eq_roots']) for t in R if t['eq_roots']])
    print(" per-m cutoff:",[(t['m'],t['b'],t['cutoff']) for t in R])
json.dump(rows,open('per_m.json','w'))
sols=[]
for m in range(1,46):
    for d in range(1,4493):
        Dv=D(m,d)
        if Dv<0: continue
        y=isqrt(Dv)
        if y*y!=Dv: continue
        for s in (y,-y):
            n=B(d)+s
            if n>0 and n%(2*m)==0:
                rr=n//(2*m)
                if m*rr*rr==B(d)*rr-C(d): sols.append((d,m,rr,rr-d,sp.isprime(rr),rr-d>1 and sp.isprime(rr-d),d*d<15*(rr-d)))
print("all integer solutions, 1<=m<=45, 1<=d<=4492 (d,m,r,p,r prime,p prime,narrow d^2<15p):",sorted(set(sols)))
cut={t['m']:t['cutoff'] for t in rows if t['rule']=="floor(Lean /)"}
need=[(m,d) for m in range(1,46) for d in range(1,cut[m]+1) if B(d)>m*10**6]
print("finite pairs needed (d<=cutoff_m, 3d^2+2d>m*10^6):",len(need),"by m:",{m:sum(1 for a,_ in need if a==m) for m in sorted(set(a for a,_ in need))})
json.dump(need,open('need.json','w'))
