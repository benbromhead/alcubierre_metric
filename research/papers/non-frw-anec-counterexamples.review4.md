# Non-Friedmann ANEC Counterexamples (Consolidated Paper 2, Track B, v3) — Independent Physical-Relevance Review
<!-- review: physics 14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967 -->

**Role and Agent Verdict.** Independent adversarial physical-relevance assessment of **v3** by an AI agent—**not peer review and not a submission sign-off**. **Blocked on external gates only (zero remaining actionable physical defects; `R24v3P*`: none).** Every substantive and minor v2 physical finding (`R24v2P1`–`P6`) and every v2 correctness finding with physical/scope consequences (`R24v2M1`–`M6`) is accurately repaired in v3 (`14b99da49d2f`), with no newly introduced overclaims, scheme errors, state-smuggling, or table inconsistencies. Notably, v3 also **tightened** two exact analytical quantities beyond v2's `review2.md`: the exact scalar-only Planck ceilings at $r=31/9$ ($n_0\ge 62330$ for A07i and $n_0\ge 62408$ for A07i.4, correcting v2 review's off-by-one floors) and the exact asymptotic shifted-SEC coefficient in A07i ($-\frac{31+32q_{\rm sh}}{4}w_{\rm th}^3$, properly retaining the $-q_{\rm sh}(\widehat p_G-\widehat E_G)\sim -\frac{q_{\rm sh}}{4}w_{\rm th}^3$ Einstein contribution). **None of the six constructions in this manuscript survives simultaneous small curvature amplitude, slow variation (including second derivatives), and global null completeness, none refutes Graham and Olum's semiclassical achronal ANEC conjecture, and none implies Alcubierre warp-drive or superluminal-signaling physics.**

**Mandatory external blockers retained (not discharged by this agent review):**
- **R1 / S12b:** Independent third-party clean Lean/Mathlib replay of all 10 proof archives (20 receipts), exact checker build provenance, and authenticated pre-backfill history.
- **R8 / S12c:** Independent **human specialist review** in quantum field theory on curved spacetime before any external submission.
- **S11a:** Equation-level verification of paywalled 1979–84 cosmology primary sources (Fischetti–Hartle–Hu 1979, Starobinsky 1980, Anderson I–II 1983–84).
- *(Paired v3 agent gate **S12a**: requires a companion independent correctness review bound to the identical v3 digest `14b99da49d2f`.)*

---

## 1. Evidence Lock and Notation

**Evidence lock:**
- **Reviewed manuscript (v3):** [`non-frw-anec-counterexamples.md`](non-frw-anec-counterexamples.md) — full SHA-256 `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967` (778 lines; supersedes v2 `d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5` and v1 `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4`).
- **Historical v2 reviews consulted (read-only, unmodified):**
  - [`non-frw-anec-counterexamples.review.md`](non-frw-anec-counterexamples.review.md) (v2 correctness, `R24v2M1`–`M6`) — SHA-256 `c544a42f6c5917bdd5699799f7891ca1aa39df5b05f19ecf3dd0e9a32a21c15f`.
  - [`non-frw-anec-counterexamples.review2.md`](non-frw-anec-counterexamples.review2.md) (v2 physics, `R24v2P1`–`P6`) — SHA-256 `0ed5dfbf9c0cde95c4c58ea2d4859a1a7e49f8371bbe39198912073e6f50aac2`.
- **Register & closeout log consulted:**
  - [`DISCOVERIES.md`](../../DISCOVERIES.md) — SHA-256 `3b07387ad7f43fb52b9868dbe7fc30b269b643c78b398c81614a69ebf3eb17ce`.
  - [`logs/053-review-non-frw-anec-counterexamples.md`](../../logs/053-review-non-frw-anec-counterexamples.md) — SHA-256 `0f167f7094472e8c55efbc496a6f1b21ada4926970079ebf0b9681c7f438ff05`.
- **On-disk proof-archive & table integrity (data inspection only, not clean Lean replay):** All 5 Markdown tables have uniform column pipe counts, all 30 equation tags `(1)`–`(30)` are sequential, and all 10 `research/proofs/*/` projects' `Challenge.lean` / `src/Main.lean` SHA-256 digests and `comparator.json` target names (including the corrected `BagKernel.bag_kernel` and `SmallCurvaturePlane.small_curvature_plane`) match disk verbatim. No Lean toolchain replay was executed (**R1 remains open**).

| Symbol | Meaning in this review |
| --- | --- |
| $g,\eta$ | Physical 4D Lorentzian metric $(-+++)$ and flat Minkowski metric $\operatorname{diag}(-1,1,1,1)$; $8\pi G_{\rm N}=1$ |
| $\alpha,\beta;\,A,r$ | Prescribed local anomaly coefficients (length$^2$); $A=-\alpha>0$, $r=\beta/A$ when $\alpha<0$ |
| $G,Q,D$ | Einstein-side effective total, local tensor $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, conserved residual $D=G-Q$ |
| $a_q,q_{\rm sh},Q_q,\mathcal T,\mathcal T_{\rm th}$ | Quantum $\Box R$ coefficient $a_q\ge 0$, ratio $q_{\rm sh}=a_q/A\ge 0$, $Q_q=-(a_q/6)H^{(1)}-\beta H^{(3)}$, shifted tensor $\mathcal T=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$ |
| $f,F,f_{\rm shift},f_{\rm th,shift}$ | $f=1-\alpha R/3$, Schouten factor $F=f-4\beta\nu_{\rm Sch}$, shifted factor $1+(A+a_q)R/3$ |
| $\kappa,\alpha_0,v_1,\ell_{\rm P}$ | Full Lorentzian $R^2$ coupling $+\kappa\int\sqrt{-g}\,R^2$ ($\alpha_0=2\kappa$), vector $\Box R$ weight ($+12$ or $-18$), Planck length $\sqrt{G_{\rm N}}$ |
| $n_0,n_D,n_1$ | Real conformal scalars, massless Dirac fermions ($2n_D$ Majorana), Maxwell vector fields |
| $V,V_{\rm cosh},\mathcal U$ | One-sided Cauchy lens ($\xi<\log 2$), two-sided cosh lens ($\cosh\xi<2$), bag image $\{\sigma=|\mathbf x|^2-T^2>-1\}$ |
| $m_{\rm mir},\sigma_{\rm mir},\gamma_{\rm mir},k_{\rm mir}$ | A02c parameters $-\beta/\alpha>3/2$, $(2m_{\rm mir}-3)/(6400m_{\rm mir})$, $-(6m_{\rm mir}+17)/8$, $\alpha\sigma_{\rm mir}^2$ |
| $H_\eta,P_{xx},\omega_c,\mu_{\rm null}$ | A02c metric entry $D_{yy}=-D_{sv}$, transverse excess $D_{xx}-H_\eta$, unit spacelike 1-form, null-dust coefficient |
| $w_{\rm th},N_0,r_*$ | A07i throat $\log\cosh(\mu x)$, $r=0$ null sum $(\widehat p+\widehat E)|_{r=0}$, sharp DEC threshold $8.450481829<r_*<8.450481834$ |
| $M_{\rm bag},B_{\rm bag},U_M,\mathcal N_0$ | R22 crossing moments $\int d\mu$, $\int(-AR/3)\,d\mu$, upper bound $5566574/7338681$, scaled null entry of $G-(A/6)H^{(1)}$ |
| $\Omega_{\rm fl},Q_{\rm fl},Y_{\rm fl},k_{\rm FRW}$ | FRW comparison invariants (§1.2): $2H/a^3$, $1/a^3$, $\dot H-k_{\rm FRW}/a^2$, spatial curvature |

---

## 2. Adversarial v3 Physical-Relevance Audit (`R24v2P1`–`P6` & `R24v2M1`–`M6`)

### 2.1. `R24v2P1` — A02 counterterm split (§3.2 item 5, Abstract, Table 2): **Verified & Closed**

