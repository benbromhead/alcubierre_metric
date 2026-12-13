# Consolidated Paper 1 (Track A, R23) — Physical-Relevance Review
<!-- review: physics 57a6261f36c3e4884bcac1cb950c974a61d7350ae1b3d05571fc18e3b5ec94ee -->

**Role and Agent Verdict.** Independent adversarial physical-relevance review (**agent assessment only, not human peer review**). **Verdict: Revise and hold submission.** The consolidated Track A manuscript (`frw-anec-classification.md`) faithfully unifies the six constituent FRW/warped-product drafts under one signed reduction, one notation table, and explicit verification tiers, cleanly separates the residual tensor $D = G - T^Q$ from quantum-state realizations, and maintains strict separation from Alcubierre/warp-drive claims. However, four **substantive** physical-relevance defects require revision before the Track A classification is self-consistent:
1. **`R23v2P1`** — The $\alpha$-only slow-variation diagnostic $(D_1, D_2)$ in Table 1 **degenerates to $(0, 0)$** along Theorem 5 Part 2 (A03i) as $\varrho = \beta/\lvert\alpha\rvert \to \infty$, refuting Table 2's blanket assertion that Theorem 5 fails $D_1, D_2$ unless upgraded to the active anomaly length $D_{\max}^{1/2} = \max(\lvert\alpha\rvert, \lvert\beta\rvert)^{1/2}$.
2. **`R23v2P2`** — Table 2's Residual-WEC column ($\mathcal T_W$) overclaims full-quadrant coverage on $(\alpha > 0, \beta \ge 0)$ from isolated rays (flat power-cosh is mathematically obstructed above $\beta/\alpha = 9/2$), omits the proof of the $(\alpha > 0, \beta < 0)$ flat parameter check, omits the open closed-FRW WEC interval $\varrho \in (17/6, 7)$ in $(\alpha < 0, \beta > 0)$, and leaves $(\alpha = 0, \beta > 0)$ unclassified despite an elementary closed-cosh WEC+DEC counterexample ($K_0 = 3/(5\beta)$, $C_0 = 4/(5\beta)$, $L = \pi\sqrt{3}/2 < \pi$) that covers all $\alpha \ge 0, \beta \ge 3\alpha, \beta > 0$.
3. **`R23v2P3`** — Radiation-transfer sensitivity ($C_r/a^4$) and closed-$S^3$ conformal-vacuum Casimir comparison are **absent from §5.1** (carrying over open item `R19v3P4`). Exact computation shows Table 5's positive radiation tolerance is tiny ($C_{r,\max}\sigma_0^2 \in [0.00080, 0.00285]$, just $0.36\%$–$0.85\%$ of $b_* = \beta\sigma_0^2$), vanishes as $O(A^2)$ along A03i, and is two orders of magnitude smaller than the scheme-mismatch Casimir offset $\Delta C_{\rm Cas}^{\rm vec} = -n_v\ell_{\rm P}^2/(4\pi)$ between $\chi_{\rm vec} = -18$ and $+12$ on $\mathbb R\times S^3$.
4. **`R23v2P4`** — Table 6 contains two technical errors/understatements: for Theorem 6 (A04), printing `2 r_op + 1 at 0` under `(D_1, D_2)` conflates the local central ratio $\lvert\alpha\rvert\,\lvert\ddot R(0)/R(0)\rvert$ with the global supremum pair $(D_1, D_2)$ (since $Y(0) = 1/\sigma^2$ is a local *minimum*, not $\|Y\|_\infty$, and $\inf F = -1 - 2r_{\rm op}$ is unproved globally in §5.2); and for Theorem 5 Part 2 (A03i), `Residual D = 11??` should be **`1110`** (SEC provably fails at $x = 1$ with $\rho + 3p \le -2.8925$, while exact 2D rational Bernstein arithmetic certifies global DEC `2*rho - N > 0` in 2 boxes).

In addition, five minor physical/editorial refinements (`R23v2P5a–e`) are recorded—most notably framing the large-$n$ Planck-scale caveat in §6.1 via the **species scale** $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$. Independently of any textual revision, external gates **R1** (independent clean Lean replay), **R8** (human QFT-on-curved-spacetime specialist review), and **S11a** (paywalled 1977–1984 primary texts) remain open.

---

## 1. Evidence lock and canonical notation

| Artifact / Record | Path | SHA-256 (full or prefix) | Role |
| --- | --- | --- | --- |
| **Reviewed manuscript (R23)** | [frw-anec-classification.md](frw-anec-classification.md) | `57a6261f36c3e4884bcac1cb950c974a61d7350ae1b3d05571fc18e3b5ec94ee` | Target Consolidated Paper 1 (792 lines) |
| Discovery register | [DISCOVERIES.md](../../DISCOVERIES.md) | `33594e4645d27149db5e625af2a235a634f70cf1de3f5e48233edf186d4fd75c` | Master claim & review register |
| Consolidation reconciliation | [035-manuscript-reconciliation-after-consolidation.md](../../logs/035-manuscript-reconciliation-after-consolidation.md) | read directly | R23a–d, R19a–b, R1–9, S10–12 |
| Six-draft & original requests | [002-six-draft-review.md](../../logs/002-six-draft-review.md), [003-review-requests.md](../../logs/003-review-requests.md) | read directly | S01–S04, S08, S10–S12, R1–R19 |
| Constituent closeouts | [046](../../logs/046-review-frw-classification.md), [047](../../logs/047-review-anomaly-classification.md), [048](../../logs/048-review-closed-frw-rigidity.md), [050](../../logs/050-review-flat-frw-rigidity.md) | read directly | R19v3, R10v4, R16v3, R14v3 open items |
| Style benchmark | [flat-frw-rigidity.review5.md](flat-frw-rigidity.review5.md) | read directly | Prior physics-review standard |

**Constituent digests consolidated in Table B.2** (preserved untouched): A01 (`b2d70111`), A08a (`6115e189`), A09b (`e26a754d`), A07d (`6d64882e`), A03 (`1a361122`), A04 (`2961811d`). No Lean projects, proof jobs, or repository scripts were executed; all computations in §6 below are freshly written, zero-dependency, self-contained Python checks.

**Table 1 (Review notation).**

| Symbol | Meaning |
| --- | --- |
| $G = S,\; T^Q,\; D$ | Einstein tensor, local anomaly tensor $T^Q = -(\alpha/6)H^{(1)} - \beta H^{(3)}$, conserved residual $D = G - T^Q$ |
| $\alpha, \beta;\; \varrho, r_{\rm op}$ | Length$^2$ anomaly couplings ($8\pi G_{\rm N} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$); $\varrho = \beta/\lvert\alpha\rvert$ ($\alpha<0,\beta>0$); $r_{\rm op} = \beta/\alpha$ ($\alpha,\beta<0$) |
| $X, Y, U;\; f, F$ | $H^2+k/a^2$, $H'-k/a^2$, $Y+2X$; $f = 1 - \alpha R/3 = 1 - 2\tilde\alpha U$, $F = f - 2\tilde\beta X$ |
| $\rho, p, N;\; C_r, C_{\rm Cas}$ | FRW residual density $D_{tt}$, pressure $N-\rho$, null sum $D_{ll}/(l^t)^2$; homogeneous radiation $C_r/a^4$ and $S^3$ Casimir offset |
| $c_*, A_{\rm amp}$ | Joint curvature-eigenvalue amplitude $\sup\max(\lvert\alpha R\rvert, \max_i\lvert\beta\lambda_i\rvert)$ ($c_*$ flat, $A_{\rm amp}$ general) |
| $D_j,\; D_j^{(\beta)},\; D_{\max}$ | $\alpha$-scale derivative ratio $\lvert\alpha\rvert^{j/2}\|\partial_r^j Y\|_\infty/\|Y\|_\infty$; $\beta$-scale analogue $\lvert\beta\rvert^{j/2}\|\partial_r^j Y\|_\infty/\|Y\|_\infty$; $D_{\max} = \max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
| $\chi_{\rm vec}, \kappa, \Delta\alpha$ | Vector $\Box R$ weight ($-18$ vs $+12$); full Lorentzian action $+\kappa\int\sqrt{-g}\,R^2\,d^4x$ giving $\Delta\alpha = -96\pi G_{\rm N}\kappa$ |
| $\Lambda_{\rm sp}$ | Semiclassical species-scale EFT cutoff $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$ for $n$ light matter species |

---

## 2. Numbered physical findings (`R23v2P1`–`R23v2P5`)

### `R23v2P1` [Substantive] — $\alpha$-scale derivative diagnostic $(D_1, D_2)$ degenerates along Theorem 5 Part 2 (A03i), refuting Table 2's blanket failure claim

*Locations:* Table 1 (line 90), Table 2 row $\alpha < 0, \beta > 0$ col. (6) (line 107), §5.1 (lines 540–555), Table 6 row 11 (line 661), §6.3 item 5 (line 675).

