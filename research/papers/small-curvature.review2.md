# A02 · independent correctness review, round 2

**Agent verdict: HOLD for revision and human QFT-on-curved-spacetime review before submission.** I find the §2 existence theorem sound for this local law. Neither a matter realization nor a slowly varying, inextendible counterexample follows. This is an agent report, not peer review. No priority assessment. The calculations below are independent analytic checks, not additional Lean results or changes to the draft.

## Evidence and scope

SHA-256, UTF-8 text:

- `small-curvature.md` `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7` — unchanged since round 1.
- `small-curvature.review.md` `74a801efbeacf2d160477b48be8fac4b521048104e7bef0c3cdc523a578af03e`.
- `DISCOVERIES.md` `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` — six-draft register, R1–9, R11, A02a lines 411–415. I saw the register, not an independent copy of the underlying six-draft critique.

**R1 / R11c — open.** Read-only `proof_status`, `anec-wgh-full`: recomputed `Challenge.lean` `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` (intact; statement stub), `src/Main.lean` `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` (current paged source equals submitted code). Both match both receipts. UTC 2026-12-12: project created 04:17:43, proved attempt 180 at 04:19:06, #139 plain finished 04:21:19, #140 paranoid 04:27:10, both accepted/0. Root audit: `propext`, `Classical.choice`, `Quot.sound`. Lean `v4.35.0`; `lakefile.toml:9–12` requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Status denied `lake-manifest.json` and `comparator.json`; resolved graph and checker configuration unchecked. Draft and first report enter the inspected history together at [09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers); no separate revision evident. Public root and papers listings expose no linked proof bundle; recursive API returned 403. **Internal only, not publicly replayable from this evidence**; no fresh verification run. Link exact challenge first, solution, resolved pins, checker/configuration, logs, chronology and replay commands.

Challenge and solution lines 1–260 agree. Geometry and signs 19–64, matter and conservation 158–182, 199–221, real generalized eigenpairs 228–236, compact-interval AC causal curves and both endpoint implications 242–260 match §2. Lines 104–134, 187–191, 271–272 negate a universal implication for **each** eligible triple, with integrability of the **total** contraction required, not supplied by an integral convention. No FRW, onto-map or all-rays completeness hypothesis. Main 1269, 2079, 2592–93, 2930–36, 3820, 4108 and 4509–72 implement the pulse, lens, curve, residual and rescaled contradiction. The declaration certifies existence, not the particular optimization below, §7 or any field interpretation.

## Mathematical checks

Notation: retain §§2–5; here $U=e^{-2W}$, $N=B+A^2$, $S_r=G-T^Q$, $H$ is its flat-metric coefficient (not the graph function), $E_4$ the Euler density. All pulse calculations are in normalized coordinates. Constant scaling by $m=|a|$ leaves the covariant Einstein tensor and connection fixed, and divides each covariant anomaly tensor and the Ricci spectrum by $m$. The Hessian commutator in the first divergence has positive Ricci sign; the conformally flat Schouten identity cancels the remaining two terms in the second divergence. Generic contracted Bianchi alone would not suffice.

In the basis $\eta,pp,L\ell\ell$ the Ricci coefficients are $(-J,-2C,-2A)$. Flat squaring sends $(h,j,k)$ to $(h^2,j^2+2hj,2hk)$ because the last endomorphism squares to zero and annihilates the middle one. Thus the normalized Ricci spectrum is $-U\{J,3B\}$, even with a Jordan block. The §5 row estimate $64\delta$ and trace estimate $48\delta$ are sufficient. With $r=-6UN$, substitution gives

$$
P/U=-2C/U+2D^2N-12A DN+12A^2N-4dCA^2,\qquad
Q/U=-2A/U+2DN-4dAB.
$$

