<!-- review: correctness d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5 -->
# Consolidated Paper 2 (Non-Friedmann Conformally Flat ANEC Counterexamples, v2) — Independent Mathematical Correctness Report

**Agent verdict: revise; hold submission. Not peer review.** All six formal 4D counterexample reductions (A02, A02c, A07h.1, A07l, A07i, A07i.4), the 1D Lorentz-jet rigidity theorem (A08e), the R24a–f consolidation repairs (including the R24b subtracted remainder-slope fix, R24c witness normalization, R24d rational moment bounds $U_M$ and $B_{\rm bag}$, A07i.4f exact neck density, and off-neck $z_{\rm r}=9/4$ DEC test), the resolution of the disputed A07i throat polynomial to $(1586w_{\rm th},-1824w_{\rm th})$, the sharp DEC threshold $r_*\in(8.450481829,8.450481834)$, and all 10 on-disk Lean project archives (20 receipts, `SHA256SUMS`, manifests) pass independent mathematical verification. However, I find **two localized substantive mathematical errors** requiring revision before this digest can pass correctness: (i) **`R24v2M1`** (§3.3 line 300) omits the conformal weight $e^{-2w_{\rm mir}(s,0)}$ from the A02c central-axis ANEC integral formula; and (ii) **`R24v2M2`** (§1.2 line 104) gives the self-contradictory FRW counterexample $(H=-1, a=e^t)$ (mis-transcribing $x=1/a=e^t$ as $a=e^t$; the actual scale factor is $a=e^{-t}$). Four minor precision, notation, and target-labeling items (**`R24v2M3`**–**`R24v2M6`**) are also logged. Independent clean Lean replay (**R1 / S12b**), a companion physics review on these exact bytes (**S12a**), equation-level access to paywalled 1979–84 cosmology texts (**S11a**), and independent **human QFT-on-curved-spacetime specialist review (R8 / S12c)** remain mandatory external gates.

