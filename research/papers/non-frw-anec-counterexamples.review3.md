<!-- review: correctness 14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967 -->
# Consolidated Paper 2 (Non-Friedmann Conformally Flat ANEC Counterexamples, v3) — Independent Mathematical Correctness Report

**Agent verdict: Blocked on external gates only (zero remaining actionable mathematical defects). Not peer review.** Every v2 correctness defect (**`R24v2M1`–`R24v2M6`**) has been rigorously repaired without regression, and every newly added v3 algebraic, asymptotic, numerical, and Planck-scale formula from **`R24v2P1`–`R24v2P4`** passes independent first-principles verification via exact 4D rational Taylor jets (`Jet4` / `Jet5` over $\mathbb Q$) and high-precision quadrature—in fact, v3 also caught and corrected two subtle slips in `review2.md` (the exact A07i shifted asymptotic SEC coefficient $-(31+32q_{\rm sh})/4$ including the $-q_{\rm sh}\widehat E_G$ contribution, and the exact scalar Planck ceilings $n_0\ge 62330, 62408$ at $r=31/9$). All 10 on-disk Lean project archives (all 10 exact `comparator.json` targets, `Challenge.lean` declaration lines, 20 accepted plain/paranoid receipts, `SHA256SUMS`, toolchains, and Mathlib commits), all 4 archived constituent draft hashes, all 5 Markdown tables, all 30 sequential equation tags, and all 26 references verify cleanly. **Zero remaining actionable mathematical defects (`R24v3M*`: none)** are found (one non-blocking cosmetic subscript copy-edit in §3.3 lines 341–346 is noted for final typesetting). **Hold submission** on the mandatory external gates: companion v3 physics review on this exact digest (**S12a**), independent clean third-party Lean replay and pre-backfill chronology (**R1 / S12b**), equation-level access to paywalled 1979–84 cosmology texts (**S11a**), and independent **human QFT-on-curved-spacetime specialist review (R8 / S12c)**.

---

## 1. Evidence Lock and Notation

**Evidence lock (exact on-disk SHA-256 digests):**
- **Reviewed manuscript (v3):** [`non-frw-anec-counterexamples.md`](non-frw-anec-counterexamples.md) — `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967` (778 lines; supersedes v2 `d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5` and v1 `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4`).
- **Historical v2 reviews inspected (untouched):**
  - [`non-frw-anec-counterexamples.review.md`](non-frw-anec-counterexamples.review.md) (v2 correctness) — `c544a42f6c5917bdd5699799f7891ca1aa39df5b05f19ecf3dd0e9a32a21c15f`.
  - [`non-frw-anec-counterexamples.review2.md`](non-frw-anec-counterexamples.review2.md) (v2 physics) — `0ed5dfbf9c0cde95c4c58ea2d4859a1a7e49f8371bbe39198912073e6f50aac2`.
- **Registers & logs inspected:**
  - [`DISCOVERIES.md`](../../DISCOVERIES.md) — `3b07387ad7f43fb52b9868dbe7fc30b269b643c78b398c81614a69ebf3eb17ce`.
  - [`logs/053-review-non-frw-anec-counterexamples.md`](../../logs/053-review-non-frw-anec-counterexamples.md) — `0f167f7094472e8c55efbc496a6f1b21ada4926970079ebf0b9681c7f438ff05`.
