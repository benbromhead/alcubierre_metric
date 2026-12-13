# Non-Friedmann ANEC Counterexamples (Consolidated Paper 2, Track B) — Physical-Relevance Review
<!-- review: physics d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5 -->

**Role and Agent Verdict.** Independent adversarial physical-relevance assessment by an AI agent—**not peer review and not a release sign-off**. **Revise (targeted physical-table and scheme updates) and hold submission.** The consolidated Track B manuscript (`d8e68a63`) successfully resolves the prior consolidation errors **R24a–f** (flat-slice/closed-A03 guards, R22 subtracted $r$-slopes, $|a_*|$ normalization with zero-integral $a_*=0$ lines, R22 shifted neck WEC/DEC failure with open shifted NEC, A02 analytical DEC vs. formal NEC, R20 throat polynomial $(1586w_{\rm th},-1824w_{\rm th})$, proper open image vs. proper map, and zero broken table bars) and maintains honest separation between exact unreduced fourth-order local curvature laws and physical semiclassical quantum states. **No construction in this manuscript survives simultaneous small curvature amplitude, slow variation, and global null completeness, and none refutes Graham and Olum's semiclassical achronal ANEC conjecture or implies warp-drive/propulsion physics.** However, three **substantive** physical findings (**`R24v2P1`–`R24v2P3`**) and three **minor** findings (**`R24v2P4`–`R24v2P6`**) require revision before the Track B synthesis is physically complete:

