# A08a / A09 — physical-relevance review

**Agent verdict: retain the flat-chart theorem; hold external submission.** The implication is about a prescribed, unreduced local tensor, not a quantum state, stability, or a controlled expansion in Planck length. The ANEC application follows, but only on Minkowski space. Even a very slowly varying, low-curvature de Sitter spacetime need not admit the required complete **flat chart**. Require an independent human specialist in QFT on curved spacetime before submission.

**Evidence revisions (SHA-256).** [Draft](flat-frw-rigidity.md) `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d`; [original report](flat-frw-rigidity.review.md) `9e686da355e126dc4ab36091fd94be7c0cdb0bf32aab1d761876039726aa204c`. Both appear together at [09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers); that does not date their internal drafting order. [Register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 40–74, 84, 89, 161–168, 397–399. Comparison only: [A09b](frw-classification.md) `0be3e735`, [A07d](closed-frw-rigidity.md) `4e1524e1`, [A02](small-curvature.md) `07679616`, [A03](positive-coupling.md) `385fd920` (digest prefixes). Later synthesis does not revise this digest. All extensions and calculations below are independent analysis, **not** new Lean results.

## 1. Request dispositions on this digest

| Request | Disposition and specific action |
|---|---|
| R14a | Open, minor. Abstract and theorem correct; replace “complete ray” in §4 with “two-sided complete null geodesic”. The exponential has future-complete half-rays. |
| R14b | Open in §§3–4; analytically confirmed below, also in A09b §3. At $9/11$ and $\beta\ge0$ the second test subsumes the first on the whole cosmic axis. |
| R14c | Open in §5. Add weighted splitting [1] with the full hypotheses **and proof caveat** below, not an unqualified appeal. |
| S08a | Partial. Lead the abstract with full flat slices, both affine ends in the chart, exclusion of the de Sitter patch and overlap. §4 only notes a possible extension. |
| S08b | Open globally. Separate the receipt, two hand improvements and the family optimization in §3 below. No claim of a sharp global threshold. |
| S08c | Open in §5. Reconcile signs and boundary conditions as in §3; neither a tail-sign lemma nor monotonicity proves unrestricted rigidity. |
| S08d | Open. State exactly which geometric premise A02 and A03 lose (§3). |
| R1 | Open: local statement match, but not publicly replayable (§5). |
| R2 | Partial: abstract gives $9/11$ and the coefficient signs. Add the scale dictionary, coupling floor and lack of derivative control (§2); $F>0$ is not a weak-curvature test. |
| R3 / R4 / R6 | A02 pulse and A01 hemisphere tasks not assigned to this theorem; no closure for those papers. Relevant derivative and extension comparisons below. |
| R5 | Open: change “classical” to “residual” for $G-T^Q$ absent a realization. Include all three stress columns. |
| R7 / R9 | Follow the register's single FRW synthesis decision, retaining the cubic argument as a distinct proof, not a separate physical claim. Title and abstract already separate cosmology from propulsion. |
| R8 | Hold: no human sign-off established. |
| S10a,b,c | Use A09b's shared reduction and one hypothesis-by-sign table; include the open cells below. Add one notation table, numbered references and a common scope/scale/limits template. Keep P05 separate. Frame as conditional mathematics, not a replayable physics pipeline. |
| S11a,b | Historical full-text checks incomplete; see checked passages and access gaps in §4. Keep unverified comparisons out of the evidence. |
| S12a,b,c | This is the physical report with its own runnable calculation. Pair only with a separate correctness report on the same digest. Preserve dated evidence (§5), supply a public metric-to-tensor replay, track each item and retain R8. |

## 2. Physical interpretation and extension tests

| Symbol | Meaning here |
|---|---|
| $G,D,T^Q$ | Einstein tensor, residual $G-T^Q$, local model term, respectively; all in geometric units |
| $N$ | $\rho_D+p_D$; $G_{kk}=-2\dot H/a^2$ for $d\ell=a\,dt$ |
| $f,F$ | $1-\alpha R/3$, $f-2\beta H^2$ in the flat chart; only $f$ is differentiated in (7) |
| $c_*$ | $\sup_t\max(\|\alpha R\|,\|\beta A\|,\|\beta B\|)$, with the mixed Ricci eigenvalues of §2 of the draft |
| $h,L$ | positive inverse time scale; $L=\sqrt{\max(\|\alpha\|,\|\beta\|)}$ |

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, multiply physical stress by $8\pi G_{\rm N}$. Both coefficients have units of length squared. Tracing (1) gives $\alpha\Box R-\beta E_4/2$ since $E_4=2R^2/3-2R_{ab}R^{ab}$ here. Matching **only the trace** in [2,3] gives, for real conformal scalars, Dirac fermions and vectors,

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi n_v,\ n_s+11n_D+62n_v)+(\Delta\alpha,0).
$$

