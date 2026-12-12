# A08a — second correctness review

**Role:** independent mathematical checks by an agent, not peer review. **Verdict:** the flat-chart theorem and selected formal clauses stand. **Hold submission.** The unchanged draft has not discharged R14 or S08. In particular the proposed splitting citation needs a qualification missing from the first report. Human review by a QFT-on-curved-spacetime specialist is still required.

**Evidence (SHA-256).** [Draft at 09bb91e90f4167d3df0c4f1a0dae35d97789fbaa](https://github.com/benbromhead/alcubierre_metric/blob/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/flat-frw-rigidity.md) and local `flat-frw-rigidity.md` byte-identical: `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d`. First [agent report](flat-frw-rigidity.review.md) `9e686da355e126dc4ab36091fd94be7c0cdb0bf32aab1d761876039726aa204c`; [register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 40–74, 84, 161–168, 288–296, 397–407. The six-draft review is represented by the ledger, not independently authenticated. Later [synthesis](frw-classification.md) `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc` §§2–5 is comparison evidence, **not** a revision of A08a.

## 1. Correctness and R14

| Notation here | Meaning |
|---|---|
| $D,G,T^Q$ | residual $G-T^Q$, total Einstein source, prescribed stress, respectively |
| $A,B,N$ | mixed Ricci time and spatial eigenvalues; residual density plus pressure |
| $f,F$ | $1-\alpha R/3$, $f-2\beta H^2$ |
| $c_*$ | supremum over time of $\max(\|\alpha R\|,\|\beta A\|,\|\beta B\|)$ |
| $\ell,\theta,\sigma,m,Z$ | affine clock and quantities of (7)–(9); dots use cosmic time |

* **(1)–(6): pass.** Raising the time index changes $-A$ to $A$; the Schouten coefficient is unique by rank even at $\dot H=0$. For a null vector the Ricci-square piece gives $(B+A)R_{vv}$, hence $H^{(3)}_{vv}=-2H^2R_{vv}$. In $D$, the derivative term is **plus** $\alpha\nabla_v\nabla_v R/3$ (Hessian contraction). The attached computation starts at the metric, checks all 16 components, including zero flux, and proves the polynomial conservation identity without dividing by $H$. Positivity of $a$ and availability of a nonzero null vector at every point make NEC equivalent to $N\ge0$.
* **(7)–(10): pass.** $a\,dt/ds=q\ne0$ implies $\ell(t(s))=qs+\mathrm{const}$, both signs giving surjectivity. The quotient derivative has $+m\sigma\theta$, not its negative. At $9/11$, $f\ge8/11$, $|m|\le1$ give $Q\ge(\sigma^2+\theta^2)/2$ and $Z^2\le10(\sigma^2+\theta^2)$. In (10) the three coefficients on expansion are $25/36,-(22+7m)/18,(28+8m-11m^2)/36$. For $0\le m<2/3$ strict positivity of the remainder is only needed pointwise. The reciprocal argument works on the sign-preserving half-line, reaching a contradiction at distance $1/(\delta|Z_0|)$. Equality then forces $\theta=0$. No integrability, endpoint limits, or uniform lower bound on $F$ in test 2 are required.
* **R14a open, minor:** replace “complete ray” (§4 and analogous wording in §5) by “two-sided complete affine null geodesic.” The expanding de Sitter patch itself has future-complete rays. Its exclusion is by past affine length, not curvature.
* **R14b open in draft, verified analytically:** $|\beta B|\le c$ gives $\dot H\le3(b^2-H^2)$, $b^2=c/(3|\beta|)$ for $\beta\ne0$. Above $b$ reverse time; below $-b$ negate $H$. The resulting $y>b$ grows at least as $3(y^2-b^2)$, impossible since $\int_{y_0}^\infty dy/[3(y^2-b^2)]<\infty$, including $b=0$. Thus $3|\beta|H^2\le c$, also trivial for $\beta=0$. Hence $F\ge1-c\ge2/11$ at the stated cutoff. For $\beta\ge0$ test 1 then implies test 2. This uses the entire cosmic axis, not null completeness.
* **R14c open; new request M1:** qualify the recommended [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2) comparison. For $\beta=0$, $f>0$, $\psi=-\log f$, (1.1) gives $\mathrm{Ric}^{5}_{\psi}(k,k)=R_{kk}-f''/f=N/(a^2 f)$. All null geodesics have the same affine range up to linear change; full Euclidean slices give straight achronal lines in the conformal slab. **But** Theorem 1.6(i), p. 4, appears to waive weighted completeness for finite $5>4$, while the next paragraph discusses removing it as a possible extension and the §5 proof (p. 20) uses it to complete the conformally rescaled metric. Definition 1.3 and (4.7) require divergence of $\int f\,d\ell$ at both ends here. This follows under test 1, not immediately from pointwise $f>0$ in test 2. Cite the comparison with that extra condition or resolve the textual discrepancy; do not rely unconditionally on that proof. A08a’s independent proof does not depend on it. With both coefficients present an extra $2\beta H^2R_{kk}/f$ remains.

## 2. S08 — scope and attempts at falsification

**S08a partial.** The title and abstract give flatness and the numerical tests. Lead with (2)'s whole flat chart, the overlap and the patch exclusion. For $a=e^{ht}$, $h>0$, $\alpha h^2=\beta h^2=1/20$, $\ell=(e^{ht}-1)/h$, $c_*=3/5$, $F=7/10$. It embeds in the de Sitter hyperboloid: in ambient null coordinates $-dU\,dV+d\mathbf X^2$, put $U=a/h$, $\mathbf X=a\mathbf x$, $V=(|\mathbf X|^2-h^{-2})/U$. This covers only $U>0$. The full hyperboloid has $a_{\rm closed}=h^{-1}\cosh(ht)$ on the unit sphere and the same constant-curvature tensors; affine null geodesics are ambient straight null lines tangent to it. Conformal duration $\pi$ gives achronality by the spherical distance test. It is **not** an example of (2). Minkowski and full de Sitter are geodesically complete (the latter's ambient geodesic equation is linear with constant coefficient fixed by squared speed), precluding a proper connected smooth isometric extension by the local normal-neighborhood argument. No such maximality is assumed for general charts.