- **Lean sources & archives directly inspected on disk (data inspection only; not clean third-party Lean replay):**
  - [`research/proofs/anec-wgh-mirror/src/Main.lean`](../proofs/anec-wgh-mirror/src/Main.lean#L3856-L3949) & [lines 4445–4520](../proofs/anec-wgh-mirror/src/Main.lean#L4445-L4520) — `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b`.
  - [`research/proofs/anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L1-L60) — `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`.
  - All 10 `research/proofs/*/` directories (`comparator.json`, `Challenge.lean`, `src/Main.lean`, `SHA256SUMS`, `receipts.json`, `lean-toolchain`, `lake-manifest.json`) and all 4 archived constituent drafts in Appendix A.2.

| Symbol | Canonical meaning in this report |
| --- | --- |
| $g,\eta$ | Physical 4D metric $(-+++)$ and Minkowski metric $\operatorname{diag}(-1,1,1,1)$ ($8\pi G_{\rm N}=1$) |
| $\alpha,\beta;\,A,r$ | Prescribed conformal-anomaly coefficients; $A=-\alpha>0$, $r=\beta/A$ when $\alpha<0$ |
| $Q,D,G$ | Local tensor $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, residual $D=G-Q$, Einstein-side total $G$ |
| $\Omega_{\rm fl},Q_{\rm fl},Y_{\rm fl},k_{\rm FRW}$ | FRW invariants ($\Omega_{\rm fl},Q_{\rm fl}$, $Y_{\rm fl}=\dot H-k_{\rm FRW}/a^2$, spatial curvature $k_{\rm FRW}$) |
| $s,v,\xi,y;\,V,V_{\rm cosh}$ | Wave null-transverse coords ($\eta=-2\,ds\,dv+d\xi^2+dy^2$); one-sided & cosh Cauchy lenses |
| $h(s),w_p,w_{\rm mir},F_h$ | Bump $J(1-s^2)$, A02/A02c log exponents ($g\propto e^{2w}\eta$), pulse amplitude $F_h=\varepsilon h(s)$ |
| $m_{\rm mir},\sigma_{\rm mir},\gamma_{\rm mir},k_{\rm mir}$ | A02c parameters $-\beta/\alpha>3/2$, $(2m_{\rm mir}-3)/(6400m_{\rm mir})$, $-(6m_{\rm mir}+17)/8$, $\alpha\sigma_{\rm mir}^2$ |
| $H_\eta,P_{\xi\xi},\omega_c,\mu_{\rm null}$ | A02c metric entry $D_{yy}=-D_{sv}$, transverse excess $D_{\xi\xi}-H_\eta$, 1-form, null-dust coeff. |
| $q_{\rm sh},\mathcal T,\mathcal T_{\rm th},f_{\rm shift},f_{\rm th,shift}$ | Shifted-stress ratio $a_q/A\ge 0$, $\mathcal T=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$, shifted divisors $1+(A+a_q)R/3$ |
| $w_{\rm th},Z_{\rm th},S_{\rm th},N_0,r_*$ | A07i throat $\log\cosh(\mu x)$, $3/2+w_{\rm th}$, $\operatorname{sech}^2(\mu x)$, $r=0$ null sum, sharp DEC threshold |
| $\sigma,z_{\rm r},b_{\rm c},S_{\rm bag},Y_{\rm bag}$ | R22 bag $\lvert\mathbf x\rvert^2-T^2$, radial coord., $43/2-z_{\rm r}$, bag exponential, $u-z_{\rm r}u'/2$ |
| $Q_{\rm jet},p_0,\dots,p_4,N_L$ | §6 1D Lorentz-invariant jet variables along complete null chords |

---

## 2. Adversarial Audit of v3 Fixes and Newly Added Algebra

### 2.1. Verification of v2 Correctness Repairs (`R24v2M1`–`R24v2M6`)

- **`R24v2M1` (A02c central-axis integral, §3.3 lines 313–319) — Verified closed:**
  Line 316 now restores the exact conformal weight $e^{-2w_{\rm mir}(s,0)}$:
  $$\mathcal I = -2\int_{\mathbb R} e^{-2w_{\rm mir}(s,0)}\bigl(\partial_s w_{\rm mir}(s,0)\bigr)^2\,ds < 0.$$
  Line 313 explicitly specifies the affine normalization on `ΓW` ($d\lambda=e^{2w_{\rm mir}(s,0)}\,ds$, preserved verbatim under the homothety $g=k_{\rm mir}g_1$, while rescaling to $d\lambda=k_{\rm mir}e^{2w_{\rm mir}}\,ds$ scales $\mathcal I$ by $k_{\rm mir}^{-1}$). Direct inspection of [`anec-wgh-mirror/src/Main.lean`](../proofs/anec-wgh-mirror/src/Main.lean#L3856-L3949) confirms `along_ax`, `ΓW_anec`, and `ein_kmet_fun`/`geod_kmet` match verbatim. Independent 4000-panel midpoint quadrature at $m_{\rm mir}=5/2,\varepsilon=0.05$ yields $\mathcal I_{\rm direct}=-1.762518034731\times 10^{-3}$ and $\mathcal I_{\rm weighted}=-1.762518034732\times 10^{-3}$ (agreeing to $2.6\times 10^{-16}$ and matching the printed `-1.76251803\times 10^{-3}` to all 9 digits).
- **`R24v2M2` (A09b II counterexample, §1.2 line 104) — Verified closed:**
  Line 104 now gives $a=e^{-t}$, $x_{\rm fl}=1/a=e^t$, $H=\dot a/a=-1$, $\alpha=\beta=0$, where $\Omega_{\rm fl}=2H/a^3=-2e^{3t}$ strictly decreases ($\dot\Omega_{\rm fl}=-6e^{3t}<0$) while $Q_{\rm fl}=1/a^3=e^{3t}$ strictly increases ($\dot Q_{\rm fl}=3e^{3t}>0$). Matches [`anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L23-L29) (`Om`, `Qf`) identically.
- **`R24v2M3` (A02c proof guards & open interval, §3.3 lines 304, 336) — Verified closed:**
  Line 304 strictly bounds $\sigma_{\rm mir}=\frac{2m_{\rm mir}-3}{6400m_{\rm mir}}\in(0,\frac{1}{3200})$ (open upper endpoint, since $m_{\rm mir}>3/2$). Line 336 explicitly includes: (i) all zeroth-, first-, and second-order jets below $\delta\le\min\{\frac12, c\sigma_{\rm mir}^2/144, c\sigma_{\rm mir}^2/(192m_{\rm mir})\}$, explaining why $|w_{\rm mir}|\le\delta\le\frac12$ is essential when $\gamma_{\rm mir}<0$ ($e^{-2w_{\rm mir}}\le e<3$, $e^{2w_{\rm mir}}\ge e^{-1}>1/3$, accounting for $144=3\cdot 48$ and $192=3\cdot 64$); and (ii) the axis-positivity guard $2\varepsilon(\frac14-\gamma_{\rm mir})<1$, matching `e6` in [`Main.lean#L4458`](../proofs/anec-wgh-mirror/src/Main.lean#L4458) and `jA_fac` in [`Main.lean#L3944`](../proofs/anec-wgh-mirror/src/Main.lean#L3944).
- **`R24v2M4` (A09b I cosmic-time domain & $Y_{\rm fl}$, Abstract line 5, Table 1 line 67, §1.2 line 105) — Verified closed:**
  All three locations explicitly specify $a(t)>0$ defined on all cosmic time $t\in\mathbb R$ and define $Y_{\rm fl}:=\dot H-k_{\rm FRW}/a^2$, matching [`anec-frw-rigidity-kernels/Challenge.lean#L39-L47`](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L39-L47).
- **`R24v2M5` (Cross-section symbol disambiguation, Table 1 & §§1–7) — Verified closed (one non-blocking copy-edit noted below):**
  Programmatic scan across all inline and display math blocks confirms zero bare `q` or `Y` outside Table 1's alias column, and clean disambiguation of `q_lens` vs. `q_sh`, `Y_fl`/`Y_L`/`Y_th`/`Y_bag`, `X_th` vs. $X=(T,\mathbf x)$, `Z_D`/`Z_th`/`Z_L` vs. bag $Z$, `S_th`/`S_bag` vs. $S^2$, `t_bag` vs. Minkowski $t$, and `p_0` vs. normal pressure $p$.
- **`R24v2M6` (Appendix A.1 Lean targets, lines 717–726) — Verified closed:**
  Every `comparator.json` `theorem_names` entry—including `BagKernel.bag_kernel` (`anec-wedge-bag-k1`, `Challenge.lean#L63`) and `SmallCurvaturePlane.small_curvature_plane` (`anec-small-plane`, `Challenge.lean#L25`)—plus all 10 `Challenge.lean` line numbers, all 20 accepted plain/paranoid receipts, all `Challenge.lean`/`src/Main.lean` SHA-256 digests, all `SHA256SUMS` entries, Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, and all 4 Appendix A.2 archived draft digests match disk 100%.

### 2.2. Adversarial Attack on Newly Added v3 Algebra (`R24v2P1`–`R24v2P4`)

1. **A02 counterterm split (`R24v2P1`, §3.2 lines 278–290, Abstract, Table 2) — Verified exact:**
   - With $\alpha=-A<0$, $a_q\ge 0$, $q_{\rm sh}=a_q/A\ge 0$, $Q_q=-(a_q/6)H^{(1)}-\beta H^{(3)}$, $\mathcal T=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$ is algebraically exact.
   - Along A02's complete achronal central axis, $R(s,0)=-(6/A)\varepsilon h(s)+O(\varepsilon^2)$ has compact support in $[-1,1]$, so $\int H^{(1)}(k,k)\,d\lambda=-2\int R\,G(k,k)\,d\lambda$. With $G(k,k)\,d\lambda=-2\varepsilon h''(s)\,ds+O(\varepsilon^2)$ and $\frac{A+a_q}{3}R=-2(1+q_{\rm sh})\varepsilon h+O(\varepsilon^2)$, integration by parts gives
     $$\frac{A+a_q}{3}\int_{\mathbb R}R\,G(k,k)\,d\lambda = -4(1+q_{\rm sh})\varepsilon^2\int_{-1}^1(h')^2\,ds+O(\varepsilon^3),$$
     and adding $\int G(k,k)\,d\lambda=-2\varepsilon^2\int_{-1}^1(h')^2\,ds+O(\varepsilon^3)$ yields $\int\mathcal T(k,k)\,d\lambda=-(6+4q_{\rm sh})\varepsilon^2\int_{-1}^1(h')^2\,ds+O(\varepsilon^3)<0$ (amplification $3+2q_{\rm sh}\ge 3$).
   - Independent 8000-panel quadrature confirms: at $\varepsilon=10^{-6}$, $\int G\,d\lambda$, $\int(AR/3)G\,d\lambda$, and $\int\mathcal T\,d\lambda$ match $-2\varepsilon^2\int(h')^2$, $-4\varepsilon^2\int(h')^2$, and $-6\varepsilon^2\int(h')^2$ to $<10^{-5}$ relative error; at the $c=0.01, r=31/9$ benchmark, $\int(AR/3)G\,d\lambda/\int G\,d\lambda=2.00049$ (`2.0005`), giving $\int\mathcal T\,d\lambda=-4.2464\times 10^{-6}$ (`-4.246e-6`) at $q_{\rm sh}=0$ and $-6.1339\times 10^{-6}$ (`-6.134e-6`) at $q_{\rm sh}=2/3$ (exact $+12$ Maxwell scheme ratio $a_q/A=(12/360)/(18/360)=2/3$). Negative central-axis integral forces $\mathcal T(k,k)<0$ somewhere on $V$ (and ambient $\mathbb R^4$), proving pointwise failure of NEC, WEC, DEC, and SEC (`N / N / N / N*`).

2. **A02c $O(\varepsilon^2)$ 4D tensor, ambient failure, and 1st- vs. 2nd-derivative split (`R24v2P2`, §3.3 lines 341–353, Abstract, Master table, Table 2, §6.2) — Verified exact:**
   - Independent full 4D Christoffel-symbol computation in the exact rational bivariate jet ring `Jet5` ($\deg_x\le 4, \deg_\varepsilon\le 2$ over $\mathbb Q$, with generic nonzero $h,h',h'',h''',h''''$ and $m_{\rm mir}\in\{\frac85, 2, \frac52, 5\}$) confirms:
     - $D_{ab}$ vanishes identically at $O(\varepsilon^0)$ and $O(\varepsilon^1)$.
     - At $O(\varepsilon^2)$, $H_\eta:=D_{yy}=-D_{sv}=-9\sigma_{\rm mir}^2 F_h^2\cos(2\sigma_{\rm mir}\xi)$, $P_{\xi\xi}:=D_{\xi\xi}-H_\eta=\sigma_{\rm mir}^2 F_h^2(9\cos(2\sigma_{\rm mir}\xi)-3)$, and $D_{\xi\xi}=-3\sigma_{\rm mir}^2 F_h^2$, identically independent of $m_{\rm mir}$ and all $s$-derivatives of $h$.
     - *All-orders tightness of $\mu_{\rm null}\ge 0$ on $V_{\rm cosh}$:* Whenever $P_{\xi\xi}>0$, evaluating $D$ on the exact null vector $n=(n^s,n^v,n^\xi,n^y)=(1,\frac12(D_{s\xi}/P_{\xi\xi})^2,-D_{s\xi}/P_{\xi\xi},0)$ gives $D(n,n)=\mu_{\rm null}:=D_{ss}-D_{s\xi}^2/P_{\xi\xi}$, so Lean-certified NEC on $V_{\rm cosh}$ automatically enforces $\mu_{\rm null}\ge 0$ to all orders in $\varepsilon$ without separate $s$-derivative remainder estimates, while $H_\eta,P_{\xi\xi}$ contain zero $s$-derivatives to all orders. Thus analytical NEC, WEC, and DEC on $V_{\rm cosh}$ for sufficiently small $\varepsilon$ (`Y / Y* / Y* / N*`) and SEC failure ($e^{-2w_{\rm mir}}(H_\eta+\frac12 P_{\xi\xi})\simeq -6\sigma_{\rm mir}^2 F_h^2<0$) are airtight.
     - On ambient $\mathbb R^4$ at $s=0$ ($h'=0, h''=-2h, h'''=0, h''''=-12h$) and $\sigma_{\rm mir}\xi=\pi/2$ ($\cos=0,\sin=1$), `Jet5` confirms $H_\eta=+9\sigma_{\rm mir}^2 F_h^2$, $P_{\xi\xi}=-12\sigma_{\rm mir}^2 F_h^2$, and $D(\partial_s,\partial_s)=-(6m_{\rm mir}+15)F_h^2$ identically for all tested $m_{\rm mir}$ (`-123/5, -27, -30, -45` at $m_{\rm mir}=8/5, 2, 5/2, 5$), proving `N / N / N / N*`.
     - Exact $O(\varepsilon^1)$ 4D derivatives confirm $\alpha g^{-1}(dR,dR)/R^2\to\tan^2(\sigma_{\rm mir}\xi)$, $\alpha\Box_g R/R\to -1$, and $\alpha(\nabla^2 R)(e_\xi,e_\xi)/R\to -1$. On $V_{\rm cosh}$ over $|s|<1$, $\cosh\xi<2\implies \xi^2<(\log(2+\sqrt 3))^2\simeq 1.7344<2<8$ and $\sigma_{\rm mir}<1/3200$, giving $\tan^2(\sigma_{\rm mir}\xi)<1.74\sigma_{\rm mir}^2<8\sigma_{\rm mir}^2<8/3200^2=1/(1.28\times 10^6)\ll 1$ (and by evenness of $w_{\rm mir}$ in $\theta=\sigma_{\rm mir}\xi$, the uniform bound $\le 8\sigma_{\rm mir}^2$ persists at nonzero sufficiently small $\varepsilon$).

3. **Pure Maxwell $+12$ A07l & $-18$ Planck thresholds (`R24v2P3`, §4.2 line 444, §7.1 line 683, Table 2) — Verified exact:**
   - Pure Maxwell at $v_1=+12,\kappa=0$: $\alpha/\ell_{\rm P}^2=n_1/(30\pi)>0$, $\beta/\ell_{\rm P}^2=31n_1/(180\pi)>0$, $\beta/\alpha=31/6\simeq 5.1667>(\sqrt{61}-1)/2\simeq 3.4051$ ($15\alpha^2<\beta^2+\alpha\beta$), $Q_{\rm grav}=0$, and central curvature $R(0)\ell_{\rm P}^2=6/(4/(30\pi)+62/(180\pi))/n_1=540\pi/(43n_1)\simeq 39.4525/n_1<1\iff n_1\ge 40$.
   - Pure Maxwell at $v_1=-18,\kappa=0$ ($r=31/9$, $A/\ell_{\rm P}^2=n_1/(20\pi)$):
     - A07i: $|R^x{}_x(0)|\ell_{\rm P}^2=320\pi/n_1\simeq 1005.31/n_1<1\iff n_1\ge 1006$; scalar $5760\pi(31/9)/n_0=19840\pi/n_0\simeq 62329.20/n_0<1\iff n_0\ge 62330$ (**v3 correctly fixed `review2.md`'s `62329`!**).
     - A07i.4: $|R^x{}_x(0)|\ell_{\rm P}^2=1602\pi/(5n_1)\simeq 1006.57/n_1<1\iff n_1\ge 1007$; scalar $(28836/5)\pi(31/9)/n_0=19864.8\pi/n_0\simeq 62407.11/n_0<1\iff n_0\ge 62408$ (**v3 correctly fixed `review2.md`'s `62407`!**).

4. **A07i algebraic shifted-tensor profile (`R24v2P4`, §4.3 line 491, Table 2 line 700) — Verified exact:**
   - Direct 4D rational `Jet4` evaluation of metric (18) confirms:
     - Reconciled $32e^{2w_{\rm th}}N_0$ with $(1586w_{\rm th}, -1824w_{\rm th})$ and Taylor start $19-392w_{\rm th}+2590w_{\rm th}^2+\frac{16216}{3}w_{\rm th}^3+\cdots$ (discriminant $-43176<0$).
     - Exact shifted neck observer density $\widehat E_{\rm th,shift}(0)=-(37+28q_{\rm sh})/16<0$ and shifted divisor $f_{\rm th,shift}(0)=1-\frac{32}{9}(1+q_{\rm sh})<0$ for all $q_{\rm sh}\ge 0$.
     - Exact asymptotic SEC contraction: since $\widehat p_G=-\frac38 Z_{\rm th}^2=O(w_{\rm th}^2)$ and $\widehat E_G=(1-2Z_{\rm th})Z_{\rm th}^2/8\sim -\frac14 w_{\rm th}^3$, the shifted tensor $\mathcal T_{\rm th}=(1+q_{\rm sh})(G-\frac{A}{6}H^{(1)})-q_{\rm sh}G$ satisfies
       $$\widehat p_{\rm th,shift}-\widehat E_{\rm th,shift}\sim -(1+q_{\rm sh})\frac{31}{4}w_{\rm th}^3 - q_{\rm sh}\left(\frac{1}{4}w_{\rm th}^3\right)=-\frac{31+32q_{\rm sh}}{4}w_{\rm th}^3<0$$
       as $w_{\rm th}\to\infty$ (**v3 correctly caught and fixed `review2.md`'s omitted $-\frac14 q_{\rm sh}w_{\rm th}^3$ term!**). State/transport remains strictly held per R20v4P2b.

5. **Structural, table, equation-numbering, and citation checks:**
   - All 5 Markdown tables have strictly uniform pipe counts (`{4}`, `{9}`, `{6}`, `{6}`, `{5}` — zero broken rows).
   - All 30 equation tags `\tag{1}`–`\tag{30}` are sequential with zero gaps or duplicates.
   - All 26 references `1`–`26` are sequential and every reference is cited in the text.

### 2.3. New `R24v3M*` Defects vs. Non-Blocking Copy-Editing Note

- **Actionable mathematical defects (`R24v3M*`):** **None (0).**
- **Non-blocking cosmetic copy-editing note (does NOT require a revision cycle):** In §3.3 lines 341–346, the newly added A02c energy-condition paragraph writes coordinate index `x` in `$R_{xx}$`, `$\nabla_x\nabla_x R$`, `$D_{xx}$`, `$P_{xx}$` alongside coordinate `$\xi$` (`$d\xi$`, `$D_{s\xi}$`, `$e_\xi$`) for the same third coordinate of $g_1=e^{2w_{\rm mir}(s,\xi)}(-2\,ds\,dv+d\xi^2+dy^2)$ (inherited from `R24v2P2`'s notation; Table 1 assigns $x$ to the throat/bag normal coordinate). Replacing those `xx`/`\nabla_x` subscripts with `\xi\xi`/`\nabla_\xi` during final copy-editing will keep index letters 100% uniform without changing any mathematical statement.

---

## 3. Complete Item-by-Item Disposition Table (`R24v2M1`–`M6`, `R24v2P1`–`P6`, `R24a`–`f`, `R1`–`R9`, `S10`–`S12`)

| ID | Status on v3 (`14b99da49d2f`) | Verification summary & remaining action |
| --- | --- | --- |
| **`R24v2M1`** | **Closed (verified)** | §3.3 line 316 restores $e^{-2w_{\rm mir}(s,0)}$ in $\mathcal I$ and states `ΓW` homothety normalization; matches `Main.lean` lines 3856–3949 & quadrature (`-1.76251803e-3`). |
| **`R24v2M2`** | **Closed (verified)** | §1.2 line 104 fixes $a=e^{-t}$, $x_{\rm fl}=e^t$, $H=-1$, $\Omega_{\rm fl}=-2e^{3t}\downarrow$, $Q_{\rm fl}=e^{3t}\uparrow$; matches `anec-frw-rigidity-kernels/Challenge.lean#L23-L29`. |
| **`R24v2M3`** | **Closed (verified)** | §3.3 lines 304, 336 tighten $\sigma_{\rm mir}\in(0,1/3200)$, add zeroth-jet $|w_{\rm mir}|\le\delta\le 1/2$ ($e^{-2w_{\rm mir}}<3$, $144,192$) and $2\varepsilon(\frac14-\gamma_{\rm mir})<1$ (`e6`). |
| **`R24v2M4`** | **Closed (verified)** | Abstract line 5, Table 1 line 67, and §1.2 line 105 state $t\in\mathbb R$ domain completeness and define $Y_{\rm fl}=\dot H-k_{\rm FRW}/a^2$. |
| **`R24v2M5`** | **Closed (verified)** | Table 1 & §§1–7 disambiguate `q_lens`/`q_sh`, `Y_fl`/`Y_L`/`Y_th`/`Y_bag`, `X_th`/`X`, `Z_th`/`Z`, `S_th`/`S_bag`, `t_bag`/`t`, `p_0`/`p` (minor cosmetic `xx` vs `\xi\xi` copy-edit noted in §2.3). |
| **`R24v2M6`** | **Closed (verified)** | Appendix A.1 lines 717–726 match all 10 `comparator.json` targets (`BagKernel.bag_kernel`, `SmallCurvaturePlane.small_curvature_plane`, etc.), line numbers, SHA-256s, and 20 receipts on disk. |
| **`R24v2P1`** | **Closed (verified)** | Abstract, §3.2 lines 278–290, and Table 2 record A02's amplified shifted average $-(6+4q_{\rm sh})\varepsilon^2\int(h')^2\,ds+O(\varepsilon^3)<0$, $c=0.01$ benchmarks, and `N/N/N/N*`. |
| **`R24v2P2`** | **Closed (verified)** | Abstract, Master table, §3.3 lines 341–353, §6.2, and Table 2 record A02c's `Y/Y*/Y*/N*` on $V_{\rm cosh}$, `N/N/N/N*` on ambient $\mathbb R^4$ ($D_{ss}=-(6m_{\rm mir}+15)F_h^2$), and 1st- vs 2nd-derivative split ($\tan^2(\sigma_{\rm mir}\xi)<8\sigma_{\rm mir}^2<1/(1.28\times 10^6)$). |
| **`R24v2P3`** | **Closed (verified)** | Abstract, §4.2 line 444, §7.1 line 683, and Table 2 add unshifted pure Maxwell ($v_1=+12,\kappa=0$, $Q_{\rm grav}=0$, $R(0)\ell_{\rm P}^2=540\pi/(43n_1)$, $n_1\ge 40$) in A07l and $v_1=-18,\kappa=0$ thresholds in A07i ($n_1\ge 1006, n_0\ge 62330$) and A07i.4 ($n_1\ge 1007, n_0\ge 62408$). |
| **`R24v2P4`** | **Closed (verified)** | §4.3 line 491 & Table 2 record A07i's algebraic shifted split (`Y*/N*/N*/N*`, $\widehat E_{\rm th,shift}(0)=-(37+28q_{\rm sh})/16$, asymptotic $-\frac{31+32q_{\rm sh}}{4}w_{\rm th}^3$, $f_{\rm th,shift}(0)=1-\frac{32}{9}(1+q_{\rm sh})$) while keeping state/transport strictly held. |
| **`R24v2P5`** | **Closed (verified)** | §5.2 line 588 & Table 2 keep R22 shifted NEC (`A07i.4g`) open (`?`) pending independent interval/Bernstein verification of $[2,3]$. |
| **`R24v2P6`** | **Closed (verified)** | Counterterm convention $\Delta\alpha=-96\pi\ell_{\rm P}^2\kappa$, residual vs. matter boundary, domain/completeness caveats, order reduction, and non-Alcubierre scope all intact. |
| **`R24a`–`R24f`** | **All closed (verified)** | FRW guards (`R24a`), R22 subtracted $r$-slopes (`R24b`), $|a_*|$ & $a_*=0$ lines (`R24c`), R22 DEC/A07i.4e–g (`R24d`), A02 DEC vs. formal NEC & R20 `(1586,-1824)` & R22$\ne$R20 (`R24e`), and 5 intact tables / 30 sequential tags (`R24f`) all re-verified on v3. |
| **`R1` / `S12b`** | **Open (external gate)** | All 10 archive hashes & 20 receipts verified on disk; independent clean third-party Lean replay & pre-backfill chronology remain required. |
| **`R2`–`R5`, `R7`, `R9`, `S10`** | **Closed (correctness)** | Dimensionless scales, slow-variation separation, domain/completeness caveats, residual naming, unified Track B synthesis, and non-Alcubierre boundary all verified. |
| **`R6`** | **N/A (Track A)** | Full-sphere A01 test stays with Companion Paper 1; §4.3 properly separates $\mathbb R\times\mathrm{dS}_3$ and R22. |
| **`R8` / `S12c`** | **Open (external gate)** | Agent review only; independent human QFT-on-curved-spacetime specialist review remains mandatory before any submission. |
| **`S11a` / `S11b`** | **S11a open; S11b closed** | Paywalled 1979–84 cosmology originals remain unchecked and disclosed in Appendix A.3 (`S11a`); no disputed radiation signs used (`S11b`). |
| **`S12a`** | **Partial (correctness v3 done)** | This report supplies the independent correctness review + runnable calculation on v3 `14b99da49d2f`; a companion v3 physics review on the exact same digest completes the v3 pair. |

---

## 4. Attached Independent Runnable Calculation

**Command:** `python3 - << 'EOF'` (stdin script below, assertions enabled, zero external dependencies). Executed in Python 3 standard library (`fractions`, `hashlib`, `json`, `math`, `pathlib`, `re`).

**Assumptions:** Exact 4D multivariate rational Taylor jets (`Jet4` through order 4 and `Jet5` through spatial order 4 $\times$ amplitude order $\varepsilon^2$ over $\mathbb Q$) compute Christoffel symbols, Ricci tensor, scalar curvature, covariant Hessian $\nabla_a\nabla_b R$, $\Box R$, $H^{(1)}$, $H^{(3)}$, $Q$, and $D$ from first principles without floating-point rounding error. Smooth compactly supported integrals for A02 (`R24v2P1`, $N=8000$) and A02c (`R24v2M1`, $N=4000$) use midpoint quadrature on $(-1,1)$. A07i's DEC bracket $r_*$ uses exact degree-24 rational Taylor enclosures for $e^{2w}$. Disk verification hashes every file directly via SHA-256 without executing any code from the repository; it verifies exported archive integrity and does not substitute for an independent clean Lean replay (**R1**).

```python
from fractions import Fraction as F
import hashlib, json, math, pathlib, re

# ==============================================================================
# Part 0: Exact 4D multivariate truncated Taylor jet rings over Q
# ==============================================================================
class Jet4:
    __slots__ = ("c", "max_deg")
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
    __radd__ = __add__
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
    __rmul__ = __mul__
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

class Jet5:
    """Exact 4D space-time Taylor jet (total deg <= max_d) x formal eps series (deg <= max_e) over Q."""
    __slots__ = ("c", "max_d", "max_e")
    def __init__(self, coeffs=None, max_d=4, max_e=2):
        self.max_d, self.max_e = max_d, max_e
        self.c = {k: F(v) for k, v in (coeffs or {}).items()
                  if (k[0]+k[1]+k[2]+k[3]) <= max_d and k[4] <= max_e and v != 0}
    @staticmethod
    def const(val, max_d=4, max_e=2): return Jet5({(0,0,0,0,0): F(val)}, max_d, max_e)
    @staticmethod
    def var(idx, max_d=4, max_e=2):
        k = [0,0,0,0,0]; k[idx] = 1
        return Jet5({tuple(k): F(1)}, max_d, max_e)
    def __add__(self, o):
        if not isinstance(o, Jet5): o = Jet5.const(o, self.max_d, self.max_e)
        out = dict(self.c)
        for k, v in o.c.items():
            nv = out.get(k, F(0)) + v
            if nv == 0: out.pop(k, None)
            else: out[k] = nv
        return Jet5(out, min(self.max_d, o.max_d), min(self.max_e, o.max_e))
    __radd__ = __add__
    def __neg__(self): return Jet5({k: -v for k, v in self.c.items()}, self.max_d, self.max_e)
    def __sub__(self, o): return self + (-o if isinstance(o, Jet5) else Jet5.const(-F(o), self.max_d, self.max_e))
    def __rsub__(self, o): return (-self) + o
    def __mul__(self, o):
        if not isinstance(o, Jet5): o = Jet5.const(o, self.max_d, self.max_e)
        md, me = min(self.max_d, o.max_d), min(self.max_e, o.max_e)
        out = {}
        for k1, v1 in self.c.items():
            d1, e1 = k1[0]+k1[1]+k1[2]+k1[3], k1[4]
            for k2, v2 in o.c.items():
                if d1+k2[0]+k2[1]+k2[2]+k2[3] <= md and e1+k2[4] <= me:
                    k = (k1[0]+k2[0], k1[1]+k2[1], k1[2]+k2[2], k1[3]+k2[3], e1+k2[4])
                    out[k] = out.get(k, F(0)) + v1*v2
        return Jet5(out, md, me)
    __rmul__ = __mul__
    def __pow__(self, n):
        r = Jet5.const(1, self.max_d, self.max_e)
        for _ in range(n): r = r * self
        return r
    def diff(self, idx):
        out = {}
        for k, v in self.c.items():
            if k[idx] > 0:
                nk = list(k); nk[idx] -= 1; out[tuple(nk)] = v*k[idx]
        return Jet5(out, self.max_d - 1, self.max_e)
    def eval_x0(self):
        return (self.c.get((0,0,0,0,0), F(0)), self.c.get((0,0,0,0,1), F(0)), self.c.get((0,0,0,0,2), F(0)))
    def exp_eps(self):
        return Jet5.const(1, self.max_d, self.max_e) + self + self*self*F(1,2)

def jet_exp(u, e0=F(1), max_deg=4):
    u0 = u - u.val()
    res = Jet4.const(1, max_deg); term = Jet4.const(1, max_deg)
    for k in range(1, max_deg + 1):
        term = term * u0 * F(1, k); res = res + term
    return res * F(e0)

def mat_inv_jet(M, max_deg=4):
    A = [[M[i][j] for j in range(4)] + [Jet4.const(1 if i == j else 0, max_deg) for j in range(4)] for i in range(4)]
    for col in range(4):
        piv = next(r for r in range(col, 4) if A[r][col].val() != 0)
        A[col], A[piv] = A[piv], A[col]
        inv_p = A[col][col].inv()
        for j in range(8): A[col][j] = A[col][j] * inv_p
        for r in range(4):
            if r != col and A[r][col].c:
                fac = A[r][col]
                for j in range(8): A[r][j] = A[r][j] - fac * A[col][j]
    return [[A[i][4 + j] for j in range(4)] for i in range(4)]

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
    return dict(g0=g0, gi0=gi0, Ric0=Ric0, R0=R0, HessR=HessR, BoxR0=BoxR0, G0=G0, H1=H1, H3=H3, Q0=Q0, D0=D0, M0=M0, trM2=trM2)

dx0, dx1, dx2, dx3 = [Jet4.var(i, 4) for i in range(4)]
eta_null = [[F(0), F(-1), F(0), F(0)], [F(-1), F(0), F(0), F(0)],
            [F(0), F(0), F(1), F(0)],  [F(0), F(0), F(0), F(1)]]

# (1) Master Eqs. (1)-(3) + R24v2M2 (A09b II a = e^{-t}) + §2 lens width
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
assert sum(gi0[a][b]*resU['H1'][a][b] for a in range(4) for b in range(4)) == -6*resU['BoxR0']
assert sum(gi0[a][b]*resU['H3'][a][b] for a in range(4) for b in range(4)) == R0**2/3 - trM2

Om_t0, Om_t1 = -2.0*math.exp(0.0), -2.0*math.exp(3.0)
Qf_t0, Qf_t1 = math.exp(0.0), math.exp(3.0)
assert Om_t1 < Om_t0 and Qf_t1 > Qf_t0

rho0 = math.exp(-2.0) / 6.0
delta0 = 4.0 * rho0 / (2.0 * rho0 + 4.0 + math.sqrt(16.0 + rho0**2))
assert abs(delta0 - 0.01121461) < 1e-7
print(f"[1] Master Eqs.(1)-(3), R24v2M2 (Om_fl: {Om_t0:.2f}->{Om_t1:.2f}, Q_fl: {Qf_t0:.2f}->{Qf_t1:.2f}), Delta(0,0)={delta0:.6f}: OK")

# (2) A02 (§§3.1-3.2) + NEW R24v2P1 shifted-tensor average
def bump_jets(s):
    if abs(s) >= 1.0: return (0.0, 0.0, 0.0)
    t = 1.0 - s*s
    h = math.exp(-1.0/t)
    u1 = 2.0*s/(t*t)
    u2 = (2.0 + 6.0*s*s)/(t**3)
    return (h, -u1*h, (-u2 + u1*u1)*h)

def a02_quad(r_val, c_target=0.01, N=8000):
    gam = 0.5*(0.25 + r_val/3.0)
    lo, hi = 0.0, 0.1
    for _ in range(90):
        mid = 0.5*(lo + hi)
        W = mid + gam*mid*mid
        Ap = mid + 2*gam*mid*mid
        Bp = mid + 4*gam*mid*mid
        Np = Bp + Ap*Ap
        if max(6*math.exp(-2*W)*Np, 3*r_val*math.exp(-2*W)*Bp) < c_target: lo = mid
        else: hi = mid
    F_s = 0.5*(lo + hi)
    eps_s = math.e * F_s / 2.0
    W_s = F_s + gam*F_s*F_s
    AR_sup = 6*math.exp(-2*W_s)*(F_s + 4*gam*F_s*F_s + (F_s + 2*gam*F_s*F_s)**2)
    ds = 2.0 / N
    int_G = int_AR_G = int_hp2 = 0.0
    for i in range(N):
        s = -1.0 + (i + 0.5)*ds
        h, hp, hpp = bump_jets(s)
        if h == 0.0: continue
        int_hp2 += hp*hp*ds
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
    return F_s, eps_s, 1.0 - AR_sup/3.0, AR_sup, int_G, int_AR_G, int_hp2

F_m, eps_m, inff_m, ARs_m, IG_m, IARG_m, Ihp2 = a02_quad(31.0/9.0)
F_1, eps_1, _, _, IG_1, IARG_1, _ = a02_quad(1.0)
eps_tiny = 1e-6; ds = 2.0/4000; ig_t = iarg_t = 0.0
gam_t = 0.5*(0.25 + (31/9)/3)
for i in range(4000):
    s = -1.0 + (i+0.5)*ds
    h, hp, hpp = bump_jets(s)
    if h == 0.0: continue
    Fp = eps_tiny*h; Wp = Fp + gam_t*Fp*Fp
    Ap, Bp = Fp + 2*gam_t*Fp*Fp, Fp + 4*gam_t*Fp*Fp
    AR = -6.0*math.exp(-2*Wp)*(Bp + Ap*Ap)
    Wp_s = (1+2*gam_t*Fp)*eps_tiny*hp
    Wp_ss = (1+2*gam_t*Fp)*eps_tiny*hpp + 2*gam_t*(eps_tiny*hp)**2
    G_i = 2.0*math.exp(-2*Wp)*(-Wp_ss + Wp_s*Wp_s)
    ig_t += G_i*ds; iarg_t += (AR/3.0)*G_i*ds
assert abs(ig_t / (-2.0*eps_tiny**2*Ihp2) - 1.0) < 1e-5
assert abs(iarg_t / (-4.0*eps_tiny**2*Ihp2) - 1.0) < 1e-5
assert abs((ig_t + iarg_t) / (-6.0*eps_tiny**2*Ihp2) - 1.0) < 1e-5
assert abs(IARG_m/IG_m - 2.0005) < 1e-4
assert abs((IG_m + IARG_m) - (-4.246e-6)) < 2e-9
assert abs((IG_m + (5.0/3.0)*IARG_m) - (-6.134e-6)) < 2e-9
print(f"[2] A02 & R24v2P1 OK: ratio={IARG_m/IG_m:.5f}, T(q=0)={IG_m+IARG_m:.4e}, T(q=2/3)={IG_m+(5/3)*IARG_m:.4e}, r=1 I={IG_1:.4e}")

# (3) A02c (§3.3) — R24v2M1 (weighted axis integral), R24v2M3, AND NEW R24v2P2
m_test, eps_test = 2.5, 0.05
gam_test = -(6*m_test + 17)/8.0
N_q = 4000; ds = 2.0/N_q
I_direct = I_weighted = I_unweighted = 0.0
for i in range(N_q):
    s = -1.0 + (i+0.5)*ds
    h, hp, hpp = bump_jets(s)
    if h == 0.0: continue
    w = eps_test*h + (gam_test - 0.25)*(eps_test*h)**2
    ws = (1.0 + 2.0*(gam_test - 0.25)*eps_test*h)*eps_test*hp
    wss = (1.0 + 2.0*(gam_test - 0.25)*eps_test*h)*eps_test*hpp + 2.0*(gam_test - 0.25)*(eps_test*hp)**2
    I_direct += 2.0*math.exp(-2.0*w)*(ws*ws - wss)*ds
    I_weighted += -2.0*math.exp(-2.0*w)*(ws*ws)*ds
    I_unweighted += -2.0*(ws*ws)*ds
assert abs(I_direct - I_weighted) < 1e-15
assert abs(I_weighted - (-1.76251803e-3)) < 1e-11
assert math.e < 3.0 and math.exp(-1.0) > 1.0/3.0
assert 3*48 == 144 and 3*64 == 192
xi_max = math.acosh(2.0)
assert xi_max**2 < 2.0 < 8.0
sig_sup = 1.0/3200.0
assert math.tan(sig_sup * xi_max)**2 < 8.0 * sig_sup**2
assert abs(8.0 * sig_sup**2 - 1.0/1.28e6) < 1e-18
assert math.sqrt(8.0) * sig_sup < 1e-3

xs, xv, xxi, xy, xep = [Jet5.var(i, 4, 2) for i in range(5)]

def exact_a02c_4d_christoffel(m, sig, c1, s1, h0, h1, h2, h3, h4):
    gam = -(6*m + 17)/F(8)
    c2, s2 = c1*c1 - s1*s1, 2*c1*s1
    hj = F(h0) + F(h1)*xs + F(h2,2)*xs**2 + F(h3,6)*xs**3 + F(h4,24)*xs**4
    sx = sig*xxi; sx2 = (2*sig)*xxi
    cos1 = F(c1) - F(s1)*sx - F(c1,2)*sx**2 + F(s1,6)*sx**3 + F(c1,24)*sx**4
    cos2 = F(c2) - F(s2)*sx2 - F(c2,2)*sx2**2 + F(s2,6)*sx2**3 + F(c2,24)*sx2**4
    Fh = xep * hj
    w = Fh*cos1 + (gam - F(1,4)*cos2)*(Fh*Fh)
    e2w = (2*w).exp_eps()
    em2w = (-2*w).exp_eps()
    g = [[e2w*eta_null[a][b] for b in range(4)] for a in range(4)]
    gi = [[em2w*eta_null[a][b] for b in range(4)] for a in range(4)]
    dg = [[[g[a][b].diff(c) for b in range(4)] for a in range(4)] for c in range(4)]
    Gam = [[[None]*4 for _ in range(4)] for _ in range(4)]
    for a in range(4):
        for b in range(4):
            for c in range(4):
                s = Jet5.const(0, 3, 2)
                for d in range(4): s = s + gi[a][d]*(dg[c][d][b] + dg[b][d][c] - dg[d][b][c])
                Gam[a][b][c] = s*F(1,2)
    Ric = [[None]*4 for _ in range(4)]
    for b in range(4):
        for d in range(4):
            s = Jet5.const(0, 2, 2)
            for c in range(4):
                s = s + Gam[c][b][d].diff(c) - Gam[c][b][c].diff(d)
                for e in range(4): s = s + Gam[c][c][e]*Gam[e][b][d] - Gam[c][d][e]*Gam[e][b][c]
            Ric[b][d] = s
    R = Jet5.const(0, 2, 2)
    for a in range(4):
        for b in range(4): R = R + gi[a][b]*Ric[a][b]
    dR = [R.diff(i) for i in range(4)]
    HessR = [[None]*4 for _ in range(4)]
    for a in range(4):
        for b in range(4):
            v = dR[b].diff(a)
            for c in range(4): v = v - Gam[c][a][b]*dR[c]
            HessR[a][b] = v
    BoxR = Jet5.const(0, 0, 2)
    for a in range(4):
        for b in range(4): BoxR = BoxR + gi[a][b]*HessR[a][b]
    G = [[Ric[a][b] - F(1,2)*R*g[a][b] for b in range(4)] for a in range(4)]
    H1 = [[2*HessR[a][b] - 2*g[a][b]*BoxR + F(1,2)*g[a][b]*R*R - 2*R*Ric[a][b] for b in range(4)] for a in range(4)]
    M = [[sum((gi[a][c]*Ric[c][b] for c in range(4)), Jet5.const(0, 2, 2)) for b in range(4)] for a in range(4)]
    Ric2 = [[sum((Ric[a][c]*M[c][b] for c in range(4)), Jet5.const(0, 2, 2)) for b in range(4)] for a in range(4)]
    trM2 = sum((M[a][b]*M[b][a] for a in range(4) for b in range(4)), Jet5.const(0, 2, 2))
    H3 = [[Ric2[a][b] - F(2,3)*R*Ric[a][b] + (F(1,4)*R*R - F(1,2)*trM2)*g[a][b] for b in range(4)] for a in range(4)]
    alp_h, bet_h = F(1)/(sig*sig), -m/(sig*sig)
    D = [[G[a][b] + (alp_h/6)*H1[a][b] + bet_h*H3[a][b] for b in range(4)] for a in range(4)]
    for a in range(4):
        for b in range(4):
            c0, c1_e, _ = D[a][b].eval_x0()
            assert c0 == 0 and c1_e == 0
    R1 = R.eval_x0()[1]
    assert R1 == 6*sig*sig*h0*c1
    assert alp_h * BoxR.eval_x0()[1] == -R1
    assert alp_h * HessR[2][2].eval_x0()[1] == -R1
    gradR_sq_2 = sum(eta_null[a][b]*dR[a].eval_x0()[1]*dR[b].eval_x0()[1] for a in range(4) for b in range(4))
    if c1 != 0:
        assert alp_h * gradR_sq_2 / (R1*R1) == (s1*s1)/(c1*c1)
    return [[D[a][b].eval_x0()[2] for b in range(4)] for a in range(4)]

for m in (F(8,5), F(2), F(5,2), F(5)):
    sig = (2*m - 3) / (6400*m)
    c1, s1 = (1 - sig*sig)/(1 + sig*sig), (2*sig)/(1 + sig*sig)
    D2 = exact_a02c_4d_christoffel(m, sig, c1, s1, F(3,7), F(5,11), F(-13,7), F(17,5), F(-19,3))
    c2 = c1*c1 - s1*s1
    h0 = F(3,7)
    H_eta = D2[3][3]
    P_xi = D2[2][2] - H_eta
    assert D2[0][1] == -H_eta
    assert H_eta == -9*sig*sig*(h0**2)*c2
    assert P_xi == sig*sig*(h0**2)*(9*c2 - 3)
    assert D2[2][2] == -3*sig*sig*(h0**2)
    D2_amb = exact_a02c_4d_christoffel(m, sig, F(0), F(1), F(1), F(0), F(-2), F(0), F(-12))
    assert D2_amb[3][3] == 9*sig*sig
    assert D2_amb[2][2] - D2_amb[3][3] == -12*sig*sig
    assert D2_amb[0][0] == -(6*m + 15)
print(f"[3] A02c R24v2M1 (I={I_weighted:.8e}, |dir-wtd|={abs(I_direct-I_weighted):.1e}), R24v2M3, & R24v2P2 (4D Jet5 over Q): ALL EXACT!")

# (4) §4.2 A07l (+ R24v2P3 Maxwell +12) & §4.3 A07i (+ R24v2P4 shifted tensor)
ba_max12 = F(62, 12)
assert ba_max12 == F(31, 6) and 15 <= ba_max12**2 + ba_max12
R0_coeff_over_pi = F(6) / (F(4, 30) + F(62, 180))
assert R0_coeff_over_pi == F(540, 43) and math.ceil(float(R0_coeff_over_pi * math.pi)) == 40

def verify_a07i_4d(A_val, r_val, mu_val, s_tanh, w_val):
    u0 = s_tanh; c2 = 1 - u0*u0
    w1, w2 = mu_val*u0, (mu_val**2)*c2
    w3, w4 = -2*(mu_val**3)*u0*c2, -2*(mu_val**4)*c2*(1 - 3*u0*u0)
    w_j = w_val + w1*dx0 + F(1,2)*w2*dx0**2 + F(1,6)*w3*dx0**3 + F(1,24)*w4*dx0**4
    b_j = (F(3,2) + w_j) * (F(1) / mu_val)
    b2 = b_j * b_j
    e2tau = jet_exp(2*dx1, F(1), 4)
    g = [[Jet4.const(0, 4) for _ in range(4)] for _ in range(4)]
    g[0][0] = Jet4.const(1, 4); g[1][1] = -b2; g[2][2] = b2 * e2tau; g[3][3] = b2 * e2tau
    res = eval_4d_gravity(g, -A_val, r_val*A_val)
    Z = F(3,2) + w_val; S = c2; b0 = Z / mu_val
    scale = (b0**4) / (A_val * S)
    p_hat = res['D0'][0][0] * scale
    E_hat = (res['D0'][1][1] / (b0**2)) * scale
    p_eq19 = 3*(F(7,8)*Z**2 - 1 + r_val*S + (1 - S)*(3*Z**2 - 2*Z - 3))
    P_th = F(31,4)*w_val**3 + 27*w_val**2 + F(331,16)*w_val - F(121,16)
    B_th = -12*w_val**3 - 43*w_val**2 - 32*w_val + F(49,4)
    E_eq19 = P_th + S*(B_th + (r_val - 1)*(4*Z + 1))
    assert p_hat == p_eq19 and E_hat == E_eq19
    G0, H1 = res['G0'], res['H1']
    for q_sh in (F(0), F(1), F(7,3)):
        T00 = (1+q_sh)*(G0[0][0] - (A_val/6)*H1[0][0]) - q_sh*G0[0][0]
        T11 = (1+q_sh)*(G0[1][1] - (A_val/6)*H1[1][1]) - q_sh*G0[1][1]
        E_sh_hat = (T11 / (b0**2)) * scale
        if w_val == 0 and s_tanh == 0:
            assert E_sh_hat == -(37 + 28*q_sh) / F(16)
            assert 1 + (A_val*(1+q_sh)*res['R0'])/3 == 1 - F(32,9)*(1+q_sh)
        assert G0[0][0]*scale == -F(3,8)*Z**2
        assert (G0[1][1]/(b0**2))*scale == (1 - 2*Z)*Z**2 / F(8)
        if r_val == 0:
            N0 = p_hat + E_hat
            assert 32*N0 == (-77 + 1586*w_val + 1236*w_val**2 + 248*w_val**3) + S*(96 - 1824*w_val - 1664*w_val**2 - 384*w_val**3)
            assert -(1+q_sh)*F(31,4) - q_sh*F(1,4) == -(31 + 32*q_sh)/F(4)

verify_a07i_4d(F(8), F(0), F(1), F(0), F(0))
verify_a07i_4d(F(8), F(0), F(1), F(3,5), F(7,10))
verify_a07i_4d(F(8), F(3), F(1), F(4,5), F(11,5))

def exp_brackets(x, deg=24):
    s = F(0); term = F(1)
    for k in range(deg + 1):
        if k > 0: term = term * x / k
        s += term
    rem = term * x / (deg + 1) / (1 - x / (deg + 2))
    return s, s + rem

def dstar_deriv_num_bounds(w):
    A = 496*w**4 + 1976*w**3 + 1696*w**2 - 354*w - 669
    B = 768*w**3 + 2240*w**2 + 2176*w + 720
    elo, ehi = exp_brackets(2*w)
    assert A > 0
    return elo*A - B, ehi*A - B

w_lo, w_hi = F(7294867957, 10**10), F(7294867958, 10**10)
assert dstar_deriv_num_bounds(w_lo)[1] < 0 and dstar_deriv_num_bounds(w_hi)[0] > 0
def dstar_bounds(w):
    P = 248*w**3 + 492*w**2 - 262*w - 407
    Q = -384*w**3 - 1088*w**2 - 352*w + 368
    elo, ehi = exp_brackets(2*w)
    assert P < 0
    return 1 - (elo*P + Q) / (128*(1+w)), 1 - (ehi*P + Q) / (128*(1+w))
d_lo = dstar_bounds(w_lo)[0]
d_hi = dstar_bounds(w_hi)[1] + (w_hi - w_lo)
assert F(8450481829, 10**9) < d_lo < d_hi < F(8450481834, 10**9)
print(f"[4] A07l (+12 Maxwell), A07i 4D jets, N0=(1586,-1824), shifted -(31+32q)/4 & -(37+28q)/16, r_* in ({float(d_lo):.10f}, {float(d_hi):.10f}): OK")

# (5) §5 R22 bag: subtracted r-slopes, neck invariants, A07i.4e-f, §7.1 ceilings
z0 = F(3, 2); u0 = F(1); u1 = F(-801, 400); u2 = u1**2 - F(1, 4000)
mx = F(3, 2)*u1/z0; mp = 2*u0/z0**2 + u1/(2*z0); R_bag = mx + 3*mp
assert -8*R_bag == F(803, 75) and -8*mx == F(801, 50)
Rp = -12*u0/z0**3 + 3*u1/z0**2 + 3*u2/z0
R_xx_neck = -F(1, 2)*u1*Rp
assert R_xx_neck == F(114956761, 64000000) and abs(8*R_xx_neck/R_bag) == F(344870283, 32120000)
assert 1 + 16*u0/z0**2 + 8*u1/z0 == F(-578, 225)
G_par = mp - R_bag/2
H1_par = -2*R_xx_neck + R_bag**2/2 - 2*R_bag*mp
for q_sh in (F(0), F(1), F(5, 3)):
    T_par = (1+q_sh)*(G_par - F(4, 3)*H1_par) - q_sh*G_par
    assert -z0**4 * T_par == -(2395148947 + 1818068947*q_sh) / F(128000000)

zr, e_v, Sb, lr = F(9, 4), F(1, 50000), F(1, 5), F(-2) - F(16, 77**2)
u_tot = Sb + e_v*zr**2; up_tot = lr*Sb + 2*e_v*zr
dPhiN = 32*u_tot*(u_tot - zr*up_tot/2)
dPhiE = 8*u_tot*(u_tot - 2*zr*up_tot)
dPhiE_pure = -24*(e_v**2)*(zr**4)
assert dPhiN / Sb == 16*e_v*(zr**2)*(2 - zr*lr) + 16*(2 - zr*lr)*Sb > 0
assert (dPhiE - dPhiE_pure) / Sb == -16*e_v*(zr**2)*(1 + zr*lr) + 8*(1 - 2*zr*lr)*Sb > 0

n1_a07i = math.ceil(320 * math.pi)
n1_a07i4 = math.ceil(1602 * math.pi / 5)
n0_a07i = math.ceil(5760 * math.pi * 31 / 9)
n0_a07i4 = math.ceil(28836 * math.pi * 31 / 45)
assert (n1_a07i, n1_a07i4, n0_a07i, n0_a07i4) == (1006, 1007, 62330, 62408)
print(f"[5] R22 bag (neck, shifted density, subtracted slopes) & §7.1 Planck ceilings (n1>={n1_a07i},{n1_a07i4}; n0>={n0_a07i},{n0_a07i4}; A07l n1>=40): OK")

# (6) §6 A08e 1D jet + Appendix A.1/A.2 disk & table/tag checks
mL, XL, aL, bL = F(-1,4), F(1,4), F(-1,8), F(-3,8)
RL, uL, vL = 48*mL + 24*XL, 12*mL + 4*XL, 12*mL + 12*XL
assert (RL, uL, vL) == (-6, -2, 0) and max(abs(aL*RL), abs(bL*uL), abs(bL*vL)) == F(3, 4)
assert 8*1*0*1*0 + 32*1*1*1 + 1*(2 + 0 - 0)*(-1) == 30

root = pathlib.Path("/home/ben/git/exotic_matter")
md_path = root / "research/papers/non-frw-anec-counterexamples.md"
md_sha = hashlib.sha256(md_path.read_bytes()).hexdigest()
text = md_path.read_text()
lines = text.splitlines()
tables, cur = [], []
for idx, l in enumerate(lines, 1):
    if l.startswith("|") and l.rstrip().endswith("|"):
        cur.append((idx, len(re.findall(r'(?<!\\)\|', l))))
    else:
        if cur: tables.append(cur); cur = []
if cur: tables.append(cur)
assert len(tables) == 5
for t in tables:
    assert len({c for _, c in t}) == 1
tags = [m.group(1) for l in lines for m in re.finditer(r'\\tag\{([^}]+)\}', l)]
assert tags == [str(i) for i in range(1, 31)]

projects = [
    ("anec-wgh-full", "MasterConjecture.wgh_full", 271, 139, 140),
    ("anec-wgh-mirror", "MasterConjecture.wgh_mirror", 271, 374, 376),
    ("anec-corner-nec-gh", "MasterConjecture.corner_nec_gh", 269, 166, 185),
    ("anec-m2gh-dswave", "MasterConjecture.m2gh_ds_wave", 273, 176, 186),
    ("anec-m2gh-wedge", "MasterConjecture.m2gh_wedge", 270, 164, 184),
    ("anec-m2gh-wec-gap", "MasterConjecture.m2gh_wec_gap", 272, 170, 171),
    ("anec-wedge-bag", "MasterConjecture.wedge_bag_acomplete", 278, 188, 190),
    ("anec-wedge-bag-k1", "BagKernel.bag_kernel", 63, 174, 175),
    ("anec-small-lorentz", "LorentzClass.lorentz_class_rigid", 36, 144, 145),
    ("anec-small-plane", "SmallCurvaturePlane.small_curvature_plane", 25, 88, 95),
]
for proj, target, lno, r1, r2 in projects:
    pdir = root / "research/proofs" / proj
    comp = json.loads((pdir / "comparator.json").read_text())
    assert comp["theorem_names"] == [target]
    assert set(comp["permitted_axioms"]) == {"Classical.choice", "Quot.sound", "propext"}
    ch_lines = (pdir / "Challenge.lean").read_text().splitlines()
    assert ch_lines[lno - 1].lstrip().startswith("theorem ")
    recs = json.loads((pdir / "receipts.json").read_text())
    assert recs["build_sidecar_matched"] is True
    assert recs["mathlib_head_at_export"] == "56a005855ea17e0b0958f73ec801ae140b0a1679"
    by_id = {r["id"]: r for r in recs["accepted"]}
    d_ch = hashlib.sha256((pdir / "Challenge.lean").read_bytes()).hexdigest()
    d_mn = hashlib.sha256((pdir / "src/Main.lean").read_bytes()).hexdigest()
    for rid, mode in ((r1, "plain"), (r2, "paranoid")):
        rec = by_id[rid]
        assert rec["mode"] == mode and rec["status"] == "accepted" and rec["exit_code"] == 0
        assert rec["challenge_sha256"] == d_ch and rec["solution_sha256"] == d_mn
    assert f"`{d_ch}`<br>`{d_mn}`" in text
    assert f"`{target}`" in text
    assert f"{proj}/Challenge.lean#L{lno}" in text
    for sl in (pdir / "SHA256SUMS").read_text().splitlines():
        if not sl.strip(): continue
        h, fn = sl.split(None, 1); fn = fn.strip().lstrip("*")
        assert hashlib.sha256((pdir / fn).read_bytes()).hexdigest() == h

for fn in ["small-curvature.md", "cauchy-chart-counterexamples.md", "null-complete-bag.md", "lorentz-jet-rigidity.md"]:
    dh = hashlib.sha256((root / "research/papers" / fn).read_bytes()).hexdigest()
    assert f"`{dh}`" in text

print(f"[6] A08e, 5 Markdown tables, 30 sequential tags, 10 Lean projects (20 receipts, comparator.json, SHA256SUMS), 4 archived drafts, v3 SHA={md_sha[:12]}: ALL EXACT!")
```

**Observed output (exit code 0):**

```text
[1] Master Eqs.(1)-(3), R24v2M2 (Om_fl: -2.00->-40.17, Q_fl: 1.00->20.09), Delta(0,0)=0.011215: OK
[2] A02 & R24v2P1 OK: ratio=2.00049, T(q=0)=-4.2464e-06, T(q=2/3)=-6.1339e-06, r=1 I=-4.1999e-06
[3] A02c R24v2M1 (I=-1.76251803e-03, |dir-wtd|=2.6e-16), R24v2M3, & R24v2P2 (4D Jet5 over Q): ALL EXACT!
[4] A07l (+12 Maxwell), A07i 4D jets, N0=(1586,-1824), shifted -(31+32q)/4 & -(37+28q)/16, r_* in (8.4504818314, 8.4504818315): OK
[5] R22 bag (neck, shifted density, subtracted slopes) & §7.1 Planck ceilings (n1>=1006,1007; n0>=62330,62408; A07l n1>=40): OK
[6] A08e, 5 Markdown tables, 30 sequential tags, 10 Lean projects (20 receipts, comparator.json, SHA256SUMS), 4 archived drafts, v3 SHA=14b99da49d2f: ALL EXACT!
```