$\chi=-18$ for the point-splitting/zeta prescription quoted there, $+12$ for the quoted dimensional prescription; define $\Delta\alpha$ by the added geometric trace $+\Delta\alpha\Box R$ (finite $R^2$ freedom). A Majorana counts as half a Dirac. A nonempty list gives $\beta>0$; negative $\beta$ is a mathematical branch, not this spectrum. The homogeneous traceless integration freedom is $\rho\propto a^{-4}$ by conservation; the trace does not set it or choose a state. Shifting terms changes which tensor must obey NEC. Where $N>0$ a canonical homogeneous scalar can locally reproduce $D$ via $\dot\phi=\sqrt N$, $V=\rho_D-N/2$; zeros, a global potential and microscopic interpretation are separate. Constant $D=-\Lambda g$ needs only a vacuum term. These realizations do not realize $T^Q$.

**Derivative diagnostic, not an EFT validity theorem.** Use comoving parallel orthonormal tidal components $C=(H^2,\dot H+H^2)$ up to signs, $d_j=L^j\|\partial_t^j C\|_\infty/\|C\|_\infty$ for $j=1,2$ (max over time and components; set both zero for identically flat curvature). No division at isolated zeros; this tests cosmic derivatives, not all boosted components. Impose, for example, $c_*\le9/11$ and both $d_j\le0.1$. No nonstatic complete flat witness survives even the amplitude test alone. The positive-$F$ alternative permits arbitrarily rapid variation as a **metric test**; it supplies no uniform numerical margin before imposing the other premises.

| Profile, coefficients | $c_*$; $\inf F$; $(d_1,d_2)$ | $G$ | $D$ | $T^Q$ |
|---|---|---|---|---|
| Constant $a$ | $0;1;(0,0)$ | YYYY | YYYY | YYYY |
| $e^{ht}$, $\alpha h^2=\beta h^2=1/20$ | $3/5;7/10;(0,0)$ | YYYN | YYYN | YYYN |
| Original report $\sqrt{\cosh t}$, $(1,0)$ | $3;0;(2/(3\sqrt3),1)$ | NNNN | YYYN | NNNN |
| Original report $\cosh t$, $(1/2,1)$ | $6;-3;(4/(3\sqrt3),2)$ | NNNN | YYYY | NNNN |
| §3 family optimizer | $8/3;-8/9;(4/(3\sqrt6),3/2)$ | NNNN | YYYN | NNNN |

Global order NEC/WEC/DEC/SEC, Y holds, N fails somewhere, ? unknown. For isotropic sources check $\rho+p$, then $\rho$, $\rho-|p|$, and for SEC both $\rho+p$ and $\rho+3p$. The $\cosh t$ residual at $(1/2,1)$ is **radiation**, $p=\rho/3$, $\rho=3\operatorname{sech}^4 t/2$. With both coefficients zero on that same geometry the model term is zero (YYYY), $D=G$ (NNNN), $c_*=0,F=1$ and there is no nonzero coefficient length to test: residual NEC is indispensable. Outside the solved profiles, NEC alone leaves WEC/DEC/SEC of $D$ and all four for the other two tensors undetermined absent further hypotheses. The displayed extrema are analytical: for $H=h\tanh(rht)$ put $u=H/h$, $\dot u=rh(1-u^2)$; use $\max|u(1-u^2)|=2/(3\sqrt3)$ and $\max|(1-u^2)(1-3u^2)|=1$.

For the exponential, $G,D,T^Q$ are $-g$ times $3h^2,57h^2/20,3h^2/20$ respectively. For $n_s$ scalars only, no shift, $h^2\ell_P^2=18\pi/n_s$, $R\ell_P^2=216\pi/n_s$: one scalar is super-Planckian; even $R\ell_P^2\ll1$ needs $n_s\gg216\pi$. Large multiplicity does not lower $c_*$. The exponential passes both diagnostic bounds but $\ell=(e^{ht}-1)/h$ has a finite past end. This is the de Sitter hyperboloid patch $X^0+X^4=e^{ht}/h>0$. Its full extension has closed slices $a=h^{-1}\cosh(ht)$, preserves the stresses and both invariant tests, and is geodesically complete (ambient geodesic acceleration is a constant multiple of position). The conformal duration is $\pi$; every finite great-circle segment on a null generator has length below the antipodal cut, so it remains achronal. It is **not** a global flat slicing. No residual failure at the patch boundary is needed.

