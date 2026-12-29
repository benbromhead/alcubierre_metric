# R20 · Independent physical-relevance review · Cycle 7

<!-- review: physics e5a502844497a2cbeb02e4409139382be2be88827f7e2b1396e2f3d81600b5f2 -->

## Abstract and agent verdict

**Conditional local-law claims pass; HOLD submission.** I computed the marked SHA-256 on the [editor's v7](cauchy-chart-counterexamples.md), not the original checkout's v6. On the selected complete achronal lines it is the **effective total** that has a negative, absolutely convergent average. For $\alpha<0$, $r=\beta/|\alpha|\ge1$ the WEC throat has neck amplitudes $32/3,16r$; for $\alpha=0,\beta<0$ the restricted AdS wave has residual NEC only and pulse amplitude $3/2$; for $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$ the shifted wave has residual WEC and simple amplitude $3\beta/(4\alpha+2\beta)>9/11$. None passes either the $9/11$ ceiling or the $10^{-2}$ relative Hessian test. The new cuts and observer normalization withstand my checks; the split does **not** imply controlled semiclassical violation. This is one agent role, not peer review, replay or sign-off. I used no other v7 report.

Equation numbers and [1]–[10] follow v7. Additional local names are defined where used.

| Symbol | Meaning |
|---|---|
| $G,Q,D$ | Einstein tensor, prescribed term (1), residual $G-Q$ |
| $Q_{\rm vac}, Q_{\rm grav},\mathcal M$ | scalar vacuum, finite gravitational term on right, $G-Q_{\rm grav}$ of (17) |
| $R,k,\lambda,\mathcal I$ | scalar curvature, affine tangent, affine clock, corresponding integrated null contraction |
| $\alpha,\beta,B_*$ | signed squared-length coefficients and maximum absolute coefficient |
| $f,F,f_{\rm shift}$ | $1-\alpha R/3$, restricted Schouten multiplier, $1+(\beta-\alpha)R/3$ |
| $A,r,b,\mu,E,p$ | $-\alpha,\beta/A$, slice radius, $\sqrt{8/A}$, throat residual density and pressure |
| $s,v,\xi,y,m_y,h,U$ | wave null and transverse pairs, $dy/ds$, pulse, inverse conformal multiplier |
| $\chi,Z_D,b_D,z_h$ | $\xi+h,U^2,(4\alpha+2\beta)^{-1},\sinh^2\chi$ in (12) |
| $\ell_P, n_0,n_D,n_1,\alpha_0$ | Planck length, real scalar, Dirac and vector counts, coefficient of $R^2/2$ |

## 1. What the cut and the clock change

**R20v6P1, R20M4/P5, v4P3/a/b, R4, S02a — pass for these profiles (§§2–3.5).** In either wave $U$ has a positive floor. A finite flat affine interval cannot be made infinite by restriction. Nonconstant $\xi$ escapes toward $-\infty$ at finite physical cost even on the full space. On the lens bounded $v$ then forces fixed transverse coordinates, and the far cap limits force $v=0$. These complete lines are achronal even on the full conformal domain by strict timelike increase of $v$. The slope inequality makes both cap differences nondecreasing; bounded lens time controls their ratio and $s$, while $\sqrt{2\Delta s\Delta v}$ controls transverse increments. This gives interior endpoints, not a proper map into Minkowski space. Fixed-$s$ generators hit removable caps.

For §3.5, interpolation at common flat time preserves the convex unit speed ball. Admissible interpolation parameters are open by compactness of each path, closed since the one **intrinsic** compact diamond is closed in the ambient space. This requires an initial intrinsic route, not ambient causal convexity. The null rotation cancels both mixed and squared slope terms. At either midpoint the two legs each have squared interval $(\Delta\xi)^2-a_w\varepsilon_w$. Thus one retained changing-$s$ line forces every compact transverse interval at sufficiently late and early static times. Not every offset must survive as a complete line.

For two such lines a timelike bridge has strictly positive $\Delta v-(\Delta y)^2/(2\Delta s)$. The appended pieces spend exactly their own longitudinal increments on $y$, **even with different slopes**. A transverse detour through any fixed forbidden offset at zero costs only $O(1/a_w)$; distributing the surplus in $v$ restores the two endpoints. The intrinsic route now forces the forbidden point inside. Equation (11) there multiplies $-2/e$ by a strictly positive quantity, excluding residual NEC. Thus the achronal-union conclusion holds, with equality at $\xi=\log2$ excluded by openness. One line does not force overlap: crossing some caps preserves NEC but the larger union has a missing diamond limit ($\xi_j^2-1<0$). The full AdS continuation loses NEC; its finite past escape through the exact Poincaré tail has a local hyperboloid continuation only, not a guarantee about subsequent shortcuts.

The shifted full space is globally hyperbolic but all finite null escapes have $R\to-\infty$. The planar throat instead loses every line with nonzero conserved planar momentum: past product length is bounded by $e^{\tau_0}/|\mathbf P_\perp|$, hence the radius stays bounded. Both signs of comoving crossing survive. Full de Sitter slices restore all geodesics (bounded normal speed and fiber clock on finite intervals); the exterior conformal image makes all null lines achronal. Crossing integrals scale by $|p_\zeta|$, constant-normal ones vanish. Four independent signed null steps have invertible endpoint derivative at zero, so a connected equal-dimensional $C^2$ enlargement forces a first finite null exit. This excludes enlargement of the full throat and full shifted domain for different reasons, not of the three charts. R6's round spatial sphere is separate.

**R20v7P1 — optional observer interpretation, not a correction.** For (9), $dt/ds=(1+m_y^2)/2$ gives incident energy $U_{\rm in}(1+m_y^2)/2$ against $U_{\rm in}\partial_t$. Normalize at that event only: the integral divides by this energy **once**, so the ratio to zero tilt is $1/(1+m_y^2)$ in the full domain. On this clock $\hat\lambda$ the same observer *field* measures $\mathcal E(s)=U/U_{\rm in}$, returning to one after the pulse. In fact
$$
 \mathcal I_{\hat\lambda}[G]=-2\int (\partial_{\hat\lambda}\log\mathcal E)^2d\hat\lambda,
$$
since $d\hat\lambda=\mathcal E_{\rm in}U^{-2}ds$. Negative average need not imply a net frequency change between these observers. They need not be freely falling. This does not turn a variable weight into an affine normalization.

## 2. Sources, signs and applicability

**R2, R20E1, v2M1/P1, v3P1, S10b.** In units $\hbar=1$ and light speed one, $\ell_P^2=G_{\rm N}$; divide curvature stress by $8\pi G_{\rm N}$. Tracing (1) gives $\alpha\Box R-\beta E_4/2$ in conformal flatness. [5] gives $(\alpha,\beta)/\ell_P^2=(n_0+6n_D+12n_1,n_0+11n_D+62n_1)/(360\pi)-(48\pi\alpha_0,0)$. The positive Friedmann $3H^4$ is **minus** our $H^{(3)}_{tt}$. [1] counts two Majoranas per Dirac and uses $-18$ rather than $+12$ in the box weight: increase $\alpha_0$ by $n_1/(576\pi^2)$ to emulate, decrease to compensate. No negative $\beta$ results. Pure unshifted $+12$ vectors have ratio $31/6$, zero finite term, no identified Maxwell state.

For scalars $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. The exterior of the origin's light cone is causally convex (no return from its future, no entry to its past); the expanding planar null half-space and wave lens inherit convexity by monotonicity. Restrict the flat vacuum before the onto, orientation-compatible transport. Volume weight four minus field weight one gives test weight three, preserving positivity; [9] transports the commutator and Hadamard condition. This is not a stress theorem for arbitrary cuts. With zero flat input, [4] before projection has mixed weight $-4$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Localizing $\log\Omega$ preserves coincidence jets and local transported correlations. This supports (17) **in that prescription**, not from trace alone. $D$ remains a residual absent realization; $Q_{\rm grav}$ is not a field.

**R5, R20P2, v2P2.1, v3M3, v5P1/P2/P2.1, S10d.** Global NEC/WEC/DEC/SEC in order; N means failure somewhere, ? no physical assignment. Split columns only for (17).

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat, either | NNNN | NNNN | YY⋆N | NNNN | NNNN | YNNN |
| AdS lens or sign union | NNNN | NNNN | YNNN | ???? | ???? | ???? |
| AdS full | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| Shifted, either | NNNN | NNNN | YYNN | NNNN | NNNN | NNNN |

On the original charts $Q_{kk}\le G_{kk}<0$ somewhere; even SEC implies NEC by continuity. For type I with pressures $(p,-E,-E)$ under WEC, DEC needs $p\le E$, SEC the reverse. ⋆ iff $r\ge r_*$: the stationary numerator divided by $w^2$ increases strictly by its Taylor signs; the §4.1 enclosure $8.450481829<r_*<8.450481834$ is not a sampled maximum. The cubic density tail excludes SEC. Canonical reconstruction has an exponentially small endpoint field gap versus a $1/w$ second-derivative defect, hence $C^2$ but not $C^3$ continuation. Nonzero traceless compensation cannot retain DEC: positive extra pressure constant destroys tail NEC, negative preserves WEC but leaves pressure/density tending to three; SEC then requires and suffices that $2|p_c|/3\ge\sup b^4(E-p)$. The added term alone is YYNY for positive constant, NNNN for negative, YYYY at zero. No state existence follows.

AdS density is $-3/(2L^2)$ on the wave; $N_\xi>2p_\xi$ near the static join excludes SEC. Tangent null directions force a single canonical scalar to depend only on $\xi$ there; regular ODE uniqueness from flat critical data forbids the required departure. Shifted $Z_DN_D-2\rho_D$ changes from negative at zero argument to positive at infinity. Conservation and nonzero gradient give the inverse scalar equation, but the physical quartic is $-\pi G_{\rm N}/[2(\beta-3\alpha)]$, so the potential is unbounded below. These failures survive the forced static segments. Keep (15) exact: $3.405^2+3.405-15=-39/40000$.

**R20v4P2/a/b, v4M3b, v6M2.** At formal $r=0$ the two linear coefficients in (19) are $924+662=1586$ and $-672-1152=-1824$, **not** report 8's $1509,-1728$. The exponential-series quadratic has discriminant $-43176$, higher terms positive. Thus the throat sum has positive crossing integral, but negative neck density and negative tail pressure-minus-density. In contrast replacing $(Z+1)/Z^5$ by $3/32$ increases the signed vacuum integrand on both sides of two, giving $\mathcal I[Q_{\rm vac}]\le-\beta\mu^4/8$. Both finite-term averages are negative.

On (12), $n=\partial_s-h'\partial_\xi+h'^2\partial_v/2$ annihilates $d\chi$, so $D_{nn}=0$ and $\mathcal M_{nn}=(Q_{\rm vac})_{nn}=[2+8(\beta-\alpha)b_D]\tanh\chi\,h''$. The center or inner edge is negative at every offset; this need not be the line tangent. The sum integral instead tests $m_2-\vartheta m_1$. Bounding the unnormalized variance before minimization gives the stated lower bound $>1/160$; the midpoint trial gives $<7/200$. At threshold $12m_1-2\vartheta_c>0$ implies strict convexity of the zero test. No higher zero count imported. Division by a positive $f_{\rm shift}$ subtracts the integral of its squared logarithmic derivative from the negative total, not from the unweighted sum.

**R20v7P2 — additional analytic contrast.** At $\beta=4\alpha>0$ take **any** $15/16\le-\xi\le19/20$. Then $9/16<|\chi|\le19/20$, so $1/3<z_h<1.21$ (lower cubic sinh series; upper $x+x^3/6+x^5/[120(1-x^2/42)]<1.1$ at $x=19/20$). Thus the vacuum kernel $2z_h^2-2z_h-1$ is negative, the sum kernel $z_h(3z_h-1)$ positive and $f_{\rm shift}=(3-z_h)/2>0.895$. The divided sum is negative. This whole band survives in the original lens, not necessarily every cut.

**R3, R20M3/P3, v3M1, v4M3/a, v5M2.** In the specified frames:

* Throat $b(0)^2,\mu^{-2}$ in Planck units are $n_0/(1280\pi r),n_0/(2880\pi r)$; both quoted neck curvatures below one require $n_0>5760\pi r$. Relative Hessian $32r/3$; minima of $f,F,f_{\rm shift}$ are $-23/9,1-64(r+1/2)/9,1-32(1+r)/9$.
* AdS $L^2=2|\beta|$, $f=1,\min F=0$. Crest frame term $-4U/e$ is invisible spectrally. Static relative Hessian grows as $(\xi_*-\xi)^{-4}$ before multiplying by $B_*$; a finite bound would propagate zero data backwards.
* Shifted central squared length in Planck units $n_0/(180\pi),n_0/(120\pi)$ at $\alpha=0,\beta/4$ respectively; central relative Hessian $2\beta b_D$, and $R=0$ yet $\Box R=-24b_D^2$ at $Z_D=2b_D$. Minima of $f,F_\ell,F_s$ are $1-2\alpha b_D,1-2\alpha b_D,2\alpha b_D$. No single restricted $F$; $f_{\rm shift}$ is unbounded below. No finite multiplicity controls these ends.

## 3. Applications, requests and primary checks

**R20M1/P1, v3P3, v4M1; R19a/a.1/b, M1/P1 — already corrected.** [R19](frw-classification.md) `ea87cbb8423f`, abstract, §2 (3),(5), §5.4 and `frw_rigidity_kernels` lines 38–61 agree. I needs $\alpha>0$ and both signs on $Y_F>0$ only. II uses global flat residual NEC and $\beta+9\alpha\le0$ for nonincrease of `Om`, not `Qf`; constancy gives rigidity. At $H=-\tau_F^3$, $(1,-9)$, the conditional test is vacuous yet the null scalar is $-12$ at zero. Neither kernel assumes completeness. Separate splitting uses full Euclidean slices over the whole axis, $\beta=0$, global $f>0$, residual NEC and one two-sided complete null geodesic. The shared affine primitive and reciprocal blowup argument require no weighted completeness.

**R22P1/P5, v2M1/P1, v3E3 — comparison passes.** [R22](null-complete-bag.md) `c5ec6fa001a2`, (3)–(4), §5.1 (7)–(10): the simple spacelike eigendirection fixes the leaves and their curvature radius. Zero normal derivative occurs in the layers only at the turn, where $b^2R=6+3(3/2)(-801/400)=-2409/800\ne-3$. Constant-curvature regions lack the simple direction. Not even a neck isometry, hence **not an extension**. Its branch bounds give $M_{\rm cap}<0.7586$, $B_{\rm cap}>0.8478$, $(C_{\rm cap}-B_{\rm cap})/8>0.039-0.036$. Thus for $0\le a_q\le\beta$ the total $-M_{\rm cap}$ and field $(a_q/A)B_{\rm cap}-rC_{\rm cap}$ are negative, conditional sum $(1+a_q/A)B_{\rm cap}-M_{\rm cap}$ positive; constant-invariant lines give zero. Its root tests all null data, not `A_gh`.

**R7, R9, R20v4P1, v2M2/P2, S08a–d, S10a–e.** [A08a](flat-frw-rigidity.md) `4b1eb3f2e1b7` §1 requires flatness, residual NEC, two-sided null completeness of a line and the ceiling or $\beta\ge0,F_{\rm flat}>0$ globally. [Closed](closed-frw-rigidity.md) `67f5df157249` §1 needs both endpoint limits and strict calibration. A01 `caa958eba796` (3) drops Cauchy time; A03 `98cf6154de67` Theorem 1 is closed; A04 `5cce8daa84b4` §2 tunes $\Lambda=-3\beta/\alpha^2$. [A02](small-curvature.md) `ba5c5f3b816f` §§3.1, 7.2–7.5: root NEC only, analytic DEC by negative integrated pressure plus positive dust. Relative derivatives tend to one. At the stated vector benchmark the target excess lies between $6\cdot10^{-5}/e$ and $2.5(0.0008)(0.109)$; compensated $+12$ instead gives a positive ratio to a negative total throughout. The [tilted recut](../../logs/20261229T210002Z.md#L130) `c841a9aedb0e` keeps $\xi<5/8$ during the pulse; spacelike inversion preserves time orientation, the slope term keeps the inverse root interior. Nonzero transverse velocity survives its flat tails, not (10)/(12). Keep [R24](non-frw-anec-counterexamples.md) `814701f2c5a4` §§4.2–3, 7.1 as synthesis; v7 adds fixed-profile cut and observer distinctions. No propulsion, pipeline or general slow-variation result. P05 separate. Local key/numbered references pass (R20M2/P4, v3M2, v5M1); no series-wide clearance of S01–05, S08 or sibling papers.

**R20v3P2, S11.** Primary PDFs opened at the following locations, not inferred from abstracts:

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), pp. 5, 7–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same slicing, pressure conservation and quadratic term. Horizon regularity removes $b^{-4}$, unlike here. Cutoff caveat neglects anomaly; vector sign in (3.8), not (3.9).
2. [Mehdizadeh et al.](https://arxiv.org/pdf/2509.04049v2), pp. 3–4 (5): static areal radius, not slice radius.
3. [Ayón-Beato–Hassaïne](https://arxiv.org/pdf/hep-th/0612068v1), p. 5 (16)–(20): minus profile, nonminimal scalar, not the residual law.
4. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2), pp. 7–8 (28)–(35),(37)–(38), p. 10 §V: transformation above precedes small-deformation truncation; no self-consistency imposed.
5. [Carlson et al.](https://arxiv.org/pdf/1607.01699v5), pp. 12–13 (2.5),(2.7)–(2.15): flat RW vacuum, action half and positive source-side shift; (2.15) not our pair.
6. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 (1), Condition 1: ordinary plus induced stress, self-consistency well below Planck curvature. Neither the effective total nor an uncontrolled split suffices.
7. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), §2 pp. 9–11 (2.10)–(2.13): iterative reduction and perturbative branch selection. Fixed-ratio curvature divergence is not that limit.
8. [Bachelot](https://arxiv.org/pdf/1601.03682v3), pp. 29–31 (VII.2)–(VII.7): opposite signature and stress convention; $R=0$ leaves residual multiplier $1+2\beta X\to1$ on a negative crossing, not residual NEC.
9. [Pinamonti](https://arxiv.org/pdf/0806.0803v2), pp. 3–4 Definitions 1.1–1.2, CLoc; pp. 6–9 (1)–(3), Lemmas 2.1–2.4: oriented globally hyperbolic conformal transport for $-\Box+R/6$, not stress renormalization.
10. [Chamblin–Gibbons](https://arxiv.org/pdf/hep-th/9909130v3), pp. 1–2 (2.1)–(2.4),(3.1)–(3.2): double the second null coordinate; their homogeneous operator on $2\chi h''$ gives $-4Z_D\tanh\chi\,h''$, not zero.

S11a/a.1 remains unchecked: unavailable historical equations of Fischetti–Hartle–Hu, Anderson I–II and Starobinsky. S11b only the direct order-reduction comparison here; no broader Jordan, closed-state, journal-sign or priority clearance.

## 4. Evidence and release boundaries

**R1, R20v3M4, v4M2/P4, v5P3, v6M1/P2, S12a–c.** SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [v6 decisions](../../logs/20261229T020002Z.md#cauchy-chart-review) `b8f50ae1db20`. I matched all twelve historical report hashes there, reading physics [6](cauchy-chart-counterexamples.review6.md) `5af7e2dc8f4b`, [8](cauchy-chart-counterexamples.review8.md) `f3619a045167`, [10](cauchy-chart-counterexamples.review10.md) `428f552d12f6`, [12](cauchy-chart-counterexamples.review12.md) `29ce2ad4ca55`. Retain adverse findings. V1 `becb7dc8d90a` is reported reconstruction only; public raw v2→6 hashes I obtained in §6 commit order: `8d43cbdf2bfc`, `31ceb7f62550`, `94d748ebf8d8`, `1593bded85df`, `5044d0a0b4fa`. No inherited approval.

All **95** actual export files matched the [recursive public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1) by SHA-1 of `blob <byte count>`, NUL and raw bytes. The four principal pairs match v7 §6 full SHA-256s. Of their 36 files only three receipt files differ at `8c403a4`; all match at `7fb3248` and `7e939fc`. Common Challenge 19–64, 103–134, 158–191, 199–221 match (1), nonzero complete tangent, AC timelike exclusion, conserved integrable **total along the line**, positive global pullback without surjectivity and residual NEC. WEC 225–237 all causal; endpoints 247–265 (corner 242–260).

| Root order (reported submissions) | Challenge/Main lines | Plain/paranoid accepted exit zero; scope |
|---|---|---|
| Wedge 198 | 270/2451 | 164/184 WEC, density `pO` at negated inputs (1724) |
| Corner 200 | 269/3918 | 166/185 NEC only, overlap retained (3771) |
| G3 201 | 272/2078 | 170/171 open FRW WEC, zero lower endpoint numerator (2088) |
| Shifted 207 | 273/4446 | 176/186 WEC and NEC same witness; `LD` multiplies flat metric (3859) |

Paranoid finish order G3, wedge, corner, shifted. Also matched plane 234/248, sym 250/257, interface 266/267, A02 139/140, R22 188/190, R19 150/152. Ancillary tests do not settle spacetime WEC. Input hashes, sums and reported sidecar flags agree. `Challenge` versus `Main`, named target, nanoda, only choice, quotient soundness and propext; plain lists nanoda/lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Lean and Mathlib tag `v4.35.0`; Lake pin, resolved revision and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; all eight transitive pins match the [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). No proof job. Public backfill is not authenticated pre-export history; private attempts and builds internal-only where retained, not publicly replayable. No certification of analytic additions.

**R20v7P3 — open release hold.** Reconcile separate same-digest roles, require independent clean pinned replay with actual package/checker identities and historical manifest warning resolved, close source/provenance gaps and obtain **human QFT-on-curved-spacetime specialist review before submission** (R8). Rebind if bytes change.

## 5. Independent runnable calculation

I ran this in isolated Python, standard library. Reproduce with `python3 -I -S -` and the block on stdin. Fixed chart units, $(-+++)$, `A,B` in code only are $\alpha,\beta$; `z` is $Z_D$. Use (8),(12), not (18) as input. For the straight tangent with $ds=1$, the raised Ricci square contributes twice the metric coefficient times the Ricci contraction plus $4Z_D h'^2$; the null dyad squares to zero. Multiply by $Z_D$ for affine measure. The affine Hessian contributes $2(Z_D R_s)'$ in $ds$. Midpoint samples, **not certified bounds**. Columns: offset, slope, unit-energy integrals of $G,D,Q_{\rm vac},Q_{\rm grav},\mathcal M$, divided sum, and its log-derivative check.

```python
from math import cosh,sinh,exp,sqrt,fsum
A,B=1/4,1
b=1/(4*A+2*B)
def row(s,x):
    d=1-s*s; h=exp(-1/d); p=-2*s*h/d**2
    q=h*((2*s/d**2)**2-2/d**2-8*s*s/d**3)
    c=cosh(x+h); u=sinh(x+h); z=b*c*c
    zs=2*b*c*u*p; zss=2*b*((c*c+u*u)*p*p+c*u*q)
    R=12*b-6*z; f=1+(B-A)*R/3
    g=2*z*(p*p+u*q/c)
    H=-12*(zs*zs+z*zss)-2*R*g
    J=(2*(3*b-2*z)-2*R/3)*g+4*z*z*p*p
    v=-B*(H/6+J); grav=(B-A)*H/6
    D=g-grav-v; M=g-grav
    return g,D,v,grav,M,M/f,g-z*(2*(B-A)*zs/f)**2
for x in [0,-15/16,-1]:
    n=8192
    a=[2*fsum(col)/n for col in zip(*(row(-1+(2*i+1)/n,x) for i in range(n)))]
    assert abs(a[-1]-a[-2])<1e-11
    for m in (0,2):
        E=sqrt(b)*cosh(x)*(1+m*m)/2
        print(x,m,*('%.7f'%(t/E) for t in a))
```

Observed:

```text
0 0 -0.0314128 0.6571206 -0.6697421 -0.0187912 -0.0126216 -0.0397205 -0.0397205
0 2 -0.0062826 0.1314241 -0.1339484 -0.0037582 -0.0025243 -0.0079441 -0.0079441
-0.9375 0 -0.4911959 0.9045197 -0.5474192 -0.8482964 0.3571005 -1.2231071 -1.2231071
-0.9375 2 -0.0982392 0.1809039 -0.1094838 -0.1696593 0.0714201 -0.2446214 -0.2446214
-1 0 -0.5637975 0.9703796 -0.4253128 -1.1088643 0.5450669 -1.7503256 -1.7503256
-1 2 -0.1127595 0.1940759 -0.0850626 -0.2217729 0.1090134 -0.3500651 -0.3500651
```