**S08b partial; new request M2:** keep three levels distinct. Only $9/11$ has the cited formal guarantee. By R14b, $|m|\le4c/(9-3c)$ for $c<3$, proving the proposed $9/7$ inclusive by the same estimate. The following stronger **hand bounds for review**, not receipts or a sharp threshold, narrow the optimization problem:

1. Set $V_1=Z/f$. Equation (9) gives $V_1'=-N/(a^2f^2)-(Q+\sigma Z)/f$, where
   $$Q+\sigma Z=2\left(\sigma+\tfrac{1-m}{2}\theta\right)^2+\tfrac{3-m^2}{2}\theta^2.$$
   For $c<9\sqrt3/(4+3\sqrt3)$, $|m|$ lies in a compact subinterval of $(-\sqrt3,\sqrt3)$. The form is uniformly positive definite, $Z^2\le C(\sigma^2+\theta^2)$, and $f\ge1-c/3>0$. Hence $V_1'\le-\delta V_1^2$ with uniform $\delta>0$, proving rigidity as before. No claim at this new endpoint.
2. For $a=\cosh^p(ht)$, $h,p>0$, put $u=\tanh(ht)$, $l=\alpha h^2$, $b_1=\beta h^2$. Directly
   $$N/(2\dot H)=-1+l(6p-2)+[2b_1p^2+l(6-12p)]u^2.$$
   At $p=2/3,l=1/2,b_1=9/8$, $N=0$, $D=-(2h^2/3)g$, $F=(3-11u^2)/9$ (infimum $-8/9$, not attained). The three signed products in (4) are $2+2u^2/3$, $9/4-3u^2/4$, $3(1+u^2)/4$. Thus **$c_*=8/3$**. Both affine ends are infinite since $a\ge1$; conformal straight null lines are achronal and $-2\int\dot H\,dt/a$ is finite and negative. This beats the first report's $c_*=3$ obstruction, not the theorem. It minimizes $c_*$ **within this family**: for $p>1/3$ the center sign implies $l\ge1/(6p-2)$ and $c_*\ge12p^2/(6p-2)\ge8/3$; equality at $p=1/3$ is impossible. Below $1/3$, $l<0$ and the limiting sign requires $2b_1p^2\ge1+(6p-4)l>1$, hence $3b_1p>9/2$. Global sharpness remains open. The first report's $p=1/2,l=1,b_1=0$ still usefully disproves replacing $F>0$ by $F\ge0$; its $p=1,l=1/2,b_1=1$ gives $N=2h^2(1-u^2)^2$ and total integral $-\pi h$.

