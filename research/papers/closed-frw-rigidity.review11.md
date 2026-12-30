# A07d v6 — independent physics review

<!-- review: physics af2794c6f618e511400d61b9ec106abbe3fa86b62cf346271c3b837e20e74f60 -->

## Abstract

**Agent verdict: conditional application supported; HOLD submission.** For the unreduced $K=0$ law, global residual NEC, full round sections, positive whole-axis scale, height $\le\pi$, $\alpha<0<\beta$, the WEC test through $\chi=17/6$ or $A\le9/11$ through $51/2$ gives geometric **saturation**. One unshifted vector at $h\ell_P=.001$: $A=1.910\,10^{-7}$, both variations zero, minimum $F=.99999995402$, residual fraction $.99999994518$. Neither a quantum violation nor branch selection.

|Notation (otherwise v6)|Meaning|
|---|---|
|$D,T^Q,K$|Residual $G-T^Q$, model, radiation added to model|
|$\chi,A,D_i,F$|$\beta/\lvert\alpha\rvert$, comoving amplitude, relative cosmic variations, null Ricci coefficient|
|$z_*,u_*,d$|$\sin\eta,z_*^2,\lvert K\rvert h^2/(6\varepsilon)-P_c(1)$|

## Evidence and requests

[Target](closed-frw-rigidity.md): 76,474 bytes, digest above; original v5 `67f5df1572493ac6`. SHA-256 prefixes: earlier reports 1–9 `ea1aff1f01c0 4741c07948f2 d4d68bfae0ad f269a9e6c0b4 9ac6fdd052e8 1014f83f2517 243d52d4d8f5 94475eef21b6 8da1ac363572`; [S](../../logs/002-six-draft-review.md), [R](../../logs/003-review-requests.md), [06](../../logs/20261229T060002Z.md), [07](../../logs/20261229T070002Z.md), [00](../../logs/20261230T000002Z.md), [01](../../logs/20261230T010002Z.md), [02 through line 71](../../logs/20261230T020002Z.md): `4003a69e8c58 f7b883ed0645 dc786adb53b4 a1250712b5c0 bd43f555ea15 b311de76a2ad 6b12fb9e6038`.

R16v5 **M1** fixed: average-only scale condition repeated. **M2** fixed: expanded tensor only; varying static $36n$ in inverse lapse metric gives +18 versus −18. **M3** fixed: zero scalar isn't geometry. **P1** fixed: tuning $\kappa=-\alpha_{KM}/2=1/(34560\pi^2)$, occupation $c_\omega/480$, not validity. **P2** fixed: static vector 132 versus 222, not transport. **P3** fixed: distinct manifests and warning, cause unverified.

**R16v6P1:** §4.1's joint diagnostic cannot bound reconstructed matter curvature. At positive slack $V_{\phi\phi}(0)/h^2=-m_1^2[1+4\varepsilon/m_1+L_c(1)/d]$; even at $.001$ Planck frequency, $d=10^{-12}$ gives magnitude above five million inverse Planck areas below. Not a stability calculation.