1. **Defect.** Table 1 defines $D_j := \lvert\alpha\rvert^{j/2}\|\partial_r^j Y\|_\infty/\|Y\|_\infty$ purely on the $\lvert\alpha\rvert^{1/2}$ scale. Table 2 (line 107, col. 6) then asserts without scoping: `Thm 5 fails A_amp, D_1, D_2`.
2. **Independent refutation.** Along Theorem 5 Part 2 (A03i, Eq. (37)), $\alpha = -A$ and $\beta = \tfrac12(1 + \tfrac{11}{5}A - \tfrac{57}{4}A^2)$ for $A \in (0, 37/2000]$ ($\varrho \ge 16573167/592000$). Because $q_A(x) = 1 + A P_0(x) + A^2 P_1(x)$ approaches $1$ linearly in $A$, the null Ricci invariant scales as $Y(t) = A\,Y_0(t) + O(A^2)$ with an $O(1)$ smooth profile $Y_0$, so $\|\partial_t^j Y\|_\infty/\|Y\|_\infty = O(1)$ as $A \downarrow 0$. Multiplying by $\lvert\alpha\rvert^{j/2} = A^{j/2}$ drives **both** $(D_1, D_2) \to (0, 0)$ as $\varrho \to \infty$:
   - At $A = 37/2000$ ($\varrho \approx 28.0$): $(D_1, D_2) \approx (0.407, 0.210)$ while $(D_1^{(\beta)}, D_2^{(\beta)}) \approx (2.156, 5.870)$.
   - At $A = 10^{-3}$ ($\varrho \approx 501.1$): **$(D_1, D_2) \approx (0.0954, 0.0123)$** (passing any $0.1$ ceiling on the $\alpha$ scale!), while **$(D_1^{(\beta)}, D_2^{(\beta)}) \approx (2.136, 6.151)$** and $A_{\rm amp} \approx 1.504 > 1$.
   - As $A \downarrow 0$: $D_1 = O(\sqrt{A}) \to 0$, $D_2 = O(A) \to 0$, while $D_1^{(\beta)} \to 2.136$, $D_2^{(\beta)} \to 6.17$, and $A_{\rm amp} \to 3/2$.
3. **Physical interpretation & fix.** Just as Table 2 row $\alpha = 0, \beta \ne 0$ (line 109) already warns that the $\alpha$-scale degenerates at $\alpha = 0$, it also degenerates whenever $\lvert\alpha\rvert \ll \lvert\beta\rvert$. The physically meaningful slow-variation diagnostic must normalize derivatives by the **active anomaly length** $D_{\max}^{1/2} = \max(\lvert\alpha\rvert, \lvert\beta\rvert)^{1/2}$ (or report both $\alpha$- and $\beta$-scale pairs). Revise Table 1, Table 2 (line 107 col. 6), Table 6 (line 661), and §6.3 item 5 accordingly.

---

### `R23v2P2` [Substantive] — Residual-WEC ($\mathcal T_W$) column of Table 2 contains quadrant overclaims, an unproved parameter check, and an unnecessary open/unclassified cell

*Locations:* Table 2 column (3), rows 2, 3, 4, 6 (lines 105–107, 109).

1. **Row 2 ($\alpha > 0, \beta \ge 0$, line 105) overclaims full-quadrant WEC counterexamples from isolated rays.** The cell reads `Counterexample (flat bounces: \nu=2/3 at c_*=8/3, A08a.8 at c_*<2.493, \nu=1 radiation; all F<0 somewhere)`. Those three witnesses live strictly on $\beta/\alpha \in \{2\} \cup [9/4, 8/3]$ (plus $\beta = 0$ from the $F=0$ strictness witness $a = \sqrt{\cosh(2ht)}$). Worse, on **every** flat power-cosh profile $a = \cosh(\mu t)^{h/\mu}$ (Eq. (13)), asymptotic residual density $\rho(\infty) = 3h^2(1 - \beta h^2) \ge 0$ forces $\beta h^2 \le 1$, whereas central NEC $L_0 = -2 + 4\alpha h^2 \kappa_{\rm f}(3 - \kappa_{\rm f}) \ge 0$ forces $\alpha h^2 \ge 2/9$ (since $\kappa_{\rm f}(3-\kappa_{\rm f}) \le 9/4$). Dividing yields the **exact flat power-cosh obstruction $\beta/\alpha \le 9/2$**—leaving $\beta/\alpha > 9/2$ (including pure Maxwell vectors at $\chi_{\rm vec} = +12$, where $\beta/\alpha = 31/6$) completely unproved by any flat witness in the paper.
2. **Row 6 ($\alpha = 0, \beta \ne 0$, line 109) leaves $(\alpha = 0, \beta > 0) \times \mathcal T_W$ unclassified—yet an elementary closed-FRW WEC+DEC counterexample closes BOTH Row 6 and Row 2!** Line 109 notes only that Theorem 1's $C_0 = 2K_0$ recipe fails WEC (`Y/N/N/Y`, because $\beta C_0 = 3/2 > 1$). Replacing $C_0 = 2K_0$ in $a(t) = w_0\cosh(c_0 t)$ by
   $$\beta K_0 = \frac{3}{5}, \qquad \beta C_0 = \frac{4}{5} \qquad\Longrightarrow\qquad L = \pi\sqrt{\frac{K_0}{C_0}} = \frac{\sqrt{3}}{2}\pi < \pi,$$
   produces a complete, globally hyperbolic, $C^0$-inextendible closed FRW bounce on $\mathbb R\times S^3$ with $\mathcal I < 0$, $F \in [-3/5, -1/5] < 0$, and **exact residual WEC and DEC (`1110`)** at $\alpha = 0, \beta > 0$. Moreover, exact 2D rational Bernstein verification (§6, check `[3c]`) proves that this *same* closed-cosh witness satisfies $N > 0$, $\rho > 0$, and $2\rho - N > 0$ throughout **all $\alpha/\beta \in [0, 1/3]$** (i.e. all $\alpha \ge 0, \beta \ge 3\alpha, \beta > 0$). Joined with flat power-cosh on $0 \le \beta/\alpha \le 9/2$, this actually establishes full-quadrant WEC+DEC+GH counterexamples across all $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$ (with $F < 0$). Until the manuscript explicitly adds that proof, Row 2 col. (3) must restrict its claim to the demonstrated rays and Row 6 col. (3) must explicitly label $\beta > 0$ as either Open or Counterexample with the new proof.
3. **Row 3 ($\alpha > 0, \beta < 0$, line 106) cites an absent proof.** Line 106 states `Counterexample on flat FRW when \beta+9\alpha > 0 ([Analytical] parameter check)`. While mathematically true—on Eq. (13) with $\alpha > 0, -9\alpha < \beta < 0$, $\rho(0) = 3\alpha h^2\kappa_{\rm f}^2 > 0$, $\rho(\infty) = 3h^2(1 - \beta h^2) > 3h^2 > 0$, and $\Pi_\xi = -\tfrac32 h^2[(1-\xi)L_0 + \xi L_1] < 0$ is strictly decreasing so $\rho > 0$ globally—that two-line derivation is **never written in §3 or §4.1**. Supply it in the text.
4. **Row 4 ($\alpha < 0, \beta > 0$, line 107) omits the open closed-FRW WEC gap.** Section 6.3 item 2 explicitly identifies $\varrho \in (17/6, 7)$ as **Open** under WEC, but Table 2 Row 4 col. (3) omits this open cell (and should also note that flat power-cosh in $\varrho > 9$ fails WEC at $t = 0$ because $\rho(0) = 3\alpha h^2\kappa_{\rm f}^2 < 0$).

---

### `R23v2P3` [Substantive] — Missing radiation-transfer ($C_r/a^4$) and closed-$S^3$ conformal-vacuum Casimir sensitivity on Theorem 5 (§5.1, §6.1; carrying forward `R19v3P4`)

*Locations:* §5.1 (lines 485–576), §6.1 (line 641).

1. **Omission.** The manuscript carefully evaluates fixed-geometry radiation transfer $C_r/a^4$ (which shifts $N \mapsto N - 4C_r/(3a^4)$) for flat bounces (§4.1, line 387) and closed cosines (§4.3, line 476), and §6.1 (line 641) cross-references only `§4.1 and §4.3`. Section 5.1 **never tests Theorem 5** under radiation transfer or compares against the closed conformal-vacuum Casimir stress of Gao–Anderson–Link [25, §IV (4.1)–(4.5)] (explicitly requested in `R19v3P4`).
2. **Quantitative fragility of Theorem 5.** Unlike A08a.8 (where $N \sim e^{-4.486\lvert\tau\rvert}$ decays faster than $a^{-4}$, giving zero positive margin), on Theorem 5 $N \sim (1-x) \sim e^{-2\sigma_0\lvert t\rvert}$ decays *slower* than $a^{-4} \sim e^{-4\sigma_0\lvert t\rvert}$, so $a^4 N \to +\infty$ in the tails and a strictly positive tolerance $C_{r,\max} = \tfrac34 \inf_{t\in\mathbb R}(a^4 N)$ exists. However, our computation (§6, `[3a]`) reveals that this interior margin is **tiny** across all ten Table 5 endpoints:
   $$C_{r,\max}\sigma_0^2 \in [0.00080,\, 0.00285], \qquad \frac{C_{r,\max}}{\beta} \in [0.36\%,\, 0.85\%].$$
   Along A03i, $N = O(A^2)$ makes the tolerance collapse quadratically as $\varrho \to \infty$: $C_{r,\max} \approx 0.20 A^2$ ($7.21\times 10^{-5}$ at $A = 37/2000$; $2.01\times 10^{-7}$ at $A = 10^{-3}$). Thus transferring less than **$0.4\%$ of $\beta$** as positive radiation destroys residual NEC on Theorem 5 Part 1, and an arbitrarily small positive $C_r$ breaks A03i at sufficiently large $\varrho$.
