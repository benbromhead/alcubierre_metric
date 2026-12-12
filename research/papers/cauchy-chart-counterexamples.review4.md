# R20 · A07i / A07h.1 — physical relevance, cycle 2

**Independent agent verdict: minor revision; hold submission.** The false flat comparison is fixed. Both mathematical counterexamples survive this review; neither establishes a controlled semiclassical ANEC violation. The new vector conversion is correct but cites the wrong equations. Public replay and independent human QFT-on-curved-spacetime review remain required.

**Evidence.** [Draft](cauchy-chart-counterexamples.md) SHA-256 `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0` (matched). [First correctness report](cauchy-chart-counterexamples.review.md) `81fc5bf7e923`, [first physics report](cauchy-chart-counterexamples.review2.md) `072ca015155a`, both on `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4`; [register](../../DISCOVERIES.md) `ac2e90d0e4b8`, lines 43, 52–54, 64–66, 74–84. Short hashes here are SHA-256 prefixes. No same-cycle sibling report used.

## Requests on this revision

1. **R20v2P1 — minor, new.** §4 line 174: replace [1, (3.3)–(3.5)] for the vector weights with **[1, (3.4), (3.6)–(3.9), p. 11 for the counts]**. (3.3) is a traceless stress, (3.5) the Euler density. The $-18$ is in (3.8); explicitly set $N_{1/2}=2n_D$ there. No coefficient change.
2. **R20v2P2 — minor, new.** §5 line 180 reuses §1's test vector $V$ as the shifted wave coordinate; use $\tilde v$ there. In the companion table define $c$ as a common upper bound for $\lvert\alpha R\rvert$ and every $\lvert\beta\lambda_{\rm Ric}\rvert$, not just a number. Say explicitly that A02 already covers the wedge for **NEC**; A07i adds **WEC**. Prefix the board chronology in §6 with “reported”; internal status authenticates neither post order nor all audits.

| Original request | Disposition on the assigned digest |
|---|---|
| R20M1, R20P1 | **Corrected**, §5 line 184: $\beta\ge0$ and $F_{\rm flat}=f-2\beta H^2>0$ everywhere, or the $9/11$ amplitude ceiling. Both old counterexamples cross $F_{\rm flat}=0$ and fail the ceiling. Clarify $c$ per P2 above. |
| R20M2 | **Substantially corrected**, §§1,5: effective factors, escaped bars, local coordinates, eigenvalue, non-FRW argument. Remaining $V$ collision above. |
| R20M3, R20P3 | **Scales corrected**, abstract and §4: both numerical amplitudes, minimum slice radius, AdS scale versus unbounded frame, chart unit, scalar threshold, two vector schemes. Citation remains under R20v2P1. |
| R20M4 | **Corrected**, §3 line 144: larger NEC domain, explicit noncompact diamond, distinguished line unchanged. |
| R20P2 | **Corrected**, §§4–5: finite-width law, state constant, cutoff and scheme; $F$ is not a propagator test. Self-consistency and perturbative restrictions distinguished. |
| R20P4 | **Partial**: notation and formal anchors repaired, numbered references and abstract present; R20v2P2 remains. No series-wide template approval. |
| R20P5 | **Corrected**, §§2–3 lines 88, 144–146: complete sheet, sharp overlap sign and null-only full-slice comparison. |

## Physical stress tests