On full flat slices all null directions have the same affine-end test and straight conformal null lines admit no timelike shortcut, including on a finite Minkowski slab. Minkowski and the listed bounce charts are complete also for non-null geodesics: $a$ is bounded below, $a^2\dot{\mathbf x}$ is conserved (here derivatives in affine parameter), and the norm equation bounds coordinate velocities on finite affine intervals. They, and full de Sitter, admit no proper connected smooth isometric spacetime extension: a short geodesic in a convex normal neighborhood from inside to a boundary point would contradict completeness. No claim about low-regularity extensions. The theorem needs none of this stronger completeness as an input.

## 3. Threshold and scope stress test

**Certified versus analytical.** Only $9/11$ is claimed in the smallness receipt. For $\beta\ne0$, the spatial eigenvalue bound gives $\dot H\le3(b^2-H^2)$, $b^2=c/(3|\beta|)$. If $|H|>b$ then $-H$ forward or $H$ backward grows at least as $3(y^2-b^2)$ from $y>b$ and blows up in finite time. Hence $3|\beta|H^2\le c$ and $F\ge1-c\ge2/11$ at the advertised cutoff. For $0\le c<3$, $|m|\le4c/(9-3c)$ (also trivial for $\beta=0$). This confirms the original report's $9/7$ continuation by $|m|\le1$.

**New request P1 — check a stronger bracket before framing the cutoff.** In (9) differentiate $Z/f$ instead of $Z$. The remaining quadratic after factoring $-1/f$ is

$$
Q+\sigma Z=2\sigma^2+(2-2m)\sigma\theta+(2-m)\theta^2,
\qquad \det=3-m^2.
$$

Thus for $c<9\sqrt3/(4+3\sqrt3)$ it uniformly dominates a positive multiple of $Z^2$ by compactness of the allowed $m$ interval. Since $f\ge1-c/3$, the same reciprocal argument applies to $Z/f$. This is a strict hand bound, not a receipt or an endpoint proof.

Conversely optimize within $a=\cosh(rht)^{1/r}$, $r,h>0$. If $p=\alpha h^2$, $b_0=\beta h^2$, (6) gives

$$
N/(2\dot H)=-1+2b_0u^2+p[(6r-2r^2)(1-u^2)+(4r^2-6r)u^2].
$$

For $0<r<3$ the center requires $p\ge1/[2r(3-r)]$, so $c_*\ge12p\ge8/3$ from the scalar tail. At $r=3$ the center fails. For $r>3$, $p<0$ and the tail forces $b_0>1/2$, hence $3rb_0>9/2$ at the center. Equality $c_*=8/3$ is attained as a supremum for $r=3/2,p=2/9,b_0=1/2$: $\max |\beta\lambda|=9/4$, $N=0$, $D=-(3h^2/2)g$, $F=1/3-11u^2/9$. The total integral $-2\int\dot H\,dt/a$ is finite and strictly negative. With only scalars this would need $h^2\ell_P^2=180\pi/n_s$ and $\Delta\alpha=-5\beta/9$. It fails both weak-amplitude and slow-variation tests. The infimum over **all** admissible nonstatic complete flat examples remains open between the hand lower bound and $8/3$; do not transfer the family optimum to that problem.

**Scope map.** A09b I covers $\alpha>0$ and either sign of $\beta$ with the signs only where $Y=\dot H-k/a^2>0$; for $\alpha=0$ use $N=-2FY$. For flat $\alpha<0,\beta<0$, A09b II requires global $N\ge0$ for monotonicity and constancy for the equality conclusion. Neither removes the endpoint problem just by $F>0$. The effective root's clause 8 needs $f>0$ and opposite tail signs of $\dot a$. A07d uses a closed strip, $\alpha\le0$, $N\ge0$, $C\Xi<3$ and two zero boundary limits, not flat-chart completeness. A03 uses positive spatial curvature ($\alpha<0$, $10\le\beta/|\alpha|\le28$); extending its hemisphere does not make it spatially flat. A02 has transverse structure and a cut domain, not FRW; its normalized transverse Hessian tends to one (§7), not a slow limit. No conclusion about all conformally flat metrics follows.

