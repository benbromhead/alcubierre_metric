# A07d · second agent review — mathematical correctness

**Verdict: scalar theorem sound; HOLD external submission.** The [draft](closed-frw-rigidity.md) is unchanged since the [first report](closed-frw-rigidity.review.md). No counterexample to its actual quantifiers. R16a–d remain open in this version. I found a useful extra sufficient amplitude test (R16e below), not a flaw in the calibration. Neither this report nor the local receipts replace human QFT-on-curved-spacetime review.

## Revision and evidence

| Inspected item | SHA-256 |
|---|---|
| Draft, 8,555 bytes | `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7` |
| First report | `ea1aff1f01c0790e439e6f6831b90be22cfaf52f9eefa7f037eb5a3ca9df0021` |
| [Discovery ledger](../../DISCOVERIES.md), snapshot (requests lines 46–89; A07d 282–296) | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| [Synthesis](frw-classification.md), §§1, 3–5 for comparison | `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc` |
| `Challenge.lean` | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` |
| `src/Main.lean` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |

**R1 — open; internal-only, not publicly replayable from the supplied record.** Read-only `proof_status`, `anec-m2-gh-6`: stripping line labels and restoring one final LF reproduces both hashes above and both receipt pairs. Intact challenge; 2026-12-12 UTC project creation 05:51:29 → attempt 184 proved 05:51:53 (zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → 146 plain accepted 05:53:17 → 148 paranoid accepted 05:57:32, both exit 0. No new checker run. `leanprover/lean4:v4.35.0`; `lakefile.toml` 9–12 declares Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, not proof of resolution. `proof_status` refused `lake-manifest.json` and `comparator.json`. The [earlier tree](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers) lacks A07d; [6d93a11](https://github.com/benbromhead/alcubierre_metric/tree/6d93a11/research/papers) lists draft and first report together, not separately ordered revisions. No [release](https://github.com/benbromhead/alcubierre_metric/releases) or linked proof bundle established. Publish challenge first, solution and supporting sources, resolved dependency/checker pins, toolchain, comparator config, logs and replay instructions with ordered revision history.

The definitions through line 33 and root signatures (Challenge 49–72, Main 236–259) agree verbatim. `Yc,Xc,rc,Nc,Bc` match the draft, including `deriv rc`, the signs and both one-sided filters. Main 260–280 assembles three independent conjuncts. Only the first uses the interval, interior jets through differentiability of $j$, signs, strict bound and two limits. Neither $v>0$ nor endpoint values are premises. The other two give the cosine identities (only $B$ needs nonzero cosine) and automatic bound for $C\le0$. Challenge comment 45's short-height exclusion needs the extra interior-end zero limit; the proposition and draft correctly supply it. No tensor, extension, ANEC or non-strict theorem was verified.

## Proof attacks and dispositions

**R16a — open.** Draft line 105 still lists “Independent audit” alongside the receipts. Label 1111/1180 internal board references, not comparator IDs or human review. The description mentions 1111; the ledger reports locating 1180. I did not authenticate the posts.

**Scalar proof, lines 45–81 — passes.** $Q'-XY=-W^2\Xi/3$ (independent calculation below). Compact-subinterval MVT suffices even without continuous $j'$. The limits squeeze monotone $B$ to zero. Strictness kills $W$, then $W'=z+v+TW$ kills $Y$ without dividing by $v$ or $\alpha$. The quotient by positive cosine is constant. At a pole $v=O(d)$ follows from bounded $H$ and zero limit, so $vT=O(1)$; $r=v(\dot Y+4HY)$ and every grouped term of $B$ tend to zero under line 93's bounds. Conversely a positive cosine restricted to $(-\pi/2,0)$ has both $B$ limits zero but $v\to h$ on the right. Even one zero profile limit at a pole does not suffice.

**Minor sharpness point — retain as analytical only.** With the weak bound the same squeeze holds. On any open patch with $W\ne0$, $C\Xi=3$ and $\alpha r=0$ (if $\alpha<0$, $Y$ vanishes throughout). Shrink to $vT\ne0$, possible since $v$ cannot vanish identically there. Factoring $B/(2vW)$ gives $C(u^2-uvT+v^2T^2+3v^2)=3$. Subtraction forces $u/v=2T+3/T$, so $v=K\sin^3\eta/\cos^2\eta$, $K\ne0$. Then $\Xi=3K^2T^4(T^2+3)$ cannot be constant. This confirms the first report's argument, not optimality of the strict bound. Dropping the bound entirely does fail: $v=1,\alpha=0,\beta=3/8$ on $(-\pi/4,\pi/4)$ gives $N=1/2$, $B=T(1-T^2)/2$, $W=T$.

**R16e — new, optional analytical bridge to the joint-scale question.** Keep line 43's pointwise distinction but add: if $v\to0$ at **both** ends and $M^2=\sup_I X<\infty$, then $\Xi\le6M^2$ (sharp for cosine). Indeed for $m>M$, $|(\arcsin(v/m))'|\le1$. Use the right endpoint for $\eta\ge0$ and left otherwise: $|v|\le m\cos\eta$. Let $m\downarrow M$. Both $|vT|$ and $|u|$ are at most $\sqrt{M^2-v^2}$; substitution proves the bound. Thus $C>0$, $CM^2<1/2$ suffices, not an equivalence. For example if $\alpha\le0$, $\beta>0$ and every mixed Ricci eigenvalue satisfies $|\beta\lambda|\le c<3/8$, then $2X=\lambda_s-\lambda_t/3$ gives $C\Xi\le8c<3$. This does not discharge either $B$ limit or imply a general cutoff.

**R16b — open.** Add [1, Eq. (2), Cor. 1 and following paragraph](https://arxiv.org/pdf/gr-qc/0007021v2#page=11): null completeness, geometric null convergence, null genericity and global hyperbolicity with compact Cauchy surface imply eventual visibility of a whole Cauchy surface. De Sitter fails genericity. [2, §5.2, Fig. 6](https://arxiv.org/pdf/hep-th/0202094v3#page=16) compares spherical height to width (equal for de Sitter; taller in the generic setting). Residual NEC alone is not their focusing premise.

**R16c — open.** On the full unit sphere every interior null segment has conformal length $\Delta\eta<\pi$, equal to great-circle distance. Timelike paths must cover strictly less distance: the strip already imposes achronality. Affine length instead uses $\int a^2d\eta=h^{-2}\tan\eta+\mathrm{const}$ up to normalization. Interior cuts are incomplete and smoothly extend to the full cosine with unchanged signs. The full hyperboloid $Z\cdot Z=h^{-2}$ is geodesically complete: ambient geodesic acceleration is $-h^2(\dot Z\cdot\dot Z)Z$ with constant coefficient. No proper connected same-dimensional $C^2$ isometric extension: a short geodesic from inside to a boundary point in a convex normal neighborhood would contradict completeness and uniqueness. These are external geometric arguments, not deductions about arbitrary charts.

[3, Thm 4.1](https://arxiv.org/pdf/math/9909158v1#page=16) assumes null completeness, geometric convergence and a null line to obtain a smooth closed achronal totally geodesic null hypersurface. [4, Thms 1.2, 4.1, conditions A–D](https://arxiv.org/pdf/gr-qc/0703131v1#page=3) give an **open subset** of de Sitter containing a Cauchy surface under global hyperbolicity, asymptotic de Sitter ends, a connecting null line and positive-$\Lambda$ Einstein equations (4D vacuum, or restricted matter: DEC, trace sign near infinity, null saturation forcing vanishing, falloff (4.2)). Global identification needs more, e.g. maximal development in the vacuum case.

**R16d — open.** On the full strip $g=(\cos\eta/v)^2g_{\rm dS,unit}$. [5, Thms 1–2](https://arxiv.org/pdf/2106.09037v1#page=8) force constant bounded $C^2$ log-rescaling under geometric null convergence on the rescaled metric and connected complete zero-null-curvature background; Thm 2 also addresses null incompleteness. Neither bounded log nor that convergence assumption is the scalar premise.

## Model, limits and remaining requests

**R2, R5 — open.** Line 91 stipulates the null projection but does not specify a tensor or realize matter. Call it residual NEC. Use the synthesis §1 convention, signature $-+++$, $8\pi G_N$ absorbed; no extra state term. Suggested notation key:

| Symbol | Meaning |
|---|---|
| $G,D,T^Q$ | Einstein, residual $G-T^Q$, stipulated local tensor respectively |
| $p,q; P$ | interval endpoints; isotropic pressure (not $p$) |
| $\lambda_t,\lambda_s$ | mixed Ricci eigenvalues $3(X+Y),3X+Y$ |
| $f,F$ | $1-\alpha R/3$, $f-2\beta X$ |

With $T^Q=-\alpha H^{(1)}/6-\beta H^{(3)}$ as defined there, $\Gamma^t_{ij}=Hg_{ij}$, $\Gamma^i_{tj}=H\delta^i_j$ and unit-sphere Ricci $2\gamma$ give the eigenvalues above. For null $k^t=1$, put $K=\lambda_s-\lambda_t$. The two contractions are $2(\ddot R-H\dot R-RK)$ and $\lambda_s^2-\lambda_t^2-2RK/3$. Thus $D_{kk}=N$; arbitrary null normalization multiplies by $(k^t)^2$. A conserved radiation term $\rho_0/a^4$ in the model would shift $N$ by $-4\rho_0/(3a^4)$ without changing the trace.

On either positive cosine domain $X=h^2$, $Y=0$, $\min F=1-Ch^2>1/2$, $f=1-4\alpha h^2$. In the following table entries are density for a tensor $-\rho g$; **NEC always saturated, WEC and DEC iff $\rho\ge0$, SEC iff $\rho\le0$**.

| $G$ | $D$ | $T^Q$ |
|---|---|---|
| $3h^2$ | $3h^2(1-\beta h^2)$ | $3\beta h^4$ |

Individual model/residual WEC, DEC and SEC are unknown from the scalar alone. Zero or negative scalar profiles are not positive-scale witnesses. For the bound-dropping static test above, $(\rho,P)$ are $(3,-1),(15/8,-11/8),(9/8,3/8)$ respectively: all pass NEC/WEC/DEC; only $D$ fails SEC. Its complete static product extension preserves signs but loses achronality for long arcs. $F=1/4$, $\max|\beta\lambda|=3/4$; curvature derivatives vanish but this is not a small-amplitude example.

**R3–4, R6 — A02/A01 requests not closed here.** Analogous cut and extension tests above. In $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, matching **only** $\mathrm{tr}\,T^Q=\alpha\Box R-\beta E_4/2$ to [6, (3.1)–(3.9) and following paragraph](https://arxiv.org/pdf/0712.2786v3#page=10) gives $(\alpha-\Delta\alpha,\beta)=\ell_P^2(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)/(360\pi)$ for real conformal scalars, Majorana fermions and vectors. Finite $R^2$ shifts only $\alpha$. Without the shift a scalar alone lies outside $\alpha\le0$; one vector gives $\beta/|\alpha|=31/9$. At $h\ell_P=10^{-2}$ the latter gives $R\ell_P^2=0.0012$, $\max(|\alpha R|,|\beta\lambda|)<2\times10^{-5}$ and $F=1-52\times10^{-4}/(360\pi)$. Exact joint test: in a comoving orthonormal frame all covariant curvature derivatives vanish, so relative first/second derivatives on either coefficient length are zero (use the nonzero curvature norm, not individual zero components). Arbitrarily small amplitudes survive by reducing $h$; ANEC is zero, not negative. This is not evidence for a quantum state or validity of truncation.

**R7, R9, S10a–c.** Retain the calibration in the shared FRW synthesis (§§1, 3–4, Eq. 6), not a second classification or a P05 claim. R9 framing passes; results map/reduction partly supplied there. Still use one notation table and numbered references, state the strip, both limits, $\alpha\le0$, $C\Xi<3$ and automatic $\beta\le-2\alpha$ regime in the abstract. Distinguish model theorem from public proof method (R1); no general NEC-to-ANEC verdict.

**S11a–b — partial, open.** Other cited comparisons check out within scope: [7, (5.7)–(5.8), (5.13)–(5.19)](https://arxiv.org/pdf/2605.18965v2#page=8) treats total Einstein-source ANEC including closed cosh and quadratic examples; [8, §I assumptions and (2.13)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=13) uses flat slices, conformal vacuum, dark energy and its own effective $R^2$ coefficient; [9, (3), (27)–(30)](https://arxiv.org/pdf/0910.5925v2#page=4) separates the weighted state term from the anomaly. [10, (2.8)–(2.11), (2.15)–(2.19), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) uses Dirac counts, scheme-dependent $\Box R$, Euclidean regularity selecting no radiation, and continuation to closed cosh, not two $B$ limits. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1#page=14) reduces radiation/$\Lambda$ equations to first order in $\hbar$, dividing by $\dot a$ at (3.8); this unreduced proof never divides by $H$. At $\beta=0$ the Jordan metric Lagrangian $R-\alpha R^2/6$ yields the same residual null equation by [12, (6)–(9)](https://arxiv.org/pdf/0708.0411v2#page=3), translating conventions; their positive derivative and focusing tests are not residual NEC alone. **Unchecked:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757) and [Anderson](https://doi.org/10.1103/PhysRevD.28.271) APS full texts returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) 403; [Simon](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) scan unreadable. No overlap conclusion from abstracts.

**S12a–c, R8 — open.** This is only the independent correctness side. Require the separate physical-relevance report and calculation on the same digest, public chronology/replay and a human QFT-on-curved-spacetime specialist before submission.

## Attached independent calculation

Run `python3 -` with this block on stdin (standard library). Exact polynomial algebra from the above Ricci eigenvalues and Hessian, not a metric derivation by software or Lean certificate. Monomials use base-100 exponent digits (all degrees below 100); $w=j'$, $A=\alpha$, $b=\beta$. No derivative of $w$ is taken.

```python
from collections import defaultdict
class P(dict):
    def __add__(a,b):
        c=defaultdict(int,a)
        for i,n in b.items(): c[i]+=n
        return P((i,n) for i,n in c.items() if n)
    def __mul__(a,b):
        if isinstance(b,int): b=P({0:b})
        c=defaultdict(int)
        for i,n in a.items():
            for j,m in b.items(): c[i+j]+=n*m
        return P((i,n) for i,n in c.items() if n)
    __rmul__=__mul__
    def __sub__(a,b): return a+(-1)*b
