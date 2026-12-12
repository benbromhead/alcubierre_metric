# R20 · A07i / A07h.1 — correctness review, cycle 1

**Agent verdict: revise; hold submission.** Both chart counterexamples withstand my checks. The companion table asserts a false flat-space rigidity result; an explicit counterexample is below. Neither internal acceptance nor this mathematical review supplies public replay or human specialist approval.

**Object:** [draft](cauchy-chart-counterexamples.md), SHA-256 `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` (matched before and after inspection). No earlier report for this draft. Independent correctness role only. [Discovery register](../../DISCOVERIES.md) snapshot `ac2e90d0e4b8948dded7e89f6575f851ca2fb44c76e79147dbe482878d6aa046`, attribution line 43, S10–12 lines 64–66, R1–9 lines 74–82. R20 is the assigned first-cycle identifier. The older A07h wave note (line 431) is not the later smooth chart proof.

## New requests

1. **R20M1 — substantive, open.** §5, line 177: replace $\beta\ge0,f>0$ by $\beta\ge0,F_{\rm flat}=f-2\beta H^2>0$ everywhere; state the alternative amplitude ceiling $9/11$. See [A08a](flat-frw-rigidity.md) `8ad66b1d39e2`, lines 55–75, (5)–(6), and [A09b](frw-classification.md) `0be3e7357931`, §3 table. This is not just notation. In the same units take the flat chart $a=\cosh t$, $\alpha=1/4,\ \beta=3/4$. With $H=\tanh t$, $Y=\dot H=1-H^2$, $\dot Y=-2HY$ and $\ddot Y=4H^2Y-2Y^2$, (6) gives
   $$N/Y=-2+4\beta H^2+\alpha(8Y-4H^2)=0,\qquad D=-3g/4.$$
   Indeed the residual density at zero is $3/4$ and $\dot\rho=-3HN$. Yet $f=Y/2>0$ at every finite time while $F_{\rm flat}=1/2-2H^2$ changes sign. The scale is nonconstant, $\lambda=\sinh t$ covers the affine axis and the straight conformal null line is achronal. Even its total integral is $-2\int\mathrm{sech}^3t\,dt=-\pi$ over the real line. This also specializes [A01](anomaly-classification.md) `a0352f9f7324`, §4 (14)–(15), $h=\mu=1$. It does not contradict either reviewed root.
2. **R20M2 — minor, open.** §5 line 180: “both coefficients positive” should be “both effective factors $f,F$ positive,” not the signed $\alpha,\beta$ of §1. [A03](positive-coupling.md) `385fd92010dd`, §2 (2) and Theorem 1, uses the restricted Schouten form and $\alpha<0$. In the same table escape the bars in $\beta/|\alpha|$ (use `\lvert\alpha\rvert`) to avoid splitting the Markdown cell. In §1 distinguish $v$ as null coordinate from a test vector, and $\lambda$ as affine parameter from the Ricci eigenvalue; add local definitions to the common key. Justify the title in one sentence: at the throat the simple Ricci eigendirection is spacelike; on the pulse the mixed Ricci tensor has a nonzero nilpotent part. Neither is the timelike-simple or scalar Ricci form of FRW.
3. **R20M3 — minor, open.** Abstract: include the actual coefficient-unit amplitudes $|\beta R^x{}_x|=16r$ at the throat and $|\beta\lambda_{\rm Ric}|=3/2$ on the pulse. State that $L$ fixes the scalar-curvature scale, not a uniform bound on frame components. §4: distinguish the coordinate support width from a uniform physical derivative length. The joint exclusion only needs the failed amplitude test; do not infer failure of every conceivable derivative-only test.
4. **R20M4 — clarification, open.** §3: distinguish crossing a cap from entering the forbidden overlap. For example the larger open set $\{x<\log2\}\cup\{|s|>1\}$ with unrestricted $v,y$ contains the whole lens, preserves residual NEC by (7), and extends the axis and its achronality. It is not globally hyperbolic: points $(s,v,x,y)=(0,0,x_j,0)$ with $0<x_j\uparrow\log2$ lie in the diamond from $(-1/2,-1,0,0)$ to $(1/2,1,0,0)$ by straight timelike segments, but have no interior limit. This is an analytic check, not a new certified chart. The full extension's NEC failure is genuine, not a proof that every enlargement fails.

## Checks of the two reductions and domains