The leading coefficients are $4d-3$ and $3/2-2d$ at the stated midpoint. Both signs are necessary: take $n^s=1,n^x=z,n^u=z^2/2,n^y=0$ and first cancel $p(n)$, then send $|z|$ to infinity. Flat pulse edges and the Taylor radius in §3.3 handle the nonuniform log derivatives. The affine conversion leaves $U$ in the integral; integration by parts gives $-2\int ((e^{-w_0})')^2ds<0$ without assuming $e^{-w_0}$ itself compactly supported.

**R4 / R11b / S02a — open in text; analytic checks.** The graph bound uses $\rho_s=0$ where $H_\rho$ in §4 could be negative. Both gaps $u-h_\pm$ are nondecreasing on ambient future causal curves, so diamonds between interior endpoints stay inside and are compact; strong causality is inherited. Bounded chart time on a tail bounds both monotone summands and keeps the opposite gap away from zero. At $s=x=0$ the coordinate width is $4\rho/(2\rho+4+\sqrt{16+\rho^2})\simeq0.011215$, $\rho=e^{-2}/6$; at $s=0,x\uparrow\log 2$ it vanishes. Bounded $u,w$ and the two graph tail limits give exactly the complete sheet $u=0,x<\log2$ (free $s,y$), not an open tube. Fixed-base $\partial_u$ rays are incomplete. Timelike curves strictly increase $u$, including in the ambient extension. Say **isometric embedding onto a proper open subset**, not a proper map: an ambient compact segment ending on the graph has noncompact inverse image. Name the pinched domain in the abstract.

The natural full conformal extension is globally hyperbolic and null complete ($e^{2w}\ge1$). It is also timelike complete: normalize $h(\dot c,\dot c)=-1$; $p_u=e^{2w}\dot s\ne0$ and $e^{2w}\dot y$ are constant, $d(e^{2w}\dot x)/d\tau=-A$. On any finite proper-time interval $s$ is bounded, and $d^2x/ds^2=-e^{2w}A/p_u^2\le0$ gives an upper tangent-line bound on $x$. Hence $w,A$ are bounded, then all momenta and velocities (use normalization for $\dot u$), so the geodesic continues. This excludes a connected proper smooth isometric extension of **that ambient metric**: by uniqueness every timelike geodesic meeting the image stays in it, and short broken timelike segments connect a connected extension, allowing time reversal.

But the ambient residual fails NEC for **every** allowed pair. At $s=0$ increase $x$ to $C=0$ (positive near zero, negative at large $F$). Here $F=2A-A^2$, $1<A<2$, $DB=3A^2-2A$, $D^2B=7A^2-6A$. The formula above gives $P/U=2A(2A^3-12A^2+15A-6)<0$ since the cubic decreases from $-1$ on $[1,2]$. With $n=(t,1/(2t),1,0)$ in null coordinates, $S_r(n,n)=P-2Qt^2<0$ for small $t>0$. This checks A02a without mistaking a spacelike test for NEC. It excludes this continuation, not all extensions or all inextendible models.

**R3 — open in text; negative for this family.** Add, separately, $m|g^{-1}(dR,dR)|\le \kappa^2 R^2$ and $m|\Box_g R|\le\kappa^2|R|$ everywhere, including zeros, $0<\kappa\ll1$. These invariant diagnostics need not control null jets. Where $R\ne0$ the ratios are $U(Dr/r)^2$ and $U|(D^2r+2A Dr)/r|$. Both approach **one for every fixed amplitude** as $x\to-\infty$ at $s=0$. Thus no simultaneous witness here even for $\kappa<1$. Replacing $e^x$ by $e^{kx}$ gives linear residual $-2(1-k^2)\partial_n^2F$; at the same phase $\partial_n^2F=(k^2-2t^2)F$, excluding fixed $0<k<1$ for small amplitude. Absolute derivative smallness is different; the unrestricted question remains open.

**R5 — open in text.** Use “residual”, not a realized classical source. Global conditions on $V$:

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | fails | fails | fails | fails |
| $T^Q$ | fails | fails | fails | fails |
| $S_r$ | holds | holds | holds | fails |

The first two violate NEC at a point of negative total contraction; each stronger test implies NEC by continuity. For the third, $S_r=H\eta+Ppp+QL\ell\ell$. Divergence gives $D(H+P)=2AH-AP$, hence $U(H+P)=-3\int_0^F UAP\,dv/v$ with integrand evaluated at $v$. Thus $H\le-P$. In a flat orthonormal frame with $p$ spatial, density $-H$ dominates pressures $H+P,H,H$; the additional null dust is nonnegative. Conversely take flat unit timelike vectors orthogonal to $p$ boosted toward $\ell^\sharp$ so $\ell(v)\to0$. The trace-reversed contraction tends to $H+P/2<0$ wherever $P>0$. On the full extension all three fail all four global tests. Conditions for any actual fields are unknown.

**S02d — open in text.** In this exponential class with analytic $W=F+\gamma F^2+\tau F^3+\cdots$, NEC requires $1/4\le\gamma\le d/3$. At equality $d=3/4$, the cubic coefficients of $P,Q$ are $144\tau-30,48\tau-11/2$, incompatible with the two signs. This excludes the threshold only within this class. For $a\ge0$ the linear factor for real exponential rate $k$ is $1+ak^2$ before normalization, so the same small-pulse cancellation is unavailable. No general converse.

## S02c / S12b · independent runnable calculation

**Open in draft. New A02-N1:** fix the generator and affine normalization before any extremum claim; affine rescaling alone makes a negative integral unbounded below. For the §6 axis and clock, fixed graph and midpoint, $d=1,c=1/100$, the **sharp** admissible amplitude is $\varepsilon_*=eF_*/2$ with $1/625<F_*<1/500$ the first solution of $6UN=c$. Indeed the attained positive $F$ range is $(0,2\varepsilon/e)$; the trace dominates both spectral tests. The following Python 3 standard-library calculation checks the interval, not a grid. Run `python3 -` with this block on stdin. It propagates the Hessian and Ricci square before dropping metric terms. `pos` bounds the entire higher-order tail on $0<F\le1/500$. Use $1-2W\le U$, $1+2W\le1/U$ to test $P\ge0,Q\le0$ respectively, then $-Dr>0$ and the root bracket.

```python
from fractions import Fraction as q
from itertools import zip_longest
from functools import reduce

def add(*xs): return [sum(v) for v in zip_longest(*xs,fillvalue=0)]
def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z
def M(k,*xs): return reduce(mul,xs,[k])
def D(a): return [i*x for i,x in enumerate(a)]
def pos(a,n):
    assert not any(a[:n])
    return a[n]>sum(abs(v)*q(1,500)**j for j,v in enumerate(a[n+1:],1))
def val(a,x): return sum(v*x**i for i,v in enumerate(a))
W=[0,1,q(7,24)]; A=D(W); B=D(A); A2=mul(A,A)
C=add(B,M(-1,A2)); J=add(B,M(2,A2)); N=add(B,A2)
def du(v): return add(D(v),M(-2,A,v))
r0=M(-6,N);r1=du(r0);r2=du(r1)
R=[M(-1,J),M(-2,C),M(-2,A)]
H=[mul(A,r1),add(r2,M(-2,A,r1)),r1]
RR=[mul(R[0],R[0]),mul(R[1],add(R[1],M(2,R[0]))),M(2,R[0],R[2])]
def signpoly(i): return add(M(q(-1,3),H[i]),RR[i],M(q(-1,3),r0,R[i]))
lo=add([1],M(-2,W)); hi=add([1],M(2,W))
print(pos(C,1),pos(lo,0),pos(add(mul(lo,signpoly(1)),R[1]),2),
      pos(M(-1,add(signpoly(2),mul(hi,R[2]))),2),pos(M(-1,r1),1))
print(6*val(N,q(1,625))<q(1,100)<6*val(N,q(1,500))*val(lo,q(1,500)))
```

Observed output:

```text
True True True True True
True
```

Since $D(Ae^{-W})=Ce^{-W}>0$, the most negative axis average occurs at $\varepsilon_*$. Its magnitude lies between $4(1-e^{-1/1250})^2$ and $4[8(1+7/12000)/(1000e)]^2$ by Cauchy–Schwarz on both half-pulses and $|f'|\le8/e^2$, respectively. This is an enclosure, not a sampled optimum or a bound over other geometries. The §5 recipe is only sufficient.

## Remaining dispositions and primary checks

- **R2 / R11a / S02b — open.** In $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, $\operatorname{tr}T^Q=a\Box R-bE_4/2$. [3, §III (28)–(35)](https://arxiv.org/pdf/0910.5925v2) uses the matching conformal Ricci sign, $\bar H=-H^{(3)},\bar I=H^{(1)}$; one real conformal scalar gives $a=b=8\pi G_N/(2880\pi^2)>0$, outside A02. For $N_s$ such scalars $b=N_s\ell_P^2/(360\pi)$. Define shifts on the source side by $\Delta T^Q=-\Delta a\,H^{(1)}/6$; $d=1$ needs $\Delta a=-2b$. [7, (9)–(15)](https://arxiv.org/pdf/hep-th/0307187v1) shows the finite $R^2$ ambiguity, with $+12\alpha$ in its trace convention, not an invariant field prediction. Here $\sqrt m/\ell_P=\sqrt{N_s/(360\pi d)}$; at $d=1$ one scalar gives $0.0297$, at least 1131 give one Planck length or more. The $R^2$-only Jordan factor $1-aR/3=1+r/3$ has infimum $1-c/3$ in the optimized example, distinct from $Z$ (infimum 1). Add the numerical regime to the abstract. The linearized residual trace $(m\Box-1)R$ suggests a mass $1/\sqrt m$ for the homogeneous scalar mode, **not** a massive matter field or a controlled perturbative correction.
- **S11a–b — partial, not closed.** [2, §I.C, (1.10)–(1.12) and following results](https://arxiv.org/pdf/gr-qc/9602052v2) uses reduced-order perturbations around Minkowski vacuum, long scales and transverse smearing, not this exact branch. [8, (2.6), §3.1 (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) substitutes lower-order radiation equations to retained order in $\hbar$; its RW reduction is not an equation for this pulse. No reduced-order survival demonstrated. [Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.43.3308) returned 401; independent Jordan-frame literature and S11a/closed-slice cosmology sources unchecked, not relied on here.
- **R7 / S10a–c:** separate transverse, non-FRW proof justified; no cosmology synthesis or P05 disposition here. Retain common template, hypothesis map and one notation table (separate Ricci eigenvalue from affine parameter, Schouten tensor from $P$, graph argument from scalar $r$). S10b scales and matter caveats still needed. **R6** full sphere not applicable. **R9** title and abstract distinguish this model from propulsion. **R8 / S12a,c** open: this is only the correctness lane, not confirmation of a second same-digest physical assessment or a human specialist check. **S12b** partial: executable reduction and chronology above; public replay missing.
- Scope comparisons in §§1,7 withstand inspection: [1, Condition 1](https://arxiv.org/pdf/0705.3193v2) demands semiclassical self-consistency; [3, §V](https://arxiv.org/pdf/0910.5925v2) explicitly omits it; [4, (22)](https://arxiv.org/pdf/1002.4689v2) includes a quantum expectation and classical source. [5, (2.3), (3.1), Theorem 1](https://arxiv.org/pdf/2106.09037v1) compares null convergence under Weyl change, not residual NEC; the cut background is incomplete. [6, §II.A (3)–(4), II.B Theorem 1 (5)](https://arxiv.org/pdf/1507.00297v2) requires null convergence, controlled transverse derivatives, a causally isolated tube and a minimally coupled free massless field there in a Hadamard state; it excludes uniform negative convergence throughout the congruence, not the single total integral here.