E=[100**i for i in range(8)]
v,u,z,j,w,T,A,b=[P({i:1}) for i in E]
one=P({0:1})
def d(a):
    return sum((P({i-e:n*(i//e%100)})*y for i,n in a.items()
                for e,y in zip(E,[u,z,j,w,P(),one+T*T]) if i//e%100),P())
et=3*(u*u-v*z); es=3*u*u+2*v*v-v*z
R=et+3*es; K=es-et
D3=3*K+A*(v*d(v*d(R))+u*v*d(R)-R*K)+b*(3*(es*es-et*et)-2*R*K)
X=u*u+v*v; Y=(-1)*v*(z+v); C=2*b+4*A
r=v*v*d(Y)-4*v*u*Y
N=(-2)*(one-C*X-2*A*Y)*Y+2*A*d(r)
W=u+v*T; L=u-v*T; Xi=L*L+2*v*v*T*T+6*v*v
B3=6*A*r+6*v*W-2*C*(v*u*u*u+3*v*v*v*u+(T*T*T+3*T)*v*v*v*v)
print(len(D3),len(D3-3*N),len(d(B3)-3*N-2*(3*one-C*Xi)*W*W+12*A*Y*Y))
```

Observed in isolated Python eval: `12 0 0` — twelve terms in $3D_{kk}$, no surviving coefficients in either the projection discrepancy or three times the calibration discrepancy.