1. **`R24v2P1` (Substantive):** Moving the finite $R^2$ counterterm to the left in A02 ($\mathcal T=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$, $q=a_q/A\ge 0$) does **not** remain undetermined or flip positive as in R22—at small $\varepsilon$ it **amplifies** the negative crossing integral by $3+2q\ge 3$ to $-(6+4q)\varepsilon^2\int(h')^2\,ds+O(\varepsilon^3)<0$ and forces $\mathcal T$ to violate pointwise NEC, WEC, DEC, and SEC on $V$.
2. **`R24v2P2` (Substantive):** Exact all-orders $s$-independence of $D_{yy},D_{sv},D_{xx}$ plus exact rational $O(\varepsilon^2)$ 4D tensor reduction resolves all `?` cells for A02c (`anec-wgh-mirror`): for sufficiently small $\varepsilon$, A02c analytically satisfies **WEC and DEC** and **violates SEC** on $V_{\rm cosh}$ (`Y / Y* / Y* / N*`), **violates NEC/WEC/DEC/SEC** on ambient $\mathbb R^4$ (`N / N / N / N`), and passes a first-derivative-only slow-variation test ($\alpha|\nabla R|^2/R^2\le 8\sigma_{\rm mir}^2\ll 1$) while failing the second-derivative test ($\alpha\Box_g R/R\to -1$).
3. **`R24v2P3` (Substantive):** Pure Maxwell vectors in the $v_1=+12$ dimensional-regularization scheme with **zero** counterterm ($\kappa=\alpha_0=0$) land directly inside A07l ($\beta/\alpha=31/6>(\sqrt{61}-1)/2$) with $Q_{\rm grav}=0$, so A07l's negative average is already unshifted there (unlike scalar-tuned A07l); §7.1 should also report the unshifted $v_1=-18$ pure-Maxwell Planck thresholds for A07i ($n_1\ge 1006$) and A07i.4 ($n_1\ge 1007$).

**Mandatory external release gates retained:** an independent correctness review on the identical digest `d8e68a63` (**S12a**), independent clean third-party Lean replay and pre-backfill history reconciliation (**R1 / S12b**), human specialist review in quantum field theory on curved spacetime (**R8 / S12c**), and equation-level verification of paywalled 1979–84 cosmology originals (**S11a**).

---

## 1. Evidence Lock and Notation

**Evidence lock.**
- **Reviewed manuscript:** [non-frw-anec-counterexamples.md](non-frw-anec-counterexamples.md), full SHA-256 `d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5` (superseding prior Track B draft `56685ec5...`).
- **Register & logs consulted:** [DISCOVERIES.md](../../DISCOVERIES.md) (`33594e4645d27149db5e625af2a235a634f70cf1de3f5e48233edf186d4fd75c`); [035-manuscript-reconciliation-after-consolidation.md](../../logs/035-manuscript-reconciliation-after-consolidation.md) (R24a–f, R20, A07i.4e–g); [002-six-draft-review.md](../../logs/002-six-draft-review.md); [003-review-requests.md](../../logs/003-review-requests.md); [044-review-cauchy-chart-counterexamples.md](../../logs/044-review-cauchy-chart-counterexamples.md); [045-review-null-complete-bag.md](../../logs/045-review-null-complete-bag.md); [041-hourly-findings-posts-38453871.md](../../logs/041-hourly-findings-posts-38453871.md) (A02c #374); [042-hourly-findings-posts-38723926.md](../../logs/042-hourly-findings-posts-38723926.md) (A02c #376, A08t.8–9d); style benchmark [flat-frw-rigidity.review5.md](flat-frw-rigidity.review5.md).
- **On-disk proof/constituent hash audit (data inspection only, not clean Lean replay):** All 10 Lean project `Challenge.lean` / `src/Main.lean` pairs in Appendix A.1 and all 4 archived constituent drafts in Appendix A.2 (`small-curvature.md` `26d03a1e`, `cauchy-chart-counterexamples.md` `94d748eb`, `null-complete-bag.md` `92c06feb`, `lorentz-jet-rigidity.md` `bcb61a88`) match on-disk SHA-256 digests byte for byte. Read-only inspection of [`anec-wgh-mirror/Challenge.lean`](../proofs/anec-wgh-mirror/Challenge.lean#L235-L274) and [`anec-wedge-bag/Challenge.lean`](../proofs/anec-wedge-bag/Challenge.lean#L230-L281) confirms the stated quantifiers (`A_small`, `A_gh`, `A_complete`, `T_anom`, `T_anomW`). No Lean toolchain execution or independent replay was performed (**R1 remains open**).

| Symbol | Meaning in this review |
| --- | --- |
| $g,\eta$ | Physical Lorentzian metric $(-+++)$ and flat Minkowski metric $\operatorname{diag}(-1,1,1,1)$; $8\pi G_{\rm N}=1$ |
| $\alpha,\beta;\,A,r$ | Prescribed local anomaly couplings (length$^2$); $A=-\alpha>0$, $r=\beta/A$ when $\alpha<0$ |
| $G,Q,D$ | Einstein-side effective total, local anomaly tensor $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, conserved residual $D=G-Q$ |
| $a_q,q,Q_q,\mathcal T$ | Quantum $\Box R$ coefficient $a_q\ge 0$, ratio $q=a_q/A\ge 0$, $Q_q=-(a_q/6)H^{(1)}-\beta H^{(3)}$, shifted tensor $\mathcal T=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$ |
| $f,F,f_{\rm shift}$ | $f=1-\alpha R/3$, Schouten factor $F=f-4\beta\nu_{\rm Sch}$, shifted factor $f_{\rm shift}=1+(A+a_q)R/3$ |
| $\kappa,\alpha_0,v_1,\ell_{\rm P}$ | Full Lorentzian $R^2$ action coupling $+\kappa\int\sqrt{-g}\,R^2$ ($\alpha_0=2\kappa$), vector $\Box R$ weight ($+12$ or $-18$), Planck length $\sqrt{G_{\rm N}}$ |
| $n_0,n_D,n_1$ | Real conformal scalars, massless Dirac fermions ($2n_D$ Majorana), Maxwell vector fields |
| $V,V_{\rm cosh},\mathcal U$ | One-sided Cauchy lens ($\xi<\log 2$), two-sided cosh lens ($\cosh\xi<2$), bag image $\{\sigma=|\mathbf x|^2-T^2>-1\}$ |
| $H_\eta,P_{xx},\omega_c,\mu_{\rm null}$ | Metric coefficient $D_{yy}=-D_{sv}$, transverse pressure excess $D_{xx}-H_\eta$, unit spacelike 1-form, null-dust coefficient in A02c |
| $m_{\rm mir},\sigma_{\rm mir},F_h$ | A02c ratio $-\beta/\alpha>3/2$, frequency $(2m_{\rm mir}-3)/(6400m_{\rm mir})$, pulse amplitude $\varepsilon h(s)$ |
| $M_{\rm bag},B_{\rm bag},\mathcal N_0$ | R22 crossing moments $\int d\mu$, $\int(-AR/3)\,d\mu$, and scaled null coefficient of $G-(A/6)H^{(1)}$ |
| $r_*,w_{\rm th},N_0$ | A07i sharp DEC threshold ($8.450481829<r_*<8.450481834$), $\log\cosh(\mu x)$, throat $r=0$ null sum |

---

## 2. Adversarial Physical-Relevance Findings

### `R24v2P1` (Substantive) — A02 counterterm-split sign persistence vs. R22 sign reversal

In Table 2 (§7.2, line 662), the shifted tensor $\mathcal T=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$ ($q=a_q/A\ge 0$) for A02 on the lens $V$ is marked `? / ? / ? / ? ; average undetermined (no state constructed)`. That treatment is inconsistent with §5.2 and Table 2 (line 669) for R22, where the **exact same algebraic counterterm split** is evaluated without constructing a quantum state.

Computing the algebraic shifted average along A02's complete achronal central axis ($v=\xi=y=0$) reveals the **exact physical opposite** of R22's strong-curvature sign reversal:

1. Because $R(s,0)=-(6/A)\varepsilon h(s)+O(\varepsilon^2)$ has compact support in $[-1,1]$, $H^{(1)}(k,k)=2\,d^2R/d\lambda^2-2RG(k,k)$ integrates to $-2\int R\,G(k,k)\,d\lambda$.
2. Along the axis, $U=e^{-w_p}=1-\varepsilon h+O(\varepsilon^2)$, so $G(k,k)\,d\lambda=2UU_{ss}\,ds=-2\varepsilon h''(s)\,ds+O(\varepsilon^2)$ and $\int G(k,k)\,d\lambda=-2\varepsilon^2\int(h')^2\,ds+O(\varepsilon^3)<0$.
3. Multiplying by $\frac{A+a_q}{3}R=-2(1+q)\varepsilon h+O(\varepsilon^2)$ and integrating by parts gives a **leading $O(\varepsilon^2)$ contribution of the same negative sign**:
   $$
   \frac{A+a_q}{3}\int_{\mathbb R} R\,G(k,k)\,d\lambda
   =4(1+q)\varepsilon^2\int_{-1}^1 h h''\,ds+O(\varepsilon^3)
   =-4(1+q)\varepsilon^2\int_{-1}^1 (h')^2\,ds+O(\varepsilon^3),
   $$
   yielding
   $$
   \int_{\mathbb R}\mathcal T(k,k)\,d\lambda
   =-(6+4q)\varepsilon^2\int_{-1}^1(h')^2\,ds+O(\varepsilon^3)<0
   \qquad(\text{for every fixed }q\ge 0\text{ at small }\varepsilon).
   $$
4. **Physical mechanism of the A02 vs. R22 contrast:** In R22 (§5.2), $G(k,k)\le 0$ pointwise everywhere and $R<0$ is strong enough to drive $f_{\rm shift}=1+(1+q)AR/3<0$ at the neck, flipping $f_{\rm shift}G(k,k)$ positive on average. In A02, $f_{\rm shift}\to 1>0$ everywhere at small $\varepsilon$, yet $G(k,k)\propto -h''(s)$ **oscillates in sign**—it is *positive* at the central peak $s=0$ (where $R<0$ is deepest) and *negative* in the tails (where $|R|$ is small). Consequently $R\cdot G(k,k)$ is predominantly negative, and moving the $R^2$ counterterm back to the left **amplifies** the negative average by $3+2q\ge 3$. Our independent numerical integration in §6 at $c=0.01, r=31/9$ confirms $\int(AR/3)G\,d\lambda / \int G\,d\lambda = +2.00049$ (giving $\int\mathcal T_{kk}\,d\lambda = 3.0005\,\mathcal I$ at $q=0$ and $4.3341\,\mathcal I$ at $q=2/3$, the $+12$ Maxwell scheme).
5. Because $\int\mathcal T(k,k)\,d\lambda<0$ on the central axis, $\mathcal T(k,k)<0$ somewhere on $V$, so **pointwise NEC, WEC, DEC, and SEC all fail (`N / N / N / N`)** for $\mathcal T$ on $V$ at small $\varepsilon$ for every fixed $q\ge 0$. Moreover, in the unshifted $v_1=-18$ pure-Maxwell scheme ($\kappa=0$), $Q_{\rm grav}=0$ already, so $G=D+Q_{\rm vac}$ directly.
6. *Caveat:* This remains an algebraic split on an unreduced scalaron-riding pulse on an extendible Cauchy lens; no Hadamard state is constructed, and perturbative order reduction still excludes the branch.

**Required revision:** Update Table 2's A02 row and add a concise paragraph in §3.2 / §7.2 recording `N / N / N / N*` and the amplified negative average $-(6+4q)\varepsilon^2\int(h')^2\,ds+O(\varepsilon^3)<0$, explicitly contrasting A02's weak-amplitude sign persistence with R22's strong-curvature sign reversal.

---

### `R24v2P2` (Substantive) — Complete analytical energy-condition profile for A02c (`anec-wgh-mirror`) and first- vs. second-derivative slow-variation split

Tables 1 (§1.3, line 118) and 2 (§7.2, line 664) leave A02c's residual WEC, DEC, and SEC on $V_{\rm cosh}$ as `? / ? / ?` and omit A02c's ambient $\mathbb R^4$ row. An exact all-orders structural observation together with our exact rational $O(\varepsilon^2)$ 4D tensor calculation (§6) settles every cell:

1. **All-orders absence of $s$-derivatives in $D_{yy}, D_{sv}, D_{xx}$:** For any wave $g=e^{2w(s,\xi)}(-2\,ds\,dv+d\xi^2+dy^2)$, $\eta^{ss}=\eta^{vv}=0$ and $\partial_v w=\partial_y w=0$ imply that $R$, $R_{yy}$, $R_{xx}$, $R_{sv}$, $(M^2)^a{}_a$, $\operatorname{tr}(M^2)$, $\nabla_y\nabla_y R$, $\nabla_x\nabla_x R$, $\nabla_s\nabla_v R$, and $\Box_g R$ contain **zero $s$-derivatives of $w$ to all orders in $\varepsilon$**. Hence $H_\eta:=D_{yy}=-D_{sv}$ and $P_{xx}:=D_{xx}-H_\eta$ depend **exclusively** on $F_h=\varepsilon h(s)$ and $\sigma_{\rm mir}\xi$, with no singular $(\log h)'$ or $L_h$ blowup as $|s|\uparrow 1$.
2. **Exact $O(\varepsilon^2)$ background block (independent of $m_{\rm mir}>3/2$):** Our exact rational 4D evaluation in §6 proves
   $$
   H_\eta = -9\sigma_{\rm mir}^2 F_h^2\cos(2\sigma_{\rm mir}\xi)+O(F_h^3),\qquad
   P_{xx} = \sigma_{\rm mir}^2 F_h^2\bigl(9\cos(2\sigma_{\rm mir}\xi)-3\bigr)+O(F_h^3),
   $$
   with $D_{xx}=H_\eta+P_{xx}=-3\sigma_{\rm mir}^2 F_h^2+O(F_h^3)$ identically independent of both $m_{\rm mir}$ and $\xi$ at $O(\varepsilon^2)$.
3. **WEC and DEC hold, SEC fails on $V_{\rm cosh}$ (for sufficiently small $\varepsilon$):** Completing the square on the $(ds,d\xi)$ block puts $D$ into A02's exact algebraic normal form:
   $$
   D = H_\eta\,\eta + P_{xx}\,\omega_c\otimes\omega_c + \mu_{\rm null}\,ds\otimes ds,\qquad
   \omega_c:=d\xi+\frac{D_{s\xi}}{P_{xx}}\,ds,\qquad
   \mu_{\rm null}:=D_{ss}-\frac{D_{s\xi}^2}{P_{xx}}.
   $$
   Here $\eta^{-1}(\omega_c,\omega_c)=1$, $\eta^{-1}(\omega_c,ds)=0$, and on $V_{\rm cosh}$ ($|\sigma_{\rm mir}\xi|\le \sqrt 8\,\sigma_{\rm mir}<10^{-3}$) we have $\rho_{\rm bg}:=-H_\eta\simeq 9\sigma_{\rm mir}^2 F_h^2>0$, $P_{xx}\simeq 6\sigma_{\rm mir}^2 F_h^2>0$, and $|p_\omega|=|H_\eta+P_{xx}|\simeq \frac13\rho_{\rm bg}<\rho_{\rm bg}$, while the Lean-certified inequalities $K_{L,2}L_h>0$ and $4K_{r,2}K_{C,2}-K_{B,2}^2>0$ enforce $\mu_{\rm null}>0$ uniformly wherever $F_h>0$. Because the sum of a DEC diagonal block and future-directed null dust satisfies DEC (and hence WEC), **A02c analytically obeys residual NEC, WEC, and DEC everywhere on $V_{\rm cosh}$ for sufficiently small $\varepsilon$**. Conversely, boosting a unit timelike vector orthogonal to $\omega_c$ toward $\partial_v$ kills $\mu_{\rm null}(u^s)^2$ and drives the trace-reversed contraction to $e^{-2w_{\rm mir}}(H_\eta+\frac12 P_{xx})\simeq -6\sigma_{\rm mir}^2 F_h^2<0$, so **SEC fails globally wherever $F_h>0$**. (The Lean certificate `anec-wgh-mirror` still certifies **NEC only**, and $\beta<-3\alpha/2<0$ remains physically excluded for all unitary free conformal fields.)
4. **Ambient $\mathbb R^4$ continuation fails NEC/WEC/DEC/SEC:** At $s=0$ and $\sigma_{\rm mir}\xi=\pi/2$ ($\cos=0$), $H_\eta=+9\sigma_{\rm mir}^2 F_h^2>0$, $P_{xx}=-12\sigma_{\rm mir}^2 F_h^2<0$, and $D(\partial_s,\partial_s)<0$ (e.g., $-123/5, -27, -45$ times $\varepsilon^2 h(0)^2$ for $m_{\rm mir}=8/5, 2, 5$ respectively). Thus A02c's natural ambient $\mathbb R^4$ continuation violates **all four** energy conditions (`N / N / N / N`), exactly paralleling A02.
5. **First- vs. second-derivative slow-variation split:** Unlike A02 (where both $A|\nabla R|^2/R^2\to 1$ and $A|\Box_g R|/|R|\to 1$), A02c traps $\sigma_{\rm mir}\xi$ near the crest of $\cos(\sigma_{\rm mir}\xi)$ inside $V_{\rm cosh}$, giving
   $$
   \frac{\alpha\,g^{-1}(dR,dR)}{R^2}\to\tan^2(\sigma_{\rm mir}\xi)\le 8\sigma_{\rm mir}^2\le\frac{1}{1.28\times 10^6}\ll 1,
   \qquad
   \frac{\alpha\,\Box_g R}{R}\to -1,\qquad
   \frac{\alpha(\nabla^2 R)(e_\xi,e_\xi)}{R}\to -1.
   $$
   Thus A02c **passes a first-derivative-only slow-variation test** on $V_{\rm cosh}$ while failing the second-derivative test at order one—demonstrating physically why the Open Problem (§6.2) cannot drop its second-derivative slow-variation requirement.

**Required revision:** Update Tables 1 and 2 for A02c to `Y / Y* / Y* / N*` on $V_{\rm cosh}$ (for sufficiently small $\varepsilon$, noting Lean certifies NEC only), add an ambient $\mathbb R^4$ row (`N / N / N / N`) to Table 2, and record the first- vs. second-derivative distinction in §§3.3 and 6.2.

---

### `R24v2P3` (Substantive) — Unshifted pure-Maxwell $v_1=+12,\kappa=0$ realization of A07l and complete Maxwell Planck scales

In §4.2 (lines 406–413) and Table 2 (line 667), the counterterm split of A07l is discussed solely for $n_0$ real conformal scalars, which require a positive finite $R^2$ counterterm ($\kappa>0$) to lower $\alpha/\beta$ from $1$ into the A07l wedge $\beta/\alpha\ge(\sqrt{61}-1)/2\simeq 3.4051$. Yet §7.1 (line 652) correctly notes that **pure Maxwell vectors in the dimensional-regularization $v_1=+12$ scheme with zero counterterm ($\kappa=\alpha_0=0$)** yield $\alpha>0$ and $\beta/\alpha=31/6\simeq 5.1667>(\sqrt{61}-1)/2$, landing directly inside A07l.

1. **Zero-counterterm negative average in A07l:** For pure Maxwell at $v_1=+12,\kappa=0$, there is **no gravitational $R^2$ counterterm to move back to the left ($Q_{\rm grav}=0$)**, so $\int G(k,k)\,d\lambda<0$ is *already* the unshifted $\int(D+Q_{\rm vac})(k,k)\,d\lambda$ integral. (This does *not* rescue A07l as a physical semiclassical counterexample: central curvature $R(0)\ell_{\rm P}^2=\frac{540\pi}{43 n_1}\simeq 39.45/n_1$ needs $n_1\ge 40$ at the center while transverse ends remain trans-Planckian for every finite $n_1$, transverse rays are null incomplete, the inverse scalar potential is unbounded below, and no Maxwell quantum state is constructed on the singular-ended chart.)
2. **Missing unshifted Maxwell Planck scales for A07i and A07i.4 in §7.1:** Section 7.1 gives scalar-only Planck thresholds ($n_0>5760\pi r$ for A07i, $n_0>28836\pi r/5$ for A07i.4) and pure-Maxwell ($v_1=-18,\kappa=0$) scales for A02, but omits the corresponding unshifted pure-Maxwell thresholds for A07i and A07i.4. At $v_1=-18,\kappa=0$, $A=n_1\ell_{\rm P}^2/(20\pi)$ ($r=31/9$), so keeping neck $|R^x{}_x(0)|\ell_{\rm P}^2<1$ requires
   - **A07i:** $|R^x{}_x(0)|\ell_{\rm P}^2=320\pi/n_1<1\iff n_1\ge 1006$ (vs. scalar $n_0\ge 62329$ at $r=31/9$),
   - **A07i.4:** $|R^x{}_x(0)|\ell_{\rm P}^2=1602\pi/(5n_1)<1\iff n_1\ge 1007$ (vs. scalar $n_0\ge 62407$ at $r=31/9$).
   As the paper rightly emphasizes, increasing species multiplicity $n_1$ or $n_0$ only lowers curvature in Planck units while leaving all anomaly-unit curvature and derivative ratios $O(10)$ (outside EFT control).

**Required revision:** Add the unshifted pure-Maxwell ($v_1=+12,\kappa=0$) contrast to §4.2 and Table 2, and add the unshifted pure-Maxwell ($v_1=-18,\kappa=0$) Planck thresholds for A07i and A07i.4 to §7.1.

---

### `R24v2P4` (Minor) — Algebraic shifted-tensor profile for A07i in Table 2 (strictly separated from held state transport)

Table 2 (line 668) leaves A07i's shifted-tensor column as `? / ? / ? / ? ; state/transport held (R20v4P2b; algebraic N_0>0 verified)`. Holding any quantum state-transport claim on A07i is strictly appropriate per R20v4P2b. However, at the purely **algebraic counterterm-split** level $\mathcal T_{\rm th}=G-\frac{A+a_q}{6}H^{(1)}=(1+q)(G-\frac{A}{6}H^{(1)})-qG$ ($q=a_q/A\ge 0$, identical in status to R22's §5.2 split), our exact 4D neck and asymptotic check in §6 establishes:
- **Shifted NEC and crossing average:** Since $N_0>0$ globally on $w_{\rm th}\ge 0$ (our independent check confirms the reconciled $(1586w_{\rm th},-1824w_{\rm th})$ polynomials in line 457) and $G(k,k)=-2Y/b^2<0$ globally, $\mathcal T_{\rm th}(k,k)>0$ pointwise everywhere (`Y*`) and $\int\mathcal T_{\rm th}(k,k)\,d\lambda>0$ for all $q\ge 0$.
- **Shifted WEC and DEC fail at the neck:** Exact normalized neck density $\widehat E_{\rm th,shift}(0)=-(37+28q)/16<0$ for all $q\ge 0$ (`N*`, exact parallel to R22's A07i.4f).
- **Shifted SEC fails asymptotically:** As $w_{\rm th}\to\infty$, $p_{\rm shift}-E_{\rm shift}\sim-(1+q)(31/4)w_{\rm th}^3<0$ (`N*`).
- **Shifted divisor stays negative:** $f_{\rm th,shift}(0)=1-\frac{32}{9}(1+q)<0$ for all $q\ge 0$ (no restored positive effective coupling, exact parallel to R22v2P2).

**Suggested revision:** Optionally record `Y* / N* / N* / N* ; average >0 (algebraic split only; state/transport held per R20v4P2b)` in Table 2's A07i row for structural consistency with R22, without upgrading state transport.

---

### `R24v2P5` (Minor) — Endorse keeping R22 shifted NEC (`A07i.4g`) open pending independent switch verification

Table 2 (line 669) and §5.2 (line 557) appropriately keep R22's shifted-NEC cell as `?` pending independent second-party verification of A07i.4g's switch estimate on $[2,3]$. Our independent numerical scan (§6) across $z_{\rm r}\in[3/2,43/2)$ at $e=0$ and $e=1/50000$ gives $\min(\mathcal N_0/S)\simeq 1.3341>0$ (attained near $z_{\rm r}\simeq 1.564$, before the switch) and exact neck value $598141853/128000000\simeq 4.6730>0$. This is consistent with A07i.4g's proposed positivity, but a sampled grid is **not** a certified interval proof across the switch; keep the cell `?` until an independent exact-rational/Bernstein verification of the switch region is archived. Our independent numerical integration of the exact bag moments also confirms $M_{\rm bag}\simeq 0.54391$ ($e=0$) and $0.54390$ ($e=1/50000$)—strictly below $U_M=5566574/7338681\simeq 0.75853$—and $B_{\rm bag}\simeq 1.54460$ ($e=0$) and $1.54458$ ($e=1/50000$)—strictly above $524987060617/619201209375\simeq 0.84785$ (actual ratio $B_{\rm bag}/M_{\rm bag}\simeq 2.8398>1.1177$).

---

### `R24v2P6` (Minor) — Physical-scope verification: domains, slow variation, order reduction, and non-Alcubierre boundary

All core physical boundaries audited against the revised text pass:
- **Counterterm normalization & dictionary (§7.1, R2):** Varying $+\kappa\int\sqrt{-g}\,R^2$ gives $\delta(\int\sqrt{-g}\,R^2)/\delta g^{ab}=-\sqrt{-g}\,H^{(1)}_{ab}$, $\delta T_{ab}=+2\kappa H^{(1)}_{ab}$, hence $-\Delta\alpha/6=16\pi G_{\rm N}\kappa\implies \Delta\alpha=-96\pi G_{\rm N}\kappa=-48\pi G_{\rm N}\alpha_0$ ($\alpha_0=2\kappa$), matching Companion Paper 1 and resolving the earlier factor-of-2 risk from A09b §5.3. Both vector prescriptions ($v_1=+12,-18$, shift $\Delta\kappa=n_1/(1152\pi^2)$, $\Delta\alpha_0=n_1/(576\pi^2)$) and the unshifted Urban–Olum scalar benchmark ($\alpha=\beta=\ell_{\rm P}^2/(360\pi)$, outside all six counterexamples) are verified.
- **Residual vs. realized matter (R5):** No quantum state is smuggled in on any example. The sole state-transport comparison (A07l full $\mathbb R^4$, Pinamonti conformal scalar transport) is explicitly fenced with its trans-Planckian transverse divergence and unbounded-below scalar potential. Every single-scalar obstruction (A07h.1, A07i.4) and inverse scalar construction (A02, A07l, A07i) is properly distinguished from a physical QFT state.
- **Domains, cuts, extensions & completeness (R4, R20v4P3, R24e):** Proper open image vs. proper map is cleanly distinguished in §§2.1, 3.3, 4.1, and 5.1; the 2D complete $v=0$ sheet vs. incomplete off-axis rays is explicit for A02, A02c, A07h.1, and A07l; A07h.1's static-side $d_*^{-4}$ divergence and ambient NEC failure across $\xi=\log 2$ are verified; A07l's $C^2$-inextendibility vs. transverse null incompleteness is sound; A07i's sharp DEC threshold $8.450481829<r_*<8.450481834$ is independently confirmed via degree-22 exact rational Taylor brackets; and the separation between R20's throat ($|\alpha R|=32/3$) and R22's single-chart null-complete bag ($|\alpha R|=803/75$, **not** an extension proof for R20) is explicit in both Abstract and §§4.3–5.1.
- **Simultaneous amplitude + slow variation + global completeness (R3, §6.2, S11b):** Every single witness fails the joint test—A02 and A02c fail slow variation (riding $\sqrt{|\alpha|}$) and global null completeness; A07h.1, A07l, and A07i fail amplitude ($>9/11$), slow variation, and single-chart completeness; R22 achieves single-chart all-null completeness (and analytical GH / $C^0$-inextendibility) only at $O(10)$ curvature, negative $f,F,f_{\rm shift}$, and $b_{\rm c}^{-4}$ flat-join Hessian blowup. All six are excluded by iterative reduction of order (Simon 1990/1992, Parker–Simon). The scoped A08t.8–9d end-growth summary accurately marks A08t.9c held and A08t.9d conditional.
- **Non-Alcubierre boundary (R9):** Title, abstract, and §7.2 keep conformally flat anomaly counterexamples strictly separated from Alcubierre warp-drive metrics and superluminal signaling.

---

## 3. Audited Physical Energy-Condition & Regime Matrix

The table below audits and updates Table 2 (§7.2) incorporating **`R24v2P1`–`R24v2P4`** (`1`=holds globally, `0`=fails somewhere, `?`=open/unexamined; bold **1** = Lean-certified; `*` = analytical):

| Construction & Domain | Sector / Physicality | $G$ | $Q=T^Q$ | Residual $D$ | Shifted $\mathcal T$ (pointwise & crossing avg) | Amplitude & Slow Variation |
| --- | --- | --- | --- | --- | --- | --- |
| A02 on lens $V$ (§§3.1–3.2) | $\alpha<0,\beta>\frac34|\alpha|$ (Maxwell $-18$ at $\kappa=0$) | 0000 | 0000 | **1**1*1*0 | **0000* ; avg $<0$ (amplified by $3+2q$, `R24v2P1`)** | Small $c>0$; fails 1st & 2nd deriv ($\to 1$) |
| A02 on ambient $\mathbb R^4$ (§3.2) | Same | 0000 | 0000 | 0000 | 0000* ; avg $<0$ (small $\varepsilon$) | Unbounded $w_p$; fails slow variation |
| A02c on cosh lens $V_{\rm cosh}$ (§3.3) | $\alpha>0,\beta<-\frac32\alpha$ (unphysical $\beta<0$) | 0000 | 0000 | **11*1*0*** (`R24v2P2`) | N/A ($\beta<0$ non-unitary) | Small $c>0$; **passes 1st deriv ($\ll 1$), fails 2nd ($\to -1$)** |
| A02c on ambient $\mathbb R^4$ (`R24v2P2`) | Same | 0000 | 0000 | **0000*** (`R24v2P2`) | N/A ($\beta<0$ non-unitary) | Fails at $\cos(\sigma_{\rm mir}\xi)=0$ |
| A07h.1 on lens $V$ (§4.1) | $\alpha=0,\beta<0$ (unphysical $\beta<0$) | 0000 | 0000 | **1**000 | N/A ($\beta<0$ non-unitary) | Fails amp ($3/2$) & static $d_*^{-4}$ |
| A07h.1 on full $\mathbb R^4$ (§4.1) | Same | 0000 | 0000 | 0000 | N/A ($\beta<0$ non-unitary) | Fails NEC across $\xi=\log 2$ |
| A07l on $V$ or full $\mathbb R^4$ (§4.2) | $\alpha\ge 0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$ (**Maxwell $+12$ at $\kappa=0$**, `R24v2P3`) | 0000 | 0000 | **11**00 | 0000* ; avg $>0$ ($\alpha=0$ scalars), sign-changing ($\beta=4\alpha$), **unshifted $<0$ (Maxwell $+12,\kappa=0$)** | Fails amp ($>9/11$) & $R\to-\infty$ |
| A07i planar or $\mathbb R\times\mathrm{dS}_3$ (§4.3) | $\alpha<0,r\ge 1$ (Maxwell $-18$ at $\kappa=0$) | 0000 | 0000 | **11**(iff $r\ge r_*$)*0 | **1*0*0*0* ; avg $>0$ algebraic only (state held, `R24v2P4`)** | Fails amp ($32/3,16r$) & $A|R''/R|=32/3$ |
| A07i.4 bag on $\mathcal U$ (§5) | $\alpha<0,r\ge 1$ (Maxwell $-18$ at $\kappa=0$) | 0000 | 0000 | **11**0($\le 8$, $>8$ open)*0 | **?**(A07i.4g open)**000*** ; avg $>0$ ($\forall q\ge 0$), $0$ ($a_*=0$) | Fails amp ($803/75,801r/50$) & $b_{\rm c}^{-4}$ join |

---

## 4. Primary-Literature Audit (S11, R9)

Accessible primary sources were checked via targeted literature queries and cross-checked against cited equation numbers and physical scope; unavailable/paywalled historical originals are recorded explicitly as unchecked per **S11a**:

- **Graham & Olum [1] (`arXiv:0705.3193`, Condition 1):** Confirmed self-consistent semiclassical achronal ANEC requires a complete achronal null geodesic in a self-consistent semiclassical solution (sub-Planckian EFT regime). None of the unreduced fourth-order counterexamples here contradicts Condition 1.
- **Flanagan & Wald [2] (`gr-qc/9602052`, §II Eqs. (2.8)–(2.9)):** Confirmed local curvature renormalization ambiguity $\langle\hat T_{ab}\rangle=\langle\hat T_{ab}\rangle_{\rm ps}+\alpha A_{ab}+\beta B_{ab}$ and perturbative semiclassical order-reduction framing; consistent with §7.1–7.2.
- **Urban & Olum [3, 4] (`arXiv:0910.5925`, §§III–V Eqs. (28)–(37); `1002.4689`):** Confirmed conformal-transformation anomaly stress on prescribed backgrounds and integrated derivative deletion, distinct from pointwise all-direction residual NEC on a chart (§§3.2–3.3, 7.1–7.2). Single conformal scalar has $\alpha=\beta>0$, outside all six counterexamples.
- **Kontou & Olum [6] (`arXiv:1507.00297`):** Confirmed null-projected quantum-inequality ANEC proof relies on Hadamard states and curvature/smearing hypotheses absent here.
- **Hawking, Hertog & Reall [9] (`hep-th/0010232`, §2 Eqs. (2.6)–(2.10)):** Confirmed trace-anomaly field weights, including $v_1=-18$ (zeta/point-splitting) vs. $v_1=+12$ (dimensional) for vectors and Dirac fermion counting ($6N_F$).
- **Grisa & Pujolàs [13] (`arXiv:0712.2786`, §§2–3 Eqs. (3.4)–(3.9)):** Confirmed de Sitter domain-wall slicing, conservation law $p'+3K(p+E)=0$, Majorana counting, and $-18$ vector prescription.
- **Simon [10] (`Phys. Rev. D 41, 3720 (1990)`) & Parker–Simon [11] (`gr-qc/9211002`, §II Eqs. (2.9)–(2.13)):** Confirmed perturbative constraint / order-reduction exclusion of nonperturbative higher-derivative runaway/scalaron branches; manuscript appropriately avoids relying on any disputed radiation-sign correction (**S11b**).
- **Carlson et al. [19] (`arXiv:1607.01699`):** Confirmed $+\frac12\alpha_0\int\sqrt{-g}\,R^2$ convention ($\alpha_0=2\kappa$, $\Delta\alpha=-48\pi G_{\rm N}\alpha_0$) and $v_1=+12$ dimensional scheme.
- **Pinamonti [17] (`arXiv:0806.0803`, Lemma 2.1):** Confirmed conformal intertwining of the scalar wave operator and Hadamard-state transport under conformal embeddings between globally hyperbolic spacetimes (used conditionally only on full A07l).
- **Ayón-Beato & Hassaïne [14] (`hep-th/0612068`, Eqs. (16)–(20)), Chamblin & Gibbons [18] (`hep-th/9909130`), Lobo & Oliveira [26] (`arXiv:0909.5539`, Eqs. (19)–(20)), Galloway, Ling & Sbierski [20] (`arXiv:1704.00353`, Thm 1):** Confirmed structural matches and stated caveats (nonminimal scalar vs. anomaly cancellation; negative $f,f_{\rm shift}$ blocking Jordan-frame positivity; timelike completeness + GH $\implies C^0$-inextendibility for R22 analytically).
- **Asorey, Gorbar & Shapiro [8] (`hep-th/0307187`):** Confirmed conformal-anomaly regularization ambiguities; exact equation numbers (12)–(15) were not directly retrieved in full text here (re-verify equation tags during final copy-editing).
- **Unchecked paywalled originals (`S11a`):** Direct full-equation inspection of **Fischetti–Hartle–Hu (1979)**, **Starobinsky (1980)**, and **Anderson I/II (1983–84)** remains **open/unchecked**; no theorem or bound in this paper relies on unverified equations from those texts.

---

## 5. Per-Request Disposition Table

| Request ID | Status on `d8e68a63` | Assessment & Remaining Action |
| --- | --- | --- |
| **R24a** | **Addressed** | Abstract and §1.2 now specify complete spatially flat FRW slices, global residual NEC, two-sided null geodesic, $\beta\ge 0$ guard on $F>0$, $\alpha>0$ conditional $Y>0$ guard, and closed-FRW A03 counterexample. |
| **R24b** | **Addressed** | §5.1 explicitly notes $\partial_r\Phi_E[ez_{\rm r}^2]=-24e^2 z_{\rm r}^4<0$ and switches to subtracted remainder slopes $(\Phi-\Phi[ez_{\rm r}^2])/S$. |
| **R24c** | **Addressed** | §5.1 Eq. (24) includes $|a_*|$ and explicitly retains zero-integral constant-$\sigma$ lines ($a_*=0$). |
| **R24d** | **Addressed (keep open gate)** | R22 DEC at $r\ge 9$ properly qualified for arbitrary $\epsilon_0$; shifted WEC/DEC updated to `N` with A07i.4f density; shifted NEC kept `?` pending independent A07i.4g check (`R24v2P5`); no field state inferred. |
| **R24e** | **Addressed** | A02 analytical DEC vs. formal NEC retained; R20 throat polynomial $(1586w_{\rm th},-1824w_{\rm th})$ reconciled; proper open image vs. proper map and 2D sheet vs. incomplete off-axis rays explicit; R22 separated from R20; §6 1D jet kept separate. |
| **R24f** | **Addressed** | Independent scan of all 5 Markdown tables finds 0 pipe-count mismatches. |
| **R1 / S12b** | **Open (external gate)** | Local disk SHA-256 checks pass for all 10 proof projects; independent clean third-party Lean replay, checker builds, and pre-backfill history remain open. |
| **R2 / S10b** | **Mostly addressed → `R24v2P3`** | $\Delta\alpha=-96\pi G_{\rm N}\kappa$, $v_1=\pm 12/-18$, and scalar Planck scales verified; add unshifted Maxwell ($+12$ in A07l, $-18$ Planck thresholds in A07i/A07i.4) per **`R24v2P3`**. |
| **R3 / S02b** | **Addressed → nuance `R24v2P2`** | Every example fails slow variation or completeness; add A02c's 1st- vs. 2nd-derivative split (`R24v2P2`) to sharpen §6.2. |
| **R4 / R20v4P3** | **Addressed → ambient `R24v2P2`** | Proper open image vs. proper map, 2D sheet vs. off-axis rays, and A02/A07h.1 ambient NEC failure all sound; add A02c's ambient $\mathbb R^4$ NEC failure (`R24v2P2`). |
| **R5** | **Revise via `R24v2P1`, `P2`, `P4`** | Residual naming and state boundary are clean; update Table 2 for A02 shifted tensor (`R24v2P1`), A02c WEC/DEC/SEC & ambient (`R24v2P2`), A07l unshifted Maxwell (`R24v2P3`), and optional A07i algebraic split (`R24v2P4`). |
| **R6** | **N/A (Track A)** | Full-sphere A01 test stays with Track A; R20's full $\mathbb R\times\mathrm{dS}_3$ fiber and R22's distinct bag are properly separated here. |
| **R7 / S10a** | **Addressed** | Consolidated Track B cleanly unifies A02, A02c, R20, R22, and A08e under one notation table, one Cauchy-lens lemma, and explicit verification tiers. |
| **R8 / S12c** | **Open (external gate)** | Human specialist review in QFT on curved spacetime remains mandatory before any external submission. |
| **R9 / S10c** | **Addressed** | Strict separation from Alcubierre warp-drive and propulsion framing maintained throughout title, abstract, and §7.2. |
| **R11 / S02** | **Revise via `R24v2P1`, `P2`** | A02 domain width, ambient failure, scalaron scale, benchmarks, and A02c opposite wedge integrated; add `R24v2P1`–`P2` updates. |
| **R17** | **Addressed** | A08e presented strictly as a 1D jet lemma with explicit `anec-small-plane` provenance and 4D bridge caveats (§6.1). |
| **R20** | **Addressed → `R24v2P3`, `P4`** | All prior R20v4M1–3 / P1–3 issues resolved in Track B; add unshifted Maxwell $+12$ A07l note (`R24v2P3`) and optional algebraic throat row (`R24v2P4`). |
| **R22** | **Addressed → `R24v2P5`** | R22v2M1–2 / P1–2 reconciled (`f_shift` separated, neck WEC/DEC failure explicit, shifted NEC kept `?`, $a_*=0$ lines kept). |
| **S11a / S11b** | **S11a open; S11b addressed** | Paywalled 1979–84 originals remain unchecked (S11a); Simon / Parker–Simon / $f(R)$ / HHR / Pinamonti / GLS comparisons verified without disputed radiation signs (S11b). |
| **S12a** | **Partial (physics done)** | This report supplies the independent physics audit + runnable calculation on `d8e68a63`; an independent correctness review on the identical digest `d8e68a63` is required. |

---

## 6. Attached Independent Runnable Calculation

**Assumptions and scope.** Zero external dependencies (Python 3 standard library `fractions` and `math` only). Never executes any code from the repository. Conventions: 4D $(-+++)$, $8\pi G_{\rm N}=1$, $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, $G=D+Q$, $\Delta\alpha=-96\pi G_{\rm N}\kappa=-48\pi G_{\rm N}\alpha_0$. Exact rational arithmetic (`Fraction`) is used for: (1) dictionary shifts and Planck-scale prefactors, (2) A02 ambient cubic, (3) A02c full 4D $O(\varepsilon^2)$ tensor $D_{ab}$ on $V_{\rm cosh}$ and ambient $\mathbb R^4$, (4) A07i degree-22 rational Taylor brackets for $r_*$ and shifted neck density, (5) R22 neck invariants, shifted neck density, and $z_{\rm r}=9/4$ off-neck DEC failure, and (6) A08e $c=3/4$ and nilpotent jets. High-resolution midpoint quadrature checks A02's shifted crossing integral ($N=4000$ on $(-1,1)$) and R22's exact moments $M_{\rm bag},B_{\rm bag}$ ($N=10000$ via $z=z_0+t^2$), plus a fine-grid numerical probe of A07i.4g's $\mathcal N_0/S$ (explicitly flagged as non-certified).

**Exact command:** `python3 - << 'EOF'` (with the code block below on stdin, assertions enabled).

```python
from fractions import Fraction as F
import math

class Ser2:
    __slots__ = ("c",)
    def __init__(self, c0, c1=F(0), c2=F(0)):
        self.c = (F(c0), F(c1), F(c2))
    def __add__(self, o):
        if not isinstance(o, Ser2): o = Ser2(o)
        return Ser2(self.c[0]+o.c[0], self.c[1]+o.c[1], self.c[2]+o.c[2])
    __radd__ = __add__
    def __sub__(self, o):
        if not isinstance(o, Ser2): o = Ser2(o)
        return Ser2(self.c[0]-o.c[0], self.c[1]-o.c[1], self.c[2]-o.c[2])
    def __rsub__(self, o): return Ser2(o).__sub__(self)
    def __neg__(self): return Ser2(-self.c[0], -self.c[1], -self.c[2])
    def __mul__(self, o):
        if not isinstance(o, Ser2): o = Ser2(o)
        a, b = self.c, o.c
        return Ser2(a[0]*b[0], a[0]*b[1]+a[1]*b[0], a[0]*b[2]+a[1]*b[1]+a[2]*b[0])
    __rmul__ = __mul__
    def exp(self):
        assert self.c[0] == 0
        c1, c2 = self.c[1], self.c[2]
        return Ser2(1, c1, c2 + c1*c1/2)

# 1. Field-content dictionary & Planck scales (§7.1)
d_alpha_vec = F(-30, 360)
d_kappa_vec = -d_alpha_vec / F(96)
d_a0_vec = 2 * d_kappa_vec
assert d_kappa_vec == F(1, 1152) and d_a0_vec == F(1, 576)
r_max_m18 = F(62, 18)
ba_max_p12 = F(62, 12)
assert r_max_m18 == F(31, 9) and ba_max_p12 == F(31, 6) and 15 <= ba_max_p12**2 + ba_max_p12
assert F(16) * 360 == 5760 and F(801, 50) * 360 == F(28836, 5)
assert F(16) * 20 == 320 and F(801, 50) * 20 == F(1602, 5)
print("1. Dictionary & Planck scales OK:")
print(f"   vector shift: dkappa = {d_kappa_vec}*n1/pi^2, dalpha_0 = {d_a0_vec}*n1/pi^2")
print(f"   Maxwell (-18, k=0): r={r_max_m18}, A07i n1>{320*math.pi:.2f}, A07i.4 n1>{1602*math.pi/5:.2f}")
print(f"   Maxwell (+12, k=0): beta/alpha={ba_max_p12} > (sqrt(61)-1)/2={(math.sqrt(61)-1)/2:.4f} (in A07l, R(0)l_P^2={float(F(540,43)*math.pi):.2f}/n1)")

# 2. A02 (§3.1-3.2): lens width, ambient failure cubic, sharp benchmarks, and shifted-tensor average (R24v2P1)
rho0 = math.exp(-2.0) / 6.0
delta0 = 4.0 * rho0 / (2.0 * rho0 + 4.0 + math.sqrt(16.0 + rho0**2))
for Ap in (F(1), F(3, 2), F(2)):
    assert 2*Ap**3 - 12*Ap**2 + 15*Ap - 6 < 0

def bump_jets(s):
    if abs(s) >= 1.0: return (0.0, 0.0, 0.0)
    t = 1.0 - s*s
    h = math.exp(-1.0/t)
    u1, u2 = 2.0*s/(t*t), (2.0 + 6.0*s*s)/(t**3)
    return (h, -u1*h, (-u2 + u1*u1)*h)

def a02_benchmark(r_val, c_target=0.01, N=4000):
    gam = 0.5*(0.25 + r_val/3.0)
    lo, hi = 0.0, 0.1
    for _ in range(80):
        mid = 0.5*(lo + hi)
        W = mid + gam*mid*mid
        A_ = mid + 2*gam*mid*mid
        B_ = mid + 4*gam*mid*mid
        N_ = B_ + A_*A_
        if max(6*math.exp(-2*W)*N_, 3*r_val*math.exp(-2*W)*B_) < c_target: lo = mid
        else: hi = mid
    F_s = 0.5*(lo + hi)
    eps_s = math.e * F_s / 2.0
    W_s = F_s + gam*F_s*F_s
    AR_sup = 6*math.exp(-2*W_s)*(F_s + 4*gam*F_s*F_s + (F_s + 2*gam*F_s*F_s)**2)
    ds = 2.0 / N
    int_G = int_AR_G = 0.0
    for i in range(N):
        s = -1.0 + (i + 0.5)*ds
        h, hp, hpp = bump_jets(s)
        if h == 0.0: continue
        Fp = eps_s * h
        Wp = Fp + gam*Fp*Fp
        Ap, Bp = Fp + 2*gam*Fp*Fp, Fp + 4*gam*Fp*Fp
        AR = -6.0 * math.exp(-2*Wp) * (Bp + Ap*Ap)
        Wp_s = (1 + 2*gam*Fp) * eps_s * hp
        Wp_ss = (1 + 2*gam*Fp) * eps_s * hpp + 2*gam*(eps_s*hp)**2
        U = math.exp(-Wp)
        G_i = 2.0 * U * U * (-Wp_ss + Wp_s*Wp_s)
        int_G += G_i * ds
        int_AR_G += (AR / 3.0) * G_i * ds
    return F_s, eps_s, 1.0 - AR_sup/3.0, AR_sup, int_G, int_AR_G

F_m, eps_m, inff_m, ARs_m, IG_m, IARG_m = a02_benchmark(31.0/9.0)
F_1, eps_1, inff_1, ARs_1, IG_1, IARG_1 = a02_benchmark(1.0)
assert abs(IARG_m / IG_m - 2.0) < 1e-3 and abs(IARG_1 / IG_1 - 2.0) < 2e-3
print("2. A02 benchmarks & shifted-tensor average (R24v2P1) OK:")
print(f"   Delta(0,0) = {delta0:.6f}")
print(f"   r=31/9 (c=0.01): F_*={F_m:.4e}, eps_*={eps_m:.4e}, inf f={inff_m:.6f}, sup(l_P^2|R|)*n1={20*math.pi*ARs_m:.4f}")
print(f"   r=31/9 integrals: I_G={IG_m:.4e}, int(AR/3)G={IARG_m:.4e}, ratio={IARG_m/IG_m:.5f}")
print(f"   r=31/9 shifted int T_kk: q=0 -> {IG_m+IARG_m:.4e} ({(IG_m+IARG_m)/IG_m:.4f}*I_G); q=2/3 -> {IG_m+(5/3)*IARG_m:.4e} ({(IG_m+(5/3)*IARG_m)/IG_m:.4f}*I_G)")
print(f"   r=1    (c=0.01): F_*={F_1:.4e}, eps_*={eps_1:.4e}, I_G={IG_1:.4e}, shifted(q=0)={IG_1+IARG_1:.4e}")

# 3. A02c (§3.3): exact rational O(eps^2) 4D tensor D_{ab} on V_cosh and ambient R^4 (R24v2P2)
def a02c_exact_D2(m, sig, c1, s1, h, hp, hpp):
    assert c1*c1 + s1*s1 == 1
    gam = -(6*m + 17) / F(8)
    c2, s2 = c1*c1 - s1*s1, 2*c1*s1
    def wd(ns, nx):
        hd = (h, hp, hpp)
        h2d = (h*h, 2*h*hp, 2*(hp*hp + h*hpp))
        cd1 = (c1, -s1, -c1, s1, c1)[nx % 4] * (sig**nx)
        cd2 = (c2, -s2, -c2, s2, c2)[nx % 4] * ((2*sig)**nx)
        return Ser2(0, hd[ns]*cd1, (gam*h2d[ns] if nx==0 else F(0)) - F(1,4)*h2d[ns]*cd2)
    w, ws, wx = wd(0,0), wd(1,0), wd(0,1)
    wss, wsx, wxx = wd(2,0), wd(1,1), wd(0,2)
    wssx, wsxx, wxxx = wd(2,1), wd(1,2), wd(0,3)
    wssxx, wsxxx, wxxxx = wd(2,2), wd(1,3), wd(0,4)
    e2w, em2w = (2*w).exp(), (-2*w).exp()
    eta = ((0,-1,0,0),(-1,0,0,0),(0,0,1,0),(0,0,0,1))
    g = [[e2w*eta[a][b] for b in range(4)] for a in range(4)]
    ginv = [[em2w*eta[a][b] for b in range(4)] for a in range(4)]
    dw = (ws, Ser2(0), wx, Ser2(0))
    ddw = ((wss, Ser2(0), wsx, Ser2(0)), (Ser2(0),)*4, (wsx, Ser2(0), wxx, Ser2(0)), (Ser2(0),)*4)
    Ric = [[(-2)*ddw[a][b] + 2*dw[a]*dw[b] - eta[a][b]*(wxx + 2*wx*wx) for b in range(4)] for a in range(4)]
    S = wxx + wx*wx
    Ss, Sx = wsxx + 2*wx*wsx, wxxx + 2*wx*wxx
    Sss = wssxx + 2*wsx*wsx + 2*wx*wssx
    Ssx = wsxxx + 2*wxx*wsx + 2*wx*wsxx
    Sxx = wxxxx + 2*wxx*wxx + 2*wx*wxxx
    R = (-6)*em2w*S
    Rs, Rx = (-6)*em2w*(Ss - 2*ws*S), (-6)*em2w*(Sx - 2*wx*S)
    Rss = (-6)*em2w*(Sss - 4*ws*Ss - 2*wss*S + 4*ws*ws*S)
    Rsx = (-6)*em2w*(Ssx - 2*ws*Sx - 2*wx*Ss - 2*wsx*S + 4*ws*wx*S)
    Rxx = (-6)*em2w*(Sxx - 4*wx*Sx - 2*wxx*S + 4*wx*wx*S)
    dR = (Rs, Ser2(0), Rx, Ser2(0))
    ddR = ((Rss, Ser2(0), Rsx, Ser2(0)), (Ser2(0),)*4, (Rsx, Ser2(0), Rxx, Ser2(0)), (Ser2(0),)*4)
    up_dw = (Ser2(0), -ws, wx, Ser2(0))
    hessR = [[ddR[a][b] - sum((((1 if c==a else 0)*dw[b] + (1 if c==b else 0)*dw[a] - eta[a][b]*up_dw[c])*dR[c]) for c in range(4)) for b in range(4)] for a in range(4)]
    boxR = em2w*(hessR[2][2] + hessR[3][3] - 2*hessR[0][1])
    G = [[Ric[a][b] - F(1,2)*R*g[a][b] for b in range(4)] for a in range(4)]
    H1 = [[2*hessR[a][b] - 2*g[a][b]*boxR + F(1,2)*g[a][b]*R*R - 2*R*Ric[a][b] for b in range(4)] for a in range(4)]
    Ric_up = [[sum(ginv[c][d]*Ric[d][b] for d in range(4)) for b in range(4)] for c in range(4)]
    Ric2 = [[sum(Ric[a][c]*Ric_up[c][b] for c in range(4)) for b in range(4)] for a in range(4)]
    Ric_sq = sum(Ric_up[c][d]*Ric_up[d][c] for c in range(4) for d in range(4))
    H3 = [[Ric2[a][b] - F(2,3)*R*Ric[a][b] + (F(1,4)*R*R - F(1,2)*Ric_sq)*g[a][b] for b in range(4)] for a in range(4)]
    a_h, b_h = F(1)/(sig*sig), -m/(sig*sig)
    D = [[G[a][b] + (a_h/6)*H1[a][b] + b_h*H3[a][b] for b in range(4)] for a in range(4)]
    for a in range(4):
        for b in range(4):
            assert D[a][b].c[0] == 0 and D[a][b].c[1] == 0
    assert a_h * boxR.c[1] == -R.c[1]
    return [[D[a][b].c[2] for b in range(4)] for a in range(4)]

print("3. A02c exact O(eps^2) 4D tensor audit (R24v2P2) OK:")
for m in (F(8, 5), F(2), F(5)):
    sig = (2*m - 3) / (6400*m)
    c1, s1 = (1 - sig*sig)/(1 + sig*sig), (2*sig)/(1 + sig*sig)
    D2 = a02c_exact_D2(m, sig, c1, s1, F(1), F(3), F(-5))
    H_eta, P_xx = D2[3][3], D2[2][2] - D2[3][3]
    assert H_eta == -9*sig*sig*(c1*c1 - s1*s1) and P_xx == sig*sig*(6*c1*c1 - 12*s1*s1)
    assert D2[0][1] == -H_eta and D2[2][2] == -3*sig*sig
    mu_null = D2[0][0] - (D2[0][2]**2)/P_xx
    sec_lim = H_eta + P_xx/2
    assert -H_eta > 0 and P_xx > 0 and abs(H_eta + P_xx) < -H_eta and mu_null > 0 and sec_lim < 0
    D2_amb = a02c_exact_D2(m, sig, F(0), F(1), F(1), F(0), F(-2))
    assert D2_amb[0][0] < 0 and D2_amb[3][3] == 9*sig*sig
    print(f"   m={m}: V_cosh DEC/WEC hold (H_eta/sig^2={float(H_eta/sig**2):.4f}, P_xx/sig^2={float(P_xx/sig**2):.4f}, mu_null={float(mu_null):.2f}>0), SEC_lim/sig^2={float(sec_lim/sig**2):.4f}<0; ambient D_ss={D2_amb[0][0]}<0")

# 4. A07l (§4.2) & A07i (§4.3): counterterm sign change, DEC r_*, shifted neck (R24v2P4)
th_crit = 0.5 * math.log(3.0)
assert math.exp(-1.0) < th_crit < 1.0 - math.exp(-1.0)

def exp_bounds(x, deg=22):
    assert 0 < x < 2
    s = F(0); term = F(1)
    for k in range(deg + 1):
        if k > 0: term = term * x / k
        s += term
    return s, s + 2 * term * x / (deg + 1)

def a07i_dstar_deriv_num_bounds(w):
    A = 496*w**4 + 1976*w**3 + 1696*w**2 - 354*w - 669
    B = 768*w**3 + 2240*w**2 + 2176*w + 720
    elo, ehi = exp_bounds(2*w)
    assert A > 0
    return elo*A - B, ehi*A - B

w_lo, w_hi = F(7294867957, 10**10), F(7294867958, 10**10)
assert a07i_dstar_deriv_num_bounds(w_lo)[1] < 0 and a07i_dstar_deriv_num_bounds(w_hi)[0] > 0
def a07i_dstar_val(w):
    P = 248*w**3 + 492*w**2 - 262*w - 407
    Q = -384*w**3 - 1088*w**2 - 352*w + 368
    elo, ehi = exp_bounds(2*w)
    assert P < 0
    return 1 - (elo*P + Q)/(128*(1+w)), 1 - (ehi*P + Q)/(128*(1+w))
r_lo, r_hi = a07i_dstar_val(w_lo)[0], a07i_dstar_val(w_hi)[1]
assert F(8450481829, 10**9) < r_lo and r_hi < F(8450481834, 10**9)

b0 = F(3, 2)
X0, Y0 = -1/b0**2, (b0+1)/b0**2
mx0, mp0 = -3*(X0+Y0), -3*X0 - Y0
R0, hx0 = mx0 + 3*mp0, F(16, 9)
Gx0, Gp0 = mx0 - R0/2, mp0 - R0/2
H1x0, H1p0 = F(1,2)*R0**2 - 2*R0*mx0, -2*hx0 + F(1,2)*R0**2 - 2*R0*mp0
for q in (F(0), F(1)):
    E_th_s = (b0**4 / 8) * (-(Gp0 - F(8,6)*(1+q)*H1p0))
    assert E_th_s == -(37 + 28*q)/16
print("4. A07l & A07i checks OK:")
print(f"   A07l beta=4*alpha: e^-1={math.exp(-1):.4f} < (1/2)log3={th_crit:.4f} < 1-e^-1={1-math.exp(-1):.4f}")
print(f"   A07i DEC r_* exact bracket: {float(r_lo):.12f} < r_* < {float(r_hi):.12f}")
print(f"   A07i shifted neck density: -(37+28q)/16 < 0; f_shift_min = 1 - (32/9)(1+q) < 0")

# 5. A07i.4 (R22 bag, §5): neck invariants, shifted density, off-neck DEC at z=9/4, moments, & A07i.4g probe
z0, u0, u1 = F(3, 2), F(1), F(-801, 400)
u2 = u1**2 - F(1, 4000)
def bag_neck(alpha_L, beta_L):
    mx = 3*u1/(2*z0); mp = 2*u0/(z0**2) + u1/(2*z0); R = mx + 3*mp
    Rp = 3*u2/z0 + 3*u1/(z0**2) - 12*u0/(z0**3)
    hx = -F(1,2)*u1*Rp; trM2 = mx**2 + 3*mp**2
    iso = -R/2 + (alpha_L/3)*(R**2/4 - hx) + beta_L*(R**2/4 - trM2/2)
    dx = beta_L*mx**2 + (1 - (alpha_L+2*beta_L)*R/3)*mx + (alpha_L/3)*hx + iso
    dp = beta_L*mp**2 + (1 - (alpha_L+2*beta_L)*R/3)*mp + iso
    return mx, R, hx, z0**4 * (-dp), z0**4 * (dx - dp)

mx_b, R_b, hx_b, E_s0, N_s0 = bag_neck(F(-8), F(0))
_, _, _, E_s1, N_s1 = bag_neck(F(-16), F(0))
assert 8*abs(R_b) == F(803, 75) and 8*abs(mx_b) == F(801, 50)
assert hx_b == F(114956761, 64000000) and 8*abs(hx_b/R_b) == F(344870283, 32120000)
assert 1 + 8*R_b/3 == F(-578, 225)
assert E_s0 == F(-2395148947, 128000000) and (E_s1 - E_s0) == F(-1818068947, 128000000)
assert N_s0 == F(598141853, 128000000)

z94, bc94 = F(9, 4), F(77, 4)
y1, y2, y3 = 2 + 1/bc94**2, 2/bc94**3, 6/bc94**4
l1, l2, l3 = -y1, y1**2 - y2, -y1**3 + 3*y1*y2 - y3
vals94 = []
for s in (F(1), F(2)):
    u, up, upp, uppp = s, s*l1, s*l2, s*l3
    mx, mp = 3*up/(2*z94), 2*u/z94**2 + up/(2*z94)
    R = mx + 3*mp
    Rp = 3*upp/z94 + 3*up/z94**2 - 12*u/z94**3
    Rpp = 3*uppp/z94 - 18*up/z94**3 + 36*u/z94**4
    hx, hp = (1-u)*Rpp - F(1,2)*up*Rp, (1-u)*Rp/z94
    trJ, trM2 = hx + 3*hp, mx**2 + 3*mp**2
    aL, bL = F(-8), F(64)
    iso = -R/2 + (aL/3)*(R**2/4 - trJ) + bL*(R**2/4 - trM2/2)
    dx = bL*mx**2 + (1 - (aL+2*bL)*R/3)*mx + (aL/3)*hx + iso
    dp = bL*mp**2 + (1 - (aL+2*bL)*R/3)*mp + (aL/3)*hp + iso
    vals94.append(z94**4 * (-2*dp - (dx - dp)))
c2_94 = (vals94[1] - 2*vals94[0]) / 2
c1_94 = vals94[0] - c2_94
assert c1_94 < -54 and c2_94 < 225 and c1_94 + c2_94*F(16, 67) < 0

def S_jets_f(z):
    b = 21.5 - z; w = z - 1.5
    S = math.exp(-(2*w + w/(20.0*b)))
    y1, y2, y3 = 2.0 + b**-2, 2.0*b**-3, 6.0*b**-4
    return S, -y1*S, (y1*y1 - y2)*S, (-y1**3 + 3*y1*y2 - y3)*S

def th_jets_f(a):
    if a <= 0.0: return (0.0, 0.0, 0.0, 0.0)
    if a >= 1.0: return (1.0, 0.0, 0.0, 0.0)
    p0 = 1.0/a - 1.0/(1.0-a)
    if p0 > 500: return (0.0, 0.0, 0.0, 0.0)
    if p0 < -500: return (1.0, 0.0, 0.0, 0.0)
    p1 = -1.0/a**2 - 1.0/(1.0-a)**2
    p2 = 2.0/a**3 - 2.0/(1.0-a)**3
    p3 = -6.0/a**4 - 6.0/(1.0-a)**4
    t0 = 1.0/(1.0 + math.exp(p0)); q = t0*(1.0 - t0); s = 1.0 - 2.0*t0
    return t0, -q*p1, -q*(p2 - s*p1*p1), -q*(p3 - 3*s*p1*p2 + (1.0 - 6.0*q)*p1**3)

def bag_moments(e_val, N=10000):
    tmax = math.sqrt(20.0); dt = tmax / N; M = B = 0.0
    for i in range(N):
        t = (i + 0.5)*dt; z = 1.5 + t*t
        S, S1, _, _ = S_jets_f(z); t0, t1, _, _ = th_jets_f(z - 2.0)
        u, u1 = S + e_val*z*z*t0, S1 + e_val*(2*z*t0 + z*z*t1)
        Y = u - 0.5*z*u1; v = math.sqrt(max(1.0 - u, 1e-30))
        dmu = (Y / (z**3 * v)) * 2*t*dt
        M += dmu; B += -(16.0*u/(z*z) + 8.0*u1/z)*dmu
    return M, B

M0, B0 = bag_moments(0.0); Me, Be = bag_moments(1.0/50000.0)
UM, Bl = F(5566574, 7338681), F(524987060617, 619201209375)
assert M0 < float(UM) and Me < float(UM) and B0 > float(Bl) and Be > float(Bl)
assert float(Bl / UM) > 1.1177

min_N0S, min_z = 1e99, 0.0
for k in range(10000):
    z = 1.5 + 19.9 * k / 10000.0
    S, S1, S2, S3 = S_jets_f(z)
    if S < 1e-300: continue
    t0, t1, t2, t3 = th_jets_f(z - 2.0); ev = 1.0/50000.0
    u, u1 = S + ev*z*z*t0, S1 + ev*(2*z*t0 + z*z*t1)
    u2, u3 = S2 + ev*(2*t0 + 4*z*t1 + z*z*t2), S3 + ev*(6*t1 + 6*z*t2 + z*z*t3)
    Y = u - 0.5*z*u1; R = 6*u/z**2 + 3*u1/z
    Rp = 3*u2/z + 3*u1/z**2 - 12*u/z**3
    Rpp = 3*u3/z - 18*u1/z**3 + 36*u/z**4
    N0 = z**4 * ((1.0 + (8.0/3.0)*R)*(-2*Y/z**2) - (8.0/3.0)*((1-u)*Rpp - 0.5*u1*Rp - (1-u)*Rp/z))
    if N0/S < min_N0S: min_N0S, min_z = N0/S, z

print("5. R22 (A07i.4) checks OK:")
print(f"   neck: |alpha R|=803/75, |beta R^x_x|=801r/50, A|R_xx/R|=344870283/32120000={float(8*abs(hx_b/R_b)):.6f}")
print(f"   shifted neck density = {E_s0} + ({E_s1-E_s0})*q < 0; f_shift_min = 1 - (803/225)(1+q) < 0")
print(f"   off-neck DEC (z=9/4, r=8): Delta_D/S < {float(c1_94 + c2_94*F(16,67)):.4f} < 0")
print(f"   moments: e=0 (M={M0:.6f}, B={B0:.6f}, B/M={B0/M0:.4f}); e=1/50000 (M={Me:.6f}, B={Be:.6f}, B/M={Be/Me:.4f}); Bl/UM={float(Bl/UM):.6f}")
print(f"   A07i.4g numerical probe (e=1/50000): min(N0/S)={min_N0S:.4f} at z={min_z:.4f} (not a formal switch proof)")

# 6. A08e (§6.1) c=3/4 full-line jet & q_L=0 nilpotent jet
mL, XL = F(-1, 4), F(1, 4)
a8, b8 = F(-1, 8), F(-3, 8)
p2NL = 8*a8*F(15, 16) + 32*a8*F(-3, 8) + F(-1, 4)*(2 + 16*(a8 - b8)*mL - 40*a8*XL)
assert p2NL == 0 and max(abs(a8*(48*mL+24*XL)), abs(b8*(12*mL+4*XL)), abs(b8*(12*mL+12*XL))) == F(3, 4)
assert 32*1 - 2 == 30
print("6. A08e checks OK: c=3/4 nonconstant jet N_L=0; nilpotent q_L=0 jet N_L=30.")
```

**Exact observed output (exit code 0):**

```text
1. Dictionary & Planck scales OK:
   vector shift: dkappa = 1/1152*n1/pi^2, dalpha_0 = 1/576*n1/pi^2
   Maxwell (-18, k=0): r=31/9, A07i n1>1005.31, A07i.4 n1>1006.57
   Maxwell (+12, k=0): beta/alpha=31/6 > (sqrt(61)-1)/2=3.4051 (in A07l, R(0)l_P^2=39.45/n1)
2. A02 benchmarks & shifted-tensor average (R24v2P1) OK:
   Delta(0,0) = 0.011215
   r=31/9 (c=0.01): F_*=9.6700e-04, eps_*=1.3143e-03, inf f=0.998063, sup(l_P^2|R|)*n1=0.3652
   r=31/9 integrals: I_G=-1.4152e-06, int(AR/3)G=-2.8312e-06, ratio=2.00049
   r=31/9 shifted int T_kk: q=0 -> -4.2464e-06 (3.0005*I_G); q=2/3 -> -6.1339e-06 (4.3341*I_G)
   r=1    (c=0.01): F_*=1.6662e-03, eps_*=2.2646e-03, I_G=-4.1999e-06, shifted(q=0)=-1.2596e-05
3. A02c exact O(eps^2) 4D tensor audit (R24v2P2) OK:
   m=8/5: V_cosh DEC/WEC hold (H_eta/sig^2=-9.0000, P_xx/sig^2=6.0000, mu_null=3.20>0), SEC_lim/sig^2=-6.0000<0; ambient D_ss=-123/5<0
   m=2: V_cosh DEC/WEC hold (H_eta/sig^2=-9.0000, P_xx/sig^2=6.0000, mu_null=16.00>0), SEC_lim/sig^2=-6.0000<0; ambient D_ss=-27<0
   m=5: V_cosh DEC/WEC hold (H_eta/sig^2=-9.0000, P_xx/sig^2=6.0000, mu_null=112.00>0), SEC_lim/sig^2=-6.0000<0; ambient D_ss=-45<0
4. A07l & A07i checks OK:
   A07l beta=4*alpha: e^-1=0.3679 < (1/2)log3=0.5493 < 1-e^-1=0.6321
   A07i DEC r_* exact bracket: 8.450481831430 < r_* < 8.450481831430
   A07i shifted neck density: -(37+28q)/16 < 0; f_shift_min = 1 - (32/9)(1+q) < 0
5. R22 (A07i.4) checks OK:
   neck: |alpha R|=803/75, |beta R^x_x|=801r/50, A|R_xx/R|=344870283/32120000=10.736933
   shifted neck density = -2395148947/128000000 + (-1818068947/128000000)*q < 0; f_shift_min = 1 - (803/225)(1+q) < 0
   off-neck DEC (z=9/4, r=8): Delta_D/S < -1.6113 < 0
   moments: e=0 (M=0.543911, B=1.544605, B/M=2.8398); e=1/50000 (M=0.543901, B=1.544577, B/M=2.8398); Bl/UM=1.117756
   A07i.4g numerical probe (e=1/50000): min(N0/S)=1.3341 at z=1.5637 (not a formal switch proof)
6. A08e checks OK: c=3/4 nonconstant jet N_L=0; nilpotent q_L=0 jet N_L=30.
```
