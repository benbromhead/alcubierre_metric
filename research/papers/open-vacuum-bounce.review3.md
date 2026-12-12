# A04 · Independent physical-relevance review

**Agent verdict: HOLD for revision and human QFT-on-curved-spacetime review.** The open, unreduced ODE construction supports a mathematical counterexample for the specified law. It does not supply ordinary conformal matter, a controlled small-correction solution, or a counterexample to semiclassical achronal ANEC. I disagree with treating the earlier publication recommendation as sufficient. The obstruction is quantitative, not merely a sign convention.

**Evidence.** [Draft](open-vacuum-bounce.md) SHA-256 `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8`; [original report](open-vacuum-bounce.review.md) `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0`; [register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 40–89, 102, 111, 133, 399–407. Both paper paths first appear at `09bb91e` in the available history; the earlier report targets this same draft digest. No revised A04 text intervenes. Numbers [1]–[8] below follow the draft. All extensions and calculations here are **analytical or numerical, not Lean certificates**.

## 1. What the witness costs (§§2–6; R2, R3, R5, S04a)

| Notation in this report | Meaning |
|---|---|
| $\sigma^2=-\alpha$, $r=\beta/\alpha$, $s=t/\sigma$, $d=\Lambda\sigma^2/3$ | Both coefficients negative; $d=r$ only for the submitted orbit |
| $U=\sigma^2/a^2$, $h=\sigma H$, $p=h'$, $q=p'$ | Prime is $d/ds$; draft $U$ is **not** the synthesis's $R/6$ |
| $D=h^2-U$, $E=p+U$, $A=2D+E$ | $\sigma^2X,\sigma^2Y,\sigma^2R/6$ respectively |
| $f=1-\alpha R/3$, $F_c=f-2\beta X$ | Metric $R^2$ multiplier and null-projection coefficient; $F_c$ is not draft (7)'s ODE right side |
| $S=G$, $B=G-T^Q$ | Total and residual in gravitational units; here $B=-\Lambda g$ exactly |

Set $c_{\rm light}=\hbar=1$, $\ell_P^2=G_N$, $\kappa=8\pi G_N$. A physical stress is multiplied by $\kappa$ in the equation; $\alpha,\beta$ have units length squared. In the prescription [5, (2.12)–(2.14), (4.1)–(4.3)](https://arxiv.org/pdf/2308.11040v1#page=9), their first tensor agrees, their third is **minus** (1), and their equations use $G_N=1$, not $8\pi G_N=1$. For real conformal scalars, four-component massless fermions and Maxwell fields counted by $(n_s,n_D,n_v)$ (half a Dirac count per Weyl field), respectively,

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+6n_D+12n_v,\ n_s+11n_D+62n_v)+(-12\kappa c_R,0).
$$

Here $+c_R\int\sqrt{-g}R^2$ is added to the action, its inverse-metric variation divided by $\sqrt{-g}$ is $-c_R H^{(1)}$, and the correction is moved right. This is a coefficient dictionary, not transport of a chosen closed-space vacuum to open slices. With Euler weight $N_E=n_s+11n_D+62n_v$ the required sign is impossible. Even using just its **magnitude**, the tuned solution would have $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$ and $|R_b|\ell_P^2=2160\pi r/N_E$ (about 6786 for $N_E=r=1$). Large coefficients can lower curvature in Planck units but do not make the correction perturbative.

The Euler argument is stronger than comparing formal laws. [6, v3, (1)–(2), text thereafter, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=2) uses the type-D-free scheme and flat-vacuum normalization; (23)'s bracket is twice $H^{(3)}$ with raised indices. Hence $\beta=2\kappa a_4/(4\pi)^2$. [7, v2, (1.1), pp. 3–4, (5.9), (5.11), (5.13)](https://arxiv.org/pdf/1603.03771v2#page=3) gives $a_4/c_4\ge1/3$ for the indicated unitary, parity-preserving unique-stress class, not arbitrary matter. On *this orbit*, $E_4=24X(X+Y)$ tends to $24h_*^4/\sigma^4>0$ while $\Box R\to0$ by §6 and (7). At the bounce $E_4=0$ but $\Box R=-6(1+2r)/\sigma^4$. At fixed $G_N,\Lambda$, matching the trace thus fixes first $\beta$, then $\alpha$; neither a traceless state contribution nor a change of $R^2$ scheme alone rescues the sign. [8, v2, Condition 1, pp. 2–3 and end of §III](https://arxiv.org/pdf/0705.3193v2#page=2) concerns induced quantum plus classical stress in a semiclassical regime. No such state follows from a conserved local tensor.

**Joint test.** Use the comoving orthonormal frame, $M=\max(|\alpha|,|\beta|)$ and require everywhere $M\max(|R|,\|\mathrm{Riem}\|_\infty)\le0.1$ and $M^{j/2}|\partial_t^j R|\le0.1|R|$ for $j=1,2$ (including zeros, without division). These are diagnostic cutoffs, not EFT axioms. Already at the tuned minimum,

$$
\sigma^2R_b=-6,\quad \sigma^4\ddot R_b=6(1+2r),\quad
\sigma^2\Lambda=3r,\quad |R_b/\ddot R_b|^{1/2}=\sigma/\sqrt{1+2r}.
$$

Both amplitude and second-derivative tests fail even at unit cutoff, away from any zero ambiguity. The largest absolute Riemann component there is $1/\sigma^2$. The limits of $f,F_c$ are positive at both ends, but $f_b=-1$, $F_{c,b}=-1-2r$: **both cross zero**. From (13), $-1-2C_P\le\min f\le-1$ and $-1-2r-2C_P\le\min F_c\le-1-2r$. These are bounds, not exact minima. The calculation below finds $f\simeq-15.19$ after the bounce at $r=100$; the bounce need not even look like the deepest dip. Do not divide by either coefficient globally.

**Energy conditions.** Entries concern validity everywhere, not violation everywhere. Pairs are $(\rho,\rho+P)$ at zero times $\sigma^2$; a negative null sum also defeats SEC, which requires both null positivity and $\rho+3P\ge0$.

| Tensor | Pair | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $B=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| $S=G$ | $(-3,-2)$ | no | no | no | no |
| $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-\alpha H^{(1)}/6$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |

For the first correction the sum everywhere times $\sigma^2$ is $-2(1+2rD)E$ by (6). Since $D$ goes from $-1$ to a positive limit, $D'=2hE>0$ somewhere with $D>0$, proving the global failure even for $r\ge1/2$. Both multipliers of the individual tensors are positive. No general sign history away from these tests is assumed. The residual is an actual cosmological term, not evidence for a separate material fluid.

## 2. Extensions and robustness (S04a–c, R13e)

**No hidden domain cut.** The spatial chart is the whole upper half-space. Finite conformal time restricts the auxiliary Minkowski image, not the physical metric. In the conformal product, causality is exactly spatial distance at most elapsed conformal time (minimizing hyperbolic arcs exist); diamonds are closed subsets of compact time strips times closed bounded hyperbolic balls. Time is temporal, giving ordinary global hyperbolicity. Every null projection is a minimizing hyperbolic geodesic on each segment, so there is no timelike shortcut. For any affine geodesic with spatial part $z$, $a^2 dz/d\lambda$ is spatially parallel, of constant norm $J$; $(dt/d\lambda)^2=J^2/a^2-g(\Gamma',\Gamma')$. Both speeds are bounded by the positive floor on $a$ and the constant norm identity. On finite affine intervals position and velocity remain in a compact tangent-bundle set; continuation gives **all** geodesics complete. [9, Galloway–Ling–Sbierski v4, Theorem 1, p. 1](https://arxiv.org/pdf/1704.00353v4#page=1) now gives same-dimensional Lorentzian $C^0$-inextendibility (smooth, time-oriented, timelike complete, globally hyperbolic). This is separate from the one line in (5).

**A15.** I find the earlier optional argument sound for each $d>0$. Take $b=U(0)>0$ with $(r+1)b^2-b=d$, $h=p=q=0$. Then $q'(0)=2d+b>0$ and the non-square part added to $p^2+h^2+rh^4/3$ in $hV$ is $(b-U)((r+1)(b+U)-1)\ge(b-U)d/b$ for $0<U\le b$. This prevents a return to zero. Use $V'\le Cb^2$, the bounded linear coefficient $2+2|r-1|b$ and include $|\log b|/2$ in the continuation bound. For $s\ge s_0>0$, put $m=(b-U(s_0))d/b$; then $(\log V)'\le-CbU'/(2m)$. Thus the same two ends and null argument work. The limiting equation becomes $h_*^2+rh_*^4=d$. This does **not** yield a small-scale family: $M|R_b|=6b\max(1,r)>3$, $\sigma^2|\ddot R_b/R_b|=2(r+1)b-1>1$, and $F_{c,b}=1-2(1+r)b<-1$.

**Open set, not stability.** On the fixed constraint $L=d$ take $h=q=0$, $p=\epsilon>0$ small and $(r+1)U^2-U=d+\epsilon^2$. This is a smooth constrained section since $2(r+1)U-1>0$. On a common short interval around zero $h'''>0$ by continuity from the quartic solution; $q(0)=0$ gives $p\ge\epsilon$ there. Fix a later finite time $s_1$ where the unperturbed $U<b$. Continuous dependence on the intervening compact intervals preserves the outward sign of $h$ and $U(\pm s_1)<b$ for small $\epsilon$. For **each such** orbit the simple crossing persists on a relatively open neighborhood in $L=d$ (allow $h,q$ to vary). On either outward tail the factorization above applies from $s_1$ with the initial $V$ added to the linear bound; use time reversal on the past tail. This gives global bounces nearby, not openness of quartic degeneracy, nor stability to inhomogeneous perturbations. More generally at **any** turning point of this constraint, $(1+r)U^2=U+p^2+d$ gives

$$F_c=-rU-d/U-(p-U)^2/U<0,\qquad M|X|=\max(1,r)U>1/2.$$

Thus nearby data cannot evade the coupling or joint smallness obstruction either.

## 3. Primary comparisons and application (S11)

- [1, v2, flat/open theorem and (6)](https://arxiv.org/pdf/2510.13971v2#page=2) has a bounded-curvature hypothesis; cite [Phys. Rev. D **113**, 083530 (2026)](https://doi.org/10.1103/mn3v-myzc). Use [2, v2, (2.1)–(2.6), Theorem 1, (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) for the independent-endpoint version: same affine weight and signature, complete slices, positive $C^2$ scale factor, null completeness. The lower-limit obstruction alone does not give absolute convergence or solve the source equation.
- [3, original scan pp. 10–11, (1)–(6), (12)–(15), (18)](https://www.jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) uses $+---$, conformal time and a negative RHS sign in (2). Text below (5) removes the fourth derivatives; $J_{00}=a^{-2}$ gives comoving $a^{-4}$, and (18) goes from a positive quadratic minimum to Milne, not these exponential cosmic-time ends. [5, §§III–IV, (3.1), (4.4)–(4.9)](https://arxiv.org/pdf/2308.11040v1#page=10) includes a closed no-radiation exact solution, not just perturbative models. [10, Cesar e Silva–Shapiro v2, (23)–(27), Fig. 3](https://arxiv.org/pdf/2012.10554v2) retains curvature before specializing to flat dynamics, with radiation optional; compare the higher derivatives, not just the word bounce.
- [11, Simon, dissertation pp. 81–82, (3–28)–(3–29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonUCSBPhDThesis1990.pdf#page=95) explicitly excludes nonzero $\Lambda$ from that flat-vacuum constraint. [12, Parker–Simon v1, (3.3)–(3.9), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1) treats general curvature; their third tensor has opposite sign and is on the left ($\hbar\alpha_3=-\beta$). At fixed $\Lambda$ substitute the classical vacuum directly, without dividing by $\dot a$: $X_0=\Lambda/3$, $Y_0=0$, $H^{(1)}=0$. First order gives $H^2=a^{-2}+X_0+\beta X_0^2$, strictly positive for $|\beta|X_0\ll1$. The unreduced bounce is not a small correction; the tuned $\Lambda$ itself scales with the couplings.
- [13, Santos et al. v2, (6)–(12), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2) distinguish focusing from matter NEC, assume positive metric derivative and use opposite FRW scalar sign. Here the $R-\alpha R^2/6$ sector has derivative $f$, not $F_c$; positivity fails and the Euler term is extra. [14, Carloni et al. v1, (12)–(13)](https://arxiv.org/pdf/gr-qc/0510130v1#page=3) require $\ddot a>0$, excluding this quartic minimum. [15, Hawking–Hertog–Reall v4, (2.1)–(2.3), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) continue a spherical instanton to **closed** de Sitter, not open slices.
- **Unchecked:** [4, Anderson II](https://doi.org/10.1103/PhysRevD.29.615), [16, Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [17, Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X), [18, Simon journal article](https://doi.org/10.1103/PhysRevD.41.3720). APS full texts unavailable; publisher/scan access for [17] blocked or excerpts without equations. [19, Gurovich–Starobinsky, p. 845, (1)–(4), (14)](https://www.jetp.ras.ru/cgi-bin/dn/e_050_05_0844.pdf#page=2) treats Bianchi I with logarithmic corrections; not a substitute for [17]. Do not rely on abstract-only comparisons, including the §1 late-time selection claim, or infer priority.

## 4. Evidence and request dispositions

**R1 / S12b.** Read-only `proof_status` for `anec-m2gh-u3-all`: project created 04:21:22 UTC on 2026-12-12, submission 181 at 04:22:32, plain 141 finished 04:24:15, paranoid 142 at 04:31:15, both accepted exit 0; recorded axioms `propext`, `Classical.choice`, `Quot.sound`. Removing numbered prefixes and restoring final LF reproduced `Challenge.lean` `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2` and `src/Main.lean` `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`. Lines 1–271 match. Challenge 48–64, 103–134, 158–191, 199–237, 245–282 match tensor signs, all components, complete line, AC competitors, integrability, chart endpoints, residual laws and **existential** $\Lambda$. Main 2744, 2863, 2961–2977, 3090–3103, 3162–3183 implement existence, tuned scale and three negations; not the full text of Theorem 1. Lean `v4.35.0`; `lakefile.toml` pins Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Status denied `lake-manifest.json` and `comparator.json`; resolved dependencies/config unchecked. [Public tree](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers) contains paper and report, not the package; no exact public challenge, proof, receipts and replay instructions established. **Internal-only, not publicly replayable.** No proof job run.

| Request | Disposition on this digest |
|---|---|
| R1, R2, R5 | Open: publish exact bundle and ordered revisions; add §1 scales, dictionary and energy table to draft. |
| R3, R4, R6 | A02/A01-specific edits not applicable; analogous derivative, full-domain and extension checks above. No sibling closure. |
| R7, R9 | Separate ODE proof justified; share synthesis notation and reduction. Title and abstract already cosmological, not propulsion. |
| R8 | Open, mandatory human specialist before submission. |
| R13a–e | **a** §5 change homogeneity to spatial isotropy; **b** distinguish analytical Taylor, parity and exact integral from exported root; **c** add published [1]; **d** R1; **e** optional A15 supported analytically above, not certified or incorporated. All remain unedited. |
| S04a–d | **a** lead with unrestricted fourth-order dynamics, wrong Euler sign, $6,3r$ and derivative ratio; add §2 completeness argument. **b** separate tuned theorem from A15. **c** constrained open-set argument above needs independent check, not a stability claim. **d** R13 and replace YAML-only title with series heading. Open in draft. |
| S10a–c | Share dictionary, hypothesis/coefficient map and one notation table; distinguish $U,D,F$ across texts. Keep ODE construction distinct and P05 separate. Mathematical result, not a physics or reproducibility claim. Synthesis-wide work remains open. |
| S11a–b | **a** primary gaps above; **b** comparisons above, Simon journal unavailable. Partial. |
| S12a–c | Physical report and attached calculation here; verify the separate mathematical report targets the identical hash. Tensor reduction and chronology above/below; public and human gates outstanding. |

**New A04-P1:** State the fixed-$G_N,\Lambda$ trace obstruction and the first-order vacuum comparison, not just a disclaimer. **New A04-P2:** Report separate coupling floors/bounds and the turning-point identity, including for perturbed data; avoid identifying a bounce value or a grid minimum with an exact global extremum.

## 5. Independent runnable calculation

Command: `python3 -` with this block on stdin (Python standard library, assertions enabled; run in isolated Python eval). In $\sigma=1$ units use the orthonormal FRW sectional data $R_{0i0i}=-(p+h^2)$, $R_{ijij}=D$ for $i\ne j$, no mixed terms and spatial Hessian $-hR'$. The first check contracts (1) before imposing dynamics, $j=q'$. Each polynomial difference has separate degrees at most $(4,2,1,1,2,1)$ in the loop variables, so the Cartesian grid suffices by interpolation, conditional on those geometric inputs. The second integrates (8) with $U'=-2hU$, $r=100$ by fixed-step RK4 on $0\le s\le2$; columns are steps/unit, sampled minimum $f$, its time, $F_c$ there and sampled maximum constraint drift. No error enclosure or stability inference.

```python
from itertools import product
n=0
for h,p,q,j,U,r in product(range(-2,3),range(-1,2),range(2),range(2),range(1,4),[1,2]):
    g=(-1,1,1,1); D=h*h-U; E=p+U
    B=p+h*h
    Ric=(-3*B,)+(B+2*D,)*3
    R=sum(a*b for a,b in zip(g,Ric)); J=sum(a*a for a in Ric)
    Rt=6*(4*h*p+q+2*h*U); Rtt=6*(4*p*p+4*h*q+j+2*p*U-4*h*h*U)
    Hess=(Rtt,)+(-h*Rt,)*3
    box=sum(a*b for a,b in zip(g,Hess))
    L=D+r*D**2+U**2+2*U*h*h+6*h*h*p+2*h*q-p*p
    rhs=-(1+2*r*D)*E-3*h*q-6*p*p-2*p*U+2*h*h*U+2*U*U
    for i,(a,b,c) in enumerate(zip(g,Ric,Hess)):
        H1x2=4*c-4*a*box+a*R*R-4*R*b
        H3x12=12*a*b*b-8*R*b-6*a*J+3*a*R*R
        assert 12*b-6*a*R-H1x2-r*H3x12 == (36*L if i==0 else -36*L-24*(j-rhs))
    n+=1
print(n,'jets:',4*n,'diagonal identities')

def sample(m):
    def field(z):
        h,p,q,u=z
        return p,q,-(1+200*(h*h-u))*(p+u)-3*h*q-6*p*p-2*p*u+2*u*(h*h+u),-2*h*u
    z=(0.,0.,0.,1.); low=[]; err=0.
    for i in range(2*m+1):
        h,p,q,u=z; d=h*h-u; f=1+2*(2*h*h+p-u)
        if not low or f<low[0]: low=[f,i/m,f+200*d]
        err=max(err,abs(d+100*d*d+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p-100))
        if i==2*m: break
        k=[field(z)]
        for b in (2,2,1): k.append(field([x+v/(b*m) for x,v in zip(z,k[-1])]))
        z=[x+(a+2*b+2*c+e)/(6*m) for x,a,b,c,e in zip(z,*k)]
    print(m,*(round(x,6) for x in low),format(err,'.2e'))
for m in (1000,2000,4000): sample(m)
```

Observed:

```text
360 jets: 1440 diagonal identities
1000 -15.189854 0.448 260.130719 1.84e-06
2000 -15.190282 0.4485 257.198051 1.17e-07
4000 -15.190282 0.4485 257.19805 7.33e-09
```