**Throat.** For mixed Ricci entries $a=-3b''/b$, $c_s=2(1-b'^2)/b^2-b''/b$, the mixed Hessian of $R=a+3c_s$ has entries $R'',KR'$. Thus $H^{(3)x}{}_x=3X^2$ and its normal-minus-slice difference is $-4XY$; the corresponding $H^{(1)}$ difference is $2(R''-KR')+4RY$. These give (3) with $D=G-AH^{(1)}/6+\beta H^{(3)}$. Both $G,Q$ fail NEC/WEC/DEC/SEC somewhere in **each** chart since $Q_{kk}\le G_{kk}<0$ somewhere. Throat $D$: NEC/WEC yes; SEC no ($E>p$ in the tail); DEC fails at least for $1\le r<167/128$ since $(\widehat E-\widehat p)(0)=4(r-1)-39/32$, otherwise not classified here. A canonical scalar can reproduce this residual on its attained field interval: $\psi'=\sqrt{E+p}$, $V_{\rm pot}=(E-p)/2$, and conservation gives $\psi''+3K\psi'=dV_{\rm pot}/d\psi$. This inverse construction supplies neither an independently specified global potential nor a state for $Q$.

**Lens.** In $(s,x,v,y)$, $M=\mathrm{Ric}^a{}_b=(UB_0''-3B_0'^2)I+2U(B_0''e_x\otimes dx-h''e_v\otimes ds)$. The null block squares to zero. Inserting $M^2$ in (1) yields (7), including $-4\beta h''B_0''$. Lens $D$: NEC yes, WEC/DEC no ($+3g/(2L^2)$ on the wave), SEC no since $T_0'/(1-T_0)^2\to\infty$ forces $N_x>2p_x$ near $x_*^-$. A single cosmological constant cannot cover the transition. Even a single minimally coupled canonical scalar with smooth potential would face a uniqueness obstruction: at fixed $s>3/2$ in a neighborhood spanning $x_*$, all tangential null contractions vanish, forcing the gradient to be purely transverse. In the flat tail it vanishes, so the scalar sits at a critical point. The regular static Klein–Gordon ODE with that value and zero derivative has only the constant continuation locally, contradicting $N_x>0$ immediately to the left. This is not a general matter no-go.

**Scales.** Divide curvature-normalized stresses by $8\pi G_{\rm N}$ for physical stress. From (1), $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$. With $\ell_P^2=G_{\rm N}$ and $c=\hbar=1$, [5] gives $(\alpha,\beta)/\ell_P^2=(n_0+6n_D+12n_1,n_0+11n_D+62n_1)/(360\pi)-(48\pi\alpha_0,0)$. The vector difference $30/(360\pi)$ is exactly $48\pi/(576\pi^2)$. For the stated scalar tuning $b(0)^2/\ell_P^2=n/(1280\pi)$, $\mu^{-2}/\ell_P^2=n/(2880\pi)$, $\lvert R(0)\rvert\ell_P^2=3840\pi/n$; below one is not well below one. At the center $A\lvert R''/R\rvert=32/3$, $\lvert\beta a\rvert=16r$. Differentiating $(Z-1+u)e^{-2w}/Z^2$ for $u=0,r$ gives decreasing functions, hence $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Both tend to one. On the wave $f=1,F=0$, $\lvert\beta\lambda_{\rm Ric}\rvert=3/2$, $\lvert R\rvert\ell_P^2=6\ell_P^2/\lvert\beta\rvert$; these counts cannot give negative $\beta$. For $e_0=U\partial_t$ and $W=2Uh''$, $e_0(e_0 W)/W=6U^2-2U/e$ at zero, unbounded as $x\to-\infty$ in chart units. This is a frame-component rate, not an invariant derivative norm. Neither example passes **any** derivative restriction conjoined to the specified $9/11$ amplitude cap. No sampled extrema or derivative-only no-go used.

**Extensions.** For the throat $d\lambda=b^2d\zeta$ on the selected line. Fixed-normal planar slice null rays instead have finite past length. On the full hyperboloid the chosen comoving origin has $T=\zeta$ at constant angle, excluding timelike shortcuts by $\lvert d\zeta\rvert<dT$. Bounded $T$ gives endpoints; complete product null projections and $b\ge b(0)$ give null completeness with unchanged signs, not a certified replacement chart. In the lens both caps clear $v=0$ for fixed $x<\log2$; $d\lambda=U^{-2}ds$ gives (9) independent of offset. Constant-$s,x,y$ rays reach caps in finite affine length. In the larger NEC domain the proposed diamond segments have squared separation $x_j^2-1<0$ and a missing limit. On the full background $h''(0)=-2/e$ makes (7) strictly negative on $\partial_s$ for every $x>\log2$; the sheet stays achronal, while $x=s,v=s/2$ loses affine length at $-\infty$. Neither a proper embedding into all Minkowski space nor inextendibility follows.

## Primary texts and comparison limits

Numbers follow the draft; these are overlap checks, not priority judgments.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=9), pp. 5, 7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same $\kappa=1$ slices, transverse conservation and quadratic pressure. Regularity at zero radius removes $p_0/b^4$, not required here. The p. 10 cutoff objection concerns their negative-$p_0$ bounce neglecting the anomaly; it is not a bound proved for this profile. Their SYM choice has $d=0$.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5): static areal-radius shape function, not (2).
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): the shift cancels both mixed and $c'^2$ terms, giving their profile $-2c''Y_0$ in four dimensions, without their nonminimal scalar equations.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), §III (28)–(32), (37)–(38), §V and [rendered equations](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28): $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ for one scalar, prescribed geometry, no self-consistency.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5), (2.7)–(2.15): flat RW conformal vacuum, $+3H^4=-H^{(3)}_{tt}$, stress-side $+\alpha_0H^{(1)}$. No state construction here.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and discussion: full ordinary plus induced stress, curvature well below Planck; the formal law alone is insufficient.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 after (2.9), (2.10)–(2.13): perturbative iteration and residual branch selection, not the diverging fixed-ratio curvature limit here.

Companion checks: [A08a](flat-frw-rigidity.md) `8ad66b1d39e2` lines 42–76; [A07d](closed-frw-rigidity.md) `4e1524e1be27` 26–43; [A09b](frw-classification.md) `0be3e7357931` 46–60, 99–116; [A01](anomaly-classification.md) `a0352f9f7324` 9–21, 82–89; [A02](small-curvature.md) `076796168de6` 56–69, 193–217; [A03](positive-coupling.md) `385fd92010dd` 55–75, 91–99; [A04](open-vacuum-bounce.md) `1e4a20e6f53e` 46–70. The table now respects the restricted hypotheses; A04 tunes $\Lambda$.

## Evidence and register