**S08c open in draft.** [A09b](frw-classification.md) §2 I requires $\alpha>0$ and signs only where $Y=\dot H-k/a^2>0$. For flat slices it covers either $\beta$ sign with $F>0$; nonincreasing $H$ plus both affine ends forces $H=0$. For $\alpha=0$ use $N=-2F\dot H$. For $\alpha<0,\beta<0$ do not infer unrestricted positive-$F$ rigidity: §2 II needs global $N\ge0$ and $\beta+9\alpha\le0$ for monotonicity, and constancy for its equality case. Nor do the separate tail signs and $f>0$ of the effective root's clause 8 follow from $F>0$. [A07d](closed-frw-rigidity.md) §§1–2 instead needs the closed strip, $\alpha\le0$, residual NEC, both boundary limits zero and $(2\beta+4\alpha)\Xi<3$; a cosine there need not be static. No general closed threshold follows.

**S08d open in draft.** [A02](small-curvature.md) §§3–7 drops FRW homogeneity and uses a cut extendible domain; the complete sheet is not all rays. [A03](positive-coupling.md) uses positive spatial curvature, $\alpha<0$, $10\le\beta/|\alpha|\le28$ with residual WEC. Its full-sphere comparison in A09b §4 still fails the closed calibration bound by (7), not the flat theorem. These comparisons refer to A02 `07679616`, A03 `385fd920`, A07d `4e1524e1` (SHA-256 prefixes), not fresh formal audits of those projects.

## 3. R1 and S12 — formal boundary

Read-only `proof_status` records; reconstructed numbered files with LF terminators. The two `Challenge.lean` → `src/Main.lean` pairs in recorded order are:

| Project | Challenge SHA-256 | Main SHA-256 | Attempts then receipts |
|---|---|---|---|
| `anec-effective-coupling` | `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590` | `c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc` | 67–69 failed, 70 proved; plain 57, paranoid 58, 60 |
| `anec-small-curvature` | `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab` | `f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec` | 101,104,109,112,116,119 failed, 122 proved; plain 79, paranoid 91 |

Both integrity flags intact; all five `accepted`, exit 0, with these exact hash pairs. Root axiom lists: `propext`, `Classical.choice`, `Quot.sound`. Source statements match after stripping comments and whitespace. Shared definitions lines 19–64, 77–78, 103–134, 158–221 use the displayed signs, all components, conserved tensors, nonzero tangent, whole real affine line and a conformal pullback (no surjectivity requirement). Not `Trad`. Effective lines 230–254, 277–285 and small lines 230–243, 291–305 match the tests and quantifiers. `MC` requires achronality and integrability and gives nonnegativity; rigidity needs neither. Equality follows in prose from vanishing tensors. Main effective lines 871–943 and small 894–970, 1019 ff. use the corresponding cosmic weights $11a/36,a/20$. Neither the new bounds nor all of §4 are these clauses.