- **Throat, (2)–(5).** Write $a_x=-3(X+Y)$, $a_s=-3X-Y$ for the eigenvalues. Then $R=a_x+3a_s$, $\Box R=R''+3KR'$, $\mathrm{tr}(\mathrm{Ric}^2)=a_x^2+3a_s^2$. The normal $H^{(3)}$ entry is $3X^2$ and its normal-minus-slice entry is $(a_x-a_s)(a_x+a_s-2R/3)=-4XY$. The corresponding $H^{(1)}$ difference is $2(R''-KR')+4RY$. With $D=G-AH^{(1)}/6+\beta H^{(3)}$ these give (3), including the sign of $E$, and $p'+3K(p+E)=0$ without dividing by $K$. For (4), $B(27/100)=3736/15625>0$, $B(7/25)=-21539/62500<0$; the tangent quadratic has discriminant $-3762767559/10^8$. The other shifted polynomial has constant $775729087186593/1600000000000000$ and seven positive higher coefficients (rational expansion). The $r-1$ slopes in both signs are positive. These are bounds, not a numerical minimization.
- **Geometry.** The affine rescaling is $b^2d\zeta=b\,dx$; the integrated speed bound forbids an absolutely continuous timelike competitor. Bounded $\tau$ on an end controls all three spatial variations. Fixed-$x$ planar null curves really are ambient geodesics because the normal acceleration is proportional to their slice norm. On the full hyperboloid product $e^\zeta n$ pulls back Minkowski to $e^{2\zeta}(d\zeta^2+g_{\rm dS})$, so the null images lie on straight lines and no spherical shortcut arises. The lower bound on $b$ and complete product projections suffice for null completeness there, not in the original chart. No maximality claim is certified.
- **Lens, (6)–(9).** In $(s,x,v,y)$ write $\mathrm{Ric}^a{}_b=(UB_0''-3B_0'^2)I+2U\eta^{-1}\mathrm{diag}(h'',B_0'',0,0)$. The $s$ block squares to zero; the $x$ square cancels the $B_0''{}^2$ null term, leaving exactly (7), including the overlap $-4\beta h''B_0''$. For the cap inequality put $t_c=2(s+2)$, $m=\sqrt{t_c^2+d^2}$, $a_c=m+t_c$. It suffices that $2t_c^2a_c\le m(2d+a_c)^2$: use $a_c\ge2t_c$ for $t_c\ge0$ and $a_c=d^2/(m-t_c)$ otherwise. Where $C_d$ can be negative, $d_s=0$. The two clearances have opposite monotonicities; the additional $s$ in $\tau$ makes the time differential strictly positive even for a generator tangent to a cap, with $dv>0$ handling $ds=0$. Cauchy–Schwarz gives finite transverse variation $\le\sqrt{2\Delta s\Delta v}$. The gap, inverse map, endpoint argument and $v=0$ axis check out. $d\lambda=U^{-2}ds$ gives the factor $2U$ in (9). At $x>x_*,s=0$ the extension gives $-4/(eU)$ on $\partial_s$. The axis remains complete and achronal; other lines need not. Neither open-image map is asserted proper.
- **Conditions and scales.** Both rows: a negative total null contraction somewhere and nonnegative residual there force failure of NEC, hence WEC/DEC/SEC, for both $G$ and $Q$. Throat $D$: NEC/WEC yes, SEC fails in the tail, DEC fails at least for $1\le r<167/128$ since $(\widehat E-\widehat p)(0)=4(r-1)-39/32$; not classified here beyond this. Lens $D$: NEC yes, WEC/DEC fail on the wave; static SEC fails since $2p_x-N_x<0$ near $x_*$ (the step derivative divided by its squared tail diverges). These are global failures, not necessarily failures on the chosen line. Differentiating $(Z-1)e^{-2w}/Z^2$ and its $r$ shift confirms $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$; the lens gives $1,0$. $A|R''/R|=32/3$ at the throat. The wave's $2Uh''$ contribution at zero is $-4U/e$, unbounded in the stated frame. Both fail the simultaneous test for **any** derivative restriction added to the specified $9/11$ amplitude bound.

## Internal evidence, not public replay

Read both `Challenge.lean` files and the submitted root sources via status, not a new proof run. Recomputed SHA-256 on de-numbered challenge text with final LF and the exact submitted module strings. All four match the corresponding plain receipt; both challenges intact. Times UTC 2026-12-12, in order project creation → accepted submission record → comparator start → finish (seconds truncated).

| Project | Frozen challenge → `src/Main.lean` SHA-256 | Order |
|---|---|---|
| `anec-m2gh-wedge` | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d` → `4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` | 07:35:28 → 198 07:36:07 → 164 07:36:11 → 07:37:48 |
| `anec-corner-nec-gh` | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c` → `9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` | 07:44:59 → 200 07:46:00 → 166 07:46:28 → 07:48:20 |

Both `accepted`, exit 0, `nanoda` and `lean-default`; submissions list `propext`, `Classical.choice`, `Quot.sound`. `lean-toolchain` declares `leanprover/lean4:v4.35.0`; `lakefile.toml` lines 9–12 require Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Status denied `lake-manifest.json` and `comparator.json` for both. [Public research tree](https://github.com/benbromhead/alcubierre_metric/tree/main/research), [papers](https://github.com/benbromhead/alcubierre_metric/tree/main/research/papers) and [releases](https://github.com/benbromhead/alcubierre_metric/releases) supplied no exact bundle; recursive API query returned 403. No public ordered source/revision archive established. Board attribution is reported history, not an independently authenticated audit trail.

Common challenge lines 19–64, 103–134, 158–221 match the sign convention, everywhere smooth conserved residual and total, single smooth conformal representation, nonzero affine tangent, a.e. timelike exclusion, and integrable **total** contraction. Wedge 226–237, 247–271 quantify causal WEC, endpoint `A_gh` and the entire closed ratio edge. Corner 253–269 uses NEC only; `A_small` at 235–236 is unused. Wedge Main 1149, 1387, 1724–25, 1828–41, 2050, 2265, 2352–2459 maps $E$ to `pO (-α) (-β)` and $p$ to `rhoO (-α) (-β)`; corner Main 1592, 1740, 1911–2014, 2076, 2123, 2351–57, 2848, 3352–65, 3511–36, 3714–23, 3771–84, 3833–50, 3879, 3918–42 gives the stated pulse, antiderivative difference, caps, pullback and line. The roots negate `MC` for every indicated pair. No extension, general DEC, field realization, smallness or companion rigidity theorem follows from those receipts.

## Primary-text checks and dispositions

Numbering follows the draft. [1](https://arxiv.org/pdf/0712.2786#page=5) p. 5 (2.1)–(2.4) uses the same unit $\kappa=1$ slicing with a distributional wall in that calculation. [2](https://arxiv.org/pdf/2509.04049#page=3) pp. 3–4 (5) uses $1-b(r)/r$ in a static spherical metric. [3](https://arxiv.org/pdf/hep-th/0612068#page=5) p. 5 (16)–(20) has structural function $-2c''Y_0$ after the draft shift, but couples to a nonminimal scalar with cosmological term. [4](https://arxiv.org/pdf/0910.5925#page=7) §III (28)–(32), (37)–(38), §V and [equation rendering](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28) support $\bar H=-H^{(3)},\bar I=H^{(1)}$ and $(\gamma,-2\beta_{\rm UO})$ before gravity, not a self-consistent source. [5](https://arxiv.org/pdf/1607.01699#page=12) pp. 12–13 (2.5), (2.8)–(2.15) gives $+3H^4$, $+\alpha_0 H^{(1)}$ on the source side in flat RW, and the two $1/(2880\pi^2)$ count weights. Multiplication by $8\pi\ell_P^2$ gives the draft dictionary, including $-48\pi\alpha_0$ and positive $\beta$ for nonzero counts. For the scalar tuning $b(0)=\ell_P$ at $n=1280\pi$ by continuous interpolation; $|R(0)|\ell_P^2=3840\pi/n$. This is a scale comparison, not a state or species-validity argument.

- **R1 open:** publish exact statements first, solutions, resolved pins, comparator config, receipts, ordered changes and replay commands. **R2 partial:** §4 dictionary checked; R20M3. **R3 scoped:** joint exclusion checked, no derivative-only theorem. **R4 partial:** abstract and §3 cut/extension verified; R20M4, no inextendible replacement established. **R5 satisfied for stated scope:** §4 residual naming and three-tensor table, DEC unknowns retained. **R6 analogue checked:** full de Sitter slice comparison above; A01's separate round spatial hemisphere question is not this geometry. **R7 partial:** two distinct non-FRW reductions justify a separate companion; correct the map per R20M1–2. **R8 open:** human QFT-on-curved-spacetime specialist required before submission. **R9 satisfied:** no propulsion claim.
- **S10a** separate companion justified; notation/table issues above. **S10b** residual, coefficients, open WEC cell clear; abstract scales pending. **S10c** unrelated P05 stays separate; mathematical model results only. **S11a,b** wider historical cosmology, order-reduction and Jordan-frame survey unchecked here; not used to prove either chart or establish priority. **S12a** this correctness calculation only, separate same-digest physical review required. **S12b** tensor spot checks and internal chronology below/above, public revision chain open. **S12c** retain all open requests and human gate.

## Attached independent calculation

Ran in isolated Python, standard library only. Reproduce with `python3 check.py` after saving the block. Exact commuting Taylor jets through degree five at the origin; coordinates $(\tau,x,y,z)$ or $(s,x,v,y)$, derivatives in the last two zero. `A,B` in the code are $\alpha/6,\beta$. The arbitrary throat jet exercises (3) and its divergence, not the profile sign; three lens jets test overlap and the two separated cases, not global membership. Last jet is $a^2=\cosh^2 t$ at zero. These finite checks are **not** a proof or Lean certificate.

```python
from fractions import Fraction as Q
class J(dict):
    def __add__(a,b):
        c=J(a)
        for k,v in jet(b).items(): c[k]=c.get(k,0)+v
        return c
    __radd__=__add__
    def __neg__(a): return a*(-1)
    def __sub__(a,b): return a+-b
    def __rsub__(a,b): return b+-a
    def __mul__(a,b):
        c=J()
        for (i,j),u in a.items():
            for (k,l),v in jet(b).items():
                p=i+k,j+l
                if sum(p)<=5 and u*v: c[p]=c.get(p,0)+u*v
        return c
    __rmul__=__mul__
    def d(a,k):
        return J({(i-(k==0),j-(k==1)):v*(i,j)[k] for (i,j),v in a.items() if k<2 and (i,j)[k]})
    def val(a): return a.get((0,0),Q(0))
    def inv(a):
        c=1/a.val(); z=jet(1)
        for _ in range(5): z=1+(1-c*a)*z
        return c*z
def jet(a): return a if isinstance(a,J) else J({(0,0):Q(a)})
I=range(4); t=J({(1,0):Q(1)}); x=J({(0,1):Q(1)})
def mat(f): return [[jet(f(i,j)) for j in I] for i in I]
def residual(g,h,A,B):
    C=[mat(lambda i,j:sum(h[k][l]*(g[l][i].d(j)+g[l][j].d(i)-g[i][j].d(l)) for l in I)*Q(1,2)) for k in I]
    R=mat(lambda i,j:sum(C[k][i][j].d(k)-C[k][i][k].d(j)+sum(C[k][k][l]*C[l][i][j]-C[k][j][l]*C[l][i][k] for l in I) for k in I))
    tr=lambda M:sum(h[i][j]*M[i][j] for i in I for j in I)
    s=tr(R); H=mat(lambda i,j:s.d(i).d(j)-sum(C[k][i][j]*s.d(k) for k in I))
    T=mat(lambda i,j:sum(R[i][k]*h[k][l]*R[l][j] for k in I for l in I))
    z=-Q(1,2)*s+A*(-2*tr(H)+s*s*Q(1,2))+B*(Q(1,4)*s*s-Q(1,2)*tr(T))
    return mat(lambda i,j:z*g[i][j]+(1-2*(A+B*Q(1,3))*s)*R[i][j]+2*A*H[i][j]+B*T[i][j])
def diag(d,A,B):
    g=mat(lambda i,j:d[i] if i==j else 0)
    h=mat(lambda i,j:g[i][i].inv() if i==j else 0)
    return g,residual(g,h,A,B)
b=2+2*x-x*x+3*x*x*x+x*x*x*x; e=1+2*t+2*t*t+Q(4,3)*t*t*t+Q(2,3)*t*t*t*t+Q(4,15)*t*t*t*t*t
g,W=diag([-b*b,1,b*b*e,b*b*e],Q(-1,3),3)
p=W[1][1]; E=W[0][0]*(b*b).inv()
K=b.d(1)*b.inv(); u=(b*b).inv(); X=K*K-u; Y=K.d(1)+u
assert (p-3*X-9*X*X+6*(6*K*K*Y+2*K*Y.d(1)-Y*Y+2*u*Y)).val()==0
assert (p+E-Y*(-2-12*X-32*u)-4*Y.d(1).d(1)-12*K*Y.d(1)-24*Y*Y).val()==0
assert (p.d(1)+3*K*(p+E)).val()==0
print(p.val(),E.val())
eta=[[0,0,-1,0],[0,1,0,0],[-1,0,0,0],[0,0,0,1]]
for q,m,a in [(2,3,Q(-1,3)),(0,3,Q(-1,3)),(2,0,Q(-1,2))]:
    U=3+t+q*t*t+a*x+m*x*x; f=U*U
    L=residual(mat(lambda i,j:f.inv()*eta[i][j]),mat(lambda i,j:f*eta[i][j]),0,-2)
    N=2*(2-8*a*a)/3; d0=(3*a*a-6*a**4)/9-m*N
    assert all(L[i][j].val()==d0*eta[i][j]+m*N*(i==j==1)+(32*q*m+q*N)*(i==j==0) for i in I for j in I)
    print(L[0][0].val(),L[1][1].val(),L[3][3].val())
v=1+t*t+Q(1,3)*t*t*t*t
g,F=diag([-1,v,v,v],Q(1,24),Q(3,4))
assert all((4*F[i][j]+3*g[i][j]).val()==0 for i in I for j in I)
print(F[0][0].val(),F[1][1].val())
```

Observed output:

```text
-1089/16 2637/16
5224/27 7/243 -533/243
0 7/243 -533/243
0 1/24 1/24
3/4 -3/4
```