- **Derivation and amplification factor:** Section 3.2 item 5 (lines 278–290) sets up the exact algebraic split $\mathcal T:=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}$ ($q_{\rm sh}:=a_q/A\ge 0$), integrates $H^{(1)}(k,k)=2\,d^2R/d\lambda^2-2RG(k,k)$ using compact support of $R(s,0)=-(6/A)\varepsilon h(s)+O(\varepsilon^2)$, and derives
  $$
  \int_{\mathbb R}\mathcal T(k,k)\,d\lambda
  =\int_{\mathbb R}\left(1+\frac{A+a_q}{3}R\right)G(k,k)\,d\lambda
  =-(6+4q_{\rm sh})\varepsilon^2\int_{-1}^1(h')^2\,ds+O(\varepsilon^3)<0,
  $$
  amplifying A02's negative central-axis Einstein-side average by **$3+2q_{\rm sh}\ge 3$** at small $\varepsilon$. Our independent quadrature in §5 confirms asymptotic convergence to $3+2q_{\rm sh}$ at $c=10^{-7}$ (to $<10^{-6}$ relative error) and reproduces every $c=0.01, r=31/9$ benchmark number: $\int(AR/3)G\,d\lambda/\int G\,d\lambda = 2.000489$, yielding $3.0005\,\mathcal I \simeq -4.2464\times 10^{-6}$ at $q_{\rm sh}=0$ and $4.3341\,\mathcal I \simeq -6.1339\times 10^{-6}$ at $q_{\rm sh}=2/3$ (exact $+12$ Maxwell scheme ratio $a_q/A = (12/360)/(18/360) = 2/3$).
- **Pointwise failures & scheme distinction:** Because $\int_{\mathbb R}\mathcal T(k,k)\,d\lambda<0$ on the central axis inside $V\subset\mathbb R^4$, $\mathcal T(k,k)<0$ somewhere on both $V$ and ambient $\mathbb R^4$, forcing pointwise **`N / N / N / N*`** on both domains (accurately recorded in Table 2, lines 693–694). The unshifted $v_1=-18,\kappa=0$ pure-Maxwell scheme ($Q_{\rm grav}=0$, $G=D+Q_{\rm vac}$) is accurately noted.
- **Physical contrast with R22:** Line 290 cleanly articulates the mechanism separating A02 from R22: in R22, $G(k,k)\le 0$ pointwise everywhere while strong curvature drives $f_{\rm shift}<0$ at the neck, flipping $f_{\rm shift}G(k,k)$ positive on average; in A02, $f_{\rm shift}\to 1>0$ everywhere ($\min f_{\rm shift}(q_{\rm sh}=0)\simeq 0.99903>0$ at $c=0.01$), yet $G(k,k)\propto -h''(s)$ oscillates—positive at the peak $s=0$ where $R<0$ is deepest, negative in the tails where $|R|$ is small—making $R\,G(k,k)$ predominantly negative. The caveat that this is an algebraic split on an unreduced scalaron-riding pulse with no Hadamard state constructed and excluded by order reduction is explicit.

### 2.2. `R24v2P2` — A02c energy-condition profile, ambient failure, 1st vs. 2nd derivatives, and $\beta<0$ exclusion (§3.3, Master Table, Table 2): **Verified & Closed**

- **Strict Lean vs. analytical separation:** Abstract (line 7), §1.3 Master Table (line 118), §3.3 (lines 340–346), and Table 2 (lines 695–696) keep the Lean certificate `anec-wgh-mirror` (NEC only, receipts #374/#376) strictly separate from the `[Analytical]` WEC/DEC/SEC results (`**Y** / Y* / Y* / N*` on $V_{\rm cosh}$ for sufficiently small $\varepsilon$, and `N / N / N / N*` on ambient $\mathbb R^4$).
- **Exact $O(\varepsilon^2)$ 4D tensor & ambient failure:** Our independent exact rational 4D calculation in §5 verifies to all tested $m_{\rm mir}\in\{8/5, 2, 5, 17/3\}$ that: (i) $H_\eta=-9\sigma_{\rm mir}^2 F_h^2\cos(2\sigma_{\rm mir}\xi)+O(F_h^3)$, $P_{xx}=\sigma_{\rm mir}^2 F_h^2(9\cos(2\sigma_{\rm mir}\xi)-3)+O(F_h^3)$, and $D_{xx}=-3\sigma_{\rm mir}^2 F_h^2+O(F_h^3)$ are free of $s$-derivatives to all orders and independent of $m_{\rm mir}$ at $O(\varepsilon^2)$; (ii) on $V_{\rm cosh}$, $-H_\eta>0$, $P_{xx}>0$, $|H_\eta+P_{xx}|<-H_\eta$, and $\mu_{\rm null}>0$ prove WEC and DEC while $H_\eta+P_{xx}/2<0$ proves SEC failure; and (iii) on ambient $\mathbb R^4$ at $s=0,\sigma_{\rm mir}\xi=\pi/2$, $H_\eta=+9\sigma_{\rm mir}^2 F_h^2>0$, $P_{xx}=-12\sigma_{\rm mir}^2 F_h^2<0$, and $D(\partial_s,\partial_s)=-(6m_{\rm mir}+15)F_h^2+O(F_h^3)<0$ holds **identically** (giving $-123/5, -27, -45, -49$ at $m_{\rm mir}=8/5, 2, 5, 17/3$), establishing `N / N / N / N*` on ambient $\mathbb R^4$.
- **First- vs. second-derivative slow-variation split:** Section 3.3 (lines 347–353), Abstract (line 7), Master Table (line 118), and §6.2 (line 649) accurately report $\alpha g^{-1}(dR,dR)/R^2\to\tan^2(\sigma_{\rm mir}\xi)<8\sigma_{\rm mir}^2<1/(1.28\times 10^6)\ll 1$ (passing a first-derivative-only test—and because $R(s,\xi)$ is even in $\xi$ with no $s$-derivatives in $g^{-1}(dR,dR)$, this bound persists uniformly at finite small $\varepsilon$ across $V_{\rm cosh}\cap\{|s|<1\}$) while $\alpha\Box_g R/R\to -1$ and $\alpha(\nabla^2 R)(e_\xi,e_\xi)/R\to -1$ fail at $O(1)$, physically justifying why §6.2's Open Problem must retain second-derivative control.
- **Non-unitary $\beta<0$ exclusion:** Prominently flagged in Abstract (line 7), Master Table (line 118), §3.3 (line 340), §7.1 (line 685), and Table 2 (lines 695–696: `N/A (\beta<0 non-unitary)`).

### 2.3. `R24v2P3` — §7.1 & §4.2 Maxwell benchmarks and Planck thresholds: **Verified & Closed (with scalar-ceiling tightening)**

- **Unshifted pure Maxwell ($v_1=+12,\kappa=0$) in A07l:** Section 4.2 (line 444), §7.1 (line 683), Abstract (line 12), and Table 2 (line 699) accurately report $\alpha=n_1\ell_{\rm P}^2/(30\pi)>0$, $\beta/\alpha=31/6\simeq 5.167>(\sqrt{61}-1)/2\simeq 3.4051$, $Q_{\rm grav}=0$ (so A07l's negative average is already unshifted), and central curvature $R(0)\ell_{\rm P}^2=540\pi/(43n_1)\simeq 39.45/n_1$ (sub-Planckian centrally for $n_1\ge 40$, while transverse ends remain trans-Planckian for every finite $n_1$, with transverse null incompleteness, unbounded-below inverse potential, and no constructed Maxwell state). Our §5 check also confirms pointwise $(G-Q_{\rm grav})(\partial_s,\partial_s)<0$ at $(s=0,\xi=0)\in V$ for all three cases ($\alpha=0$ scalars, $\beta=4\alpha$, and unshifted $+12$ Maxwell), verifying Table 2's `N / N / N / N*` entry.
- **Unshifted pure Maxwell ($v_1=-18,\kappa=0$) Planck thresholds:** Section 7.1 (line 683) accurately reports $r=31/9$, scalaron length $\sqrt{|\alpha|}/\ell_{\rm P}=\sqrt{n_1/(20\pi)}$ reaching $\ell_{\rm P}$ at $n_1=63$, A07i neck $|R^x{}_x(0)|\ell_{\rm P}^2=320\pi/n_1<1\iff n_1\ge 1006$ ($320\pi\simeq 1005.31$), and A07i.4 neck $|R^x{}_x(0)|\ell_{\rm P}^2=1602\pi/(5n_1)<1\iff n_1\ge 1007$ ($1602\pi/5\simeq 1006.57$).
- **Exact scalar-only $r=31/9$ ceilings (improved over v2 review):** At $r=31/9$, $5760\pi r = 19840\pi \simeq 62329.198 \implies n_0\ge 62330$ (A07i) and $(28836\pi/5)r = 99324\pi/5 \simeq 62407.110 \implies n_0\ge 62408$ (A07i.4). Version 3 reports the exact integer ceilings `62330` and `62408` (correcting v2 `review2.md`'s `62329` and `62407`), while keeping the physical conclusion explicit: large $n_0$ or $n_1$ only lowers curvature in Planck units without restoring anomaly-unit EFT control.

### 2.4. `R24v2P4` — A07i algebraic shifted tensor (§4.3 & Table 2): **Verified & Closed (with asymptotic SEC tightening)**

- **Strict separation from held state transport:** Section 4.3 (line 491), Abstract (line 12), and Table 2 (line 700) strictly separate the purely algebraic split $\mathcal T_{\rm th}=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}=(1+q_{\rm sh})(G-\frac{A}{6}H^{(1)})-q_{\rm sh}G$ from any quantum state-transport or physical matter-average claim, which remains explicitly **held/undetermined per R20v4P2b**.
- **Exact algebraic quantities independently verified (§5):**
  - Reconciled $r=0$ null-sum polynomial $32 e^{2w_{\rm th}}N_0 = e^{2w_{\rm th}}(-77+1586w_{\rm th}+1236w_{\rm th}^2+248w_{\rm th}^3)+(96-1824w_{\rm th}-1664w_{\rm th}^2-384w_{\rm th}^3) > 0$, giving pointwise shifted NEC (`Y*`) and strictly positive crossing average for all $q_{\rm sh}\ge 0$.
  - Shifted neck density $\widehat E_{\rm th,shift}(0)=-(37+28q_{\rm sh})/16 < 0$ for all $q_{\rm sh}\ge 0$, proving pointwise WEC and DEC fail (`N* / N*`).
  - Shifted neck divisor $f_{\rm th,shift}(0)=1-\frac{32}{9}(1+q_{\rm sh})<0$ for all $q_{\rm sh}\ge 0$ (no restored positive effective coupling).
  - **Tightened asymptotic SEC coefficient:** Since $\widehat p_G-\widehat E_G = \frac{2Z_{\rm th}-4}{8}Z_{\rm th}^2 \sim +\frac{1}{4}w_{\rm th}^3$ and $\widehat p|_{r=0}-\widehat E|_{r=0} \sim -\frac{31}{4}w_{\rm th}^3$, the exact asymptotic SEC contraction is
    $$
    \widehat p_{\rm th,shift}-\widehat E_{\rm th,shift}
    =(1+q_{\rm sh})(\widehat p|_{r=0}-\widehat E|_{r=0})-q_{\rm sh}(\widehat p_G-\widehat E_G)
    \sim -\frac{31+32q_{\rm sh}}{4}w_{\rm th}^3 < 0
    $$
    as $w_{\rm th}\to\infty$, proving shifted SEC failure (`N*`) and tightening v2 `review2.md`'s $-(1+q)(31/4)$ approximation to the exact coefficient $-\frac{31+32q_{\rm sh}}{4}$.

### 2.5. `R24v2P5` — R22 shifted NEC quarantine (`A07i.4g`, §5.2 & Table 2): **Verified & Closed**

- Section 5.2 (line 588) explicitly tags `A07i.4g` as `[Analytical, pending independent verification]` and notes that numerical fine-grid probing ($\min(\mathcal N_0/S_{\rm bag})\simeq 1.3341>0$ at $z_{\rm r}\simeq 1.5637$, reconfirmed in §5) is **not** a certified interval/Bernstein switch proof. Table 2 (line 701) properly retains **`?`** for R22's shifted NEC cell while accurately reporting shifted WEC/DEC/SEC failure (`N / N / N*`), positive crossing averages for all $q_{\rm sh}\ge 0$, and zero averages on constant-$\sigma$ ($a_*=0$) lines. Our §5 calculation reconfirms $M_{\rm bag}\simeq 0.5439<U_M=5566574/7338681$, $B_{\rm bag}\simeq 1.5446>524987060617/619201209375$ ($B_{\rm bag}/U_M\simeq 1.117756>1.1177$), shifted neck density $-(2395148947+1818068947 q_{\rm sh})/128000000<0$, $f_{\rm shift}(z_0)=1-\frac{803}{225}(1+q_{\rm sh})<0$, and off-neck $z_{\rm r}=9/4$ DEC failure across $1\le r\le 8$.

### 2.6. `R24v2P6` & `R24v2M1`–`M6` — Physical consistency of mathematical/structural v3 fixes: **Verified & Closed**

- **`R24v2M1` (A02c weighted integral & homothety scaling, §3.3 lines 313–319):** Restores $e^{-2w_{\rm mir}(s,0)}$ in $\mathcal I = -2\int_{\mathbb R}e^{-2w_{\rm mir}(s,0)}(\partial_s w_{\rm mir}(s,0))^2\,ds < 0$, matches `along_ax`/`ΓW_anec` in `Main.lean` and the numerical benchmark $\mathcal I\simeq -1.76251803\times 10^{-3}$ at $m_{\rm mir}=5/2,\varepsilon=0.05$ (verified to $<10^{-15}$ against the direct integral in §5), and accurately states the homothety scaling (verbatim on `ΓW` with $d\lambda=e^{2w_{\rm mir}}ds$, or scaled by $k_{\rm mir}^{-1}$ under $d\lambda=k_{\rm mir}e^{2w_{\rm mir}}ds$).
- **`R24v2M2` (FRW A09b II counterexample, §1.2 line 104):** Restores the physically and mathematically consistent contracting flat FRW model $a=e^{-t}$, $x_{\rm fl}=1/a=e^t$, $H=\dot a/a=-1$, $\alpha=\beta=0$, where $\Omega_{\rm fl}=2H/a^3=-2e^{3t}$ strictly decreases while $Q_{\rm fl}=1/a^3=e^{3t}$ strictly increases.
- **`R24v2M3` (A02c proof guards, §3.3 lines 304, 336):** Tightens $\sigma_{\rm mir}\in(0,1/3200)$ open, includes the essential zeroth-jet bound $|w_{\rm mir}|\le\delta\le 1/2$ (needed because $\gamma_{\rm mir}<0$ allows $w_{\rm mir}<0$, giving $e^{-2w_{\rm mir}}\le e<3$ and factors $144=3\cdot 48$, $192=3\cdot 64$), and includes the axis-positivity guard $2\varepsilon(\frac14-\gamma_{\rm mir})<1$.
- **`R24v2M4` (A09b I domain completeness, Abstract line 5 & §1.2 line 105):** Adds the required domain hypothesis that $a(t)>0$ is defined on all cosmic time $t\in\mathbb R$ and defines $Y_{\rm fl}:=\dot H-k_{\rm FRW}/a^2$ in both Abstract, Table 1, and §1.2.
- **`R24v2M5` (Cross-section notation hygiene, Table 1 & §§1–6):** Cleanly disambiguates $q_{\rm lens}(s)$ vs. $q_{\rm sh}$, $Y_{\rm fl}/Y_L/Y_{\rm th}/Y_{\rm bag}$, $X_{\rm th}$ vs. $X=(T,\mathbf x)$, $Z_{\rm th}$ vs. $Z$, $S_{\rm th}/S_{\rm bag}$, $p$ vs. $p_0,\dots,p_4$, and $t$ vs. $t_{\rm bag}$, eliminating every ambiguity flagged in v2.
- **`R24v2M6` (Appendix A.1 Lean targets, lines 724 & 726):** Accurately lists `BagKernel.bag_kernel` and `SmallCurvaturePlane.small_curvature_plane`, verified directly against `comparator.json` in §5.
- **Order reduction, EFT/QFT boundaries, and non-Alcubierre scope (`R24v2P6`, `R9`):** Counterterm normalization $\Delta\alpha=-96\pi G_{\rm N}\kappa=-48\pi\ell_{\rm P}^2\alpha_0$, order-reduction exclusion (Simon [10], Parker–Simon [11] without disputed radiation-sign claims), $f(R)$ negative-divisor barriers (Santos et al. [12], Lobo–Oliveira [26]), Graham–Olum [1] / Urban–Olum [3, 4] / Kontou–Olum [6] / Pinamonti [17] boundaries, A08t.8–9d scoped framing (A08t.9c held, A08t.9d conditional), and strict non-Alcubierre / non-propulsion separation remain fully sound across v3.

### 2.7. Newly Found v3 Physical Defects (`R24v3P*`)

**None.** Independent adversarial inspection of every revised section, table cell, equation, scale threshold, and physical boundary in v3 (`14b99da49d2f`) found **zero remaining actionable physical defects**.

---

## 3. Audited Physical Energy-Condition & Regime Summary (v3 Table 2 Cross-Check)

Every cell of v3 Table 2 (§7.2, lines 691–702) and Master Table (§1.3, lines 115–125) is mutually consistent and matches our independent calculations (`1` = holds globally, `0` = fails somewhere, `?` = open/unexamined; bold **1** = Lean-certified; `*` = analytical):

| Construction & Domain | Sector / Physicality | $G$ | $Q$ | Residual $D$ | Shifted $\mathcal T$ / $G-Q_{\rm grav}$ (pointwise & crossing avg) | Slow-variation & completeness status |
| --- | --- | --- | --- | --- | --- | --- |
| A02 on $V$ (§§3.1–3.2) | $\alpha<0,\beta>\frac34|\alpha|$ (Maxwell $-18, \kappa=0$) | 0000 | 0000 | **1**1*1*0 | 0000* ; avg $<0$ (amplified $3+2q_{\rm sh}\ge 3$; unshifted at $-18,\kappa=0$)* | Small $c$; fails 1st & 2nd deriv ($\to 1$); incomplete off-axis |
| A02 on ambient $\mathbb R^4$ (§3.2) | Same | 0000 | 0000 | 0000 | 0000* ; avg $<0$ (small $\varepsilon$)* | Geodesically complete; loses residual NEC/WEC/DEC/SEC |
| A02c on $V_{\rm cosh}$ (§3.3) | $\alpha>0,\beta<-\frac32\alpha$ (unphysical $\beta<0$) | 0000 | 0000 | **1**1*1*0* *(small $\varepsilon$)* | N/A ($\beta<0$ non-unitary) | Small $c$; **passes 1st deriv ($\le 8\sigma_{\rm mir}^2\ll 1$), fails 2nd ($\to -1$)**; incomplete |
| A02c on ambient $\mathbb R^4$ (§3.3) | Same | 0000 | 0000 | 0000* | N/A ($\beta<0$ non-unitary) | Fails NEC ($D_{ss}=-(6m_{\rm mir}+15)F_h^2<0$) at $\sigma_{\rm mir}\xi=\pi/2$ |
| A07h.1 on $V$ / full $\mathbb R^4$ (§4.1) | $\alpha=0,\beta<0$ (unphysical $\beta<0$) | 0000 | 0000 | **1**000 / 0000 | N/A ($\beta<0$ non-unitary) | Fails amp ($3/2$) & static $\delta_*^{-4}$; incomplete |
| A07l on $V$ / full $\mathbb R^4$ (§4.2) | $\alpha\ge 0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$ (Maxwell $+12, \kappa=0$) | 0000 | 0000 | **11**00 | 0000* ; avg $>0$ ($\alpha=0$ scalars), sign-changing ($\beta=4\alpha$), **unshifted $<0$ (Maxwell $+12,\kappa=0$)** | Fails amp ($>9/11$) & $R\to-\infty$; transverse null incomplete |
| A07i planar / $\mathbb R\times\mathrm{dS}_3$ (§4.3) | $\alpha<0,r\ge 1$ (Maxwell $-18, \kappa=0$) | 0000 | 0000 | **11**(iff $r\ge r_*$)*0 | 1*0*0*0* ; avg $>0$ ($\forall q_{\rm sh}\ge 0$) *(algebraic split only; state held per R20v4P2b)* | Fails amp ($32/3, 16r$) & $A|R''/R|=32/3$; planar incomplete, full $\mathrm{dS}_3$ complete* |
| A07i.4 bag on $\mathcal U$ (§5) | $\alpha<0,r\ge 1$ (Maxwell $-18, \kappa=0$) | 0000 | 0000 | **11**0($\le 8$, $>8$ open)*0 | **?**(A07i.4g open)000* ; avg $>0$ ($\forall q_{\rm sh}\ge 0$), $0$ on $a_*=0$ | Certified all-null complete; fails amp ($803/75, 801r/50$) & $b_{\rm c}^{-4}$ join |

---

## 4. Per-Request Disposition Table

| Request ID | Status on v3 (`14b99da49d2f`) | Assessment & Remaining Action |
| --- | --- | --- |
| **`R24v2P1`** | **Closed** | §3.2 item 5 and Table 2 derive and report A02's $3+2q_{\rm sh}\ge 3$ negative-ANEC amplification, pointwise `N/N/N/N*` on $V$ & ambient $\mathbb R^4$, and contrast with R22's strong-curvature sign reversal ($f_{\rm shift}\to 1>0$ vs. $f_{\rm shift}<0$). |
| **`R24v2P2`** | **Closed** | §3.3, Master Table, and Table 2 keep Lean NEC-only separate from `[Analytical]` `Y/Y*/Y*/N*` on $V_{\rm cosh}$ and `N/N/N/N*` on ambient $\mathbb R^4$, report the 1st-derivative pass vs. 2nd-derivative fail, and highlight non-unitary $\beta<0$ exclusion. |
| **`R24v2P3`** | **Closed** | §4.2, §7.1, and Table 2 include unshifted pure Maxwell ($v_1=+12,\kappa=0$) in A07l ($\beta/\alpha=31/6$, $Q_{\rm grav}=0$, $R(0)\ell_{\rm P}^2=540\pi/(43n_1)$), unshifted $v_1=-18,\kappa=0$ Maxwell thresholds for A07i ($n_1\ge 1006$) and A07i.4 ($n_1\ge 1007$), and exact scalar ceilings ($n_0\ge 62330, 62408$). |
| **`R24v2P4`** | **Closed** | §4.3 and Table 2 report A07i's algebraic shifted profile (`Y*/N*/N*/N*`, avg $>0$), strictly separated from held state transport (`R20v4P2b`), with exact neck density $-(37+28q_{\rm sh})/16$, divisor $1-\frac{32}{9}(1+q_{\rm sh})$, and tightened asymptotic SEC $-\frac{31+32q_{\rm sh}}{4}w_{\rm th}^3$. |
| **`R24v2P5`** | **Closed** | §5.2 and Table 2 keep R22's shifted NEC (`A07i.4g`) quarantined as `?` pending independent exact-rational/Bernstein switch verification. |
| **`R24v2P6`** | **Closed** | Counterterm convention ($\Delta\alpha=-96\pi G_{\rm N}\kappa$), residual vs. quantum-state boundary, domains/completeness, order reduction (Simon/Parker–Simon), and non-Alcubierre boundary all verified intact. |
| **`R24v2M1`** | **Closed (physics check)** | §3.3 restores $e^{-2w_{\rm mir}(s,0)}$ in A02c's central-axis integral and accurately documents homothety affine-parameter scaling. |
| **`R24v2M2`** | **Closed (physics check)** | §1.2 restores $a=e^{-t}$ ($x_{\rm fl}=1/a=e^t, H=-1, \Omega_{\rm fl}=-2e^{3t}, Q_{\rm fl}=e^{3t}$). |
| **`R24v2M3`** | **Closed (physics check)** | §3.3 tightens $\sigma_{\rm mir}\in(0,1/3200)$ open and adds zeroth-jet $|w_{\rm mir}|\le\delta\le 1/2$ and axis-positivity $2\varepsilon(\frac14-\gamma_{\rm mir})<1$ guards. |
| **`R24v2M4`** | **Closed (physics check)** | Abstract, Table 1, and §1.2 add $t\in\mathbb R$ cosmic-time domain completeness for A09b I and define $Y_{\rm fl}=\dot H-k_{\rm FRW}/a^2$. |
| **`R24v2M5`** | **Closed (physics check)** | Table 1 and §§1–6 systematically disambiguate $q_{\rm lens}/q_{\rm sh}$, $Y_{\rm fl}/Y_L/Y_{\rm th}/Y_{\rm bag}$, $X_{\rm th}/X$, $Z_{\rm th}/Z$, $S_{\rm th}/S_{\rm bag}$, $p/p_0$, and $t/t_{\rm bag}$. |
| **`R24v2M6`** | **Closed (physics check)** | Appendix A.1 reports exact `comparator.json` target names `BagKernel.bag_kernel` and `SmallCurvaturePlane.small_curvature_plane`. |
| **`R24a`–`R24f`** | **Closed** | All six prior consolidation repairs remain intact on v3 (FRW guards, R22 subtracted $r$-slopes, $|a_*|$ normalization & $a_*=0$ lines, R22 shifted stress & `A07i.4g` quarantine, A02 analytical DEC / R20 `(1586,-1824)` / R22$\ne$R20 / §6 separation, 5 intact tables & 30 sequential tags). |
| **`R1` / `S12b`** | **Open (external blocker)** | Disk SHA-256 hashes & target names verified; independent third-party clean Lean replay and pre-backfill history remain required. |
| **`R2` / `S10b`** | **Closed** | Unified field-content dictionary Eq. (30), scheme shifts, Maxwell benchmarks, and scalar ceilings verified across all sectors. |
| **`R3` / `S02`** | **Closed** | Slow-variation diagnostics separated from amplitude bounds, sharpened by A02c's 1st- vs. 2nd-derivative split; every witness fails slow variation or completeness. |
| **`R4`** | **Closed** | Proper open image vs. proper map, lens cuts, ambient NEC/WEC/DEC/SEC failure (A02, A02c, A07h.1), 2D complete sheet vs. off-axis rays, and $C^2/C^0$-inextendibility scopes accurately stated. |
| **`R5`** | **Closed** | Residual naming and Table 2 complete across $G$, $Q$, $D$, and shifted tensors with zero state-smuggling. |
| **`R6`** | **N/A (Track A)** | Full-sphere A01 test stays in Companion Paper 1; §4.3 properly distinguishes full $\mathbb R\times\mathrm{dS}_3$ from R6 and R22. |
| **`R7` / `S10a,d,e`** | **Closed** | Coherent Track B synthesis with unified notation, causal-lens lemma, master tables, and explicit verification tiers. |
| **`R8` / `S12c`** | **Open (external blocker)** | Independent human QFT-on-curved-spacetime specialist review remains mandatory before submission. |
| **`R9` / `S10c`** | **Closed** | Strict separation from Alcubierre warp-drive and propulsion framing maintained throughout. |
| **`S11a` / `S11b`** | **S11a open (external); S11b closed** | Paywalled 1979–84 cosmology primary texts remain unchecked and disclosed in §A.3; accessible EFT/order-reduction/QFT boundaries verified without disputed radiation-sign claims. |
| **`S12a`** | **Physics role done on v3** | This report supplies the independent physical-relevance audit + runnable calculation on v3 `14b99da49d2f`; pair with an independent correctness report on the same v3 digest. |

---

## 5. Attached Independent Runnable Calculation

**Assumptions and scope:** Self-contained Python 3 standard library only (`fractions`, `hashlib`, `json`, `math`, `pathlib`, `re`); executes zero repository code. Conventions: 4D $(-+++)$, $8\pi G_{\rm N}=1$, $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, $G=D+Q$, $\Delta\alpha=-96\pi\ell_{\rm P}^2\kappa=-48\pi\ell_{\rm P}^2\alpha_0$. Exact rational arithmetic (`Fraction`) verifies: (1) §7.1 dictionary shifts, unshifted pure-Maxwell benchmarks ($v_1=+12$ in A07l, $v_1=-18$ in A07i/A07i.4), and exact scalar-only $r=31/9$ ceilings; (2) A02 ambient cubic and $+12$ Maxwell $q_{\rm sh}=2/3$; (3) A02c full 4D $O(\varepsilon^2)$ tensor $D_{ab}$ on $V_{\rm cosh}$ and ambient $\mathbb R^4$ (including exact $D_{ss}=-(6m_{\rm mir}+15)F_h^2$) plus exact 1st- and 2nd-derivative ratios; (4) A07i degree-22 rational Taylor bracket for $r_*$, exact $N_0$ polynomial $(1586,-1824)$, shifted neck density $-(37+28q_{\rm sh})/16$, divisor $1-\frac{32}{9}(1+q_{\rm sh})$, and tightened asymptotic SEC coefficient $-\frac{31+32q_{\rm sh}}{4}$; (5) R22 neck invariants, shifted neck density, off-neck $z_{\rm r}=9/4$ DEC failure, and exact rational moment bounds $U_M, B_{\rm bag}$; and (6) A08e $c=3/4$ jet plus on-disk structural/hash/target verification. Midpoint quadrature ($N=8000$ on $(-1,1)$ for A02/A02c; $N=10000$ via $z=3/2+t^2$ for R22) verifies A02's $3+2q_{\rm sh}$ shifted-integral amplification, A02c's weighted integral, and R22's numerical moments, alongside a non-certified fine-grid probe of `A07i.4g`. Does not replace clean Lean replay (**R1**).

**Exact command:** `python3 - << 'EOF'` (with the code block below on stdin, assertions enabled).

```python
from fractions import Fraction as F
import hashlib, json, math, pathlib, re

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

# 1. Field-content dictionary, Maxwell benchmarks & Planck ceilings (R24v2P3)
d_kappa_vec = F(30, 360) / F(96)
d_alpha0_vec = 2 * d_kappa_vec
assert d_kappa_vec == F(1, 1152) and d_alpha0_vec == F(1, 576)

a_p12, b_max = F(12, 360), F(62, 360)
ba_p12 = b_max / a_p12
R0_p12 = F(6) / (4*a_p12 + 2*b_max)
assert ba_p12 == F(31, 6) and 15*a_p12**2 <= b_max**2 + a_p12*b_max
assert R0_p12 == F(540, 43) and math.ceil(float(R0_p12)*math.pi) == 40

A_m18 = F(18, 360)
r_m18 = b_max / A_m18
assert A_m18 == F(1, 20) and r_m18 == F(31, 9) and math.ceil(20*math.pi) == 63
n1_a07i, n1_a07i4 = F(16)/A_m18, F(801, 50)/A_m18
assert n1_a07i == 320 and math.ceil(float(n1_a07i)*math.pi) == 1006
assert n1_a07i4 == F(1602, 5) and math.ceil(float(n1_a07i4)*math.pi) == 1007

n0_a07i, n0_a07i4 = F(16)*360*r_m18, F(801, 50)*360*r_m18
assert n0_a07i == 19840 and math.ceil(float(n0_a07i)*math.pi) == 62330
assert n0_a07i4 == F(99324, 5) and math.ceil(float(n0_a07i4)*math.pi) == 62408
assert F(9, 32) / F(360) == F(1, 1280) and F(1, 8) / F(360) == F(1, 2880)
assert F(6) / F(2, 360) == 1080
print("1. Dictionary, Maxwell benchmarks & scalar ceilings (R24v2P3) OK:")
print(f"   vector shift: dkappa={d_kappa_vec}*n1/pi^2, dalpha_0={d_alpha0_vec}*n1/pi^2")
print(f"   Maxwell (+12, k=0) in A07l: beta/alpha={ba_p12} > {(math.sqrt(61)-1)/2:.4f}, R(0)l_P^2=(540*pi/43)/n1={float(R0_p12)*math.pi:.4f}/n1 (n1>=40)")
print(f"   Maxwell (-18, k=0): r={r_m18}, A07i n1>{float(n1_a07i)*math.pi:.4f} (n1>=1006), A07i.4 n1>{float(n1_a07i4)*math.pi:.4f} (n1>=1007)")
print(f"   Scalar-only (r=31/9): A07i n0>{float(n0_a07i)*math.pi:.4f} (n0>=62330), A07i.4 n0>{float(n0_a07i4)*math.pi:.4f} (n0>=62408)")

# 2. A02 benchmarks, ambient cubic & counterterm-split amplification (R24v2P1)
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

def a02_audit(r_val, c_target=0.01, N=8000):
    gam = 0.5*(0.25 + r_val/3.0)
    lo, hi = 0.0, 0.1
    for _ in range(90):
        mid = 0.5*(lo + hi)
        W = mid + gam*mid*mid
        A_, B_ = mid + 2*gam*mid*mid, mid + 4*gam*mid*mid
        if max(6*math.exp(-2*W)*(B_ + A_*A_), 3*r_val*math.exp(-2*W)*B_) < c_target: lo = mid
        else: hi = mid
    F_s = 0.5*(lo + hi); eps_s = math.e * F_s / 2.0; W_s = F_s + gam*F_s*F_s
    AR_sup = 6*math.exp(-2*W_s)*(F_s + 4*gam*F_s*F_s + (F_s + 2*gam*F_s*F_s)**2)
    ds = 2.0 / N; int_G = int_ARG = int_hp2 = 0.0; min_fsh = 1e9
    for i in range(N):
        s = -1.0 + (i + 0.5)*ds
        h, hp, hpp = bump_jets(s)
        if h == 0.0: continue
        Fp = eps_s * h; Wp = Fp + gam*Fp*Fp
        Ap, Bp = Fp + 2*gam*Fp*Fp, Fp + 4*gam*Fp*Fp
        AR = -6.0 * math.exp(-2*Wp) * (Bp + Ap*Ap)
        Wp_s = (1 + 2*gam*Fp)*eps_s*hp
        Wp_ss = (1 + 2*gam*Fp)*eps_s*hpp + 2*gam*(eps_s*hp)**2
        U = math.exp(-Wp)
        G_i = 2.0*U*U*(-Wp_ss + Wp_s*Wp_s)
        int_G += G_i*ds; int_ARG += (AR/3.0)*G_i*ds; int_hp2 += hp*hp*ds
        min_fsh = min(min_fsh, 1.0 + AR/3.0)
    return F_s, eps_s, 1.0 - AR_sup/3.0, AR_sup, int_G, int_ARG, int_hp2, min_fsh

Fm, em, inff_m, ARs_m, IGm, IARGm, hp2m, mfsh_m = a02_audit(31.0/9.0)
F1, e1, _, _, IG1, IARG1, _, _ = a02_audit(1.0)
_, et, _, _, IGt, IARGt, hp2t, _ = a02_audit(31.0/9.0, c_target=1e-7)
assert abs(IGt / (-2.0*et*et*hp2t) - 1.0) < 1e-6
assert abs(IARGt / (-4.0*et*et*hp2t) - 1.0) < 1e-6
assert abs(IARGm/IGm - 2.00049) < 1e-4 and F(12, 360)/F(18, 360) == F(2, 3)
print("2. A02 benchmarks & counterterm-split amplification (R24v2P1) OK:")
print(f"   Delta(0,0)={delta0:.6f}; r=31/9 (c=0.01): F_*={Fm:.4e}, eps_*={em:.4e}, I_G={IGm:.4e}, inf f={inff_m:.6f}, sup(l_P^2|R|)*n1={20*math.pi*ARs_m:.4f}")
print(f"   ratio int(AR/3)G / int G = {IARGm/IGm:.6f}; q_sh=0 -> {IGm+IARGm:.4e} ({1+IARGm/IGm:.4f}*I_G); q_sh=2/3 -> {IGm+(5/3)*IARGm:.4e} ({1+(5/3)*IARGm/IGm:.4f}*I_G)")
print(f"   min f_shift(q_sh=0)={mfsh_m:.6f} > 0; r=1 (c=0.01): F_*={F1:.4e}, eps_*={e1:.4e}, I_G={IG1:.4e}")

# 3. A02c weighted integral, O(eps^2) 4D D_{ab}, ambient failure & 1st/2nd derivs (R24v2P2, R24v2M1)
def a02c_axis(m_val, eps_val, N=8000):
    c2 = -(6*m_val + 17)/8.0 - 0.25
    ds = 2.0 / N; idir = iwgt = iunw = 0.0
    for i in range(N):
        s = -1.0 + (i + 0.5)*ds
        h, hp, hpp = bump_jets(s)
        if h == 0.0: continue
        w = eps_val*h + c2*(eps_val*h)**2
        ws = (1.0 + 2*c2*eps_val*h)*eps_val*hp
        wss = (1.0 + 2*c2*eps_val*h)*eps_val*hpp + 2*c2*(eps_val*hp)**2
        idir += 2.0*math.exp(-2*w)*(ws*ws - wss)*ds
        iwgt += -2.0*math.exp(-2*w)*ws*ws*ds
        iunw += -2.0*ws*ws*ds
    return idir, iwgt, iunw

idc, iwc, iuc = a02c_axis(2.5, 0.05)
assert abs(idc - iwc) < 1e-15 and abs(iwc - (-1.76251803e-3)) < 1e-10

def a02c_exact_D2(m, sig, c1, s1, h, hp, hpp):
    assert c1*c1 + s1*s1 == 1
    gam = -(6*m + 17) / F(8)
    c2, s2 = c1*c1 - s1*s1, 2*c1*s1
    def wd(ns, nx):
        hd = (h, hp, hpp); h2d = (h*h, 2*h*hp, 2*(hp*hp + h*hpp))
        cd1 = (c1, -s1, -c1, s1, c1)[nx % 4]*(sig**nx)
        cd2 = (c2, -s2, -c2, s2, c2)[nx % 4]*((2*sig)**nx)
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
    Sss, Ssx, Sxx = wssxx + 2*wsx*wsx + 2*wx*wssx, wsxxx + 2*wxx*wsx + 2*wx*wsxx, wxxxx + 2*wxx*wxx + 2*wx*wxxx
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
    assert a_h * boxR.c[1] == -R.c[1] and a_h * hessR[2][2].c[1] == -R.c[1]
    if c1 != 0:
        assert a_h * (em2w * Rx * Rx).c[2] == (s1*s1 / (c1*c1)) * R.c[1]**2
    return [[D[a][b].c[2] for b in range(4)] for a in range(4)]

for m in (F(8, 5), F(2), F(5), F(17, 3)):
    sig = (2*m - 3) / (6400*m)
    c1, s1 = (1 - sig*sig)/(1 + sig*sig), (2*sig)/(1 + sig*sig)
    D2 = a02c_exact_D2(m, sig, c1, s1, F(1), F(3), F(-5))
    H_eta, P_xx = D2[3][3], D2[2][2] - D2[3][3]
    assert H_eta == -9*sig*sig*(c1*c1 - s1*s1) and P_xx == sig*sig*(9*(c1*c1 - s1*s1) - 3)
    assert D2[2][2] == -3*sig*sig and D2[0][1] == -H_eta
    mu_null = D2[0][0] - (D2[0][2]**2)/P_xx
    assert -H_eta > 0 and P_xx > 0 and abs(H_eta + P_xx) < -H_eta and mu_null > 0 and (H_eta + P_xx/2) < 0
    D2_amb = a02c_exact_D2(m, sig, F(0), F(1), F(1), F(0), F(-2))
    assert D2_amb[3][3] == 9*sig*sig and (D2_amb[2][2] - D2_amb[3][3]) == -12*sig*sig and D2_amb[0][0] == -(6*m + 15)

xi_max, sig_sup = math.acosh(2.0), 1.0/3200.0
assert math.tan(sig_sup*xi_max)**2 < 8*sig_sup**2 and abs(8*sig_sup**2 - 1.0/1.28e6) < 1e-18
print("3. A02c weighted integral, DEC/WEC/SEC/ambient & 1st/2nd derivs (R24v2P2, R24v2M1) OK:")
print(f"   weighted integral (m=5/2, eps=0.05): direct={idc:.10e}, weighted={iwc:.10e} (unweighted={iuc:.10e})")
print(f"   V_cosh DEC/WEC hold & SEC fails; ambient D_ss=-(6m+15)F_h^2 exact (-123/5, -27, -45, -49)")
print(f"   1st-deriv sup tan^2={math.tan(sig_sup*xi_max)**2:.3e} < 8*sig_sup^2={8*sig_sup**2:.3e}=1/(1.28e6); 2nd-deriv alpha*BoxR/R=-1")

# 4. A07l split & A07i algebraic shifted tensor + DEC r_* (R24v2P3, R24v2P4)
t0_l, hpp0_l = math.tanh(math.exp(-1.0)), -2.0*math.exp(-1.0)
for alp, bet, shift_flag in ((0.0, 1.0, True), (1.0, 4.0, True), (12.0, 62.0, False)):
    bD = 1.0/(4*alp + 2*bet)
    coeff = 1.0 + (4*(bet - alp)*bD if shift_flag else 0.0)
    assert 2.0*t0_l*hpp0_l*coeff < 0
assert math.exp(-1.0) < 0.5*math.log(3.0) < 1.0 - math.exp(-1.0)

def exp_bounds(x, deg=22):
    s = F(0); term = F(1)
    for k in range(deg + 1):
        if k > 0: term = term * x / k
        s += term
    return s, s + 2*term*x/(deg + 1)

def a07i_dstar_deriv(w):
    A = 496*w**4 + 1976*w**3 + 1696*w**2 - 354*w - 669
    B = 768*w**3 + 2240*w**2 + 2176*w + 720
    elo, ehi = exp_bounds(2*w)
    assert A > 0
    return elo*A - B, ehi*A - B

w_lo, w_hi = F(7294867957, 10**10), F(7294867958, 10**10)
assert a07i_dstar_deriv(w_lo)[1] < 0 and a07i_dstar_deriv(w_hi)[0] > 0
def a07i_dstar_val(w):
    P = 248*w**3 + 492*w**2 - 262*w - 407
    Q = -384*w**3 - 1088*w**2 - 352*w + 368
    elo, ehi = exp_bounds(2*w)
    return 1 - (elo*P + Q)/(128*(1+w)), 1 - (ehi*P + Q)/(128*(1+w))
r_lo, r_hi = a07i_dstar_val(w_lo)[0], a07i_dstar_val(w_hi)[1]
assert F(8450481829, 10**9) < r_lo and r_hi < F(8450481834, 10**9)

def a07i_hat_D_r0(w, S_val):
    Z = F(3, 2) + w
    hp0 = 3*(F(7, 8)*Z**2 - 1 + (1 - S_val)*(3*Z**2 - 2*Z - 3))
    hE0 = (F(31, 4)*w**3 + 27*w**2 + F(331, 16)*w - F(121, 16)
           + S_val*(-12*w**3 - 43*w**2 - 32*w + F(49, 4) - (4*Z + 1)))
    return hp0, hE0

def a07i_hat_G(w):
    Z = F(3, 2) + w
    return -F(3, 8)*Z**2, -(2*Z - 1)*Z**2 / 8

for w in (F(0), F(1, 2), F(1), F(3)):
    hp0, hE0 = a07i_hat_D_r0(w, F(1, 7))
    assert 32*7*(hp0 + hE0) == 7*(-77 + 1586*w + 1236*w**2 + 248*w**3) + (96 - 1824*w - 1664*w**2 - 384*w**3)

hp0_0, hE0_0 = a07i_hat_D_r0(F(0), F(1))
hpG_0, hEG_0 = a07i_hat_G(F(0))
for q_sh in (F(0), F(2, 3), F(1), F(4)):
    assert (1 + q_sh)*hE0_0 - q_sh*hEG_0 == -(37 + 28*q_sh)/16
    assert 1 - F(32, 9)*(1 + q_sh) < 0
    wb = F(10**6)
    hp0_b, hE0_b = a07i_hat_D_r0(wb, F(0))
    hpG_b, hEG_b = a07i_hat_G(wb)
    asymp = float(((1 + q_sh)*(hp0_b - hE0_b) - q_sh*(hpG_b - hEG_b)) / wb**3)
    assert abs(asymp - (-(31 + 32*float(q_sh))/4.0)) < 1e-4

print("4. A07l & A07i algebraic shifted tensor + DEC r_* (R24v2P4) OK:")
print(f"   A07l pointwise (G-Q_grav)(d_s,d_s)<0 on V for alpha=0, beta=4*alpha, Maxwell(+12,k=0)")
print(f"   A07i DEC r_* exact bracket: {float(r_lo):.12f} < r_* < {float(r_hi):.12f}")
print("   A07i shifted: N_0=(1586,-1824) exact; neck density=-(37+28q_sh)/16<0; f_th_shift=1-(32/9)(1+q_sh)<0; asymp SEC=-(31+32q_sh)/4*w^3<0")

# 5. R22 neck invariants, shifted density/moments, off-neck DEC & A07i.4g probe (R24v2P5)
z0, u0, u1 = F(3, 2), F(1), F(-801, 400)
u2 = u1**2 - F(1, 4000)
def bag_neck_T(q_sh):
    aL = -8*(1 + q_sh)
    mx = 3*u1/(2*z0); mp = 2*u0/z0**2 + u1/(2*z0); R = mx + 3*mp
    Rp = 3*u2/z0 + 3*u1/z0**2 - 12*u0/z0**3
    hx = -F(1,2)*u1*Rp
    iso = -R/2 + (aL/3)*(R**2/4 - hx)
    dp = (1 - aL*R/3)*mp + iso
    dx = (1 - aL*R/3)*mx + (aL/3)*hx + iso
    return mx, R, hx, z0**4*(-dp), z0**4*(dx - dp), 1 - aL*R/3

mx_b, R_b, hx_b, Eb0, Nb0, fb0 = bag_neck_T(F(0))
_, _, _, Eb1, _, _ = bag_neck_T(F(1))
assert 8*abs(R_b) == F(803, 75) and 8*abs(mx_b) == F(801, 50)
assert 8*abs(hx_b/R_b) == F(344870283, 32120000) and fb0 == F(-578, 225)
assert Eb0 == F(-2395148947, 128000000) and (Eb1 - Eb0) == F(-1818068947, 128000000)
assert Nb0 == F(598141853, 128000000)

z94, bc94 = F(9, 4), F(77, 4)
y1, y2, y3 = 2 + 1/bc94**2, 2/bc94**3, 6/bc94**4
l1, l2, l3 = -y1, y1**2 - y2, -y1**3 + 3*y1*y2 - y3
vals94 = []
for s in (F(1), F(2)):
    u, up, upp, uppp = s, s*l1, s*l2, s*l3
    mx, mp = 3*up/(2*z94), 2*u/z94**2 + up/(2*z94); R = mx + 3*mp
    Rp = 3*upp/z94 + 3*up/z94**2 - 12*u/z94**3
    Rpp = 3*uppp/z94 - 18*up/z94**3 + 36*u/z94**4
    hx, hp = (1-u)*Rpp - F(1,2)*up*Rp, (1-u)*Rp/z94
    trJ, trM2 = hx + 3*hp, mx**2 + 3*mp**2
    aL, bL = F(-8), F(64)
    iso = -R/2 + (aL/3)*(R**2/4 - trJ) + bL*(R**2/4 - trM2/2)
    dx = bL*mx**2 + (1 - (aL+2*bL)*R/3)*mx + (aL/3)*hx + iso
    dp = bL*mp**2 + (1 - (aL+2*bL)*R/3)*mp + (aL/3)*hp + iso
    vals94.append(z94**4 * (-2*dp - (dx - dp)))
c2_94 = (vals94[1] - 2*vals94[0]) / 2; c1_94 = vals94[0] - c2_94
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
    p1, p2, p3 = -1.0/a**2 - 1.0/(1.0-a)**2, 2.0/a**3 - 2.0/(1.0-a)**3, -6.0/a**4 - 6.0/(1.0-a)**4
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
assert M0 < float(UM) and Me < float(UM) and B0 > float(Bl) and Be > float(Bl) and float(Bl/UM) > 1.1177

min_N0S, min_z = 1e99, 0.0
for k in range(10000):
    z = 1.5 + 19.9 * k / 10000.0
    S, S1, S2, S3 = S_jets_f(z)
    if S < 1e-300: continue
    t0, t1, t2, t3 = th_jets_f(z - 2.0); ev = 1.0/50000.0
    u, u1 = S + ev*z*z*t0, S1 + ev*(2*z*t0 + z*z*t1)
    u2, u3 = S2 + ev*(2*t0 + 4*z*t1 + z*z*t2), S3 + ev*(6*t1 + 6*z*t2 + z*z*t3)
    Y = u - 0.5*z*u1; R = 6*u/z**2 + 3*u1/z
    Rp = 3*u2/z + 3*u1/z**2 - 12*u/z**3; Rpp = 3*u3/z - 18*u1/z**3 + 36*u/z**4
    N0 = z**4 * ((1.0 + (8.0/3.0)*R)*(-2*Y/z**2) - (8.0/3.0)*((1-u)*Rpp - 0.5*u1*Rp - (1-u)*Rp/z))
    if N0/S < min_N0S: min_N0S, min_z = N0/S, z

print("5. R22 shifted moments, neck density, off-neck DEC & A07i.4g probe (R24v2P5) OK:")
print(f"   shifted neck density={Eb0}+({Eb1-Eb0})*q_sh<0; f_shift(z0)=1-(803/225)(1+q_sh)<0; z=9/4 DEC Delta_D/S<{float(c1_94+c2_94*F(16,67)):.4f}<0")
print(f"   moments: e=0 (M={M0:.6f}, B={B0:.6f}, B/M={B0/M0:.4f}); e=1/50000 (M={Me:.6f}, B={Be:.6f}, B/M={Be/Me:.4f}); Bl/UM={float(Bl/UM):.6f}")
print(f"   A07i.4g numerical probe (non-certified): min(N0/S)={min_N0S:.4f} at z={min_z:.4f}")

# 6. FRW a=e^{-t} (R24v2M2), A08e c=3/4 & nilpotent jets, and structural/disk bindings (R24v2M6)
assert (-2*math.exp(3.0) < -2*math.exp(0.0)) and (math.exp(3.0) > math.exp(0.0))
mL, XL, a8, b8 = F(-1, 4), F(1, 4), F(-1, 8), F(-3, 8)
assert 8*a8*F(15, 16) + 32*a8*F(-3, 8) + F(-1, 4)*(2 + 16*(a8 - b8)*mL - 40*a8*XL) == 0
assert max(abs(a8*(48*mL+24*XL)), abs(b8*(12*mL+4*XL)), abs(b8*(12*mL+12*XL))) == F(3, 4)

paper_path = pathlib.Path('/home/ben/git/exotic_matter/research/papers/non-frw-anec-counterexamples.md')
text = paper_path.read_text(); lines = text.splitlines()
assert hashlib.sha256(paper_path.read_bytes()).hexdigest() == '14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967'
tables, cur = [], []
for ln in lines:
    if ln.startswith('|') and ln.endswith('|'): cur.append(ln.count('|'))
    elif cur: tables.append(cur); cur = []
if cur: tables.append(cur)
assert len(tables) == 5 and all(len(set(t)) == 1 for t in tables)
assert [int(m) for m in re.findall(r'\\tag\{(\d+)\}', text)] == list(range(1, 31))
proof_root = pathlib.Path('/home/ben/git/exotic_matter/research/proofs')
a1_s = next(i for i, l in enumerate(lines) if l.startswith('### A.1.'))
a2_s = next(i for i, l in enumerate(lines) if l.startswith('### A.2.'))
a1_rows = [l for l in lines[a1_s:a2_s] if l.startswith('| §') and '[Lean:' in l]
assert len(a1_rows) == 10
for row in a1_rows:
    proj = re.search(r'\[`(anec-[^`]+)`\]', row).group(1)
    tgt = re.search(r'· `([^`]+)`', row).group(1)
    hs = re.findall(r'`([0-9a-f]{64})`', row)
    pdir = proof_root / proj
    assert hs == [hashlib.sha256((pdir/'Challenge.lean').read_bytes()).hexdigest(),
                  hashlib.sha256((pdir/'src/Main.lean').read_bytes()).hexdigest()]
    assert tgt in json.loads((pdir/'comparator.json').read_text())['theorem_names']
print("6. FRW a=e^(-t), A08e c=3/4 jet, 5 tables, 30 tags & 10 Lean archive/target bindings OK.")
```

**Exact observed output (exit code 0):**

```text
1. Dictionary, Maxwell benchmarks & scalar ceilings (R24v2P3) OK:
   vector shift: dkappa=1/1152*n1/pi^2, dalpha_0=1/576*n1/pi^2
   Maxwell (+12, k=0) in A07l: beta/alpha=31/6 > 3.4051, R(0)l_P^2=(540*pi/43)/n1=39.4526/n1 (n1>=40)
   Maxwell (-18, k=0): r=31/9, A07i n1>1005.3096 (n1>=1006), A07i.4 n1>1006.5663 (n1>=1007)
   Scalar-only (r=31/9): A07i n0>62329.1982 (n0>=62330), A07i.4 n0>62407.1097 (n0>=62408)
2. A02 benchmarks & counterterm-split amplification (R24v2P1) OK:
   Delta(0,0)=0.011215; r=31/9 (c=0.01): F_*=9.6700e-04, eps_*=1.3143e-03, I_G=-1.4152e-06, inf f=0.998063, sup(l_P^2|R|)*n1=0.3652
   ratio int(AR/3)G / int G = 2.000489; q_sh=0 -> -4.2464e-06 (3.0005*I_G); q_sh=2/3 -> -6.1339e-06 (4.3341*I_G)
   min f_shift(q_sh=0)=0.999032 > 0; r=1 (c=0.01): F_*=1.6662e-03, eps_*=2.2646e-03, I_G=-4.1999e-06
3. A02c weighted integral, DEC/WEC/SEC/ambient & 1st/2nd derivs (R24v2P2, R24v2M1) OK:
   weighted integral (m=5/2, eps=0.05): direct=-1.7625180347e-03, weighted=-1.7625180347e-03 (unweighted=-1.7877861488e-03)
   V_cosh DEC/WEC hold & SEC fails; ambient D_ss=-(6m+15)F_h^2 exact (-123/5, -27, -45, -49)
   1st-deriv sup tan^2=1.694e-07 < 8*sig_sup^2=7.813e-07=1/(1.28e6); 2nd-deriv alpha*BoxR/R=-1
4. A07l & A07i algebraic shifted tensor + DEC r_* (R24v2P4) OK:
   A07l pointwise (G-Q_grav)(d_s,d_s)<0 on V for alpha=0, beta=4*alpha, Maxwell(+12,k=0)
   A07i DEC r_* exact bracket: 8.450481831430 < r_* < 8.450481831430
   A07i shifted: N_0=(1586,-1824) exact; neck density=-(37+28q_sh)/16<0; f_th_shift=1-(32/9)(1+q_sh)<0; asymp SEC=-(31+32q_sh)/4*w^3<0
5. R22 shifted moments, neck density, off-neck DEC & A07i.4g probe (R24v2P5) OK:
   shifted neck density=-2395148947/128000000+(-1818068947/128000000)*q_sh<0; f_shift(z0)=1-(803/225)(1+q_sh)<0; z=9/4 DEC Delta_D/S<-1.6113<0
   moments: e=0 (M=0.543911, B=1.544605, B/M=2.8398); e=1/50000 (M=0.543901, B=1.544577, B/M=2.8398); Bl/UM=1.117756
   A07i.4g numerical probe (non-certified): min(N0/S)=1.3341 at z=1.5637
6. FRW a=e^(-t), A08e c=3/4 jet, 5 tables, 30 tags & 10 Lean archive/target bindings OK.
```