**R1 open — internal-only, not publicly replayable from supplied materials.** Public draft and [repository](https://github.com/benbromhead/alcubierre_metric) accessible; no linked exact proof bundle, resolved dependency tree, comparator configuration, complete revision history or replay instructions. Both local toolchains `leanprover/lean4:v4.35.0`; both `lakefile.toml` request Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Receipts 57/58/60/79 explicitly warn of an out-of-date Mathlib manifest; 91's tail cannot establish resolution. `proof_status` denies `lake-manifest.json` and `comparator.json`. Archive the actual resolution and configuration with the sources, failed/accepted chronology and clean replay. No proof job run here.

**S12a partial:** this is only the correctness side; pair with an independent physical report and calculation on this digest. **S12b partial:** runnable metric check below; full provenance remains R1. **S12c / R8 open:** dispositions here are not author revisions or specialist clearance.

## 4. Other requests and sources

* **R2 / S10b open.** Keep the abstract's numerical scope. With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, absorb $8\pi G_N$ into stress. Matching $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$ to [1, (3.2)–(3.9), pp. 9–11] gives $(\alpha,\beta)=\ell_P^2(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)/(360\pi)+(\Delta\alpha,0)$ for real scalars, Majorana fermions and vectors. [2, (2.3)–(2.11)] counts Dirac pairs and gives $+12$ instead of $-18$ for the vector in another scheme; the finite $R^2$ shift changes $\alpha$. For the patch, $n$ scalars alone with zero shift give $h^2\ell_P^2=18\pi/n$, not small for one. The new family point would require $h^2\ell_P^2=405\pi/n$ for those scalars and $\Delta\alpha=-5/(8h^2)$. Trace matching supplies no state.
* **R3/R4/R6 not direct A08a obligations.** Require a named derivative test, e.g. comoving $|\gamma|^{j/2}\|\partial_t^j X\|_\infty/\|X\|_\infty$ for $X=R,A,B,\dot H$, $\gamma=\alpha,\beta$, $j=1,2$, identically zero profiles assigned zero. Static and patch examples pass any positive derivative cutoff as well as the amplitude test, but only the former is complete in (2). For the three bounce checks above the $\dot H$ second ratio is $2|l|\ge1$, and each already fails $9/11$. No additional dynamical flat example can satisfy both tests plus the premises. A02 §7's transverse ratio tends to one; no general derivative exclusion follows. See S08a,d for domain distinctions.
* **R5 open:** replace “classical” by “residual” absent a realization. In order NEC/WEC/DEC/SEC, all three tensors are YYYY for the static case and YYYN for the patch and its continuation ($G,D,T^Q$ are $-h^2 g$ times $3,57/20,3/20$). For each of the three bounce checks $G,T^Q$ are NNNN since $\dot H>0$ and $N\ge0$. $D$ is YYYN for $p=1/2,2/3$; for $p=1$, $\rho=3h^2(1-u^2)^2/2$, $p_{\rm fluid}=\rho/3$, hence YYYY. These are global conditions, not sampled signs.
* **R7 / S10a partial:** prefer A09b's common reduction and hypothesis table over separate submissions. Use a single notation table, distinguish scalar and tensor results, and number sources consistently. **S10c / R9 pass in scope:** P05 is separate; this is a conditional mathematical theorem, neither a warp-drive result nor a replay package.
* **S11a open:** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [Anderson](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) PDFs returned 401; [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) metadata only, publisher text unavailable; [1981](http://jetpletters.ru/ps/1520/article_23236.pdf) scan unreadable here. Unchecked, not supported by abstracts. The quoted coefficient algebraically maps to (5) **if** the quoted signs hold, since $R-2A=6H^2$.
* **S11b partial:** [Simon](https://doi.org/10.1103/PhysRevD.41.3720) unchecked (APS unavailable, author copies redirect blocked). [3, §3, (3.4)–(3.11)] has opposite $H^{(3)}_{tt}$ sign, radiation and perturbative order reduction through first order, including a nonzero-$\dot a$ step; (1) keeps the derivatives. [4, (6)–(9)] gives the Jordan-frame projection with $f_{\rm action}'=f$ at $\beta=0$ but imposes a separate derivative sign in (8). [2, (2.17)–(2.28)] continues a four-sphere to closed de Sitter, not a complete expanding flat patch.

**Other §5 checks.** [5, theorem (4)] includes bounded curvature; [6, (2.1)–(2.6), (3.2), Theorem 1] treats complete slices and the independent-endpoint lower limit for **total** stress. [7, §VI, Theorem 1 following (47)] uses both affine ends and a transverse direction at every time. [8, §5 (24)–(27)] uses horizon area expansion $2\theta$ and $e^\rho=f>0$, not the mixed cubic. [9, (2), (7), (11)–(18) and text after (18)] uses a spatial warp and removes the derivative ambiguity; no claim here about correcting (15). [10, after (14)] discusses the finite local term; [11, Condition 1, pp. 2–3] concerns self-consistent total stress, not this prescribed law. No priority inference.

[1] [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786) · [2] [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232) · [3] [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002) · [4] [Santos et al.](https://arxiv.org/pdf/0708.0411) · [5] [Burwig–Easson](https://arxiv.org/pdf/2510.13971) · [6] [Burwig–Easson, affine](https://arxiv.org/pdf/2605.18965v2) · [7] [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4) · [8] [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020) · [9] [Nakayama](https://arxiv.org/pdf/1211.4628) · [10] [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554) · [11] [Graham–Olum](https://arxiv.org/pdf/0705.3193).

## 5. Attached independent calculation

Run the block with `python3 -` on standard input, assertions enabled. Executed in isolated Python eval, standard library only. Exact Laurent arithmetic assumes a smooth positive homogeneous scale factor, $\dot a=aH$, commuting scalar jets, constant coefficients. In the final interpolation $h=1$; after cancellation the three tested expressions have degree at most four in $u$, so five distinct nodes suffice, not sampled extrema. This is not a Lean certificate.

```python
from fractions import Fraction as F
from itertools import product
# Laurent monomials a^i H^j (H')^k (H'')^l (H''')^m alpha^r beta^s
zero=(0,)*7
class P(dict):
    def __add__(x,y):
        z=P(x)
        for k,v in poly(y).items():
            z[k]=z.get(k,0)+v
            if not z[k]: del z[k]
        return z
    __radd__=__add__
    def __mul__(x,y):
        z=P()
        for i,a in x.items():
            for j,b in poly(y).items(): z+=P({tuple(map(sum,zip(i,j))):a*b})
        return z
    __rmul__=__mul__
    def __neg__(x): return x*(-1)
    def __sub__(x,y): return x+-y
    def __rsub__(x,y): return -x+y
    def __pow__(x,n): return x*x**(n-1) if n else poly(1)
def poly(x): return x if isinstance(x,P) else P({zero:x}) if x else P()
def unit(j,n=1): return P({tuple(n*(i==j) for i in range(7)):1})
a,H,J,K,T,L,M=map(unit,range(7))
def d(x):
    out=P()
    for m,c in poly(x).items():
        assert m[4]==0
        out+=P({m:c})*(m[0]*H+sum(m[j]*unit(j,-1)*unit(j+1) for j in range(1,4)))
    return out
I=range(4)
g=[poly(-1)]+[a*a]*3; inv=[poly(-1)]+[unit(0,-2)]*3
def pd(i,x): return d(x) if i==0 else P()
def G(i,j): return g[i] if i==j else P()
def C(i,j,k): return F(1,2)*inv[i]*(pd(j,G(i,k))+pd(k,G(i,j))-pd(i,G(j,k)))
r={(i,j):sum(pd(k,C(k,i,j))-pd(j,C(k,i,k))+sum(C(k,k,h)*C(h,i,j)-C(k,j,h)*C(h,i,k) for h in I) for k in I) for i,j in product(I,repeat=2)}
R=sum(inv[i]*r[i,i] for i in I)
rr=sum(inv[i]*inv[j]*r[i,j]**2 for i,j in r)
D={(i,j):pd(i,pd(j,R))-C(0,i,j)*d(R) for i,j in r}
box=sum(inv[i]*D[i,i] for i in I)
U=J+2*H**2; f=1-2*L*U; B=f-2*M*H**2
rho=3*H**2-3*M*H**4+L*(3*U*J-6*H*d(U))
N=-2*J*B-d(d(f))+H*d(f)
for i,j in r:
    A1=2*D[i,j]-2*R*r[i,j]+(F(1,2)*R**2-2*box)*G(i,j)
    A3=sum(inv[k]*r[i,k]*r[k,j] for k in I)-F(2,3)*R*r[i,j]+(F(1,4)*R**2-F(1,2)*rr)*G(i,j)
    S=r[i,j]-F(1,2)*R*G(i,j)+F(1,6)*L*A1+M*A3
    assert S==(rho if i==j==0 else G(i,j)*(N-rho))
assert R==6*U and not d(rho)+3*H*N
assert N==-2*J+4*M*H**2*J+L*(12*J**2+6*H*K+2*T)
W=d(f)+2*H*f-F(4,3)*M*H**3
assert d(W)==-N+3*H*d(f)
print('16 components, scalar, conservation, N and W: exact')
def ev(x,v):
    from math import prod
    return sum(c*prod(y**i for y,i in zip(v,k)) for k,c in x.items())
for u in map(F,[-2,-1,0,1,2]):
    h=F(2,3)*u; j=F(2,3)*(1-u*u)
    v=(1,h,j,-2*u*j,(6*u*u-2)*j,F(1,2),F(9,8))
    assert (ev(N,v),ev(rho,v),ev(B,v))==(0,F(2,3),F(1,3)-F(11,9)*u*u)
print('cosh^(2/3): N=0, rho=2/3, F=(3-11u^2)/9')
```

Observed:

```text
16 components, scalar, conservation, N and W: exact
cosh^(2/3): N=0, rho=2/3, F=(3-11u^2)/9
```