## 4. Primary comparisons

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058), (1.1), Def. 1.3, Thm 1.6(i), paragraph immediately following it and §5 proof before (5.4). At $\beta=0$, $\psi=-\log f$, $n=4$, synthetic dimension 5, $\mathrm{Ric}^{5}_\psi(k,k)=R_{kk}-f''/f=N/(a^2f)$; require global signs, all null geodesics complete and a null line. Constancy along its generator gives constant $f$ and ordinary focusing. **New request P2:** the statement exempts finite dimension $>n$ from weighted completeness, but the following discussion and conformal proof invoke that issue. Use this comparison unconditionally under $f\ge\epsilon>0$ (weighted affine element $f\,d\ell$), or keep the direct proof for mere positivity; do not turn the textual tension into a claim of error. The mixed case leaves $2\beta H^2R_{kk}/f$.
2. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232), (2.1)–(2.11), (2.15)–(2.18), (2.27)–(2.28): positive-curvature sphere convention, both vector prescriptions, finite counterterm, state constant and closed Lorentzian continuation. Their regular instanton fixes a state constant, unlike (1); their counterterm parameter is not this $\alpha$.
3. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786), (3.2)–(3.9): separated state part, Majorana normalization and $-18$ convention, not a flat-FRW state theorem. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554), (6)–(9), discussion after (13), (16)–(20): finite $R^2$ ambiguity, trace $\rho-3p$, radiation and conformal-time dynamics; their gauge beta function is not this $\beta$.
4. [Simon](https://studyres.com/doc/22110246/higher-derivative-lagrangians--nonlocality--problems--and...), p. 3721 and §V opening (OCR prose only; [publisher](https://doi.org/10.1103/PhysRevD.41.3720) full text inaccessible): perturbative constraints for a truncated small-coupling expansion. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002), (2.2)–(2.6), (3.2)–(3.11): their $H^{(1)}$ matches, $H^{(3)}$ has opposite sign; on the left match $\hbar\alpha_1=\alpha/6$, $\hbar\alpha_3=-\beta$. They reduce using lower-order radiation equations, retaining through first order; (3.8) divides by $\dot a$ away from turning points. Here the exact fourth-order law is essential; a truncated equality with uncontrolled remainder does not imply (9)'s sign.
5. [Santos et al.](https://arxiv.org/pdf/0708.0411), (3), (5)–(9): opposite fluid signature, metric curvature-action equation with derivative of the Lagrangian playing the role of $f$; (8) imposes a separate derivative sign in addition to matter NEC, not required here. [Chatterjee–Easson–Parikh](https://arxiv.org/pdf/1212.6430), (11)–(15): Weyl-modified Jordan NEC and entropy expansion, not plain residual NEC. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020), (24)–(27): $e^\rho=f>0$, area expansion $2\theta$ gives the unmixed expression; horizon, not cosmological, application.
6. [Nakayama](https://arxiv.org/pdf/1211.4628), (2), (7), (11)–(18): spatial warp, counterterm setting $b'=0$, non-anomalous NEC and corrected monotonicity; not the two-coefficient temporal problem. No reliance on the normalization of (15).
7. [Burwig–Easson](https://arxiv.org/pdf/2510.13971), §II theorem and (5), require bounded curvature invariants there; [affine version](https://arxiv.org/pdf/2605.18965v2), (2.1)–(2.6), (3.2)–(3.5), Thm 1, uses full spatial slices, two-ended null completeness and total stress with independent-endpoint lower limit. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), §VI Thm 1 and App. A, require ray and transverse null convergence; both reduce to $\dot H\le0$, not assumed. [Graham–Olum](https://arxiv.org/pdf/0705.3193), Condition 1 and following discussion, concern a self-consistent full source; no genericity or quantum conclusion here.
8. **Unchecked:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757) and [Anderson](https://doi.org/10.1103/PhysRevD.28.271) APS PDFs returned 401, [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) publisher 403, [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf) pp. 438–441 scan yielded no readable equations. Abstracts and secondary slides are not evidence. The draft's transcription of (7) maps algebraically via $R-2A=6H^2$ as stated **if** the quoted conventions hold; independently check the original before relying on it.

## 5. Formal evidence and replay gap

Read-only `proof_status` on the named projects; reconstructed numbered source lines with LF, matching **all four full SHA-256 values in draft §6** and every receipt pair. Shared `Challenge.lean` lines 19–64, 108–127, 187–191, 199–221 match curvature, the local term, nonzero affine null tangent, AC achronality, component equation, existential conserved NEC residual and conformal map. `MC` requires integrability; zero tensor and unconditional equality are deductions from rigidity, not a convention on divergent integrals. No prescribed radiation in these conjuncts.

| UTC 2026-12-11, creation → accepted receipt finishes | Frozen → submitted SHA-256 prefixes | Scope |
|---|---|---|
| `anec-effective-coupling` 21:13 → #57 plain 21:20 → #58 paranoid 21:24 → #60 paranoid 21:28 | `1407629e2791` → `c8a4109196d2` | lines 244–254, 277–285; `src/Main.lean` kernel 871; restricted clause 8 at challenge 293–297 |
| `anec-small-curvature` 22:12 → #79 plain 22:34 → #91 paranoid 22:57 | `3d5bbc73cff9` → `f66adb512774` | lines 227–240, 291–305; `src/Main.lean` kernel 894 |

All five exit 0, challenges intact, verified roots with `propext`, `Classical.choice`, `Quot.sound`. Both declare Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. **#57, #58, #60, #79** tails warn of an out-of-date Mathlib manifest; absence in #91's tail does not establish resolution. `proof_status` denies `lake-manifest.json` and `comparator.json`. The [public repository](https://github.com/benbromhead/alcubierre_metric) and linked revision furnish no identified replay bundle for these exact projects. Internal-only, no fresh replay. Publish challenge first, then matching proof, resolved dependencies and toolchain, comparator configuration/version, ordered receipts and revision history, and clean replay commands; do not silently refresh pins.

## 6. Independent runnable calculation

Command: `python3 -` with this block on stdin (Python standard library; run in isolated Python eval). Spatial coordinates rescaled to $a=1$ at the evaluation event; start from the diagonal Ricci and Hessian derived in draft §2. Contract (1) directly, independently of (6). Finite jet checks are not a proof of the general bound or a full Christoffel-generation script. Last five rows use $h=1$ in the optimizing family; endpoints are limits. Not a Lean certificate.

```python
from itertools import product
from fractions import Fraction as q

def project(h,x,y,z,al,be):
    # a=1 by spatial rescaling at evaluation. Lower diagonal entries.
    g=(-1,1,1,1)
    r=(-3*(x+h*h),)+(x+3*h*h,)*3
    R=sum(t*w for t,w in zip(g,r)); L=sum(w*w for w in r)
    dR=6*(y+4*h*x); ddR=6*(z+4*x*x+4*h*y)
    b=-ddR-3*h*dR; E=[]; D=[]
    for t,w,j in zip(g,r,(ddR,)+(-h*dR,)*3):
        h1=2*j-2*t*b+t*R**2/2-2*R*w
        h3=t*w*w-2*R*w/3-t*L/2+t*R**2/4
        E.append(w-t*R/2); D.append(E[-1]+al*h1/6+be*h3)
    return D[0],D[0]+D[1],E[0]+E[1],1-al*R/3-2*be*h*h

for h,x,y,z in product(map(q,range(-2,3)),(-1,0,1),(0,1),(0,1)):
    for al,be in [(1,0),(0,1),(0,0)]:
        rho,n,e,F=project(h,x,y,z,al,be)
        assert rho==3*h*h-3*be*h**4+al*(3*(x+2*h*h)*x-6*h*(y+4*h*x))
        assert n==e+4*be*h*h*x+al*(12*x*x+6*h*y+2*z) and e==-2*x
print('180 jet/coefficient checks')
print(*project(q(1),0,0,0,q(1,20),q(1,20)))
for h in map(q,[-1,'-1/2',0,'1/2',1]):
    x=q(3,2)*(1-h*h); y=-3*h*x; z=-3*(x*x+h*y)
    rho,n,e,F=project(h,x,y,z,q(2,9),q(1,2))
    assert (rho,n,e,F)==(q(3,2),0,-2*x,q(1,3)-q(11,9)*h*h)
    print(h,rho,n,e,F)
```

Observed output:

```text
180 jet/coefficient checks
57/20 0 0 7/10
-1 3/2 0 0 -8/9
-1/2 3/2 0 -9/4 1/36
0 3/2 0 -3 1/3
1/2 3/2 0 -9/4 1/36
1 3/2 0 0 -8/9
```