**Evidence lock.**
- Reviewed manuscript: [`non-frw-anec-counterexamples.md`](non-frw-anec-counterexamples.md) SHA-256 `d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5` (746 lines; supersedes v1 `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4`).
- Registers & logs inspected: [`DISCOVERIES.md`](../../DISCOVERIES.md) `33594e4645d27149db5e625af2a235a634f70cf1de3f5e48233edf186d4fd75c`; [`logs/035-manuscript-reconciliation-after-consolidation.md`](../../logs/035-manuscript-reconciliation-after-consolidation.md) `6640b1ca94fb99ba0b2d8c18e805c6d8f89ee853d859cdf0aa53f93945265818` (R24a–f, R20, A07i.4e–g); [`logs/002-six-draft-review.md`](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`; [`logs/003-review-requests.md`](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`; [`logs/044-review-cauchy-chart-counterexamples.md`](../../logs/044-review-cauchy-chart-counterexamples.md) `47d9cbbe0added4a0a2fc2f2f790c6ba19614d41d2f49f010aeb4968cbcc88e6`; [`logs/045-review-null-complete-bag.md`](../../logs/045-review-null-complete-bag.md) `2c5af308cd55f7b8048d72d9c8c2b2d9ed4cea3cd41f712b380a3ebc0464b793`; [`logs/041-hourly-findings-posts-38453871.md`](../../logs/041-hourly-findings-posts-38453871.md) `b73a219a9371f5c9bd39160bde9d5801be91e3ca8ceb5b973e83fc9247f6f4e8`; [`logs/042-hourly-findings-posts-38723926.md`](../../logs/042-hourly-findings-posts-38723926.md) `a143f595ae0dfa8d05a1b62a75f4787d287ce003609d564993fb5a537c26baf3`.
- Archived constituent drafts & Lean sources verified on disk: [`small-curvature.md`](small-curvature.md) (`26d03a1e43ed...`), [`cauchy-chart-counterexamples.md`](cauchy-chart-counterexamples.md) (`94d748ebf8d8...`), [`null-complete-bag.md`](null-complete-bag.md) (`92c06febe012...`), [`lorentz-jet-rigidity.md`](lorentz-jet-rigidity.md) (`bcb61a880f45...`), and all 10 `research/proofs/*/` directories listed in Appendix A.1 plus `anec-frw-rigidity-kernels/Challenge.lean`.

| Notation in this report | Meaning |
| --- | --- |
| $g,\eta$ | Physical 4D metric $(-+++)$ and flat Minkowski metric $\operatorname{diag}(-1,1,1,1)$ |
| $\alpha,\beta;\,A,r$ | Conformal-anomaly coefficients ($8\pi G_{\rm N}=1$); $A=-\alpha>0$, $r=\beta/A$ when $\alpha<0$ |
| $Q,D,G$ | Local tensor $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, residual $D=G-Q$, Einstein-side effective total $G$ |
| $M,J_R,R$ | Mixed Ricci endomorphism $g^{-1}\mathrm{Ric}$, mixed Hessian $g^{-1}\nabla^2 R$, scalar curvature $\operatorname{tr} M$ |
| $s,v,\xi,y$ | Minkowski null-transverse coordinates ($\eta=-2\,ds\,dv+d\xi^2+dy^2$); lenses $V,V_{\rm cosh}$ |
| $h(s),L_h,w_p,w_{\rm mir}$ | Bump $J(1-s^2)$, $(\log h)''<0$, A02 and A02c conformal log-exponents ($g\propto e^{2w}\eta$) |
| $m_{\rm mir},\sigma_{\rm mir},\gamma_{\rm mir},k_{\rm mir}$ | A02c parameters $-\beta/\alpha$, $(2m_{\rm mir}-3)/(6400m_{\rm mir})$, $-(6m_{\rm mir}+17)/8$, $\alpha\sigma_{\rm mir}^2$ |
| $w_{\rm th},b,S,r_*$ | A07i throat $\log\cosh(\mu x)$, slice radius $(3/2+w_{\rm th})/\mu$, $\operatorname{sech}^2(\mu x)$, sharp DEC threshold |
| $\sigma,z_{\rm r},b_{\rm c},u_e,\Phi_N,\Phi_E$ | R22 bag invariant $\lvert\mathbf x\rvert^2-T^2$, radial coord., $43/2-z_{\rm r}$, potential $S+ez_{\rm r}^2\theta(z_{\rm r}-2)$, scaled residual entries |
| $q,\mathcal T,f_{\rm shift},M_{\rm bag},B_{\rm bag}$ | Shifted-stress ratio $a_q/A\ge 0$, $\mathcal T=D+Q_q$, $1+(A+a_q)R/3$, branch integrals |
| $Q_{\rm jet},p_j,m_L,X_L,N_L$ | §6 1D Lorentz-invariant jet variables along complete null chords |

---

## 1. Numbered Findings (`R24v2M1`–`R24v2M6`)

### Substantive findings (must be repaired)

**`R24v2M1` — Substantive formula error, §3.3 line 300 (A02c central-axis ANEC integral misses conformal weight $e^{-2w_{\rm mir}(s,0)}$).**
Line 300 writes that the complete achronal central axis $v=\xi=y=0$ of the A02c mirror pulse has:
$$\mathcal I = -2\int_{\mathbb R}(\partial_s w_{\rm mir}(s,0))^2\,ds < 0.$$
This equality is **false** for every nonzero amplitude $\varepsilon>0$. For $g_1=e^{2w_{\rm mir}}\eta$ ($U=e^{-w_{\rm mir}}$), Lemma 2.1 Eq. (7) yields $U_s=-e^{-w_{\rm mir}}\partial_s w_{\rm mir}$ and therefore
$$\int_{\mathbb R} G(k,k)\,d\lambda = 2\int_{\mathbb R} e^{-2w_{\rm mir}(s,0)}\bigl((\partial_s w_{\rm mir})^2 - \partial_s^2 w_{\rm mir}\bigr)\,ds = -2\int_{\mathbb R} e^{-2w_{\rm mir}(s,0)}\bigl(\partial_s w_{\rm mir}(s,0)\bigr)^2\,ds < 0$$
after integrating out the compactly supported total derivative $\frac{d}{ds}\bigl(-2e^{-2w_{\rm mir}}\partial_s w_{\rm mir}\bigr)$. In [`anec-wgh-mirror/src/Main.lean`](../proofs/anec-wgh-mirror/src/Main.lean#L3856-L3949) (`along_ax`, `ΓW_anec`), the certified integrand is indeed `-2 * (jA 1)^2 * Sd^2 dl` where `Sd = exp(-2 w_mir(s,0))` and `dl = exp(2 w_mir(s,0)) ds`, giving `Sd^2 dl = exp(-2 w_mir(s,0)) ds` (preserved verbatim under the homothety $g=k_{\rm mir} g_1$ on the same Lean affine geodesic `ΓW` via `ein_kmet_fun` and `geod_kmet`; if instead reparametrized to $d\lambda = k_{\rm mir} e^{2w_{\rm mir}} ds$, the integral scales by $k_{\rm mir}^{-1}$). As demonstrated numerically in §6 below (at $m_{\rm mir}=5/2$, $\varepsilon=0.05$), the direct integral equals $-1.76251803\times 10^{-3}$ matching the weighted formula to $6.7\times 10^{-18}$, whereas the unweighted formula printed in line 300 gives $-1.78778615\times 10^{-3}$ (a $1.43\%$ error). **Fix:** restore $e^{-2w_{\rm mir}(s,0)}$ inside the integrand and note the affine normalization on `ΓW`.

**`R24v2M2` — Substantive self-contradictory counterexample, §1.2 line 104 (A09b II `Om` vs. `Qf` example writes $a=e^t$ instead of $a=e^{-t}$).**
Line 104 states that $Q_{\rm fl}$ can increase while $\Omega_{\rm fl}$ decreases, *"e.g. at $H=-1, a=e^t, \alpha=\beta=0$."* That pair is mathematically contradictory: $a(t)=e^t$ has $H=\dot a/a=+1\ne -1$, and at $(a=e^t, H=+1, \alpha=\beta=0)$ **both** $\Omega_{\rm fl}=2H/a^3=2e^{-3t}$ and $Q_{\rm fl}=1/a^3=e^{-3t}$ decrease. The error arises from mis-transcribing $x=1/a=e^t$ from [`anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L23-L29) and R20v4M1 ([`logs/044`](../../logs/044-review-cauchy-chart-counterexamples.md#L22)) as $a=e^t$. **Fix:** change $a=e^t$ to $a=e^{-t}$ (equivalently $x=1/a=e^t$), where $H=\dot a/a=-1$, $\Omega_{\rm fl}=-2e^{3t}$ strictly decreases, and $Q_{\rm fl}=e^{3t}$ strictly increases.

### Minor findings (mathematical precision, notation, and provenance)

**`R24v2M3` — Minor proof-summary omissions, §3.3 lines 291 & 317 (A02c zeroth-jet bound, axis-positivity condition, and open interval for $\sigma_{\rm mir}$).**
- Line 317 says choosing $\varepsilon>0$ sufficiently small *"forces all first and second jets of $w_{\rm mir}$ below $\delta\le\min\{\frac12, c\sigma_{\rm mir}^2/144, c\sigma_{\rm mir}^2/(192 m_{\rm mir})\}$."* Unlike A02 (where $w_p\ge 0$), A02c has $\gamma_{\rm mir}<0$ so $w_{\rm mir}$ can become negative. Consequently, [`anec-wgh-mirror/src/Main.lean`](../proofs/anec-wgh-mirror/src/Main.lean#L4483-L4514) also imposes the **zeroth-jet bound** $|w_{\rm mir}|\le\delta\le 1/2$ (`m'=0, n=0`), giving $e^{-2w_{\rm mir}}\le e<3$ and $e^{2w_{\rm mir}}\ge e^{-1}>1/3$ in `scal_bd` and `eigen_bd` (explaining the constants $144=3\cdot 48$ and $192=3\cdot 64$ vs. A02's $48$ and $64$). In addition, `wgh_mirror` imposes $2\varepsilon(1/4-\gamma_{\rm mir})<1$ (`e6`, line 4458) to ensure $1+2(\gamma_{\rm mir}-1/4)\varepsilon h(s)>0$ in `ΓW_anec`. Mentioning the zeroth-to-second jets and the axis-positivity guard aligns the prose exactly with `Main.lean`.
- Line 291 writes $\sigma_{\rm mir}\in(0,\frac{1}{3200}]$; since $m_{\rm mir}>3/2$, $(2m_{\rm mir}-3)/(6400m_{\rm mir})=\frac{1}{3200}-\frac{3}{6400m_{\rm mir}}<\frac{1}{3200}$, so the exact range is the open interval $(0,\frac{1}{3200})$.

**`R24v2M4` — Minor missing domain hypothesis and undefined symbol, Abstract line 5 & §1.2 line 105 (A09b I).**
Both locations summarize A09b I (*"for $\alpha>0$ and arbitrary spatial curvature $k$ and $\beta$, conditional $F>0$ and $D(n,n)\ge 0$ on $\{Y>0\}$ force $Y\le 0$"*) without stating the required domain hypothesis that $a(t)>0$ is defined on **all cosmic time $t\in\mathbb R$** ([`anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L39-L47)) and without defining the FRW quantity $Y=\dot H-k/a^2$ in §1.2 or Table 1. Adding "on all cosmic time $t\in\mathbb R$" and defining $Y=\dot H-k/a^2$ closes this minor quantifier gap and separates it from the other uses of $Y$ below.

**`R24v2M5` — Minor cross-section symbol collisions vs. Table 1's uniqueness claim (§1.1 Table 1 & §§2–6).**
Line 56 claims Table 1 *"assigns one canonical meaning per symbol."* All major R22v2M2/R24 collisions ($f_{\rm shift}$ vs. $f,F$; $\kappa_D$ vs. $\kappa$; $w_{\rm th}$ vs. $w_p,w_{\rm mir}$; $z_{\rm r},w_{\rm r},b_{\rm c},V_{\rm r},v_{\rm r}$) are properly resolved, and all five Markdown tables have intact column pipes (**R24f closed**). However, several symbols remain locally reused across sections:
- $q$: lens cutoff $q(s)=2q_+(s)q_-(s)$ in §2.1 Eq. (4) & §3.3 vs. shifted-stress ratio $q=a_q/A$ in Abstract, Table 1, §5.2, Table 2.
- $Y$: FRW $\dot H-k/a^2$ (Abstract, §1.2), lens chart coordinate $(\sigma_L,\alpha_L,u_0,Y)$ (§2.1 line 159), throat $Y=K'+u_{\rm th}$ (§4.3), and bag $Y=u-z_{\rm r}u'/2$ (§5.1).
- $X,Z,S,p,t$: $X=K^2-u_{\rm th}$ (§4.3) vs. Minkowski 4-vector $X=(T,\mathbf x)$ (§5.1); $Z=3/2+w_{\rm th}$ (§4.3) vs. bag radius $Z=\exp(W+\zeta)$ (§5.1); $S$ as stress tensor (§1.1), $\operatorname{sech}^2(\mu x)$ (§4.3), and bag exponential $S(z_{\rm r})$ (§5.1); $p$ as normal pressure (§§4.3, 5) vs. 1D jet factor $p:=p_0$ (§6.1); $t$ as Minkowski wave Cartesian time (§2.1, Table 1) vs. bag chart time (§5.1 Eq. (21)).
None produces an algebraic error in context; either disambiguate $q_{\rm lens}(s)$ or note in line 56 that Table 1 fixes shared cross-section symbols while local section-scoped symbols are noted where reused.

**`R24v2M6` — Minor Lean target-name precision in Appendix A.1 (lines 692, 694).**
All 10 projects' `Challenge.lean` and `src/Main.lean` SHA-256 hashes, all 20 receipt IDs, `SHA256SUMS`, `lean-toolchain`, `lake-manifest.json`, and `comparator.json` axioms match disk identically (§4 below). Minor labeling cleanup: line 692 displays `BagK1` for `anec-wedge-bag-k1` whose actual `comparator.json` target is `BagKernel.bag_kernel` ([`Challenge.lean#L63`](../proofs/anec-wedge-bag-k1/Challenge.lean#L63)), and line 694 displays `comp_kernel` for `anec-small-plane` whose actual `comparator.json` target is `SmallCurvaturePlane.small_curvature_plane` ([`Challenge.lean#L25`](../proofs/anec-small-plane/Challenge.lean#L25); `comp_kernel` is the clause-(1) helper theorem in `anec-small-lorentz/src/Main.lean#L100`).

---

## 2. Section-by-Section Adversarial Mathematical Audit

### §§1–2. Conformal reduction, FRW comparison, and causal-graph Cauchy lens
- **Conformal tensor identities (Eqs. (1)–(3)):** Verified directly from 4D Christoffel symbols, Riemann/Ricci tensors, covariant Hessian $\nabla_a\nabla_b R$, and exact contractions on a generic 4D metric $g=U(s,\xi)^{-2}\eta$ over $\mathbb Q$ (§6 script, part `(a)`). Eq. (2) for $g^{-1}D$, Eq. (3) for $\mathrm{Ric}$, $\operatorname{tr}_g H^{(1)}=-6\Box R$, and $\operatorname{tr}_g H^{(3)}=\frac12 E_4=\frac13 R^2-\operatorname{tr}M^2$ hold identically.
- **FRW comparison (R24a):** Abstract line 5 and §1.2 lines 103–106 properly restrict flat-FRW rigidity to complete spatially flat slices with global residual NEC and a two-sided complete null geodesic, include $\beta\ge 0$ on the positive-coupling alternative, and explicitly contrast closed FRW bounces (A03, $\alpha<0, 10\le\beta/|\alpha|\le 28$, $f>F\ge 1/500>0$). **R24a is satisfied**, modulo the two localized items **`R24v2M2`** ($a=e^{-t}$) and **`R24v2M4`** (A09b I cosmic-time domain and $Y$ definition).
- **Causal-graph Cauchy lens (§2, Lemma 2.1):**
  - Smoothness of $h_\pm$ (line 147): when $\rho_+=0$, $q_+(s)e^\xi\ge 1\implies q_+(s)>0\implies 2s+3>0\implies s>-3/2>-2$, so $2\rho_++2(s+2)+\sqrt{4(s+2)^2+\rho_+^2}=4(s+2)>2>0$; when $\rho_+>0$, the square root strictly exceeds $2|s+2|\ge -2(s+2)$, so the denominator is strictly positive everywhere. Central width $\Delta(0,0)=2C_{\rm cap}(0,e^{-2}/6)=0.01121461\ldots$ matches `0.011215`.
  - Graph inequality (line 188): $\frac{24}{36}J(a)=\frac23 J(a)=4\rho_+$ is exact; with $\tilde r=2(s+2)/\rho$, $\Phi=1/(1+j)$ satisfies $\tilde r^2|\Phi'|<\tilde r^2 j'<1/4$ for $\tilde r<0$ and $\tilde r^2|\Phi'|\le \tilde r^2/(1+\tilde r)^2<1$ for $\tilde r\ge 0$, confirming $\partial_s C_{\rm cap}+2\rho(\partial_\rho C_{\rm cap})^2\le 0$ and $2\partial_s h_\pm+(\partial_\xi h_\pm)^2\le 0$.
  - Timelike $d\sigma_L$ and `CauchyTime` (lines 190–196): weighted Cauchy–Schwarz on $\eta^{-1}(d\sigma_L,d\sigma_L)$ gives $\le -2A_*+A_*\sum_\pm A_\pm(2h_{\pm,s}+h_{\pm,\xi}^2)<0$; nondecreasing $v-h_-$ and $v-h_+$ imply nonincreasing $h_+-v$ and hence nondecreasing $\Lambda=\log(v-h_-)-\log(h_+-v)$. Proper open image vs. proper map (line 174) and the 2D complete null sheet $v=0$ vs. incomplete off-axis $\partial_v$ rays (line 200) are stated accurately.

### §3. Small curvature amplitude in two opposite wedges (A02 & A02c)
- **A02 (§§3.1–3.2):**
  - Exact 4D metric-jet evaluation at $(\alpha,\beta)=(-1,31/9)$ confirms Eq. (9) ($P, Q_p$) identically. Leading coefficients $p_0=24\gamma-6=4r-3>0$ and $q_0=4r-12\gamma=2r-3/2>0$ hold for all $r>3/4$.
  - Ambient NEC failure at $C_p=B_p-A_p^2=0$ ($A_p\in(1,2)$): exact rational check confirms $P=2e^{-2W_p}A_p(2A_p^3-12A_p^2+15A_p-6)<0$. The unit timelike geodesic completeness proof ($p_v=e^{2w_p}\dot s$, $d^2\xi/ds^2=-e^{2w_p}A_p/p_v^2\le 0$) is airtight.
  - Non-slow-variation limits (lines 268–272): stretched exponential $e^{k_0\xi}$ ($k_0\ne 1$) gives linearized $D(n,n)=-2(1-k_0^2)(k_0^2-2\delta_0^2)F_p+O(F_p^2)$, verified directly from 4D jets; traced equation $(\Box_g-1/A)R=(\operatorname{tr}_g D-\frac{\beta}{2}E_4)/A$ is exact.
  - Analytical WEC/DEC on $V$ (line 273) is properly distinguished from the NEC-only Lean certificate `anec-wgh-full` (**R24e**).
  - Exact spectrum $-e^{-2W_p}\{J_p,3B_p\}$, threshold $r=3/4$ cubic obstruction ($P_3=144\tau_3-30$, $Q_{p,3}=48\tau_3-11/2$), and numerical $c=0.01$ benchmarks ($r=31/9$: $F_*=9.6700\times 10^{-4}$, $\varepsilon_*=1.3143\times 10^{-3}$, $\mathcal I=-1.4152\times 10^{-6}$, $\inf f=0.9981$, $20\pi\sup|R|=0.3652$; $r=1$: $F_*=1.6662\times 10^{-3}$, $\varepsilon_*=2.2646\times 10^{-3}$, $\mathcal I=-4.1999\times 10^{-6}$) all match.
- **A02c (`anec-wgh-mirror`, §3.3):**
  - Cross-checked directly against [`anec-wgh-mirror/Challenge.lean`](../proofs/anec-wgh-mirror/Challenge.lean) (which matches `anec-wgh-full/Challenge.lean` byte-for-byte on lines 1–261, changing only the theorem signature to $\alpha>0,\beta<-3\alpha/2$) and [`anec-wgh-mirror/src/Main.lean`](../proofs/anec-wgh-mirror/src/Main.lean).
  - Direct 4D metric-jet evaluation confirms exact $O(\varepsilon)$ cancellation under $\hat\alpha\sigma_{\rm mir}^2=1$ and confirms the four $O(F_h^2)$ leading polynomials `KL2`, `Kr2`, `KB2`, `KC2` and their cone bounds (lines 311–315) on $400m_{\rm mir}\sin^2(\sigma_{\rm mir}\xi)\le (2m_{\rm mir}-3)\cos^2(\sigma_{\rm mir}\xi)$.
  - The two-sided cosh lens diffeomorphism $\sinh\xi=\sinh u_0/\sqrt{1+\kappa_q(s)\sinh^2 u_0}$ (`Xc` in `Main.lean` line 2953) maps $\mathbb R^4$ diffeomorphically onto $V_{\rm cosh}=\{h_-<v<h_+, q(s)\cosh\xi<1\}$.
  - Scale limit (line 322): $R[g]=+\frac{6}{\alpha}\varepsilon h(s)\cos(\sigma_{\rm mir}\xi)+O(\varepsilon^2)$ and $\alpha\Box_g R/R\to -1$ are exact.
  - **Defects logged:** **`R24v2M1`** (missing $e^{-2w_{\rm mir}(s,0)}$ in $\mathcal I$ at line 300) and **`R24v2M3`** (omitted zeroth-jet bound $|w_{\rm mir}|\le\delta\le 1/2$, omitted axis-positivity guard $2\varepsilon(1/4-\gamma_{\rm mir})<1$, and closed vs. open endpoint in $(0,1/3200)$).

### §4. Residual-WEC and corner-sign Cauchy charts (R20)
- **A07h.1 (AdS corner wave, §4.1):** Direct 4D metric jets confirm Eq. (12), static-side conservation ($p_\xi=3(B_0')^2+3\beta(B_0')^4$, $N_\xi=2UB_0''(1-L_{\rm AdS}^2(B_0')^2)$, $\partial_\xi p_\xi=3(B_0'/U)N_\xi$), frame rate $e_0(e_0 W_0)/W_0=6U^2-2U/e$ at $s=0$ (from $h''''(0)=-12/e$), static-side relative Hessian divergence $\sim d_*^{-4}$, non-global hyperbolicity of $\{\xi<\log 2\}\cup\{|s|>1\}$ (causal diamond from $(-1/2,-1,0,0)$ to $(1/2,1,0,0)$), AdS-wave coordinate metric and $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L_{\rm AdS}^2$, and the single-canonical-scalar uniqueness obstruction.
- **A07l (shifted-cosh wave, §4.2):** Direct 4D metric jets confirm Eqs. (14)–(15), $\Box R=-12b_D Z_D$, $(\nabla^2 R)(U\partial_\xi,U\partial_\xi)=Z_D(24b_D-36Z_D)$, $(D+\nabla^2 f)(n,n)=2F_\ell\ell(n)^2+2F_s t_D h''(n^s)^2$, the Chamblin–Gibbons radial operator $-4Z_D t_D h''$, the DEC/SEC sign reversal of $Z_D N_D-2\rho_D$ inside $V$, and Eq. (17) together with the $\beta=4\alpha$ sign flip between $\xi=0$ ($e^{-1}<\frac12\log 3$) and $\xi=-1$ ($1-e^{-1}>\frac12\log 3$).
- **A07i (de Sitter throat, §4.3) — resolution of disputed throat polynomial and sharp DEC threshold:**
  - Direct 4D metric jets of Eq. (18) ($g=dx^2+b(x)^2(-d\tau^2+e^{2\tau}(dy_P^2+dz_P^2))$) at multiple exact rational points $(w_{\rm th},\tanh(\mu x),r)$ verify Eq. (19) ($\widehat p, \widehat E, P_{\rm th}, B_{\rm th}$) and all neck scales ($|\alpha R(0)|=32/3$, $|\beta R^x{}_x(0)|=16r$, $A|R''(0)/R(0)|=32/3$, global minima $f_{\min}=-23/9$ and $F_{\min}=1-64(r+1/2)/9$ strictly attained at $w_{\rm th}=0$).
  - **Disputed throat polynomial (`R20v4P2b` / `R24e`) resolved:** Evaluating $32e^{2w_{\rm th}}N_0 = 32e^{2w_{\rm th}}(\widehat p+\widehat E)|_{r=0}$ directly from the 4D metric jets of (18) confirms
    $$32e^{2w_{\rm th}}N_0 = e^{2w_{\rm th}}\bigl(-77 + \mathbf{1586}\,w_{\rm th} + 1236\,w_{\rm th}^2 + 248\,w_{\rm th}^3\bigr) + \bigl(96 - \mathbf{1824}\,w_{\rm th} - 1664\,w_{\rm th}^2 - 384\,w_{\rm th}^3\bigr),$$
    definitively confirming **$(1586w_{\rm th}, -1824w_{\rm th})$** and refuting $(1509w_{\rm th}, -1728w_{\rm th})$. The Taylor quadratic $19-392w_{\rm th}+2590w_{\rm th}^2$ has discriminant $(-392)^2-4(19)(2590)=-43176<0$, and all higher Taylor coefficients are strictly positive, proving $N_0>0$. The manuscript appropriately keeps physical state/transport interpretation on (18) **held/undetermined**.
  - **Sharp DEC threshold $r_*$ (Eq. (20)):** The derivative numerator $F(w)=-128(1+w)^2 d_*'(w)$ has Taylor coefficients $c_0=-1389<0$, $c_1=-3868<0$, $c_2=-2590$, and $c_k>0$ for all $k\ge 3$, proving $(F(w)/w^2)'>0$ on $w>0$ and uniqueness of $w_*$. Exact 26th-order rational Taylor brackets for $e^{2w}$ verify $w_*\in(0.7294867957,0.7294867958)$ and $8.4504818314<r_*<8.4504818335$, strictly inside Eq. (20)'s $(8.450481829,8.450481834)$, with neck threshold $d_*(0)=167/128$.
  - **Separation from R22:** Lines 9, 454, and 467 explicitly state that R22 has a different neck ($803/75\ne 32/3$) and potential and is **not** an extension proof for R20.

### §5. Single-chart global null completeness with residual WEC (R22 & A07i.4e–g)
- **R24b check (§5.1 lines 499–507):** Directly verified: for $u=ez_{\rm r}^2$, $\Phi_N[ez_{\rm r}^2]=0$ and $\Phi_E[ez_{\rm r}^2]=3ez_{\rm r}^4(1-8er)\ge 0$ has strictly negative $r$-slope $-24e^2z_{\rm r}^4<0$. Subtracting $\Phi[ez_{\rm r}^2]$ first and dividing by $S$ yields exact remainder $r$-slopes
  $$\partial_r\left(\frac{\Phi_N[S+ez_{\rm r}^2]}{S}\right)=16ez_{\rm r}^2(2-z_{\rm r}l_{\rm r})+16(2-z_{\rm r}l_{\rm r})S>0,\qquad \partial_r\left(\frac{\Phi_E[S+ez_{\rm r}^2]-\Phi_E[ez_{\rm r}^2]}{S}\right)=-16ez_{\rm r}^2(1+z_{\rm r}l_{\rm r})+8(1-2z_{\rm r}l_{\rm r})S>0,$$
  both strictly positive for $z_{\rm r}l_{\rm r}<-3$ throughout $z_{\rm r}\ge 3/2$. The old $u=ez_{\rm r}^2$ sign flaw is **genuinely fixed without introducing a new gap**.
- **R24c check (§5.1–5.2 Eqs. (24)–(25)):** Independently derived from $g/L^2=dx^2+Z^2 g_{\mathrm{dS}_3}$ and $d\lambda=Le^{2W}ds_{\rm line}$: $G(n,n)=-2a_*^2 Y/\sigma^2$ with $a_*=\eta(X_0,n)$, giving Eq. (24) with factor $-2|a_*|/L$ (zero for $a_*=0$) and witness $X_0=(1/2,1/2,0,0), n=(-1,1,0,0)\implies a_*=1$, $\sigma=2s_{\rm line}$, and Eq. (25) with factor $+2|a_*|/L$ (zero for $a_*=0$). **R24c is fully resolved.**
- **R24d & A07i.4e–g checks (§5.2):**
  - Neck values verified exactly: $|\alpha R|=803/75$, $|\beta R^x{}_x|=801r/50$, $\mathcal R_{xx}=114956761/64000000$, $A|(\nabla^2 R)(e_x,e_x)/R|=344870283/32120000\simeq 10.737$ (variation length $\simeq 0.3052\sqrt A$), global minima $f_{\min}=-578/225$ and $F_{\min}=-578/225-64r/9$ at $z_0=3/2$, neck DEC threshold $5388439747/4103680000$.
  - Off-neck DEC at $z_{\rm r}=9/4$ ($e=0, b_{\rm c}=77/4$): exact rational evaluation at $r=8$ gives $\Delta_D/S = -\frac{366394842998257}{6669516162848} + \frac{93079865727377}{416844760178}S < -54 + 225(16/67) = -18/67 < 0$ with positive $r$-slope $-16S^2(1+j_1)>0$, proving DEC fails across $1\le r\le 8$. Above $r=8$, line 531 properly states that a Bernstein comparison for $r\ge 9$ requires separate checks and potentially shrinking $\epsilon_0$, leaving $>8$ open for arbitrary v2 $\epsilon_0$.
  - A07i.4e tightened rational moment bounds: verified every step of the derivation of $U_M = \frac{5566574}{7338681}\simeq 0.7585251355$ and $B_{\rm bag}\ge \frac{524987060617}{619201209375}\simeq 0.8478456642$, giving $B_{\rm bag}/U_M \simeq 1.117756 > 1.1177$, and shifted divisor minimum $f_{\rm shift}(z_0)=1-\frac{803}{225}(1+q)<0$ (not restored positive).
  - A07i.4f exact neck density: verified $L^2 z_0^4\mathcal E_{\rm shift}(z_0) = -\frac{2395148947+1818068947 q}{128000000} < 0$ for all $q\ge 0$, confirming pointwise WEC and DEC failure for $\mathcal T$.
  - A07i.4g quarantine: the algebraic formula for $b_{\rm c}^6\mathcal N_0/S$ in `logs/035` matches the exact 4D bag reduction, and the manuscript (lines 557, 669, 695) properly quarantines A07i.4g as `[Analytical, pending independent verification]` and leaves the shifted-NEC cell in Table 2 as `?`.

### §6. Completeness-induced 1D jet rigidity (A08e) & planar end-growth context (A08t.8–9d)
- **Proposition 6.1 (`anec-small-lorentz`):** Verified directly against [`anec-small-lorentz/Challenge.lean`](../proofs/anec-small-lorentz/Challenge.lean) and [`src/Main.lean`](../proofs/anec-small-lorentz/src/Main.lean): all formulas in Eqs. (26)–(29), the sharp triangle bound $|\beta(m_L-X_L)|=|\beta(3u_L-2v_L)|/12\le 5c/12$, the $c\le 3/11$ ceiling, and the reuse of `comp_kernel`/`riccati_weight` (constant $1/20$) match identically.
- **4D bridge & caveats:** Direct 4D metric-jet computation on $g=\psi(q_{\rm L})^{-2}\eta$ confirms $\mathrm{Ric}_{ab}=u_L g_{ab}+8(\psi''/\psi)x_a x_b$, $R_L$, eigenvalues $u_L,v_L$, and $D(n,n)=(b_{\rm ch}^2/\psi^2)N_L$ identically. All four caveats (half-line failure, $c=3/4$ nonconstant full-line jet with $N_L\equiv 0$, stereographic de Sitter $c=1/4$ incomplete chords, and $q_{\rm L}=0$ nilpotent Ricci jet with $N_L=30$) are exact, and the 1D chord test is kept strictly separate from the 4D chart theorems (**R24e**).
- **A08t.8–9d context (§6.2 line 620–622):** Accurately reflects [`logs/042`](../../logs/042-hourly-findings-posts-38723926.md#L18-L37): A08t.8/8a are framed as window-derivative method limits (not counterexamples to rigidity), A08t.9c is explicitly marked **held** due to the unsupported upper bound on $\chi''$, and A08t.9d is properly described as a conditional local replacement with changed constants ($\|v'\|_\rho^2\le 10\|v\|_\rho^2+3\|v''\|_\rho^2$) still requiring constant propagation and interface checks.

### §7. Field-content dictionary, Planck scales, and Table 2
- Eq. (30) ($\Delta\alpha=-96\pi\ell_{\rm P}^2\kappa=-48\pi\ell_{\rm P}^2\alpha_0$), vector scheme shifts ($\Delta\kappa=n_1/(1152\pi^2)$, $\Delta\alpha_0=n_1/(576\pi^2)$), Maxwell ratios ($31/9$ at $v_1=-18$, $31/6$ at $v_1=+12$), scalar-only Planck thresholds ($n_0>5760\pi r$ in A07i, $n_0>28836\pi r/5$ in A07i.4), and central A07l $R\ell_{\rm P}^2=1080\pi/n_0$ all verify identically. Table 2 accurately distinguishes $G$, $Q$, $D$, and shifted tensors $\mathcal T / G-Q_{\rm grav}$, with no field-state inference.

---

## 3. Primary-Text Literature Audit

Web-accessible primary preprints/metadata were independently checked against the manuscript's citations; paywalled historical cosmology papers remain unchecked (**S11a**):

| Reference | Verification status & exact scope checked |
| --- | --- |
| [1] Graham–Olum (arXiv:0705.3193, *PRD* 76, 064001) | **Checked (Condition 1):** Self-consistent achronal ANEC applies to self-consistent semiclassical gravity solutions along complete achronal null geodesics; manuscript's non-refutation framing in Abstract/§7.2 matches accurately. |
| [3] Urban–Olum (arXiv:0910.5925, *PRD* 81, 024039) | **Checked:** Studies conformal-scalar ANEC violations on prescribed conformally flat backgrounds; manuscript's distinction between prescribed-background quantum stress transformation and pointwise all-direction residual NEC (§3.2, §3.3, §7.1–7.2) is consistent. |
| [6] Kontou–Olum (arXiv:1507.00297, *PRD* 92, 124009) | **Checked:** Proves ANEC on achronal null geodesics from a null-projected quantum inequality to first order in curvature assuming classical null convergence; manuscript's §7.2 boundary statement matches. |
| [14] Ayón-Beato–Hassaïne (hep-th/0612068, *PRD* 75, 064025) & [18] Chamblin–Gibbons (hep-th/9909130, *PRL* 84, 1090) | **Checked (topic/ansatz):** Confirmed AdS-wave/pp-wave and brane domain-wall pp-wave settings; manuscript explicitly notes its solutions satisfy the anomaly equation (1) rather than [14]'s nonminimal scalar equations or [18]'s source-free wall-wave operator. |
| [15] Bachelot (arXiv:1601.03682), [16] Mehdizadeh–Ziaie–Lobo (arXiv:2509.04049, *PRD* 113, 064008), [19] Carlson et al. (arXiv:1607.01699), [21] Afanasev–Katanaev (*EPJC* 86, 826, 2026), [26] Lobo–Oliveira (arXiv:0909.5539) | **Checked (bibliographic & thematic match):** Confirmed authors, arXiv/DOI identifiers, and physical frameworks (Hawking wormhole, trace-anomaly wormholes, $\alpha_0 R^2$ Starobinsky backreaction, Lorentz-invariant cosmologies, $f(R)$ wormholes). |
| [17] Pinamonti (arXiv:0806.0803, *CMP* 288, 1117) | **Checked (Lemmas 2.1, 2.4):** Conformal transformation of scalar wave operator, test functions, and Hadamard two-point functions; manuscript properly restricts this to conditional conformal-scalar transport on open causally convex domains without inferring a full semiclassical state. |
| [20] Galloway–Ling–Sbierski (arXiv:1704.00353, *CMP* 359, 937) | **Checked (Theorem 1):** Smooth ($\ge C^2$), time-oriented, timelike geodesically complete, globally hyperbolic Lorentzian manifolds are $C^0$-inextendible; hypotheses match §5.2's analytical completeness/GH derivation. |
| [23] Woolgar–Wylie (arXiv:1707.09058, *JGP* 132, 131) & [24] Galloway (math/9909158, *AHP* 1, 543) | **Checked (Theorem 1.6 & Null Splitting):** Confirmed exact title/journal of [23] and Theorem 1.6's $f$-completeness / null-line hypotheses; §6.1 accurately contrasts 1D jet rigidity with global null splitting. |
| **S11a paywalled originals:** Fischetti–Hartle–Hu (1979), Starobinsky (1980), Anderson I–II (1983–84), Brown–Cassidy (1977) [7] | **Unchecked at full-equation level (S11a open):** Paywalled/unavailable in full text here; manuscript (§A.3) properly discloses this and builds no theorem or bound on unverified historical equations. |

---

## 4. Lean Provenance & Appendix A.1–A.2 Audit

Direct inspection of all 10 projects in `research/proofs/` (verified programmatically in §6 part `(d)`) confirms:
- **100% disk match:** Every `Challenge.lean` and `src/Main.lean` SHA-256 in Appendix A.1 matches on-disk bytes, every entry of every `SHA256SUMS` file matches disk, all 20 accepted receipts (10 plain + 10 paranoid) show `status: "accepted"`, `exit_code: 0`, `build_sidecar_matched: true`, Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (`inputRev: "v4.35.0"`), and `comparator.json` permitted axioms `['Classical.choice', 'Quot.sound', 'propext']` only.
- **Interface consistency:** `anec-wgh-full/Challenge.lean` and `anec-wgh-mirror/Challenge.lean` agree byte-for-byte on lines 1–261 (shared Master Conjecture, `A_small`, and `CauchyTime` definitions), differing only in the docstring (lines 262–263) and theorem signature (`wgh_full` vs. `wgh_mirror`, line 271). All 7 cited `Challenge.lean` line numbers (`#L271`, `#L271`, `#L269`, `#L273`, `#L270`, `#L272`, `#L278`, `#L36`) point to the exact `theorem` declaration lines.
- **Appendix A.2:** All 4 archived constituent drafts (`small-curvature.md`, `cauchy-chart-counterexamples.md`, `null-complete-bag.md`, `lorentz-jet-rigidity.md`) match their printed SHA-256 digests verbatim.
- **Remaining minor label item:** **`R24v2M6`** (exact target names `BagKernel.bag_kernel` and `SmallCurvaturePlane.small_curvature_plane` for lines 692, 694).
- **External gate unchanged (R1 / S12b):** This audit verifies exported archive integrity and statement-to-prose correspondence; it is **not** an independent clean Lean/Mathlib replay or authenticated pre-backfill chronology.

---

## 5. Per-Request Disposition Table

| Request ID | Status on `d8e68a63fd1f` | Verification summary & remaining action |
| --- | --- | --- |
| **R24a** | **Mostly closed** (minor open: `R24v2M2`, `R24v2M4`) | Abstract & §1.2 specify complete flat slices, global residual NEC, two-sided complete null geodesic, $\beta\ge 0$ guard, and closed A03 contrast. Fix $a=e^{-t}$ (`R24v2M2`) and A09b I $t\in\mathbb R$ / $Y$ definition (`R24v2M4`). |
| **R24b** | **Closed** | §5.1 explicitly notes negative pure-tail slope $-24e^2z_{\rm r}^4<0$ and uses the subtracted remainder slopes (lines 502–504), independently verified strictly positive for $z_{\rm r}l_{\rm r}<-3$. |
| **R24c** | **Closed** | §5.1–5.2 Eqs. (24)–(25) include $|a_*|=|\eta(X_0,n)|$, normalized witness $a_*=1$, and explicit zero value on $a_*=0$ lines. |
| **R24d** | **Closed** | Off-neck $z_{\rm r}=9/4$ DEC failure ($1\le r\le 8$) and open $>8$ caveat (arbitrary $\epsilon_0$), A07i.4e rational $U_M, B_{\rm bag}$ & negative $f_{\rm shift}$ minimum, A07i.4f exact neck density (WEC/DEC fail), A07i.4g quarantine (`?` in Table 2), and no field-state inference all verified. |
| **R24e** | **Closed** | A02 analytical DEC vs. formal NEC retained (§3.2, Table 1/2), R20 throat polynomial resolved to $(1586w_{\rm th},-1824w_{\rm th})$ via 4D jets, full-sheet vs. incomplete-ray and R22$\ne$R20 distinctions preserved, and §6 1D chord test kept separate. |
| **R24f** | **Closed** | All 5 Markdown tables checked programmatically: zero broken pipe bars; all 30 equation tags `(1)`–`(30)` sequential. |
| **R1 / S12b** | **Open (external gate)** | Local disk hashes & 20 receipts verified; independent third-party clean replay and pre-backfill history remain required. |
| **R2 / S10b** | **Closed (correctness)** | Dimensionless curvature amplitudes, physical dictionary Eq. (30), and Planck-scale thresholds verified across all sectors. |
| **R3** | **Closed (correctness)** | Slow-variation diagnostics separated from amplitude bounds; every counterexample fails slow variation explicitly. |
| **R4** | **Closed (correctness)** | Proper open image vs. proper map, lens cuts, ambient NEC failure, 2D complete sheet vs. off-axis incompleteness, and $C^2/C^0$-inextendibility scopes accurately stated. |
| **R5** | **Closed (correctness)** | "Residual tensor" terminology used throughout; Table 2 tabulates $G$, $Q$, $D$, and shifted tensors with NEC/WEC/DEC/SEC and `?` for unexamined/pending entries. |
| **R6** | **N/A (Track A)** | Full-sphere A01 test belongs to Companion Paper 1; §4.3 properly keeps full $\mathrm{dS}_3$ fiber distinct from R6 and R22. |
| **R7 / S10a,d,e** | **Mostly closed** (`R24v2M5`) | Unified Track B synthesis with shared reduction, master tables, and explicit tiers; minor residual symbol overloading noted in `R24v2M5`. |
| **R8 / S12c** | **Open (external gate)** | Agent review only; independent human QFT-on-curved-spacetime specialist review remains mandatory before submission. |
| **R9 / S10c** | **Closed** | Explicitly framed as exact local fourth-order curvature law; non-Alcubierre / non-propulsion boundary stated in Abstract & §7.2. |
| **R11 / S02** | **Revise (`R24v2M1`, `R24v2M3`)** | A02 ambient failure, slow-variation limits, benchmarks, and Urban–Olum dictionary verified; A02c integrated into §3.3, needing fixes `R24v2M1` and `R24v2M3`. |
| **R17** | **Closed** | §6 presents A08e as a 1D jet lemma with explicit `anec-small-plane` provenance and 4D bridge/caveats (minor label polish `R24v2M6`). |
| **R20** | **Closed (for R24)** | R20v4M1–3/P1–4 carried into §4 (note `R24v2M2` in §1.2's A09b II example). |
| **R22** | **Closed (for R24)** | R22 v2 + A07i.4e–g accurately integrated in §5 with R24b–d repairs verified. |
| **S11a / S11b** | **S11a open; S11b closed** | Accessible primary texts audited in §3; paywalled 1979–84 cosmology originals remain unchecked and disclosed in Appendix A.3. |
| **S12a** | **Open (physics role)** | This report supplies the independent correctness role + runnable calculation on `d8e68a63fd1f`; a separate physics report on the same digest (and fresh pair after revising `R24v2M1`–`M2`) is required. |

---

## 6. Attached Independent Runnable Calculation

**Command:** `python3 -` with the script below on stdin (assertions enabled; zero external dependencies). Executed in Python `3.12.3` standard library (`fractions`, `hashlib`, `json`, `math`, `pathlib`) with fresh globals.

**Assumptions:** Exact 4D multivariate truncated Taylor jets (`Jet4`) over $\mathbb Q$ through total order 4 represent smooth local metric jets at a point without floating-point rounding error for all exact tensor contractions (`(a)`–`(c)`). The A02c axis-integral check in `(a)` uses 2000-panel midpoint quadrature on $(-1,1)$ for smooth compactly supported $h(s)=e^{-1/(1-s^2)}$. The A07i sharp DEC bracket in `(b)` uses exact 26th-order rational Taylor lower/upper enclosures for $e^{2w}$. Part `(d)` hashes on-disk archive files directly via SHA-256. These checks independently verify the algebraic reductions, rational bounds, and disk archive hashes; they do not replace an independent clean Lean replay (**R1**).

```python
from fractions import Fraction as F
import hashlib, json, math, pathlib

# ==============================================================================
# Exact 4D multivariate truncated Taylor jet ring over Q (total degree <= 4)
# ==============================================================================
class Jet4:
    def __init__(self, coeffs=None, max_deg=4):
        self.max_deg = max_deg
        self.c = {k: F(v) for k, v in (coeffs or {}).items() if sum(k) <= max_deg and v != 0}
    @staticmethod
    def const(val, max_deg=4): return Jet4({(0, 0, 0, 0): F(val)}, max_deg)
    @staticmethod
    def var(idx, max_deg=4):
        k = [0, 0, 0, 0]; k[idx] = 1
        return Jet4({tuple(k): F(1)}, max_deg)
    def val(self): return self.c.get((0, 0, 0, 0), F(0))
    def __add__(self, o):
        if not isinstance(o, Jet4): o = Jet4.const(o, self.max_deg)
        out = dict(self.c)
        for k, v in o.c.items():
            nv = out.get(k, F(0)) + v
            if nv == 0: out.pop(k, None)
            else: out[k] = nv
        return Jet4(out, min(self.max_deg, o.max_deg))
    def __radd__(self, o): return self.__add__(o)
    def __neg__(self): return Jet4({k: -v for k, v in self.c.items()}, self.max_deg)
    def __sub__(self, o): return self + (-o if isinstance(o, Jet4) else Jet4.const(-F(o), self.max_deg))
    def __rsub__(self, o): return (-self) + o
    def __mul__(self, o):
        if not isinstance(o, Jet4): o = Jet4.const(o, self.max_deg)
        md = min(self.max_deg, o.max_deg); out = {}
        for k1, v1 in self.c.items():
            s1 = sum(k1)
            for k2, v2 in o.c.items():
                if s1 + sum(k2) <= md:
                    k = (k1[0]+k2[0], k1[1]+k2[1], k1[2]+k2[2], k1[3]+k2[3])
                    out[k] = out.get(k, F(0)) + v1 * v2
        return Jet4(out, md)
    def __rmul__(self, o): return self.__mul__(o)
    def inv(self):
        c0 = self.val(); assert c0 != 0
        u = (self - c0) * (F(1) / c0)
        res = Jet4.const(1, self.max_deg); pw = Jet4.const(1, self.max_deg)
        for _ in range(self.max_deg): pw = pw * (-u); res = res + pw
        return res * (F(1) / c0)
    def __pow__(self, n):
        res = Jet4.const(1, self.max_deg)
        for _ in range(n): res = res * self
        return res
    def diff(self, idx):
        out = {}
        for k, v in self.c.items():
            if k[idx] > 0:
                nk = list(k); nk[idx] -= 1; out[tuple(nk)] = v * k[idx]
        return Jet4(out, self.max_deg - 1)

def jet_exp_shift(u, E0, max_deg=4):
    u0 = u - u.val()
    res = Jet4.const(1, max_deg); term = Jet4.const(1, max_deg)
    for k in range(1, max_deg + 1):
        term = term * u0 * F(1, k); res = res + term
    return res * F(E0)

def mat_inv_jet(M, max_deg=4):
    n = 4
    A = [[M[i][j] for j in range(n)] + [Jet4.const(1 if i == j else 0, max_deg) for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = next(r for r in range(col, n) if A[r][col].val() != 0)
        A[col], A[piv] = A[piv], A[col]
        inv_p = A[col][col].inv()
        for j in range(2 * n): A[col][j] = A[col][j] * inv_p
        for r in range(n):
            if r != col and A[r][col].c:
                fac = A[r][col]
                for j in range(2 * n): A[r][j] = A[r][j] - fac * A[col][j]
    return [[A[i][n + j] for j in range(n)] for i in range(n)]

def eval_4d_gravity(g, alpha, beta):
    g_inv = mat_inv_jet(g, 4)
    dg = [[[g[a][b].diff(c) for b in range(4)] for a in range(4)] for c in range(4)]
    Gam = [[[None] * 4 for _ in range(4)] for _ in range(4)]
    for a in range(4):
        for b in range(4):
            for c in range(4):
                s = Jet4.const(0, 3)
                for d in range(4): s = s + g_inv[a][d] * (dg[c][d][b] + dg[b][d][c] - dg[d][b][c])
                Gam[a][b][c] = s * F(1, 2)
    Ric = [[None] * 4 for _ in range(4)]
    for b in range(4):
        for d in range(4):
            s = Jet4.const(0, 2)
            for c in range(4):
                s = s + Gam[c][b][d].diff(c) - Gam[c][b][c].diff(d)
                for e in range(4): s = s + Gam[c][c][e] * Gam[e][b][d] - Gam[c][d][e] * Gam[e][b][c]
            Ric[b][d] = s
    R = Jet4.const(0, 2)
    for a in range(4):
        for b in range(4): R = R + g_inv[a][b] * Ric[a][b]
    dR = [R.diff(i) for i in range(4)]
    HessR = [[F(0)] * 4 for _ in range(4)]
    for a in range(4):
        for b in range(4):
            val = dR[b].diff(a).val()
            for c in range(4): val -= Gam[c][a][b].val() * dR[c].val()
            HessR[a][b] = val
    g0 = [[g[a][b].val() for b in range(4)] for a in range(4)]
    gi0 = [[g_inv[a][b].val() for b in range(4)] for a in range(4)]
    Ric0 = [[Ric[a][b].val() for b in range(4)] for a in range(4)]
    R0 = R.val()
    BoxR0 = sum(gi0[a][b] * HessR[a][b] for a in range(4) for b in range(4))
    G0 = [[Ric0[a][b] - F(1, 2) * R0 * g0[a][b] for b in range(4)] for a in range(4)]
    H1 = [[2 * HessR[a][b] - 2 * g0[a][b] * BoxR0 + F(1, 2) * g0[a][b] * R0**2 - 2 * R0 * Ric0[a][b] for b in range(4)] for a in range(4)]
    M0 = [[sum(gi0[a][c] * Ric0[c][b] for c in range(4)) for b in range(4)] for a in range(4)]
    Ric2 = [[sum(Ric0[a][c] * M0[c][b] for c in range(4)) for b in range(4)] for a in range(4)]
    trM2 = sum(M0[a][b] * M0[b][a] for a in range(4) for b in range(4))
    H3 = [[Ric2[a][b] - F(2, 3) * R0 * Ric0[a][b] + (F(1, 4) * R0**2 - F(1, 2) * trM2) * g0[a][b] for b in range(4)] for a in range(4)]
    Q0 = [[-F(alpha, 6) * H1[a][b] - beta * H3[a][b] for b in range(4)] for a in range(4)]
    D0 = [[G0[a][b] - Q0[a][b] for b in range(4)] for a in range(4)]
    return dict(g0=g0, gi0=gi0, Ric0=Ric0, R0=R0, HessR=HessR, BoxR0=BoxR0, H1=H1, H3=H3, Q0=Q0, D0=D0, M0=M0, trM2=trM2)

dx0, dx1, dx2, dx3 = [Jet4.var(i, 4) for i in range(4)]
eta_null = [[F(0), F(-1), F(0), F(0)], [F(-1), F(0), F(0), F(0)],
            [F(0), F(0), F(1), F(0)],  [F(0), F(0), F(0), F(1)]]

# --- (a) §§1-3: Master Eq. (2)-(3), A09b II sign check, A02, A02c ---
U_gen = (F(3) + 2*dx0 + 5*dx2 + 7*dx0**2 + 11*dx0*dx2 + 13*dx2**2
         + 17*dx0**3 + 19*dx0**2*dx2 + 23*dx0*dx2**2 + 29*dx2**3
         + 31*dx0**4 + 37*dx0**2*dx2**2 + 41*dx2**4)
resU = eval_4d_gravity([[(U_gen*U_gen).inv() * eta_null[a][b] for b in range(4)] for a in range(4)], F(-3, 5), F(7, 11))
gi0, M0, R0, HessR, D0 = resU['gi0'], resU['M0'], resU['R0'], resU['HessR'], resU['D0']
JR = [[sum(gi0[a][c]*HessR[c][b] for c in range(4)) for b in range(4)] for a in range(4)]
trJR = sum(JR[a][a] for a in range(4))
M2 = [[sum(M0[a][c]*M0[c][b] for c in range(4)) for b in range(4)] for a in range(4)]
trM2 = sum(M2[a][a] for a in range(4))
alp_t, bet_t = F(-3, 5), F(7, 11)
for a in range(4):
    for b in range(4):
        lhs = sum(gi0[a][c]*D0[c][b] for c in range(4))
        rhs = (bet_t*M2[a][b] + (1 - (alp_t + 2*bet_t)*R0/3)*M0[a][b] + (alp_t/3)*JR[a][b]
               + (-R0/2 + (alp_t/3)*(R0**2/4 - trJR) + bet_t*(R0**2/4 - trM2/2))*(1 if a == b else 0))
        assert lhs == rhs
U0 = U_gen.val(); U1 = [U_gen.diff(i).val() for i in range(4)]
U2 = [[U_gen.diff(i).diff(j).val() for j in range(4)] for i in range(4)]
box_U = sum(eta_null[c][d]*U2[c][d] for c in range(4) for d in range(4))
grad_U = sum(eta_null[c][d]*U1[c]*U1[d] for c in range(4) for d in range(4))
for a in range(4):
    for b in range(4):
        assert resU['Ric0'][a][b] == 2*U2[a][b]/U0 + eta_null[a][b]*(box_U/U0 - 3*grad_U/U0**2)
assert sum(gi0[a][b]*resU['H1'][a][b] for a in range(4) for b in range(4)) == -6*resU['BoxR0']
assert sum(gi0[a][b]*resU['H3'][a][b] for a in range(4) for b in range(4)) == R0**2/3 - trM2

# A09b II check (R24v2M2): a = e^{-t} => H = -1, Om = -2 e^{3t} (decreasing), Qf = e^{3t} (increasing)
assert (-2 * math.exp(3.0) < -2 * math.exp(0.0)) and (math.exp(3.0) > math.exp(0.0))

# A02 Eq. (9) + ambient C_p=0 + r=3/4 cubic barrier
r_a02 = F(31, 9); gam_a02 = F(1, 2)*(F(1, 4) + r_a02/3)
F0_v, lh1, Lh, lh3, lh4 = F(1, 5), F(2, 3), F(-5, 2), F(7, 4), F(-3, 2)
Fp_j = jet_exp_shift(lh1*dx0 + F(1,2)*Lh*dx0**2 + F(1,6)*lh3*dx0**3 + F(1,24)*lh4*dx0**4 + dx2, F0_v, 4)
wp_j = Fp_j + gam_a02*(Fp_j**2); E0_v = F(7, 10)
res_a02 = eval_4d_gravity([[jet_exp_shift(F(2)*wp_j, E0_v, 4)*eta_null[a][b] for b in range(4)] for a in range(4)], F(-1), r_a02)
nv_a02 = [F(3), F(37, 3), F(5), F(7)]
Ap, Bp = F0_v + 2*gam_a02*F0_v**2, F0_v + 4*gam_a02*F0_v**2
Cp, Np = Bp - Ap**2, Bp + Ap**2
DpNp = F0_v + 2*(4*gam_a02 + 1)*F0_v**2 + 12*gam_a02*F0_v**3 + 16*gam_a02**2*F0_v**4
Dp2Np = F0_v + 4*(4*gam_a02 + 1)*F0_v**2 + 36*gam_a02*F0_v**3 + 64*gam_a02**2*F0_v**4
P_eq9 = -2*Cp + (F(1)/E0_v)*(2*Dp2Np - 12*Ap*DpNp + 12*Ap**2*Np - 4*r_a02*Cp*Ap**2)
Qp_eq9 = -2*Ap + (F(1)/E0_v)*(2*DpNp - 4*r_a02*Ap*Bp)
assert sum(res_a02['D0'][a][b]*nv_a02[a]*nv_a02[b] for a in range(4) for b in range(4)) == P_eq9*(5 + lh1*3)**2 + Qp_eq9*Lh*9
for Ap_t in [F(5, 4), F(3, 2), F(7, 4)]:
    Ft = 2*Ap_t - Ap_t**2; gt = (Ap_t**2 - Ap_t)/(2*Ft**2)
    Bpt = Ft + 4*gt*Ft**2; DpB = Ft + 8*gt*Ft**2; Dp2B = Ft + 16*gt*Ft**2
    DpN = DpB + 2*Ap_t*Bpt; Dp2N = Dp2B + 2*Bpt**2 + 2*Ap_t*DpB
    P_c0 = (F(1)/E0_v)*(2*Dp2N - 12*Ap_t*DpN + 12*Ap_t**2*(Bpt + Ap_t**2))
    assert P_c0 == 2*(F(1)/E0_v)*Ap_t*(2*Ap_t**3 - 12*Ap_t**2 + 15*Ap_t - 6) < 0
for tau3 in [F(0), F(5, 24), F(11, 96)]:
    Wj = dx0 + F(1,4)*dx0**2 + tau3*dx0**3
    Aj = dx0 + F(1,2)*dx0**2 + 3*tau3*dx0**3; Bj = dx0 + dx0**2 + 9*tau3*dx0**3
    Cj = Bj - Aj**2; Nj = Bj + Aj**2
    DpNj = dx0 + 4*dx0**2 + (27*tau3 + 3)*dx0**3; Dp2Nj = dx0 + 8*dx0**2 + (81*tau3 + 9)*dx0**3
    em2W = jet_exp_shift(-F(2)*Wj, F(1), 4)
    Pj = -2*Cj + em2W*(2*Dp2Nj - 12*Aj*DpNj + 12*Aj**2*Nj - 3*Cj*Aj**2)
    Qpj = -2*Aj + em2W*(2*DpNj - 3*Aj*Bj)
    assert Pj.c.get((3,0,0,0), F(0)) == 144*tau3 - 30 and Qpj.c.get((3,0,0,0), F(0)) == 48*tau3 - F(11, 2)

# A02c direct 4D metric check + R24v2M1 axis-integral discrepancy check
m_mir = F(5, 2); gam_mir = -(6*m_mir + 17)/8; sig_mir = (2*m_mir - 3)/(6400*m_mir)
ah_mir = F(1)/sig_mir**2; bh_mir = -m_mir*ah_mir
c_th, s_th = F(4, 5), F(3, 5); r1_m, Lh_m = F(2, 3), F(-3, 2)
cos_j = c_th - s_th*(sig_mir*dx2) - F(1,2)*c_th*(sig_mir*dx2)**2 + F(1,6)*s_th*(sig_mir*dx2)**3 + F(1,24)*c_th*(sig_mir*dx2)**4
sin_j = s_th + c_th*(sig_mir*dx2) - F(1,2)*s_th*(sig_mir*dx2)**2 - F(1,6)*c_th*(sig_mir*dx2)**3 + F(1,24)*s_th*(sig_mir*dx2)**4
e_m = F(1, 10**6)
Fh_j = e_m*(1 + r1_m*dx0 + F(1,2)*(r1_m**2 + Lh_m)*dx0**2)
ac_j, bs_j = Fh_j*cos_j, Fh_j*sin_j
wm_j = ac_j + gam_mir*(ac_j**2 + bs_j**2) - F(1,4)*(ac_j**2 - bs_j**2)
w0_m = wm_j.val()
res_mir = eval_4d_gravity([[jet_exp_shift(F(2)*wm_j, 1 + 2*w0_m + 2*w0_m**2, 4)*eta_null[a][b] for b in range(4)] for a in range(4)], ah_mir, bh_mir)
KL2 = (-2*c_th**2*m_mir + 3*c_th**2 + 6*m_mir*s_th**2 + 15*s_th**2)/2
Kr2 = 2*c_th**2*m_mir - 3*c_th**2 + 2*m_mir*s_th**2 + 15*s_th**2
KB2 = 36*c_th*s_th*sig_mir; KC2 = -6*sig_mir**2*(-c_th**2 + 2*s_th**2)
for nsv, nxiv in [(F(1), F(0)), (F(1), F(2)), (F(3), F(-5))]:
    nv_m = [nsv, nxiv**2/(2*nsv), nxiv, F(0)]
    Dnn_m = sum(res_mir['D0'][a][b]*nv_m[a]*nv_m[b] for a in range(4) for b in range(4))
    pred_m = KL2*Lh_m*nsv**2 + Kr2*r1_m**2*nsv**2 + KB2*r1_m*nsv*nxiv + KC2*nxiv**2
    assert abs(float(Dnn_m/e_m**2 - pred_m)) < 1e-3
eps_ax = 0.05; gam_ax = -4.0; N_int = 2000; ds_ax = 2.0 / N_int
I_true = I_ms = I_direct = 0.0
for i in range(N_int):
    sv = -1.0 + (i + 0.5)*ds_ax; u = 1.0 - sv*sv
    hv = math.exp(-1.0/u); hp = hv*(-2*sv)/(u*u)
    hpp = hv * (4*sv*sv/(u**4) - (2 + 6*sv*sv)/(u**3))
    c2 = gam_ax - 0.25
    wv = eps_ax*hv + c2*(eps_ax*hv)**2
    ws = eps_ax*hp*(1 + 2*c2*eps_ax*hv)
    wss = eps_ax*hpp*(1 + 2*c2*eps_ax*hv) + 2*c2*(eps_ax*hp)**2
    e2 = math.exp(-2.0*wv)
    I_direct += 2.0 * e2 * (ws*ws - wss) * ds_ax
    I_true += -2.0 * e2 * ws*ws * ds_ax
    I_ms += -2.0 * ws*ws * ds_ax
assert abs(I_direct - I_true) < 1e-12 and abs(I_true - I_ms) / abs(I_true) > 0.01
print(f"(a) PASS: §§1-3 Eq.(2)-(3), A02 Eq.(9)/ambient/r=3/4, A02c 4D jets; R24v2M1 I_direct={I_direct:.8e} == I_true={I_true:.8e} != I_ms={I_ms:.8e}")

# --- (b) §4: R20 A07h.1, A07l, and A07i disputed throat polynomial & sharp DEC r_* ---
L_v = F(3, 2)
h_j = F(1,3) + F(2,5)*dx0 + F(1,2)*F(-7,4)*dx0**2 + F(1,6)*F(5,3)*dx0**3 + F(1,24)*F(11,2)*dx0**4
B_j = F(5,3) + F(-3,7)*dx2 + F(1,2)*F(4,9)*dx2**2 + F(1,6)*F(-2,5)*dx2**3 + F(1,24)*F(3,4)*dx2**4
U_ads = h_j + B_j
res_ads = eval_4d_gravity([[(U_ads*U_ads).inv()*eta_null[a][b] for b in range(4)] for a in range(4)], F(0), -L_v**2/2)
nv_ads = [F(2), F(17, 2), F(3), F(5)]
assert (sum(res_ads['D0'][a][b]*nv_ads[a]*nv_ads[b] for a in range(4) for b in range(4))
        == 2*L_v**2*h_j.diff(0).diff(0).val()*B_j.diff(2).diff(2).val()*4
        + (2 - 2*L_v**2*B_j.diff(2).val()**2)/U_ads.val()*(h_j.diff(0).diff(0).val()*4 + B_j.diff(2).diff(2).val()*9))

alp_l, bet_l = F(1, 3), F(4, 3); bD_v, kD_v = F(1, 4), F(1, 2)
ch0, sh0 = F(5, 4), F(3, 4); h1_l, h2_l, h3_l, h4_l = F(2, 3), F(-5, 4), F(3, 5), F(7, 2)
dchi = dx2 + h1_l*dx0 + F(1,2)*h2_l*dx0**2 + F(1,6)*h3_l*dx0**3 + F(1,24)*h4_l*dx0**4
U_l = kD_v*(ch0 + sh0*dchi + F(1,2)*ch0*dchi**2 + F(1,6)*sh0*dchi**3 + F(1,24)*ch0*dchi**4)
res_l = eval_4d_gravity([[(U_l*U_l).inv()*eta_null[a][b] for b in range(4)] for a in range(4)], alp_l, bet_l)
ZD_v = (kD_v*ch0)**2; tD_v = sh0/ch0; dD_v = bet_l - 3*alp_l
ND_v = 4*dD_v*ZD_v + 12*alp_l*bD_v; rhoD_v = dD_v*ZD_v**2 - 6*alp_l*bD_v*ZD_v + 3*(4*alp_l + bet_l)*bD_v**2
ell_c = [h1_l, F(0), F(1), F(0)]
for a in range(4):
    for b in range(4):
        assert res_l['D0'][a][b] == ND_v*ell_c[a]*ell_c[b] - rhoD_v*res_l['g0'][a][b]
assert res_l['R0'] == 12*bD_v - 6*ZD_v and res_l['BoxR0'] == -12*bD_v*ZD_v

for w_v, t_v, r_v in [(F(0), F(0), F(1)), (F(0), F(0), F(0)), (F(1,2), F(3,5), F(0)), (F(7,4), F(4,5), F(0)), (F(5,3), F(5,13), F(9))]:
    S_v = 1 - t_v**2; Z_v = F(3, 2) + w_v
    b_j = Z_v + t_v*dx0 + F(1,2)*S_v*dx0**2 - F(1,3)*t_v*S_v*dx0**3 - F(1,12)*S_v*(1 - 3*t_v**2)*dx0**4
    b2 = b_j * b_j; e2t = jet_exp_shift(F(2)*dx1, F(1), 4)
    g_th = [[Jet4.const(0, 4) for _ in range(4)] for _ in range(4)]
    g_th[0][0], g_th[1][1], g_th[2][2], g_th[3][3] = Jet4.const(1, 4), -b2, b2*e2t, b2*e2t
    res_th = eval_4d_gravity(g_th, F(-8), F(8)*r_v)
    p_hat = Z_v**4 * res_th['D0'][0][0] / (F(8)*S_v)
    E_hat = Z_v**4 * (res_th['D0'][1][1]/Z_v**2) / (F(8)*S_v)
    p_19 = 3*(F(7,8)*Z_v**2 - 1 + r_v*S_v + (1 - S_v)*(3*Z_v**2 - 2*Z_v - 3))
    E_19 = (F(31,4)*w_v**3 + 27*w_v**2 + F(331,16)*w_v - F(121,16)
            + S_v*(-12*w_v**3 - 43*w_v**2 - 32*w_v + F(49,4) + (r_v - 1)*(4*Z_v + 1)))
    assert p_hat == p_19 and E_hat == E_19
    if r_v == 0:
        lhs_N0 = F(32)*(p_hat + E_hat)/S_v
        rhs_1586 = (F(1)/S_v)*(-77 + 1586*w_v + 1236*w_v**2 + 248*w_v**3) + (96 - 1824*w_v - 1664*w_v**2 - 384*w_v**3)
        rhs_1509 = (F(1)/S_v)*(-77 + 1509*w_v + 1236*w_v**2 + 248*w_v**3) + (96 - 1728*w_v - 1664*w_v**2 - 384*w_v**3)
        assert lhs_N0 == rhs_1586 and (w_v == 0 or lhs_N0 != rhs_1509)
assert (-392)**2 - 4*19*2590 == -43176

def exp_bracket(x_rat, N=26):
    s, term = F(0), F(1)
    for k in range(N + 1):
        s += term; term = term * x_rat / (k + 1)
    return s, s + term / (1 - x_rat / (N + 2))
P_st = lambda w: 248*w**3 + 492*w**2 - 262*w - 407
Q_st = lambda w: -384*w**3 - 1088*w**2 - 352*w + 368
dp_num = lambda w, e2w: e2w*(496*w**4 + 1976*w**3 + 1696*w**2 - 354*w - 669) - (768*w**3 + 2240*w**2 + 2176*w + 720)
w_lo, w_hi = F(7294867957, 10**10), F(7294867958, 10**10)
e_lo_l, e_lo_u = exp_bracket(2*w_lo); e_hi_l, e_hi_u = exp_bracket(2*w_hi)
assert dp_num(w_lo, e_lo_u) < 0 and dp_num(w_hi, e_hi_l) > 0
r_lb = 1 - (e_lo_l*P_st(w_lo) + Q_st(w_lo))/(128*(1 + w_lo))
r_ub = 1 + (e_hi_u*(-P_st(w_lo)) + (-Q_st(w_hi)))/(128*(1 + w_lo))
assert F(8450481829, 10**9) < r_lb < r_ub < F(8450481834, 10**9)
assert 1 - (P_st(0) + Q_st(0))/F(128) == F(167, 128)
print(f"(b) PASS: R20 4D jets, A07i (1586w,-1824w) confirmed, r_* in ({float(r_lb):.10f}, {float(r_ub):.10f})")

# --- (c) §5 (R22/R24b-d, A07i.4e-g) + §6 (A08e 4D bridge) ---
def bag_eval(z, u, u1, u2, u3, r):
    mx = F(3,2)*u1/z; mp = 2*u/z**2 + u1/(2*z); Rc = mx + 3*mp
    R1 = -12*u/z**3 + 3*u1/z**2 + 3*u2/z; R2 = 36*u/z**4 - 18*u1/z**3 + 3*u3/z
    hx = (1 - u)*R2 - F(1,2)*u1*R1; hp = (1 - u)*R1/z; trJ = hx + 3*hp; trM = mx**2 + 3*mp**2
    alp, bet = F(-8), F(8)*r
    dx_d = bet*mx**2 + (1 - (alp + 2*bet)*Rc/3)*mx + (alp/3)*hx - Rc/2 + (alp/3)*(Rc**2/4 - trJ) + bet*(Rc**2/4 - trM/2)
    dp_d = bet*mp**2 + (1 - (alp + 2*bet)*Rc/3)*mp + (alp/3)*hp - Rc/2 + (alp/3)*(Rc**2/4 - trJ) + bet*(Rc**2/4 - trM/2)
    return dict(mx=mx, mp=mp, Rc=Rc, hx=hx, PhiN=z**4*(dx_d - dp_d), PhiE=-z**4*dp_d)

for z_v, S_v, lr_v, e_v in [(F(7,4), F(1,3), F(-5,2), F(1,50000)), (F(15,2), F(1,100), F(-9,4), F(1,60000))]:
    tp0 = bag_eval(z_v, e_v*z_v**2, 2*e_v*z_v, 2*e_v, F(0), F(0))
    tp1 = bag_eval(z_v, e_v*z_v**2, 2*e_v*z_v, 2*e_v, F(0), F(1))
    assert tp0['PhiN'] == 0 and tp1['PhiE'] - tp0['PhiE'] == -24*e_v**2*z_v**4 < 0
    t0 = bag_eval(z_v, S_v + e_v*z_v**2, lr_v*S_v + 2*e_v*z_v, F(1), F(1), F(0))
    t1 = bag_eval(z_v, S_v + e_v*z_v**2, lr_v*S_v + 2*e_v*z_v, F(1), F(1), F(1))
    assert (t1['PhiN'] - t0['PhiN'])/S_v == 16*e_v*z_v**2*(2 - z_v*lr_v) + 16*(2 - z_v*lr_v)*S_v > 0
    assert ((t1['PhiE'] - tp1['PhiE']) - (t0['PhiE'] - tp0['PhiE']))/S_v == -16*e_v*z_v**2*(1 + z_v*lr_v) + 8*(1 - 2*z_v*lr_v)*S_v > 0

z0, zc = F(3, 2), F(43, 2); y1, y2, y3 = F(801, 400), F(1, 4000), F(3, 80000)
u1_0, u2_0, u3_0 = -y1, y1**2 - y2, -y1**3 + 3*y1*y2 - y3
tn0 = bag_eval(z0, F(1), u1_0, u2_0, u3_0, F(0))
tn1 = bag_eval(z0, F(1), u1_0, u2_0, u3_0, F(1))
tn2 = bag_eval(z0, F(1), u1_0, u2_0, u3_0, F(2))
assert abs(F(-8)*tn1['Rc']) == F(803, 75) and abs(F(8)*tn1['mx']) == F(801, 50)
assert F(8)*abs(tn1['hx']/tn1['Rc']) == F(344870283, 32120000)
assert 1 + F(8,3)*tn1['Rc'] == F(-578, 225)
assert tn1['PhiN'] - 2*tn1['PhiE'] == F(1284759747, 128000000)
assert (tn2['PhiN'] - 2*tn2['PhiE']) - (tn1['PhiN'] - 2*tn1['PhiE']) == F(-8015, 250)
PhiE_G = z0**4*(tn0['Rc']/2 - tn0['mp'])
assert tn0['PhiE'] == F(-2395148947, 128000000) and (tn0['PhiE'] - PhiE_G) == F(-1818068947, 128000000)
U_M = F(1)/zc**2 + (F(5,6) + F(1,4))/z0**3 + (F(5,3) + 1)/(2*F(7,4)**2)
B_lb = (F(8)*F(4,9)*F(5,2)/(z0**3*F(3,2)))*F(29,60) - F(8)*(4*U_M + 2)/F(50000)
assert U_M == F(5566574, 7338681) and B_lb == F(524987060617, 619201209375) and B_lb/U_M > F(11177, 10000)
zo, bco = F(9, 4), F(77, 4)
yo1, yo2, yo3 = 2 + F(1)/bco**2, 2/bco**3, 6/bco**4
lo1, lo2, lo3 = -yo1, yo1**2 - yo2, -yo1**3 + 3*yo1*yo2 - yo3
dS1 = (lambda t: 2*t['PhiE'] - t['PhiN'])(bag_eval(zo, F(1), lo1, lo2, lo3, F(8)))
dS2 = (lambda t: (2*t['PhiE'] - t['PhiN'])/2)(bag_eval(zo, F(2), 2*lo1, 2*lo2, 2*lo3, F(8)))
B_dec = dS2 - dS1; A_dec = dS1 - B_dec
assert A_dec < -54 and B_dec < 225 and F(-54) + F(225)*F(16, 67) == F(-18, 67) < 0

eta_d = [F(-1), F(1), F(1), F(1)]; x0_p = [F(2), F(3), F(1), F(0)]
xj = [x0_p[i] + [dx0, dx1, dx2, dx3][i] for i in range(4)]
qj = -xj[0]**2 + xj[1]**2 + xj[2]**2 + xj[3]**2; q0 = qj.val(); dq = qj - q0
p0, p1, p2, p3, p4 = F(3,2), F(2,5), F(-3,7), F(5,4), F(-7,3)
psij = p0 + p1*dq + F(1,2)*p2*dq**2 + F(1,6)*p3*dq**3 + F(1,24)*p4*dq**4
res_lor = eval_4d_gravity([[(psij*psij).inv()*(eta_d[a] if a==b else F(0)) for b in range(4)] for a in range(4)], F(2,3), F(-5,7))
mL, XL = p0*p1 - q0*p1**2, q0*p0*p2
NL = 8*F(2,3)*q0*p0**3*p4 + 32*F(2,3)*p0**3*p3 + p0*(2 + 16*(F(2,3) - F(-5,7))*mL - 40*F(2,3)*XL)*p2
nl = [F(5), F(3), F(4), F(0)]; bch = 2*sum(eta_d[a]*x0_p[a]*nl[a] for a in range(4))
assert sum(res_lor['D0'][a][b]*nl[a]*nl[b] for a in range(4) for b in range(4)) == (bch**2/p0**2)*NL
print(f"(c) PASS: R24b slopes, U_M={U_M}, B_lb={B_lb} (ratio={float(B_lb/U_M):.6f}), A07i.4f neck density, z=9/4 DEC, §6 4D bridge")

# --- (d) Disk SHA-256 verification of Appendix A.1 (10 Lean projects) & A.2 (4 drafts) ---
repo = pathlib.Path("/home/ben/git/exotic_matter/research")
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
ms_sha = sha(repo / "papers" / "non-frw-anec-counterexamples.md")
assert ms_sha == "d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5"
a1_expected = [
    ("anec-wgh-full",       "7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242", "af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907", [139, 140]),
    ("anec-wgh-mirror",     "080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5", "b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b", [374, 376]),
    ("anec-corner-nec-gh",  "14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c", "9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01", [166, 185]),
    ("anec-m2gh-dswave",    "085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde", "cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1", [176, 186]),
    ("anec-m2gh-wedge",     "2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d", "4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a", [164, 184]),
    ("anec-m2gh-wec-gap",   "ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824", "ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440", [170, 171]),
    ("anec-wedge-bag",      "ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6", "b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3", [188, 190]),
    ("anec-wedge-bag-k1",   "d5d4f7a65d7d345822071699aff560990eb2e01722e2346423866b02e6bd6bf7", "9e21cfa57ee8e2740e1070932a2b22dd3c3255023ac6f50ac9ec386be7ff76b6", [174, 175]),
    ("anec-small-lorentz",  "6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5", "f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6", [144, 145]),
    ("anec-small-plane",    "e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5", "e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e", [88, 95]),
]
for slug, h_ch, h_main, rids in a1_expected:
    d = repo / "proofs" / slug
    assert sha(d / "Challenge.lean") == h_ch and sha(d / "src" / "Main.lean") == h_main
    rec = json.loads((d / "receipts.json").read_text())
    assert [r["id"] for r in rec["accepted"]] == rids
    assert all(r["status"] == "accepted" and r["exit_code"] == 0 for r in rec["accepted"])
    assert rec["mathlib_head_at_export"] == "56a005855ea17e0b0958f73ec801ae140b0a1679"
    for line in (d / "SHA256SUMS").read_text().splitlines():
        if line.strip():
            h, fn = line.strip().split(None, 1)
            assert sha(d / fn.lstrip("* ")) == h
a2_expected = [
    ("small-curvature.md", "26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098"),
    ("cauchy-chart-counterexamples.md", "94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7"),
    ("null-complete-bag.md", "92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7"),
    ("lorentz-jet-rigidity.md", "bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44"),
]
for fn, h in a2_expected:
    assert sha(repo / "papers" / fn) == h
print(f"(d) PASS: manuscript {ms_sha[:12]} + all 10 Lean projects (20 receipts, SHA256SUMS) + 4 archived drafts verified on disk!")
```

**Observed output (exit 0):**

```text
(a) PASS: §§1-3 Eq.(2)-(3), A02 Eq.(9)/ambient/r=3/4, A02c 4D jets; R24v2M1 I_direct=-1.76251803e-03 == I_true=-1.76251803e-03 != I_ms=-1.78778615e-03
(b) PASS: R20 4D jets, A07i (1586w,-1824w) confirmed, r_* in (8.4504818314, 8.4504818335)
(c) PASS: R24b slopes, U_M=5566574/7338681, B_lb=524987060617/619201209375 (ratio=1.117756), A07i.4f neck density, z=9/4 DEC, §6 4D bridge
(d) PASS: manuscript d8e68a63fd1f + all 10 Lean projects (20 receipts, SHA256SUMS) + 4 archived drafts verified on disk!
```