3. **Closed-$S^3$ conformal-vacuum Casimir comparison.** On the Einstein static universe $\mathbb R\times S^3$ ($a = \text{const}$, $X = 1/a^2$, $Y = -1/a^2$, $U = 1/a^2$), Eq. (9) gives the local anomaly density $T^Q_{tt}\big|_{\rm ESU} = 3(\alpha + \beta)/a^4$. In units of $\ell_{\rm P}^2/(360\pi a^4)$ (after multiplying physical stresses by $8\pi\ell_{\rm P}^2$), the standard free-field conformal-vacuum Casimir energy densities on unit $S^3$ ($\frac{1}{480\pi^2}$ real scalar, $\frac{17}{1920\pi^2}$ Majorana fermion, $\frac{11}{240\pi^2}$ Maxwell vector) equal $(6, \frac{51}{2}, 132)$:
   - At $\chi_{\rm vec} = -18, \Delta\alpha = 0$: $3(\alpha + \beta)$ yields $(6, \frac{51}{2}, 132)$ identically—so $\langle T_{ab}\rangle_{\rm conf\ vac} = T^Q_{ab}$ with **$C_{\rm Cas} = 0$** for all unshifted free mixtures (including Theorem 5's $(12, 0, 1)$ benchmark!).
   - At $\chi_{\rm vec} = +12, \Delta\alpha = 0$ (dimensional regularization, [25]): $3(\alpha + \beta)$ gives $222$ per vector instead of $132$, leaving a nonzero Casimir offset $C_{\rm Cas}^{\rm vec} = -90 n_v \ell_{\rm P}^2/(360\pi) = -n_v\ell_{\rm P}^2/(4\pi)$ (an $O(\beta)$ difference—two orders of magnitude larger than Table 5's $C_{r,\max}$—unless compensated by the physical local counterterm $\kappa = +n_v/(1152\pi^2)$ that changes *both* $T^Q$ and $\langle T\rangle_{\rm ren}$). Adding this exact comparison to §5.1/§6.1 closes `R19v3P4` and clarifies what `C_r = 0` assumes about the closed conformal vacuum.

---

### `R23v2P4` [Substantive] — Table 6 errors and understatements on Theorem 6 (A04) and Theorem 5 Part 2 (A03i)

*Locations:* Table 6 rows 11 and 13 (lines 661, 663); §5.2 (line 613).

1. **Theorem 6 (A04) row (line 663) misreports `(D_1, D_2)` and overstates `inf F`:**
   - Column `(D_1, D_2)` prints the single scalar `2 r_op + 1 at 0` (copied from line 613's central curvature ratio $\lvert\alpha\rvert\,\lvert\ddot R(0)/R(0)\rvert = 2r_{\rm op} + 1$). This is **not** a $(D_1, D_2)$ pair. Worse, near $\tau_s = 0$ we have $\sigma^2 Y(\tau_s) = 1 + \tfrac12(2r_{\rm op}+1)\tau_s^2 + O(\tau_s^4)$, so $Y(0) = 1/\sigma^2$ is a **local minimum**, strictly smaller than $\|Y\|_\infty$! Direct RK4 integration of Eq. (40) (§6, `[4]`, with constraint conservation $\lvert L_{\rm ode} - r_{\rm op}\rvert < 10^{-11}$) yields:
     - $r_{\rm op} = 0.1$: $\max(\sigma^2 Y) \approx 1.321 > 1$, $(D_1, D_2) \approx (0.759, 1.638)$ (vs. central $\lvert\ddot Y(0)\rvert/\|Y\|_\infty \approx 0.909 < 1.2$).
     - $r_{\rm op} = 1.0$: $\max(\sigma^2 Y) \approx 1.737 > 1$, $(D_1, D_2) \approx (1.132, 3.487)$ (vs. central $\lvert\ddot Y(0)\rvert/\|Y\|_\infty \approx 1.728 < 3.0$).
     - $r_{\rm op} = 5.0$: $\max(\sigma^2 Y) \approx 3.167 > 1$, $(D_1, D_2) \approx (2.651, 12.800)$ (vs. central $\lvert\ddot Y(0)\rvert/\|Y\|_\infty \approx 3.473 < 11.0$).
     Thus evaluating at $\tau_s = 0$ is **not even a valid lower bound on $D_2$**; Table 6 must distinguish the central ratio $\lvert\alpha\rvert\,\lvert\ddot R(0)/R(0)\rvert = 2r_{\rm op}+1$ from $(D_1, D_2)$ (which can be reported as numerical/ODE diagnostics).
   - Column `inf F` prints exact equality `inf F = -1 - 2 r_op`, whereas §5.2 only proves $F(0) = -1 - 2r_{\rm op}$ (establishing $\inf F \le -1 - 2r_{\rm op}$). Our RK4 runs confirm $\min F = F(0)$ numerically for $r_{\rm op} \in [0.1, 10]$, but absent an analytical proof that $F(\tau_s) \ge F(0)$ globally, Table 6 should write `<= -1 - 2 r_op (attained at 0 numerically)`.
   - *(Confirmed intact:* Our ODE check also confirms that $Y(\tau_s)$ changes sign in the tails—e.g. $\min(\sigma^2 Y) \approx -0.081$ at $r_{\rm op} = 1$—and that $G$, $T^Q$, $H^{(1)}$, and $H^{(3)}$ each fail NEC somewhere, verifying `0000` for $G, T^Q$ and the Note `H^{(1)}, H^{(3)} each 0000`.)*
2. **Theorem 5 Part 2 (A03i) row (line 661) leaves proved DEC and SEC signs as `?`:**
   - Table 6 prints `Residual D = 11??`. However, at the asymptotic ends $x \to 1$, $N \to 0$ and $\rho \to 3(1-\beta) = \tfrac32(1 - \tfrac{11}{5}A + \tfrac{57}{4}A^2)$, so for **every** $A \in (0, 37/2000]$:
     $$\lim_{x\to 1}(\rho + 3p) = -2\rho_\infty = -3\Bigl(1 - \tfrac{11}{5}A + \tfrac{57}{4}A^2\Bigr) \le -\frac{46280499}{16000000} \approx -2.8925 < 0,$$
     **provably refuting residual SEC (`0`)** across the entire A03i tail.
   - Moreover, our exact 2D rational Bernstein calculation (§6, `[3b]`) independently certifies $q_A > 0$, $f_n > 0$, $F_n/A > 0$, $\rho_n > 0$, **$N_n/(A^2(1-x)) > 0$ (10 boxes)**, and **`2*rho_n - (1-x)*N_n_red > 0` (2 boxes, min Bernstein coeff $\approx 2.169$)** across the entire 2D box $[0, 37/2000] \times [0, 1]$—**proving global residual DEC (`1`)**! Thus A03i's residual string is **`1110`**, not `11??`, and its amplitude satisfies $A_{\rm amp} \in (3/2, 1.601]$ (not merely `> 1`).

---

### `R23v2P5` [Minor] — Species-scale framing, citation precision, notation alignment, and scalar-potential fine-tuning

- **`R23v2P5a` (Species-scale cutoff $\Lambda_{\rm sp}$ in §6.1, line 640):** Section 6.1 rightly notes that taking $n \gg 1$ species lowers $R(0)\ell_{\rm P}^2 \approx 113.13/n$ below $1$ (for $n \ge 114$) without reducing $A_{\rm amp}, D_1, D_2$, or $\inf F$. Strengthening this with the physical **species-scale EFT cutoff** $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$ makes the point unmistakable: because $(\alpha, \beta) \propto n \ell_{\rm P}^2 \sim \Lambda_{\rm sp}^{-2}$, the dimensionless curvature $A_{\rm amp} \sim n \ell_{\rm P}^2 R \sim R/\Lambda_{\rm sp}^2$ **is** the curvature measured in species-cutoff units. Every counterexample in Theorems 1, 2a (A08a.8), 5, and 6 has $R/\Lambda_{\rm sp}^2 \gtrsim O(1)$ and therefore lies **at or above the semiclassical species cutoff** regardless of $n$, where omitted higher-loop and nonlocal $R\log(\Box/\mu^2)R$ operators cannot be controlled.
- **`R23v2P5b` (Citation precision on $\chi_{\rm vec}$, §6.1 line 629):** Line 629 attributes $\chi_{\rm vec} = -18$ to `[11]` and $\chi_{\rm vec} = +12$ to `[12, 25]`. In fact, Hawking–Hertog–Reall [12] prints $-18$ directly in Eq. (2.8) ($d = \frac{1}{180(4\pi)^2}(N_S + 6N_F - 18N_V)$) while discussing the dimensional-regularization value $+12$ in the surrounding text. Cite `[11, 12]` for $-18$ and `[12, 25]` for the $+12$ comparison.
- **`R23v2P5c` (Notation slip in Table 2, line 107):** Row $\alpha < 0, \beta > 0$ col. (5) writes `regular closed strips for c_* <= 9/11`, whereas Table 1 (line 90) and §4.3 (line 467) reserve $c_*$ for flat FRW and $A_{\rm amp}$ for general/closed FRW. Change `c_*` to `A_{\rm amp}` there.
- **`R23v2P5d` (Table 6 row 4, line 654):** For $H = -t^3$, $Y = -3t^2$ has $\|Y\|_\infty = \infty$, so $(D_1, D_2) = \infty/\infty$ is **undefined (unbounded $Y$)** rather than merely `unbounded`.
- **`R23v2P5e` (Anti-friction hilltop dynamics in A08a.8b, lines 386 & 665):** Our verification (§6, `[2]`) confirms exact conservation $\partial_x r_{\rm fl} + 3w_{\rm fl} \equiv 0$ and the canonical scalar realization of $D$ (not $T^Q$) in A08a.8b, and reveals its physical mechanism: $V(\phi)$ has a **local minimum** at the asymptotic ends $x = 1$ ($V(1) \approx 1.608 h^2$, $d^2V/d\phi^2|_{\rm end} \approx +1.698 h^2 > 0$) and a **local maximum** at the bounce $x = 0$ ($V(0) \approx 1.980 h^2$). Contracting Hubble anti-friction ($H < 0$) pumps $\phi$ out of the past minimum and over the barrier, fine-tuned to settle back into the adjacent minimum as $t \to +\infty$. Noting this fine-tuned contraction-pumped trajectory underscores that A08a.8b (and Theorem 5's periodic scalar) are profile-specific classical reconstructions of $D$, not generic physical matter sectors.

---

## 3. Comprehensive physical audit summary

### 3.1. Regime, Planck scales, renormalization scheme, and unreduced EFT (R2, S10b, R14v3P3)
- **Verified exact.** Equation (42) matches the free conformal field trace anomaly in absorbed units $8\pi G_{\rm N} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$ for real scalars, Majorana/Dirac fermions ($n_M = 2n_D$), and vectors under both $\chi_{\rm vec} = -18$ and $+12$. Equation (43) correctly implements the full-action counterterm relation $\Delta\alpha = -96\pi G_{\rm N}\kappa$ (resolving the historic factor-of-2 bug in A09b §5.3, `R19v3P1`), with $\kappa = +n_v/(1152\pi^2)$ shifting $\chi_{\rm vec} = +12 \to -18$ and clearly separating a genuine theory change ($\Delta\alpha$ in the action) from a fixed-geometry split transfer.
- **Verified exact.** All A08a.10 unshifted mixtures ($1\text{ vector} + n\text{ scalars}$: $n = 82, 28$ for $\beta/\alpha = 9/4$; $n = 98, 38$ for $\beta/\alpha = 2$), A08a.8 Planck scales ($h^2\ell_{\rm P}^2 = \frac{297}{256}\pi, \frac{297}{160}\pi$), scalar-only scales $(18, 405, 360, 167.0625)\pi/n_s$ and shifts $\Delta\alpha h^2 = (0, -5/8, -1/2, -33/128)$, closed $(12, 0, 1)$ peak curvature $R(0)\ell_{\rm P}^2 \approx 113.13/n$, and lone-vector closed de Sitter ($A_{\rm amp} \approx 1.91\times 10^{-7}$, $1 - F \approx 4.60\times 10^{-8}$ at $h\ell_{\rm P} = 10^{-3}$) check out to full precision (§6, `[1]`).
- **EFT & order-reduction assessment (R3, S11b):** No counterexample in Paper 1 lives in a genuinely weak-curvature / sub-species-cutoff EFT regime. Every FRW counterexample violates $A_{\rm amp} \ll 1$ (minimum $A_{\rm amp} \to 3/2$ on A03i; $c_* \approx 2.493$ on A08a.8; $A_{\rm amp} \ge 6$ on A04) and fails slow variation on the active anomaly scale $D_{\max}^{1/2}$. Under perturbative order reduction (Simon [26, 27], Parker–Simon [28]), all such nonperturbative branches are excluded as spurious. Paper 1 is appropriately transparent that it classifies the **unreduced** fourth-order local law (1) and neither settles Graham–Olum's physical semiclassical conjecture [1] nor controls omitted higher-order/nonlocal terms.

### 3.2. Residual vs. realized matter, energy conditions, and split sensitivity (R5, R14v3P2)
- Throughout §§1–6, $D = G - T^Q$ is consistently called the **residual tensor** and never misrepresented as a realized Hadamard quantum state.
- All verified entries of Table 6—Minkowski (`1111`), de Sitter ($V_g(1-\beta h^2), V_g(\beta)$), general Theorem 3 ($G$: `11??`, fixing `R19v3M3/P2`), $H = -t^3$ (`1100`, `0000`, `0000`), flat $F=0$ (`0000`, `1110`, `0000`), $\nu=2/3$ + A08a.9 degeneracy (`0000`, `1110`, `0000`), A08a.8 (`0000`, `1110`, `0000`), $\nu=1$ radiation (`0000`, `1111`, `0000`), Theorem 1 curved $\alpha=0$ (`1001` FRW, `1100` static), Theorem 5 Table 5 (`0000`, `1110`, `0000`), and Prop. A.1 static mirror (`0000`, `1001`, `0000`)—are independently confirmed, subject to the corrections in **`R23v2P4`** (A03i `1110`, A04 $(D_1, D_2)$ and $\inf F$) and **`R23v2P2`** (Table 2 WEC column).
- Radiation-transfer sensitivity $C_r/a^4$ is verified for §4.1 (A08a.8 tail failure via $2P(1) = 4.486 > 4$, radiation power $0 \le C_r \le 3h^2/2$) and §4.3 (closed cosine excludes $C_r > 0$), and must be extended to §5.1 per **`R23v2P3`**.

### 3.3. Domains, extensions, completeness, inextendibility, and Track A/B boundary (R4, R6)
- **No extension by notation (`R23b`):** The distinction between the certified open-hemisphere chart ($U_4 > 0$, non-GH, off-axis null-incomplete at the omitted equator) and the analytical full-sphere $\mathbb R\times S^3$ extension (compact Cauchy slices, GH, all-geodesic complete, achronality preserved via $L < \pi$, $C^0$-inextendible by Galloway–Ling–Sbierski [48, Thm 1]) is maintained rigorously in §§3.1 and 5.1.
- **Flat exponential vs. global de Sitter:** Correctly distinguishes the past null-incomplete flat chart cut ($\ell \in (-1/h, \infty)$) from complete global closed de Sitter.
- **Theorem 6 (A04) open bounce & A15:** Clearly segregates $\beta < 0$ as unphysical, keeps the Lean-certified tuned $\Lambda = -3\beta/\alpha^2$ strictly distinct from analytical arbitrary-$\Lambda$ / homogeneous persistence (A15), and accurately notes $\mathbb H^3$ completeness and $C^0$-inextendibility without claiming inhomogeneous dynamical stability.
- **Appendix A static $\mathrm{AdS}_3$ mirror:** Properly quarantined in Appendix A as NEC-only (`1001`, failing WEC/DEC) and non-globally-hyperbolic (with Poincaré horizon + missing timelike boundary; $\widetilde{\mathrm{AdS}}_3$ extension complete and smoothly inextendible, still non-GH, with continuous inextendibility rightly unclaimed).
- **Weighted splitting & Track A vs. Track B:** Section 4.1 item 5 cleanly states the Woolgar–Wylie [40] weighted-completeness caveat and avoids it via the direct Riccati inequality (25). Section 6.3 item 5 cleanly fences Track A FRW rigidity against Track B's non-FRW extendible small-curvature lenses (A02, A02c), without transferring slow variation or global completeness across tracks.
- **Markdown table formatting (`R23d`):** Independently checked every table row in `frw-anec-classification.md`: zero mismatched unescaped pipe counts across all tables (`Table bar issues: []`).

---

## 4. Primary-literature audit (S11, R9)

Accessible primary sources were cross-checked via targeted web/arXiv retrieval; publisher-paywalled 1977–1984 originals remain explicitly recorded as **unchecked** per S11a.

| Source | Status | Verified details / qualifications |
| --- | --- | --- |
| **Hawking–Hertog–Reall** [12] (`hep-th/0010232`) | Checked (arXiv/web) | Eqs. (2.6)–(2.8) give $a = \frac{N_S+11N_F+62N_V}{360(4\pi)^2}$, $c = \frac{N_S+6N_F+12N_V}{120(4\pi)^2}$, $d = \frac{N_S+6N_F-18N_V}{180(4\pi)^2}$ (note $-18$ displayed in (2.8), $+12$ discussed for dim. reg., see `R23v2P5b`); (2.27)–(2.28) give closed dS continuation $ds^2 = -dt^2 + R^2\cosh^2(t/R)d\Omega_3^2$. Matches §6.1. |
| **Grisa–Pujolàs** [11] (`0712.2786`) | Checked (arXiv/web) | 4D CFT trace anomaly on dressed domain walls / Karch–Randall branes; scheme-dependent $\Box R$ freedom and $\chi_{\rm vec} = -18$. Consistent with §§1.4, 6.1. |
| **Santos et al.** [30] (`0708.0411`) | Checked (arXiv/web) | Eqs. (15a)–(15c) print $R = -6H^2(1-q)$ (opposite flat Ricci scalar sign to Paper 1's $+6(\dot H + 2H^2)$), and impose separate $f'(R)>0$ plus derivative inequalities. Matches §1.4 item 2. |
| **Woolgar–Wylie** [40] (`1707.09058`) | Checked (arXiv/web) | Theorem 1.6 states $f$-completeness explicitly for $N \in [-\infty, 2)\cup\{\infty\}$ while omitting it in the statement for $N \in (n, \infty)$, matching Paper 1's §4.1 item 5 caveat and justification for avoiding weighted splitting via (25). |
| **Urban–Olum** [29] (`0910.5925`) | Checked (arXiv/web) | Conformal scalar on prescribed conformally flat background; state-dependent ANEC violations (non-anomalous and anomalous), not a self-consistent residual-NEC law. Matches §1.4 item 2. |
| **Gao–Anderson–Link** [25] (`2308.11040`) | Checked (arXiv/web) | §IV (4.1)–(4.5) studies closed RW conformal vacuum + classical radiation under order-reduction schemes M1–M4; confirms extra state prescription beyond trace matching (and motivates `R23v2P3`). |
| **Simon** [26, 27] (1990, 1992) & **Parker–Simon** [28] (`gr-qc/9211002`) | Checked (arXiv/web; journal vs. preprint sign unchecked) | Order reduction eliminates runaway/nonperturbative branches (Eq. (3.8) iterative substitution of $\ddot a$, (3.12)–(3.14) radiation reduction). Paper 1 rightly refrains from relying on the disputed Parker–Simon preprint first-order radiation sign. |
| **Nakayama** [47] (`1211.4628`) | Checked (arXiv/web) | Domain-wall holographic $c$-theorem with trace anomaly after eliminating the ghost-inducing $\Box R$ term ($\alpha = 0$). Paper 1's §3 remark alleges no error in Eq. (15). |
| **Fischetti–Hartle–Hu** [14] (PRD 20, 1757), **Anderson I–II** [17, 18] (PRD 28, 271; 29, 615), **Starobinsky 1980** [13] (PLB 91, 99), **Brown–Cassidy** [8] (PRD 16, 1712) | **Unchecked (paywalled, S11a)** | Only publisher metadata/abstracts/secondary summaries accessible; primary equations remain unverified. Paper 1 properly records this S11a blocker in §1.4 and Appendix B without claiming historical equation priority. |

**Non-Alcubierre boundary (R9):** Title, abstract, §1, and §6.3 item 6 strictly fence Track A as a mathematical-physics classification of FRW and warped-product cosmologies/walls under Eq. (1), with zero Alcubierre warp-drive, propulsion, or FTL claims.

---

## 5. Per-request disposition table (R23a–d, R1–R9, S10–S12)

| ID | Scope | Disposition on `57a6261f` | Action / Notes |
| --- | --- | --- | --- |
| **R23a** | Flat-first order + complete 6-region $\times$ admissibility matrix | **Partial — revise** | Structure and flat-first order are present, and pointwise $F>0$ vs uniform floor $F\ge F_0>0$ are split cleanly, **but** fix `R23v2P1` (A03i slow-variation col. 6) and `R23v2P2` (WEC col. 3 coverage & missing proof). |
| **R23b** | Preserve A07d/j & A09b before A03/A04; no hemisphere extension by notation; check §4.2 & static mirror | **Addressed** | Order (§4.1–4.3 before §5.1–5.2), `R16v3P5/R23b.1` fixes ($B_s$ in Table 3, clause 5 bounds, separated $\chi_{\rm vec}/\varrho$), hemisphere vs. $\mathbb R\times S^3$, weighted-splitting caveat, and Appendix A mirror quarantine are all in place. |
| **R23c** | Independent check of citations, scales, analytical transfers, density floor & polynomial minima | **Partial — revise** | Table 5 Bernstein enclosures ($\rho\ge 19/10$, DEC $\ge 3$, $F\ge 1/500$, $L<\pi$) and A08a.8/A03i checks pass independently, **but** address `R23v2P1–P5` (A03i DEC/SEC & $D_j$, A04 $(D_1,D_2)$ & $\inf F$, Thm 5 radiation/Casimir, HHR citation). |
| **R23d** | Repair markdown table bars | **Closed** | Automated scan confirms zero table bar mismatches across the entire manuscript. |
| **R1** | Clean independent Lean replay & provenance | **Open (external gate)** | Local comparator receipts & hashes are documented honestly in Appendix B with stale-manifest and backfill caveats; independent clean replay remains required before submission. |
| **R2 / S10b** | Physical scales, dictionary, counterterm & Planck regime | **Partial — revise** | Full-action $\Delta\alpha = -96\pi G_{\rm N}\kappa$ (`R19v3P1`/`R14v3P3`) and A08a.10 mixtures are correct; add species-scale $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$ (`R23v2P5a`), HHR `-18` precision (`R23v2P5b`), and Thm 5 Casimir comparison (`R23v2P3`). |
| **R3** | Simultaneous amplitude + slow variation | **Partial — revise** | Open status is correctly stated, **but** upgrade $(D_1, D_2)$ to $D_{\max}^{1/2}$ (`R23v2P1`) so large-$\varrho$ A03i does not falsely pass slow variation, and fix A04's row (`R23v2P4`). |
| **R4** | Domain cuts, completeness, Track B comparison | **Addressed (Track A scope)** | Hemisphere, flat dS, Poincaré $\mathrm{AdS}_3$, and Track B A02/A02c extendible-chart distinctions are accurate; Track B domain tasks remain in R24/R11. |
| **R5** | Residual tensor naming, global NEC/WEC/DEC/SEC table, radiation sensitivity | **Partial — revise** | Residual terminology and general FRW `11??` (`R19v3P2`) are fixed; add Thm 5 $C_r/a^4$ & Casimir sensitivity (`R23v2P3`), update A03i to `1110` (`R23v2P4`), and fix Table 2 WEC column (`R23v2P2`). |
| **R6** | Full-$S^3$ extension vs. certified hemisphere chart | **Addressed** | Explicitly separated in §§3.1 and 5.1; achronality ($L<\pi$), all-geodesic completeness, and $C^0$-inextendibility [48] are correctly attributed to the analytical $\mathbb R\times S^3$ extension. |
| **R7 / S10a** | Unified Track A synthesis | **Addressed** | Six constituent drafts cleanly unified around flat-FRW rigidity, one reduction (§2), one notation key (Table 1), and explicit verification tiers. |
| **R8 / S12c** | Human QFT-on-curved-spacetime specialist review | **Open (external gate)** | Retained explicitly as mandatory prior to submission; this report is an agent assessment only. |
| **R9 / S10c** | Separate cosmology from Alcubierre / propulsion / pipeline claims | **Addressed** | Title, abstract, §1, and §6.3 item 6 keep Track A strictly mathematical-physics cosmology, separate from P05 and warp/pulse tracks. |
| **S10d–e** | Explicit hypotheses and single unambiguous symbol key | **Partial — minor** | Table 1 resolves prior collisions ($\chi_{\rm vec}$ vs $\varrho$, $T_\eta$ vs $z_{\rm sc}$, $V(\phi)$); fix `c_*` $\to$ `A_{\rm amp}` in Table 2 line 107 (`R23v2P5c`). |
| **S11a** | Primary equations for paywalled 1977–84 papers | **Open (external gate)** | Properly flagged as unchecked behind paywalls in §1.4 and Appendix B without priority overclaims. |
| **S11b** | Simon / Parker–Simon order reduction, $f(R)$, Hawking–Hertog–Reall | **Addressed (minor fix)** | Accurate separation of unreduced vs. order-reduced branches and Santos et al. sign; refine HHR citation for `-18` (`R23v2P5b`). |
| **S12a–b** | Dual correctness + physics reviews on same digest; runnable calculation | **In progress** | This physics review + §6 runnable script binds `57a6261f`; pair with independent correctness review on identical bytes and retain R1 clean replay. |

---

## 6. Attached self-contained runnable calculation

**Assumptions & methodology.** Pure Python 3 standard-library arithmetic (`fractions.Fraction`, `math`)—zero external libraries, zero repository file reads, and no execution of any manuscript code. It assumes the metric reduction of Lemma 1 and independently verifies:
1. Free-field dictionary, $\Delta\alpha = -96\pi G_{\rm N}\kappa$, vector shift $\kappa = +n_v/(1152\pi^2)$, A08a.10 mixtures, scalar-only scales, closed $(12, 0, 1)$ peak curvature, and closed-$S^3$ ESU Casimir comparison ($C_{\rm Cas} = 0$ at $\chi_{\rm vec} = -18$ vs. $-n_v\ell_{\rm P}^2/(4\pi)$ at $+12$).
2. Flat-FRW $4617/2339$ margin (`606549/419430400`), A08a.8 exact conservation identity $\partial_x r_{\rm fl} + 3w_{\rm fl} \equiv 0$, exact rational Bernstein checks on $[0, 1]$ for $w_{\rm fl} > 10^{-3}$, $r_{\rm fl} > 3/2$, DEC $r_{\rm fl} > g w_{\rm fl}$, concavity $p_{\rm sc}'' < -1/10$ and ceiling $< 2.493$, $D_2(0) = 1.2138885$, $2P(1) = 4.486 > 4$, and A08a.8b endpoint curvature $V''_{\rm end} > 0$.
3. Closed-FRW A07j.3 counterexample (`4397/3591`), all 10 Table 5 endpoints via exact 8-subinterval Bernstein arithmetic ($F \ge 1/500$, $\rho \ge 19/10$, DEC $2\rho - N \ge 3$, $N/(1-x) > 0$) plus radiation tolerance $C_{r,\max}\sigma_0^2$; full 2D exact rational Bernstein certification of A03i across $[0, 37/2000] \times [0, 1]$ ($q_A, f_n, F_n/A, \rho_n$, **DEC in 2 boxes**, **$N/(A^2(1-x))$ in 10 boxes**), exact SEC failure at $x = 1$, and $(D_1, D_2)$ vs. $(D_1^{(\beta)}, D_2^{(\beta)})$ at $A = 10^{-3}$; and exact 2D Bernstein certification of the closed-cosh WEC+DEC counterexample ($K_0 = 3/5, C_0 = 4/5$) on $\alpha/\beta \in [0, 1/3]$.
4. Direct RK4 integration of the Theorem 6 (A04) open-FRW ODE (40) for $r_{\rm op} \in \{0.1, 1.0, 5.0\}$, verifying constraint conservation, sign-changing $Y$, $F_{\min} = F(0)$, and $\max(\sigma^2 Y) > Y(0) = 1$ with actual $(D_1, D_2)$ versus $2r_{\rm op} + 1$.

**Exact invocation:** `python3 -` with the following script on stdin:

```python
from fractions import Fraction as Q
from math import comb, factorial, pi, sqrt, exp

# === Polynomial & Bernstein utilities over exact rationals Q ===
def p_add(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else Q(0)) + (b[i] if i < len(b) else Q(0)) for i in range(n)]

def p_sub(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else Q(0)) - (b[i] if i < len(b) else Q(0)) for i in range(n)]

def p_mul(a, b):
    r = [Q(0)] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        if ai:
            for j, bj in enumerate(b):
                r[i + j] += ai * bj
    while len(r) > 1 and r[-1] == 0:
        r.pop()
    return r

def p_scale(a, c): return [c * x for x in a]
def p_deriv(a): return [Q(0)] if len(a) <= 1 else [i * a[i] for i in range(1, len(a))]
def p_eval(a, x):
    v = Q(0)
    for c in reversed(a): v = v * x + c
    return v

def poly_to_bern1d(coeffs, a, b, deg=None):
    if deg is None: deg = len(coeffs) - 1
    h = b - a; d = len(coeffs) - 1
    pt = [Q(0)] * (deg + 1)
    for k, ck in enumerate(coeffs):
        if ck:
            for j in range(k + 1):
                pt[j] += ck * comb(k, j) * (a ** (k - j)) * (h ** j)
    return [sum(pt[j] * Q(comb(i, j), comb(deg, j)) for j in range(min(i, d) + 1) if pt[j])
            for i in range(deg + 1)]

def cert_1d_pos(poly, n_sub=8):
    return min(min(poly_to_bern1d(poly, Q(i, n_sub), Q(i + 1, n_sub))) for i in range(n_sub))

# Bivariate polynomials P[i][j] = coeff of A^i x^j
def bp_trim(P):
    P = [list(r) for r in P]
    for r in P:
        while len(r) > 1 and r[-1] == 0: r.pop()
    while len(P) > 1 and all(c == 0 for c in P[-1]): P.pop()
    return P

def bp_add(A, B):
    n = max(len(A), len(B)); res = []
    for i in range(n):
        ra = A[i] if i < len(A) else [Q(0)]
        rb = B[i] if i < len(B) else [Q(0)]
        res.append(p_add(ra, rb))
    return bp_trim(res)

def bp_sub(A, B): return bp_add(A, [[-c for c in r] for r in B])
def bp_scale(A, c): return bp_trim([[c * v for v in r] for r in A])
def bp_dx(A): return bp_trim([p_deriv(r) for r in A])

def bp_mul(A, B):
    nA = len(A) + len(B) - 1
    nx = max(len(r) for r in A) + max(len(r) for r in B) - 1
    res = [[Q(0)] * nx for _ in range(nA)]
    for i1, r1 in enumerate(A):
        for j1, v1 in enumerate(r1):
            if v1:
                for i2, r2 in enumerate(B):
                    for j2, v2 in enumerate(r2):
                        if v2: res[i1 + i2][j1 + j2] += v1 * v2
    return bp_trim(res)

def bp_bern_min(P, A0, A1, x0, x1):
    degA = len(P) - 1; degX = max(len(r) for r in P) - 1
    Bx = [poly_to_bern1d(r, x0, x1, degX) for r in P]
    return min(min(poly_to_bern1d([Bx[i][j] for i in range(degA + 1)], A0, A1, degA))
               for j in range(degX + 1))

# === 1. DICTIONARY, COUNTERTERM, CASIMIR & SPECIES SCALE ===
assert Q(-96, 1152) == Q(-1, 12) == Q(-30, 360)
assert (Q(82 + 62, 82 - 18), Q(28 + 62, 28 + 12)) == (Q(9, 4), Q(9, 4))
assert (Q(98 + 62, 98 - 18), Q(38 + 62, 38 + 12)) == (Q(2, 1), Q(2, 1))
L_fl, B_fl = Q(33, 160), Q(297, 640)
assert (L_fl * 360 / 64, L_fl * 360 / 40) == (Q(297, 256), Q(297, 160))
assert [(b * 360, a - b) for a, b in [(Q(1,20), Q(1,20)), (Q(1,2), Q(9,8)), (Q(1,2), Q(1,1)), (L_fl, B_fl)]] == [
    (Q(18), Q(0)), (Q(405), Q(-5,8)), (Q(360), Q(-1,2)), (Q(2673,16), Q(-33,128))
]
cas_360 = (Q(8*360, 480), Q(8*17*360, 1920), Q(8*11*360, 240))
esu_m18 = (3*(1 + 1), 3*(3 + Q(11,2)), 3*(-18 + 62))
esu_p12 = (3*(1 + 1), 3*(3 + Q(11,2)), 3*(12 + 62))
assert cas_360 == esu_m18 == (Q(6), Q(51,2), Q(132))
assert cas_360[2] - esu_p12[2] == Q(-90)
rho_t = Q(37, 3); u0, u1 = Q(2631, 100000), Q(1813, 100000)
tau_int = u0*(rho_t - 10) / (u0*(rho_t - 10) + u1*(14 - rho_t))
u_s37 = (1 - tau_int)*u0 + tau_int*u1
assert u_s37 == Q(2044287, 98150000)
R0_dim = 6 * ((1 - 2*Q(-820, 1000)) + (Q(1000, 680)**2))
R0_lP2_n = float(R0_dim) * 60 * pi * float(u_s37)
print(f"[1] Dictionary/Casimir OK | closed(12,0,1) R(0)*l_P^2*n = {R0_lP2_n:.4f} (n*l_P^2*R invariant)")

# === 2. FLAT FRW: THRESHOLD, A08a.8 BERNSTEIN/SCALAR/RADIATION ===
M_th = Q(513, 200)
assert 9*M_th/(4 + 3*M_th) == Q(4617, 2339)
assert 3 - (3 - Q(21, 1600)) * Q(513, 512)**2 == Q(606549, 419430400)
P_a08 = [Q(c, 1000) for c in (1790, 146, 103, 63, 66, 75)]
g_a08 = p_mul([Q(1), Q(-1)], P_a08)
u_a08, v_a08 = p_deriv(g_a08), p_deriv(p_deriv(g_a08))
xp = [Q(0), Q(1)]
w_fl = p_add(p_add([Q(-1)], p_scale(xp, 2*B_fl)),
             p_scale(p_add(p_add(p_scale(g_a08, Q(6)), p_scale(p_mul(xp, u_a08), Q(6))),
                           p_add(p_scale(p_mul(g_a08, u_a08), Q(2)),
                                 p_scale(p_mul(xp, p_add(p_mul(u_a08, u_a08), p_mul(g_a08, v_a08))), Q(4)))), L_fl))
r_fl = p_scale(p_add(p_sub(xp, p_scale(p_mul(xp, xp), B_fl)),
                     p_scale(p_sub(p_sub(p_mul(g_a08, g_a08), p_scale(p_mul(xp, g_a08), Q(6))),
                                   p_scale(p_mul(xp, p_mul(g_a08, u_a08)), Q(4))), L_fl)), Q(3))
assert all(c == 0 for c in p_add(p_deriv(r_fl), p_scale(w_fl, Q(3))))
assert cert_1d_pos(p_sub(w_fl, [Q(1, 1000)]), 4) > 0
assert cert_1d_pos(p_sub(r_fl, [Q(3, 2)]), 1) > 0
assert cert_1d_pos(p_sub(r_fl, p_mul(g_a08, w_fl)), 1) > 0
p_sc = p_scale(p_add(g_a08, p_scale(xp, Q(2))), 6*L_fl)
assert cert_1d_pos(p_sub([Q(-1, 10)], p_deriv(p_deriv(p_sc))), 1) > 0
x0_sc = Q(87, 100)
assert p_eval(p_sc, x0_sc) + 5 * p_eval(p_deriv(p_sc), x0_sc)**2 < Q(2493, 1000)
V_a08 = p_sub(r_fl, p_mul(g_a08, w_fl))
Vpp_end = -p_eval(p_deriv(V_a08), Q(1)) * p_eval(P_a08, Q(1)) / p_eval(w_fl, Q(1))
D2_a08_0 = 2 * L_fl * p_eval(g_a08, Q(0)) * abs(p_eval(u_a08, Q(0)))
assert D2_a08_0 == Q(2427777, 2000000) and 2*p_eval(P_a08, Q(1)) == Q(4486, 1000)
print(f"[2] A08a.8 OK | cons=0, F_inf={1-4*L_fl-2*B_fl}, D2(0)={float(D2_a08_0):.7f}, 2P(1)=4.486>4, V''_end={float(Vpp_end):.4f}h^2>0")

# === 3. CLOSED FRW: A07j.3, TABLE 5 BERNSTEIN & C_r_max, A03i 2D BERNSTEIN, CLOSED-COSH WEC ===
cH = Q(1, 100); ts = Q(1, 2)
assert Q(1,3) + (Q(1,3) + 2*ts)**2 / (6*ts - 1 - 2*cH*ts**2) == Q(4397, 3591)

def closed_1d_polys(q, K, a_h, b_h):
    q1 = p_deriv(q); q2 = p_mul(q, q); q4 = p_mul(q2, q2)
    omx = [Q(1), Q(-1)]; hq = p_sub(q, p_scale(p_mul(omx, q1), Q(2))); hq1 = p_deriv(hq)
    iK2 = Q(1) / (K * K)
    Xn = p_add(p_mul(xp, p_mul(hq, hq)), p_scale(p_mul(omx, q4), iK2))
    Yn_r = p_sub(p_add(p_mul(q, hq), p_scale(p_mul(xp, p_sub(p_mul(q, hq1), p_mul(hq, q1))), Q(2))), p_scale(q4, iK2))
    Yn = p_mul(omx, Yn_r); Un = p_add(Yn, p_scale(Xn, Q(2)))
    Zn = p_scale(p_sub(p_mul(q, p_deriv(Un)), p_scale(p_mul(q1, Un), Q(2))), Q(2))
    Jn = p_mul(omx, Zn)
    Udd_r = p_sub(p_add(p_mul(q, Jn), p_scale(p_mul(xp, p_sub(p_mul(q, p_deriv(Jn)), p_scale(p_mul(q1, Jn), Q(3)))), Q(2))),
                  p_mul(xp, p_mul(hq, Zn)))
    fn = p_sub(q2, p_scale(Un, 2*a_h)); Fn = p_sub(fn, p_scale(Xn, 2*b_h))
    Nn_r = p_add(p_scale(p_mul(Yn_r, Fn), Q(-2)), p_scale(Udd_r, 2*a_h))
    rn = p_add(p_sub(p_scale(p_mul(q2, Xn), Q(3)), p_scale(p_mul(Xn, Xn), 3*b_h)),
               p_scale(p_sub(p_scale(p_mul(Yn, Un), Q(3)), p_scale(p_mul(xp, p_mul(omx, p_mul(hq, Zn))), Q(6))), a_h))
    dn = p_sub(p_scale(rn, Q(2)), p_mul(omx, Nn_r))
    return dict(q=q, q2=q2, q4=q4, Fn=Fn, Nn_r=Nn_r, rn=rn, dn=dn, Yn=Yn)

t5_rows = [
    ("[10,14]", Q(10), Q(14), Q(680), [Q(c) for c in (1000,-820,485,-446,289,-129)], (2631,1813), Q(174023,174080)),
    ("[14,20]", Q(14), Q(20), Q(760), [Q(c) for c in (1000,-558,223,-195,109,-57)], (2229,1517), Q(194423,194560)),
    ("[20,28]", Q(20), Q(28), Q(821), [Q(c) for c in (1000,-388,101,-88,38,-24)], (1759,1238), Q(52535,52544)),
    ("[7,17/2]", Q(7), Q(17,2), Q(616), [Q(c) for c in (1000,-1080,868,-980,1035,-1008,669,-235)], (3282,2609), Q(1261335,1261568)),
    ("[17/2,10]", Q(17,2), Q(10), Q(615), [Q(c) for c in (1000,-1069,817,-890,898,-850,550,-194)], (2674,2212), Q(628277,629760)),
]
crm_vals = []
for lab, r0, r1, K, q, (s0, s1), expL in t5_rows:
    assert sum(q[j]/K * Q(comb(2*j, j), 4**j) for j in range(len(q))) == expL
    for rr, sv in ((r0, s0), (r1, s1)):
        us = Q(sv, 100000); bh = rr * us
        d = closed_1d_polys(q, K, -us, bh)
        assert cert_1d_pos(p_sub(d['Fn'], p_scale(d['q2'], Q(1, 500))), 8) > 0
        assert cert_1d_pos(p_sub(d['rn'], p_scale(d['q4'], Q(19, 10))), 8) > 0
        assert cert_1d_pos(p_sub(d['dn'], p_scale(d['q4'], Q(3, 1))), 8) > 0
        assert cert_1d_pos(d['Nn_r'], 8) > 0
        mn_a4N = min(float(K**4 * p_eval(d['Nn_r'], Q(k, 200)) / ((1 - Q(k, 200)) * p_eval(q, Q(k, 200))**8)) for k in range(200))
        crm_vals.append((0.75 * mn_a4N, 0.75 * mn_a4N / float(bh)))
print(f"[3a] Table 5 (10/10 endpoints, 8-subdiv Bernstein F>=1/500, rho>=1.9, DEC>=3, N>0): PASS")
print(f"     C_r_max*sigma_0^2 in [{min(v[0] for v in crm_vals):.5f}, {max(v[0] for v in crm_vals):.5f}], ratio to b_* in [{100*min(v[1] for v in crm_vals):.2f}%, {100*max(v[1] for v in crm_vals):.2f}%]")

P0 = [Q(c, 2000) for c in (-7400, 16180, -2174, -1880, 389)]
P1 = [Q(c, 100) for c in (-415, 668, 5020, -2246, -4027)]
assert sum(P0[j]*Q(comb(2*j,j),4**j) for j in range(5)) == Q(-77617, 256000)
assert sum(P1[j]*Q(comb(2*j,j),4**j) for j in range(5)) == Q(-193, 12800)
Amax = Q(37, 2000)
assert Q(1,2)*(1 + Q(11,5)*Amax - Q(57,4)*Amax**2) / Amax == Q(16573167, 592000)
qA = [[Q(1)], P0, P1]; a_p = [[Q(0)], [Q(-1)]]; b_p = [[Q(1,2)], [Q(11,10)], [Q(-57,8)]]
omx2, xp2 = [[Q(1), Q(-1)]], [[Q(0), Q(1)]]
q1_2 = bp_dx(qA); hq_2 = bp_sub(qA, bp_scale(bp_mul(omx2, q1_2), Q(2)))
q2_2 = bp_mul(qA, qA); q4_2 = bp_mul(q2_2, q2_2)
Xn2 = bp_add(bp_mul(xp2, bp_mul(hq_2, hq_2)), bp_mul(omx2, q4_2))
Ynr2 = bp_sub(bp_add(bp_mul(qA, hq_2), bp_scale(bp_mul(xp2, bp_sub(bp_mul(qA, bp_dx(hq_2)), bp_mul(hq_2, q1_2))), Q(2))), q4_2)
Yn2 = bp_mul(omx2, Ynr2); Un2 = bp_add(Yn2, bp_scale(Xn2, Q(2)))
Zn2 = bp_scale(bp_sub(bp_mul(qA, bp_dx(Un2)), bp_scale(bp_mul(q1_2, Un2), Q(2))), Q(2))
Jn2 = bp_mul(omx2, Zn2)
Udd2 = bp_sub(bp_add(bp_mul(qA, Jn2), bp_scale(bp_mul(xp2, bp_sub(bp_mul(qA, bp_dx(Jn2)), bp_scale(bp_mul(q1_2, Jn2), Q(3)))), Q(2))),
              bp_mul(xp2, bp_mul(hq_2, Zn2)))
fn2 = bp_sub(q2_2, bp_scale(bp_mul(a_p, Un2), Q(2))); Fn2 = bp_sub(fn2, bp_scale(bp_mul(b_p, Xn2), Q(2)))
Nnr2 = bp_add(bp_scale(bp_mul(Ynr2, Fn2), Q(-2)), bp_scale(bp_mul(a_p, Udd2), Q(2)))
rn2 = bp_add(bp_sub(bp_scale(bp_mul(q2_2, Xn2), Q(3)), bp_scale(bp_mul(b_p, bp_mul(Xn2, Xn2)), Q(3))),
             bp_mul(a_p, bp_sub(bp_scale(bp_mul(Yn2, Un2), Q(3)), bp_scale(bp_mul(xp2, bp_mul(omx2, bp_mul(hq_2, Zn2))), Q(6)))))
dec2 = bp_sub(bp_scale(rn2, Q(2)), bp_mul(omx2, Nnr2))
assert all(c == 0 for c in Fn2[0]) and all(c == 0 for c in Nnr2[0]) and all(c == 0 for c in Nnr2[1])
assert min(bp_bern_min(qA, Q(0), Amax, Q(i,2), Q(i+1,2)) for i in range(2)) > 0
assert min(bp_bern_min(fn2, Q(0), Amax, Q(i,2), Q(i+1,2)) for i in range(2)) > 0
assert min(bp_bern_min(Fn2[1:], Q(0), Amax, Q(i,4), Q(i+1,4)) for i in range(4)) > 0
assert min(bp_bern_min(rn2, Q(0), Amax, Q(i,2), Q(i+1,2)) for i in range(2)) > 0
dec2_min = min(bp_bern_min(dec2, Q(0), Amax, Q(i,2), Q(i+1,2)) for i in range(2))
assert dec2_min > 0
stk = [(Q(0), Amax, Q(0), Q(1), 0)]; nboxes = 0
while stk:
    a0, a1, x0, x1, dp = stk.pop()
    if bp_bern_min(Nnr2[2:], a0, a1, x0, x1) > 0: nboxes += 1
    else:
        assert dp < 12
        if dp % 3 == 2: am = (a0+a1)/2; stk += [(a0,am,x0,x1,dp+1),(am,a1,x0,x1,dp+1)]
        else: xm = (x0+x1)/2; stk += [(a0,a1,x0,xm,dp+1),(a0,a1,xm,x1,dp+1)]
sec_end = -3 * (1 - Q(11,5)*Amax + Q(57,4)*Amax**2)
assert sec_end == Q(-46280499, 16000000) < 0
A_s = Q(1, 1000); b_s = Q(1,2)*(1 + Q(11,5)*A_s - Q(57,4)*A_s**2)
q_s = [(Q(1) if j==0 else Q(0)) + A_s*P0[j] + (A_s**2)*P1[j] for j in range(5)]
d_s = closed_1d_polys(q_s, Q(1), -A_s, b_s)
q1_s = p_deriv(q_s); Gn_s = p_scale(p_mul([Q(1), Q(-1)], p_sub(p_mul(q_s, p_deriv(d_s['Yn'])), p_scale(p_mul(q1_s, d_s['Yn']), Q(2)))), Q(2))
Y2n_s = p_mul([Q(1), Q(-1)], p_add(p_mul(q_s, Gn_s), p_scale(p_mul(xp, p_sub(p_mul(q_s, p_deriv(Gn_s)), p_scale(p_mul(q1_s, Gn_s), Q(3)))), Q(2))))
mY = mY1 = mY2 = 0.0
for k in range(201):
    T = Q(k, 200); x = T*T; qv = float(p_eval(q_s, x))
    mY = max(mY, abs(float(p_eval(d_s['Yn'], x))/qv**2))
    mY1 = max(mY1, abs(float(T)*float(p_eval(Gn_s, x))/qv**3))
    mY2 = max(mY2, abs(float(p_eval(Y2n_s, x))/qv**4))
print(f"[3b] A03i 2D Bernstein PASS (DEC 2 boxes min={float(dec2_min):.3f}, N {nboxes} boxes, SEC(x=1)<={float(sec_end):.4f})")
print(f"     A03i at A=1e-3 (rho={float(b_s/A_s):.1f}): D1_a={sqrt(float(A_s))*mY1/mY:.4f}, D2_a={float(A_s)*mY2/mY:.5f} | D1_b={sqrt(float(b_s))*mY1/mY:.4f}, D2_b={float(b_s)*mY2/mY:.4f}")

K0c, C0c = Q(3,5), Q(4,5)
X_cc = [[K0c, C0c - K0c]]; Y_cc = [[C0c - K0c, K0c - C0c]]; U_cc = bp_add(Y_cc, bp_scale(X_cc, Q(2)))
a_cc = [[Q(0)], [Q(1)]]
M0_cc = [[Q(2,5)], [4*K0c + 8*C0c]]; M1_cc = [[Q(6,5)], [-4*C0c]]
Nred_cc = bp_add(bp_mul(omx2, M0_cc), bp_mul(xp2, M1_cc))
N_cc = bp_mul(Y_cc, Nred_cc)
HUd_cc = [[Q(0), 2*C0c*(C0c-K0c), -2*C0c*(C0c-K0c)]]
rho_cc = bp_add(bp_scale(bp_sub(X_cc, bp_mul(X_cc, X_cc)), Q(3)),
                bp_mul(a_cc, bp_sub(bp_scale(bp_mul(Y_cc, U_cc), Q(3)), bp_scale(HUd_cc, Q(6)))))
dec_cc = bp_sub(bp_scale(rho_cc, Q(2)), N_cc)
assert bp_bern_min(Nred_cc, Q(0), Q(1,3), Q(0), Q(1)) > 0
assert bp_bern_min(rho_cc, Q(0), Q(1,3), Q(0), Q(1)) > 0
assert bp_bern_min(dec_cc, Q(0), Q(1,3), Q(0), Q(1)) > 0
print(f"[3c] Closed-cosh WEC+DEC (K0=3/5, C0=4/5, L=pi*sqrt(3)/2) CERTIFIED on alpha/beta in [0, 1/3] (incl. alpha=0, beta>0)")

# === 4. OPEN FRW VACUUM BOUNCE (THEOREM 6 / A04) ODE DIAGNOSTICS ===
for r_op in (0.1, 1.0, 5.0):
    h = p = q_v = l_v = 0.0; dt = 5e-4; nst = int(12.0 / dt)
    maxY = maxY1 = maxY2 = maxLerr = 0.0; minF = 1e9; minY = 1e9
    for _ in range(nst + 1):
        Us = exp(-2*l_v); Ds = h*h - Us; Es = p + Us
        Fode = -(1.0 + 2.0*r_op*Ds)*Es - 3.0*h*q_v - 6.0*p*p - 2.0*p*Us + 2.0*h*h*Us + 2.0*Us*Us
        Lode = Ds + r_op*Ds*Ds + Us*Us + 2.0*Us*h*h + 6.0*h*h*p + 2.0*h*q_v - p*p
        maxLerr = max(maxLerr, abs(Lode - r_op))
        Y = Es; Y1 = q_v - 2.0*h*Us; Y2 = Fode - 2.0*p*Us + 4.0*h*h*Us
        Fv = 1.0 + 2.0*(Es + 2.0*Ds) + 2.0*r_op*Ds
        maxY = max(maxY, abs(Y)); maxY1 = max(maxY1, abs(Y1)); maxY2 = max(maxY2, abs(Y2))
        minF = min(minF, Fv); minY = min(minY, Y)
        def rhs(s):
            hh, pp, qq, ll = s; U = exp(-2*ll); D = hh*hh - U; E = pp + U
            return (pp, qq, -(1+2*r_op*D)*E - 3*hh*qq - 6*pp*pp - 2*pp*U + 2*hh*hh*U + 2*U*U, hh)
        k1 = rhs((h,p,q_v,l_v))
        k2 = rhs((h+.5*dt*k1[0], p+.5*dt*k1[1], q_v+.5*dt*k1[2], l_v+.5*dt*k1[3]))
        k3 = rhs((h+.5*dt*k2[0], p+.5*dt*k2[1], q_v+.5*dt*k2[2], l_v+.5*dt*k2[3]))
        k4 = rhs((h+dt*k3[0], p+dt*k3[1], q_v+dt*k3[2], l_v+dt*k3[3]))
        h += dt*(k1[0]+2*k2[0]+2*k3[0]+k4[0])/6; p += dt*(k1[1]+2*k2[1]+2*k3[1]+k4[1])/6
        q_v += dt*(k1[2]+2*k2[2]+2*k3[2]+k4[2])/6; l_v += dt*(k1[3]+2*k2[3]+2*k3[3]+k4[3])/6
    print(f"[4] A04 r_op={r_op:3.1f}: L_err={maxLerr:.1e}, maxY={maxY:.4f}>Y(0)=1, minY={minY:.4f}<0, D1={maxY1/maxY:.4f}, D2={maxY2/maxY:.4f} (vs 2r+1={2*r_op+1:.1f}), minF={minF:.3f}")
```

**Exact observed output (exit code `0`):**

```text
[1] Dictionary/Casimir OK | closed(12,0,1) R(0)*l_P^2*n = 113.1314 (n*l_P^2*R invariant)
[2] A08a.8 OK | cons=0, F_inf=-241/320, D2(0)=1.2138885, 2P(1)=4.486>4, V''_end=1.6980h^2>0
[3a] Table 5 (10/10 endpoints, 8-subdiv Bernstein F>=1/500, rho>=1.9, DEC>=3, N>0): PASS
     C_r_max*sigma_0^2 in [0.00080, 0.00285], ratio to b_* in [0.36%, 0.85%]
[3b] A03i 2D Bernstein PASS (DEC 2 boxes min=2.169, N 10 boxes, SEC(x=1)<=-2.8925)
     A03i at A=1e-3 (rho=501.1): D1_a=0.0954, D2_a=0.01227 | D1_b=2.1355, D2_b=6.1507
[3c] Closed-cosh WEC+DEC (K0=3/5, C0=4/5, L=pi*sqrt(3)/2) CERTIFIED on alpha/beta in [0, 1/3] (incl. alpha=0, beta>0)
[4] A04 r_op=0.1: L_err=3.8e-15, maxY=1.3207>Y(0)=1, minY=-0.0514<0, D1=0.7589, D2=1.6380 (vs 2r+1=1.2), minF=-1.200
[4] A04 r_op=1.0: L_err=6.2e-14, maxY=1.7365>Y(0)=1, minY=-0.0809<0, D1=1.1323, D2=3.4867 (vs 2r+1=3.0), minF=-3.000
[4] A04 r_op=5.0: L_err=2.7e-12, maxY=3.1670>Y(0)=1, minY=-0.6922<0, D1=2.6507, D2=12.7996 (vs 2r+1=11.0), minF=-11.000
```