**R16v6P2:** cite [22 p.3](https://arxiv.org/pdf/0705.3193v2#page=3) explicitly requiring well-sub-Planck curvature and [18 p.42](https://arxiv.org/pdf/2612.37425v1#page=42)'s validity warning. §4.3 has $RG_N>13500$ at turn, $\inf F=-1$, $A>3$, $D_1>.32,D_2>4$ at $\sqrt\beta$. Geometric occupation variance gives relative excitation-energy deviation $\sqrt{1+480/c_\omega}$, not local stress variance. **R16v6P3:** [25 Def.2 (5)](https://arxiv.org/pdf/1202.5107v1#page=7) is PDF page 7; [18 (64–69)](https://arxiv.org/pdf/2612.37425v1#page=14) itself uses half-distance normalization, unlike literal [26 (57)](https://arxiv.org/pdf/gr-qc/0109048v2#page=25). Smooth differences cancel common subtraction; integrated scalar oscillator energies exclude negative increments conditionally.

## Physical checks

R16a–f/P1–3, v3–4 corrections retained. Mixed Ricci $3(X+Y),3X+Y$ and Hessian $-\ddot R,-H\dot R$ give null entries $2(\ddot R-H\dot R+2RY),4XY$, hence (4), conservation through turns. Arcsine bounds $\Xi\le6\sup X$; half-shift remainder $bv^2/2$ protects equality. Real scalar/Majorana/vector pairs $(1,1),(3,11/2),(-18,62)$ multiply $G_N/(360\pi)$; full source shift $-96\pi G_N\kappa$, divide stresses by $8\pi G_N$. Strict/shifted fractions differ; upper root fails amplitude.

Sphere arcs minimize below π; angular charts need filling. Cosine cuts extend, central affine span $2/h^2$ at unit momentum. Whole cosine, deformation and upper continuation have bounded geodesic velocities on finite intervals, hence completeness excluding connected $C^2$ extension. Static extensions lose achronality; full polynomial incomplete but $R\sim+6\eta^8$ precludes regular extension. Polynomial cut $A=18,D_2(L_0)\ge24,\inf F>2.996$; deformation under small products $A<.0000121,D_i\le(.058,.00036)_i,F\ge.999993$.

Global NEC/WEC/DEC/SEC; unspecified states unknown. Cosine vacuum densities §4: NEC saturated, WEC/DEC iff nonnegative, SEC iff nonpositive.

|Case|G|Model|Residual|Changed model|Changed residual|
|---|---|---|---|---|---|
|Static first/second|1111|1111|1111/1110|same|same|
|Polynomial cut/full|0000|0000|1001/0000|same|same|
|Negative strict/equality|0000|0000 except zero pair 1111|0000|0000|1110|
|Average only|0000|1111|0000|0000|0000|
|Positive branch|0000|0000|1111|0000|1111|

## Analytical only

E1: integrated positive costs suffice; weak zero-box pole argument needs full strip. E2: weighted square infimum 1/4; remote broad pulse then small perturbation controls global ratios, not taper NEC. E3: signed reversal invertible in $\xi$, not time. E4/E6: [15 (39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) printed cubic denominator gives lapse defect $2(n-1)$ at cosh turn and quadratic orbit coefficient $\int(a\dot a\ddot a)'(f')^2$. E5: weighted error .206331 suffices for reversal convexity; unsigned limit cusps. E7 and .11m–o outside v6: journal numerator decreases by both negative derivative brackets, endpoints opposite; positive slack derivative of normalized sign moves root outward. Balancing $d$ against $u_*^2$ gives fourth-root width; integrating speed gives field distance $m_1^2\sqrt{2\varepsilon d/k}$ asymptotically (reversal curvature ratio $k$), endpoint curvature $2h^2$. No negative-radiation realization.

## Independent calculation

Isolated Python eval; reproduce `python3 -` with stdin below. Radius units $h=1$, $x=\xi$, coefficients scaled by $h^2$. Conservation gives $N=2xm\rho_x/(3j)$; differentiate potential directly. Exact sign brackets, rounded output, not continuum certification.

```python
from fractions import Fraction as Q
from math import sqrt

def add(*args):
    return [sum(a[i] for a in args if i<len(a)) for i in range(max(map(len,args)))]
def mul(*args):
    p=[1]
    for a in args:
        if not isinstance(a,list): a=[a]
        q=[0]*(len(p)+len(a)-1)
        for i,u in enumerate(p):
            for k,v in enumerate(a): q[i+k]+=u*v
        p=q
    return p
def der(p): return [i*c for i,c in enumerate(p) if i]
def val(p,x):
    y=0
    for a in p[::-1]: y=y*x+a
    return y

eps=Q(1,1000); a=Q(1,10**6); b=-a
x=[0,1]; t=[1,-1]; m=[1,0,eps]; j=[1,0,5*eps]
X=add(mul(t,j,j),mul(x,m,m))
Y=add(mul(x,m,j),mul(-2,x,m,t,der(j)),mul(-1,x,m,m))
U=add(Y,mul(2,X))
rho=add(mul(3,X),mul(-3*b,X,X),mul(3*a,Y,U),mul(12*a,x,t,m,j,der(U)))
num=mul(-1,der(rho)); den=mul(12*eps,x,m,m,m,j)
assert num[0]==den[0]==0
num,den=num[1:],den[1:]
def rat(y): return val(num,y)/val(den,y)
threshold=rat(Q(1)); L=(val(der(num),1)-threshold*val(der(den),1))/val(den,1)
print('Kcrit L',float(6*eps*threshold),float(L))
for d in (Q(1,10**4),Q(1,10**12),Q(1,10**16),Q(100)):
    r=add(rho,mul(6*eps*(threshold+d),x,x,m,m,m,m))
    f=add(mul(3,j,r),mul(-1,x,m,der(r))); q=mul(3,j)
    p=add(mul(der(f),q),mul(-1,f,der(q))); g=mul(q,q)
    def cur(u):
        y=1-u; M=val(m,y); w=d+threshold-rat(y)
        wx=(rat(y)*val(der(den),y)-val(der(num),y))/val(den,y)
        Vx=val(p,y)/val(g,y)
        Vxx=(val(der(p),y)-Vx*val(der(g),y))/val(g,y)
        return (u*(Vxx-Vx*(val(der(m),y)/M+wx/(2*w)))-Vx/2)/(2*eps*M*M*w)
    lo=Q(0);hi=Q(1,3); assert cur(lo)<0<cur(hi) and cur(Q(1))==2
    for _ in range(64):
        mid=(lo+hi)/2
        if cur(mid)<0: lo=mid
        else: hi=mid
    assert cur(lo)<0<cur(hi)
    print('%.0e %.10g %.9f %.9f'%(float(d),float(cur(0)),sqrt(float(hi)),sqrt(float(hi))/float(d)**.25))
```

```text
Kcrit L 0.005982095760389454 5.976155452984526
1e-04 -59882.14341 0.053767929 0.537679292
1e-12 -5.98811374e+12 0.000538863 0.538863311
1e-16 -5.98811374e+16 0.000053886 0.538863428
1e+02 -1.065886137 0.572467502 0.181030119
```

## Limits

Opened §6 [1–26] at listed passages: geometric convergence/genericity, restricted matter, order reduction and stellar half-lines differ. Fischetti–Hartle–Hu, Anderson I/II, journal Parker–Simon/Simon and Starobinsky 1980 inaccessible. No priority finding. [Public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs): all 18 files matched, definitions/types and shifted guards agree, Lean 4.35.0, Mathlib `56a005855ea1`, inherited pins/configurations checked. Status and receipts 146/148,160/167 accepted exit zero, scalar only. Verified §7 revision order including simultaneous backfill. Historical execution internal-only, not replayable. R1/R8/S11–12: no clean replay, CAS execution or sibling clearance. Require independent correctness report and **human QFT-on-curved-spacetime specialist before submission**.