Read-only status, not a rebuild. De-numbered `Challenge.lean` plus final LF and exact submitted `src/Main.lean` strings independently hash to all four full §6 values. UTC 2026-12-12 creation → submission → plain comparator start/finish:

- `anec-m2gh-wedge`: `2387a736db02` → `4e6f1ddd360e`; 07:35:28 → 198 07:36:07 → 164 07:36:11–07:37:48.
- `anec-corner-nec-gh`: `14219635c5a5` → `9a5b4b525536`; 07:44:59 → 200 07:46:00 → 166 07:46:28–07:48:20.

Both accepted exit 0, `nanoda`, `lean-default`, `propext`, `Classical.choice`, `Quot.sound`. Common challenge 19–64, 103–134, 158–221 matches signs, global pullback, conserved residual and total, complete nonzero tangent, AC timelike exclusion and integrable **total** average. Wedge 226–237, 247–271 versus corner 242–269: causal WEC versus null NEC, both endpoint tests, no smallness. Main wedge 1149, 1387, 1724–25, 1828–41, 2050, 2265, 2352, 2451–59 confirms $E=\texttt{pO}(-\alpha,-\beta)$ and the edge; corner 1592, 1740, 1911–45, 2076, 2123, 2351–57, 2848, 3352, 3511–36, 3714–23, 3771–84, 3833, 3879, 3918–42 matches caps, axis, profile and (7). No field theory or extension certified.

- **R1 open.** Lean `v4.35.0`, declared Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; status denied both manifests and comparator configs. [Recursive public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/main?recursive=1) `3e1aca3b5e8885b5d2211e8be147d4d78d9e9954`, untruncated GitHub result, no Lean files; [no releases](https://github.com/benbromhead/alcubierre_metric/releases). Publish exact challenges first, solutions, resolved pins, configs, receipts, ordered revisions and instructions. **Internal only, not publicly replayable.**
- **R2** quantitative content checked; citation open. **R3** joint exclusion only. **R4** cut and extension checked; inextendible example or impossibility open. **R5** residual and all three tables' tensor columns checked. **R6** full de Sitter analogue only, not A01's spatial hemisphere. **R7** separate non-FRW reductions defensible; clarify overlap. **R8 open** human specialist required. **R9** no propulsion claim.
- **S10a** companion justified, notation pending; **b** scales and open WEC corner clear; **c** P05 separate, mathematical result only. **S11a** historical cosmology survey not relied on, unchecked; **b** Parker–Simon checked, standalone Simon, Jordan-frame and closed cosmology survey unchecked. **S12a** this role only, pair separately; **b** internal order and tensor checks here, public history open; **c** retain open items and human gate.

## Independent calculation

Executed in isolated Python; reproduce with `python3 -` and this block on stdin. Exact mixed-matrix (1), $H=\nabla^a\nabla_bR$. At the even center $\mu=1$, $w''=1$; output $r,A\lvert R''/R\rvert,F,\widehat E-\widehat p,\widehat E+\widehat p$. Then $L=1,U=2$ with illustrative jets $(B_0',B_0'',h'')$ for wave, static, overlap and tail-with-pulse; output $D_{ss},N_x,2p_x-N_x,-D^s{}_s$. The latter diagnostics are static tests only where the null block vanishes. Not profile extrema, global proofs or Lean certificates.

```python
from fractions import Fraction as q
def diag(t,x):
    return [[q(x if i==1 else t) if i==j else q(0) for j in range(4)] for i in range(4)]
def residual(M,H,a,b):
    I=range(4); tr=lambda X:sum(X[i][i] for i in I)
    R=tr(M); P=[[sum(M[i][k]*M[k][j] for k in I) for j in I] for i in I]
    m=1-(a+2*b)*R/3
    d=-R/2+a*(R*R/4-tr(H))/3+b*(R*R/4-tr(P)/2)
    return [[m*M[i][j]+b*P[i][j]+a*H[i][j]/3+d*(i==j) for j in I] for i in I]
z=q(3,2);R=-6*(z-1)/z**2; R2=R*(1/(z-1)-2-2/z)
for r in [1,q(167,128),2]:
    T=residual(diag(2/z**2-1/z,-3/z),diag(0,R2),-8,8*r)
    E,p=-T[0][0],T[1][1]
    print(r,abs(8*R2/R),1+8*R/3-16*r/z**2,(E-p)*z**4/8,(E+p)*z**4/8)
U=q(2)
for b1,b2,h2 in [(-1,0,-2),(q(-1,4),1,0),(q(-1,4),1,-2),(0,0,-2)]:
    m=U*b2-3*b1*b1;M=diag(m,m+2*U*b2);M[2][0]=-2*U*h2
    D=residual(M,diag(0,0),0,q(-1,2));p=D[1][1];N=p-D[3][3]
    print(-D[2][0]/U**2,N,2*p-N,-D[0][0])
```

Observed:

```text
1 32/3 -29/3 -39/32 339/32
167/128 32/3 -71/6 0 873/64
2 32/3 -151/9 89/32 659/32
0 0 3 -3/2
0 15/4 -867/256 1827/512
-47/8 15/4 -867/256 1827/512
-2 0 0 0
```
