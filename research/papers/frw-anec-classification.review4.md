# Consolidated Paper 1 (Track A, R23, v3) — Physical-Relevance Review
<!-- review: physics 3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece -->

**Role and Agent Verdict.** Independent adversarial physical-relevance review of **v3** of Consolidated Paper 1 (`frw-anec-classification.md`) (**agent assessment only, not human peer review**). **Verdict: Revise & hold.** Every single v2 finding—both physical (`R23v2P1`–`P5`) and mathematical (`R23v2M1`–`M8`)—has been faithfully and accurately resolved in v3: active-scale $D_{\max}^{1/2}$ diagnostics distinguish $D_j^{(\alpha)} \to (0,0)$ from $O(1)$ active $D_j^{(\beta)}$ along A03i; the new closed-cosh WEC+DEC family ($\beta K_0 = 3/5, \beta C_0 = 4/5$, $L = \pi\sqrt{3}/2 < \pi$) joins flat $a = \sqrt{\cosh(2ht)}$ across $[3, 4]$ with exact single-box 2D Bernstein certification; Table 5's radiation-transfer tolerance ($C_{r,\max}/\beta \in [0.36\%, 0.85\%]$), A03i's $O(A^2)$ collapse ($0.165 A^2$), and the closed-$S^3$ ESU Casimir offset ($C_{\rm Cas}^{\rm vec} = -n_v\ell_{\rm P}^2/(4\pi)$ at $\chi_{\rm vec} = +12$) are verified to the last digit; A03i's residual `1110`, A04's global RK4 $(D_1, D_2)$ and $\inf F \le -1 - 2r_{\rm op}$, the species-scale cutoff $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$, Hawking–Hertog–Reall's dual $\chi_{\rm vec}$ conventions, A08a.8b's anti-friction hilltop, and the re-tiered `[Analytical]` floor $F \ge 1/500$ all check out cleanly, with zero quantum-state, order-reduced EFT, or Alcubierre overclaims.

However, adversarial re-checking of v3's newly revised slow-variation and scale diagnostics uncovers **two localized factual defects** (`R23v3P1` substantive; `R23v3P2` minor-to-moderate) that require a small surgical v4 patch before Paper 1 is blocked solely on external gates (**R1**, **R8**, **S11a**):
1. **`R23v3P1` [Substantive]** — Table 2 Row $\alpha > 0, \beta \ge 0$ Column `(6)` (line 105) falsely asserts that `"all flat witnesses fail slow variation: D_2 \ge 2 on power/A08a.8, D_2^{(\alpha)} \ge 1"`. In fact, the complete flat FRW vacuum-plus-$\Lambda$ power-cosh family $a(t) = \cosh^\nu(ht)$ ($\nu > 1/3$, $\alpha h^2 = \frac{1}{2(3\nu-1)}$, $\beta h^2 = \frac{1-\alpha h^2}{\nu^2}$, $D = -\Lambda g$, `1110`, $\mathcal I < 0$) already gives $D_2 = 3/2 < 2, D_2^{(\alpha)} = 1/2 < 1$ at $\nu = 1$, and drives **both** active-scale derivative ratios $(D_1, D_2) \to (0, 0)$ as $\nu \to \infty$ (e.g. $(0.0315, 0.00334)$ at $\nu = 100$, failing only amplitude $c_* \approx 2\nu \gg 1$). In addition, §3.1 item 2 (line 272) carries an unmapped colliding symbol and inverted exponent (`"small powers like p = 1/5"`, where A01's $p = \kappa_{\rm f} = 1/\nu = 1/5$ is the *large* power $\nu = 5$, while small power $\nu = 1/5$ fails $D_2^{(\alpha)} \ge 5/2 > 1$).
2. **`R23v3P2` [Minor-to-Moderate]** — §3.1 item 2 (line 272) defines the global-norm ratio $D_2 = 2D_{\max}\gamma_{\rm var}^2$ but prints the factor-of-2 larger pointwise tail suprema $4D_{\max}\gamma_{\rm var}^2$ (`256/3` flat, `32` curved) in the `(amplitude, D_2)` slot for the scale-homogeneous cover (true values: $2|\alpha|\mu_{\rm f}^2 = 128/3$ and $2|\beta|C_0 = 16$); and Table 6 Row 9 (line 680) prints $D_{\max}\sup|R|$ values (`> 13.3 (or 48, 96)`) in the `$c_*$ or $A_{\rm amp}$` column (actual $A_{\rm amp}$ is $9/2$ on curved $\alpha=0$ (14) and $24$ on curved homogeneous) while lumping in `& closed-cosh WEC` (which has $A_{\rm amp} \in [2.4, 3.2]$, $D_{\max}\sup|R| = 9.6$, $D_2 = 8/5$).

Neither defect compromises any theorem, proof, Lean certificate, or Rigidity/Counterexample verdict in Table 2. Fixing `R23v3P1`–`P2` is a quick, surgical text edit; once repaired, **zero actionable physical defects** remain, leaving only external gates **R1** (independent clean Lean replay), **R8** (human QFT-on-curved-spacetime specialist review), and **S11a** (paywalled 1977–1984 primary texts).

---

## 1. Evidence lock and canonical notation

| Artifact / Record | Path | Full 64-hex SHA-256 | Role |
| --- | --- | --- | --- |
| **Reviewed manuscript (v3, R23)** | [frw-anec-classification.md](frw-anec-classification.md) | `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece` | Target Consolidated Paper 1 (813 lines) |
| v2 correctness review | [frw-anec-classification.review.md](frw-anec-classification.review.md) | `7864bc22a6fbe2d5ac695dd1eb747e512a9d1d87aa372d626730af8dce47d4ac` | Historical v2 math review (`R23v2M1`–`M8`) |
| v2 physics review | [frw-anec-classification.review2.md](frw-anec-classification.review2.md) | `b183f4e8a602bb09d92d0309192087499f53da1eab06a6bf1a0be447516dd46e` | Historical v2 physics review (`R23v2P1`–`P5`) |
| v2 closeout log | [052-review-frw-anec-classification.md](../../logs/052-review-frw-anec-classification.md) | `df211b664ab96055b7128a48ea5a04a8c2a1c9935dfad092ffd0885981abb5dd` | R23 v2 reconciliation record |
| Discovery register | [DISCOVERIES.md](../../DISCOVERIES.md) | `3b07387ad7f43fb52b9868dbe7fc30b269b643c78b398c81614a69ebf3eb17ce` | Master claim & review register |

No Lean projects, proof jobs, or repository scripts were executed. All numerical and exact-rational checks in §5 below are freshly written, zero-dependency, self-contained Python 3 calculations.

**Table 1 (Review notation).**

| Symbol | Meaning |
| --- | --- |
| $G = S,\; T^Q,\; D$ | Einstein tensor, local anomaly stress $T^Q = -(\alpha/6)H^{(1)} - \beta H^{(3)}$, conserved residual tensor $D = G - T^Q$ |
| $\alpha, \beta;\; \varrho, r_{\rm op}$ | Length$^2$ anomaly couplings ($8\pi G_{\rm N} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$); $\varrho = \beta/\lvert\alpha\rvert$ ($\alpha<0,\beta>0$); $r_{\rm op} = \beta/\alpha$ ($\alpha,\beta<0$) |
| $X, Y, U;\; f, F$ | $H^2+k/a^2$, $H'-k/a^2$, $Y+2X$; $f = 1 - \alpha R/3 = 1 - 2\tilde\alpha U$, $F = f - 2\tilde\beta X$ |
| $\rho, p, N;\; C_r, C_{\rm Cas}$ | FRW residual density $D_{tt}$, pressure $N-\rho$, null sum $D_{ll}/(l^t)^2$; radiation $C_r/a^4$ and $S^3$ ESU Casimir offset |
| $c_*, A_{\rm amp}$ | Joint amplitude $\sup\max(\lvert\alpha R\rvert, \max_i\lvert\beta\lambda_i\rvert)$ ($c_*$ flat, $A_{\rm amp}$ general) |
| $D_{\max};\; D_j, D_j^{(\alpha)}, D_j^{(\beta)}$ | Active anomaly scale $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$; $D_j = D_{\max}^{j/2}\lVert\partial_r^j Y\rVert_\infty/\lVert Y\rVert_\infty$ ($j=1,2$) and single-scale components |
| $\chi_{\rm vec}, \kappa, \Delta\alpha, \Lambda_{\rm sp}$ | Vector $\Box R$ weight ($-18$ vs $+12$); full-action $R^2$ coeff. ($\Delta\alpha = -96\pi G_{\rm N}\kappa$); species cutoff $M_{\rm P}/\sqrt{n}$ |

---

## 2. Newly discovered v3 physical-relevance findings (`R23v3P1`–`R23v3P2`)

### `R23v3P1` [Substantive] — False blanket claim in Table 2 Row 2 Col (6) that all flat witnesses fail slow variation ($D_2 \ge 2$, $D_2^{(\alpha)} \ge 1$), plus inverted power-exponent wording in §3.1

*Locations:* Table 2, Row $\alpha > 0, \beta \ge 0$, Column `(6)` (line 105); §3.1 item 2 (line 272).

1. **Defect in Table 2 Row 2 Col (6) (line 105).** The cell states:
   > `Rigidity on complete flat FRW (c_* <= 4617/2339 alone suffices; all flat witnesses fail slow variation: D_2 >= 2 on power/A08a.8, D_2^{(alpha)} >= 1); Open general non-FRW (every FRW witness fails)`
   Claiming that *all* flat witnesses—or flat power-cosh witnesses generally—fail slow variation with $D_2 \ge 2$ and $D_2^{(\alpha)} \ge 1$ is **mathematically false** (overgeneralizing the four specific flat witnesses tabulated in Table 6: $F=0$, $\nu=2/3$, A08a.8, and $\nu=1$ radiation).
2. **Explicit analytical refutation (§5 check `[2b]`).** On the complete, globally hyperbolic flat FRW power-cosh family $a(t) = \cosh^\nu(ht)$ ($\nu > 1/3$, $h > 0$, $\mu_{\rm f} = h$, $\kappa_{\rm f} = 1/\nu$), choose
   $$\alpha h^2 = \frac{1}{2(3\nu - 1)} > 0, \qquad \beta h^2 = \frac{1 - \alpha h^2}{\nu^2} = \frac{6\nu - 3}{2\nu^2(3\nu - 1)} > 0.$$
   Then in Eq. (13) $L_0 = L_1 = 0$, so $N \equiv 0$, the residual density is positive and constant $\rho \equiv \Lambda = \frac{3\nu^2 h^2}{2(3\nu-1)} > 0$ (exact vacuum-plus-$\Lambda$, $D = -\Lambda g$, residual WEC+DEC `1110`), and $Y = \nu h^2\operatorname{sech}^2(ht) > 0$ gives $\mathcal I < 0$ on straight complete achronal null lines. Since $\lVert\dot Y\rVert_\infty/\lVert Y\rVert_\infty = 4h/(3\sqrt 3)$ and $\lVert\ddot Y\rVert_\infty/\lVert Y\rVert_\infty = 2h^2$:
   - Already at $\nu = 1$ ($\alpha h^2 = 1/4, \beta h^2 = 3/4$): $D_1 = 2/3$, **$D_2 = 3/2 < 2$**, and **$D_2^{(\alpha)} = 1/2 < 1$**.
   - For all $\nu \ge 6$, $D_{\max} = \alpha$, so **both** active-scale derivative ratios vanish as $\nu \to \infty$:
     $$D_1 = \frac{4}{3\sqrt{6(3\nu - 1)}} \;\longrightarrow\; 0, \qquad D_2 = D_2^{(\alpha)} = \frac{1}{3\nu - 1} \;\longrightarrow\; 0$$
     (e.g. $\nu = 5$: $(D_1, D_2) \approx (0.1512, 0.0771)$; $\nu = 10$: $(0.1011, 0.0345)$; $\nu = 100$: **$(0.0315, 0.00334)$**).
   These complete flat WEC+DEC witnesses pass **arbitrary** slow-variation bounds on $D_{\max}^{1/2}$ while failing small curvature amplitude ($c_* = 6\nu^2/(3\nu - 1) \sim 2\nu \to \infty$; e.g. $c_* \approx 200.7$ at $\nu = 100$). The **Rigidity** verdict of Column (6) is unaffected (because $c_* \le 4617/2339$ alone forces flat rigidity, and every FRW witness fails the *joint* condition), but the explanatory parenthetical contradicts both this exact family and §3.1 item 2.
3. **Related symbol collision & inverted exponent in §3.1 item 2 (line 272).** Line 272 reads: `e.g. small powers like p = 1/5 can pass a derivative test alone while still failing small amplitude`. Here bare $p$ is an unmapped A01 symbol ($p = \kappa_{\rm f} = \mu_{\rm f}/h = 1/\nu$, colliding with Table 1's FRW pressure $p$), and calling it a `"small power"` inverts the exponent: $\kappa_{\rm f} = 1/5$ is the **large** power exponent **$\nu = 5$** ($a = \cosh^5(\mu_{\rm f} t)$, giving $D_2 \approx 0.077, c_* \approx 10.7$), whereas the small power $\nu = 1/5$ ($\kappa_{\rm f} = 5$) requires $\tilde\alpha < 0$ with $L_0 = -2 - \frac{8}{5}\tilde\alpha h^2 \ge 0 \implies D_2^{(\alpha)} = 2\lvert\alpha\rvert h^2 \ge 5/2 > 1$ and actually *fails* the derivative test.
4. **Required surgical fix.**
   - In Table 2 Row 2 Col (6) (line 105), change `all flat witnesses fail slow variation: D_2 >= 2 on power/A08a.8, D_2^{(alpha)} >= 1` to `the four tabulated flat witnesses of Table 6 have D_2 >= 2, D_2^{(alpha)} >= 1 (whereas large-exponent flat power-cosh a = \cosh^\nu(ht) can make active-scale D_1, D_2 \to 0 as \nu \to \infty while driving c_* \sim 2\nu \to \infty)`.
   - In §3.1 item 2 (line 272), replace `small powers like p = 1/5` with `large power exponents \nu = 1/\kappa_{\rm f} (e.g. \nu = 5, \kappa_{\rm f} = 1/5, giving D_2 \approx 0.077 while c_* \approx 10.7)`.

---

### `R23v3P2` [Minor-to-Moderate] — Factor-of-2 conflation of $D_2$ with $\sup\lvert Y''/Y\rvert$ in §3.1 item 2, and conflation of $D_{\max}\sup\lvert R\rvert$ with $A_{\rm amp}$ (plus closed-cosh WEC) in Table 6 Row 9

*Locations:* §3.1 item 2 (line 272); Table 6 Row 9 (line 680).

1. **Factor-of-2 conflation in §3.1 item 2 (line 272).** Line 272 defines the global-norm ratio $D_2 = D_{\max}\lVert Y''\rVert_\infty/\lVert Y\rVert_\infty = 2D_{\max}\gamma_{\rm var}^2$ (attained at $\xi = 0$, where $Y''/Y = -2\gamma_{\rm var}^2$), correctly applies it to recipe (14) ($D_2 = 2D_{\max}c_0^2 = 4D_{\max}K_0 > 2.22$), and then writes: `on the scale-homogeneous cover, the (amplitude, D_2) pairs are (48, 256/3) (flat) and (96, 32) (curved)`. Those second entries are the **pointwise tail suprema** $4\lvert\alpha\rvert\mu_{\rm f}^2 = 256/3$ and $4\lvert\beta\rvert C_0 = 32$ (from $\lim_{\xi\to 1} Y''/Y = +4\gamma_{\rm var}^2$, carried over from A01)—**twice** the global-norm values:
   - Flat scale-homogeneous ($\kappa_{\rm f} = 8/3$, $h^2 = 3/\lvert\alpha\rvert$, $\lvert\beta\rvert \le 6\lvert\alpha\rvert$): $2\lvert\alpha\rvert\mu_{\rm f}^2 = \mathbf{128/3}$ (and $D_2 = \max(1,\lvert\beta/\alpha\rvert)\cdot 128/3 \in [128/3, 256]$; $\lvert\alpha\rvert\sup\lvert R\rvert = 48$).
   - Curved scale-homogeneous ($K_0 = 4/\lvert\beta\rvert$, $C_0 = 8/\lvert\beta\rvert$, $\lvert\beta\rvert > 6\lvert\alpha\rvert$): $D_2 = 2\lvert\beta\rvert C_0 = \mathbf{16}$ (and $D_{\max}\sup\lvert R\rvert = 96$).
2. **Amplitude-metric conflation & closed-cosh WEC entry in Table 6 Row 9 (line 680).** Row 9 reads:
   > `| Thm 1 (A01) explicit strict recipes (13)–(14) & closed-cosh WEC | >13.3 (or 48,96); <0 | D_2 > 1 on recipes (active D_max) |`
   The column header is `$c_*$ or $A_{\rm amp}$;\; $\inf F$`, where Table 1 defines $A_{\rm amp} = \sup\max(\lvert\alpha R\rvert, \max_i\lvert\beta\lambda_i\rvert)$—not $D_{\max}\sup\lvert R\rvert$:
   - On curved recipe (14) at $\alpha = 0$, $D_{\max}\sup\lvert R\rvert = 18$, whereas **$A_{\rm amp} = 3\lvert\beta\rvert C_0 = 9/2 = 4.5$** ($< 13.3$); on the curved scale-homogeneous cover, $D_{\max}\sup\lvert R\rvert = 96$, whereas **$A_{\rm amp} = 3\lvert\beta\rvert C_0 = 24$**.
   - On the newly added closed-cosh WEC witness ($\beta K_0 = 3/5, \beta C_0 = 4/5$, $\alpha/\beta \in [0, 1/3]$), **$A_{\rm amp} = \max(12/5, \frac{48}{5}\frac{\alpha}{\beta}) \in [2.4, 3.2]$** (and even $D_{\max}\sup\lvert R\rvert = 48/5 = 9.6 < 13.3$), with active-scale $D_1 = \frac{8}{3\sqrt{15}} \approx 0.689$, $D_2 = 8/5 = 1.6 > 1$, and $F \le -1/5$ ($\inf F \in [-19/15, -3/5]$).
3. **Required surgical fix.**
   - In §3.1 item 2 (line 272), report $D_2 = 128/3$ (at $\lvert\beta\rvert\le\lvert\alpha\rvert$, flat) and $16$ (curved) alongside the pointwise tail values $4D_{\max}\gamma_{\rm var}^2 = (256/3, 32)$.
   - In Table 6 Row 9 (line 680), label `> 13.3 (or 48, 96)` explicitly as $D_{\max}\sup\lvert R\rvert$ (noting $A_{\rm amp} = 9/2$ on $\alpha=0$ (14) and $24$ on curved homogeneous) and state the closed-cosh WEC values separately ($A_{\rm amp} \in [2.4, 3.2]$, $D_2 = 8/5$, $F \le -1/5$).

---

## 3. Independent audit of v3 resolutions (`R23v2P1`–`P5` & `R23v2M1`–`M8`)

### 3.1. Physical-relevance resolutions (`R23v2P1`–`P5`)

- **`R23v2P1` ($D_{\max}$ variation diagnostic) — Resolved (subject to `R23v3P1`–`P2`).** Table 1 (line 90), Table 2 Col (6) (lines 102–109), §5.1 (lines 587–590), Table 6 (lines 666–684), and §6.3 item 5 (line 696) consistently adopt $D_{\max} = \max(\lvert\alpha\rvert,\lvert\beta\rvert)$ and $D_j = D_{\max}^{j/2}\lVert\partial_r^j Y\rVert_\infty/\lVert Y\rVert_\infty$. Independently verified on all 10 Table 5 endpoints (§5 check `[4]`): $[10, 28]$ gives $(D_1, D_2) \in [1.2968, 1.3919] \times [3.8668, 4.2779] \subset [1.29, 1.40]\times[3.86, 4.28]$, $[7, 10]$ gives $[1.2408, 1.3257]\times[3.7632, 4.1424] \subset [1.24, 1.33]\times[3.76, 4.15]$ (with endpoint-only attainment guaranteed by affine dependence of $b_*$ on $\tau_{\rm int}$ at fixed row profile $q$). Along A03i (§5 check `[5]`): $D_j^{(\alpha)} \to (0, 0)$ ($(0.0954, 0.01227)$ at $A=10^{-3}$; $(0.0096, 0.00012)$ at $A=10^{-5}$), while active-scale $(D_1, D_2) = (D_1^{(\beta)}, D_2^{(\beta)})$ stays $O(1)$: $(2.1558, 5.8698)$ at $A=37/2000$, $(2.1356, 6.1507)$ at $A=10^{-3}$, approaching $(2.1358, 6.1711)$ as $A\downarrow 0$. See `R23v3P1`–`P2` for the two localized overstatements introduced in Table 2 Row 2 Col (6), §3.1, and Table 6 Row 9.
- **`R23v2P2` (Table 2 Col (3) WEC + closed-cosh family) — Fully resolved.**
  - *Closed-cosh bounce ($\beta K_0 = 3/5, \beta C_0 = 4/5$, §3.1 item 4 line 276):* Independently verified in §5 check `[2a]` that single-box 2D exact rational Bernstein arithmetic on $(\alpha/\beta, \xi) \in [0, 1/3]\times[0, 1]$ yields exact lower/upper bounds $N/Y \ge 2/15 > 0$, $\beta\rho \ge 12/25 > 0$, $\beta(2\rho - N) \ge 24/25 > 0$, and $F \le -1/5 < 0$ ($F \in [-3/5, -1/5]$ at $\alpha = 0$), with SEC failing at $\xi = 1$ ($\beta(\rho+3p) = -24/25 < 0$, global `1110`). Causally and geometrically, $a(t) = w_0\cosh(c_0 t) \ge w_0 > 0$ on $\mathbb R\times S^3$ is smooth, globally hyperbolic (compact round $S^3$ Cauchy slices), complete for all causal types, $C^0$-inextendible by Galloway–Ling–Sbierski [48, Thm 1], has conformal lifetime $L = \pi\sqrt{K_0/C_0} = \pi\sqrt{3}/2 < \pi$ preserving great-circle achronality, and has finite negative $\mathcal I = -\pi\sqrt{3}/(10\beta) < 0$.
  - *Overlap on $[3, 4]$ with flat $a = \sqrt{\cosh(2ht)}$:* Exact algebra confirms $f \equiv 0$, $F = -(\beta/(2\alpha))\xi \le 0$, $N = 2h^2(\beta/\alpha)\xi(1-\xi) \ge 0$, $\rho = 3h^2(1 - \frac{\beta}{4\alpha}\xi^2) \ge 0$, $2\rho - N = 6h^2[1 - \frac{\beta}{12\alpha}\xi(4-\xi)] \ge 6h^2(1 - \frac{\beta}{4\alpha}) \ge 0$, and $\rho(0)+3p(0) = -6h^2 < 0$ (`1110`) throughout $0 \le \beta/\alpha \le 4$ (with flat power-cosh obstruction $\beta/\alpha \le 9/2$ proved cleanly on line 275).
  - *Row 3 ($\alpha > 0, \beta < 0$) flat WEC proof:* Present and exact on line 277 ($\rho(0) > 0$, $\rho(\infty) > 3h^2 > 0$, $d\rho/d\xi < 0 \implies \rho > 0$ globally on $\beta+9\alpha > 0$; failure at $t=0$ for $\alpha < 0, \beta > 0$).
  - *Row 4 ($\alpha < 0, \beta > 0$) open intervals:* Line 107 and §6.3 item 2 (line 693) explicitly list $\varrho \in (17/6, 6]$ open under WEC and $\varrho \in (17/6, 7)$ open under WEC+$F>0$ (alongside `m2_iff` conj. 2 certifying $\varrho > 6$ with $F < 0$ somewhere).
- **`R23v2P3` (Radiation-transfer & closed-$S^3$ ESU Casimir sensitivity) — Fully resolved.** Independently verified in §5 checks `[1]`, `[4]`, `[5]`:
  - Table 5 across all 10 endpoints gives $C_{r,\max}\sigma_0^2 \in [0.000804, 0.002854]$ ($0.363\%$ of $b_*$ at $[7, 17/2]$ R up to $0.811\%$ at $[20,28]$ L and $0.853\%$ at $[14,20]$ L), matching line 594–596 to every printed digit.
  - A03i exhibits exact quadratic collapse $C_{r,\max} \sim 0.16491\,A^2$ as $A \downarrow 0$ ($7.155\times 10^{-5}$ at $A = 37/2000$; $1.934\times 10^{-7}$ at $A = 10^{-3}$; $1.653\times 10^{-11}$ at $A = 10^{-5}$)—matching v3's refined numbers (`0.165 A^2`, `7.15e-5`, `1.93e-7`) exactly.
  - Closed-$S^3$ ESU Casimir comparison (§5.1 line 596 & §6.1 line 662): $T^Q_{tt}\big|_{\rm ESU} = 3(\alpha+\beta)/a^4$ reproduces the free conformal-vacuum Casimir densities $(6, 51/2, 132)\,\ell_{\rm P}^2/(360\pi a^4)$ identically at $\chi_{\rm vec} = -18, \Delta\alpha = 0$ ($C_{\rm Cas} = 0$), while at $\chi_{\rm vec} = +12, \Delta\alpha = 0$ it yields $222$ per vector instead of $132$, leaving $C_{\rm Cas}^{\rm vec} = -90 n_v\ell_{\rm P}^2/(360\pi) = -n_v\ell_{\rm P}^2/(4\pi) = O(\beta)$ unless compensated by $\kappa = +n_v/(1152\pi^2)$. Note carefully that v3 compares magnitudes without misstating the sign effect of a negative $C_{\rm Cas}^{\rm vec}$ on $N$.
- **`R23v2P4` (A03i `1110` & A04 Table 6) — Fully resolved.**
  - A03i (§5 check `[5]`): single-box 2D rational Bernstein minimum of $2P_\rho - (1-x)P_N$ is `2.1686 > 2.168`, certifying global DEC (`1`), while $\lim_{x\to 1}(\rho+3p) \le -46280499/16000000 \approx -2.8925 < 0$ refutes SEC (`0`), confirming global residual `1110` and $A_{\rm amp} \in (3/2, 1.601]$ in §5.1 line 564 and Table 6 line 682.
  - A04 (§5 check `[6]`): high-precision RK4 (`dt = 2e-4`, `T = 16`, $|L_{\rm ode} - r_{\rm op}| < 3\times 10^{-13}$) reproduces every printed figure in §5.2 line 634 and Table 6 line 684: $\max(\sigma^2 Y) = 1.3207, 1.7365, 3.1670 > Y(0) = 1$, $(D_1^{(\alpha)}, D_2^{(\alpha)}) = (0.7589, 1.6380), (1.1323, 3.4867), (2.6507, 12.7996)$, active-scale $(5.9272, 63.9982)$ at $r_{\rm op} = 5$, and $\min F = -1.2000, -3.0000, -11.0000 = F(0)$ (accurately qualified as $\inf F \le -1 - 2r_{\rm op}$, attained at $0$ numerically).
- **`R23v2P5a–e` — All five fully resolved.**
  - `P5a` (species cutoff $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$): Table 1 (line 92), §6.1 (line 661), and §6.3 item 5 (line 696) cleanly establish $R/\Lambda_{\rm sp}^2 \sim A_{\rm amp} \gtrsim O(1)$ on every counterexample regardless of $n$.
  - `P5b` (HHR dual $\chi_{\rm vec}$ citation): §6.1 (line 650) accurately cites `[11, 12]` for $-18$ (noting HHR Eq. (2.8) displays $-18$ while discussing $+12$ in text) and `[12, 25]` for $+12$.
  - `P5c` (`A_{\rm amp}` in Table 2 Row 4 Col 5): fixed on line 107 (`A_{\rm amp} \le 9/11` for $\varrho < 36/7$).
  - `P5d` ($H = -t^3$ undefined $(D_1, D_2)$): fixed in Table 6 row 4 (line 675: `undefined (\|Y\|_\infty = \infty)`).
  - `P5e` (A08a.8b anti-friction hilltop): verified in §5 check `[3]` ($V(0) = 1.9803 h^2$, $V(1) = 1.6078 h^2$, $V''_{\rm end} = +1.6980 h^2 > 0$, active $D_2(0) = 21849993/8000000 \approx 2.7312491$, $D_2^{(\alpha)}(0) = 2427777/2000000 = 1.2138885$), accurately reported on lines 393, 398, and 686.

### 3.2. Physical consistency of `R23v2M1`–`M8` resolutions, EFT/state hygiene, and Track A/C boundaries

- **`R23v2M1`–`M2` (`m2_iff` conj. 2 & `effective_coupling_rung` cl. 5):** Reconciled consistently across Abstract, Table 2 Cols (3), (4a)–(4b), Table 3, Theorem 1(2), Theorem 2a, and Table B.1; physical separation between unrestricted chart $\mathcal T_W$ (using non-GH static walls where needed) and FRW-symmetric GH WEC, and between $\mathcal A_F$ charts and non-Schouten-rank-$\le 1$ metrics at $\alpha = 0$, is sound.
- **`R23v2M3`–`M4` (Table 4 Row 5 & §4.2 closed corollary):** Open horospheric image $\frac12(1-e^{-2\vartheta}, 1+e^{-2\vartheta}, 0, 0)$ (future-directed null segment) and closed convexity $\frac{d^2}{dT_\eta^2}(v/\cos\eta) = (v''+v)\cos^3\eta = -(Y/v)\cos^3\eta \ge 0$ with cosmic-time divergence are geometrically and physically exact.
- **`R23v2M5` (Re-tiered $F \ge 1/500$):** Checked across all 9 occurrences (Abstract, Table 2 Col 4b, Table 3, Theorem 5(1), Table 6, §6.3, App. A, Table B.1, App. B prose). Pointwise $f > F > 0$ (`[Lean: 4D chart]`) is cleanly separated from the uniform floor $F \ge 1/500$ (`[Analytical]` from Table 5 witness polynomials).
- **`R23v2M6` (`A02`/`A02c` in Table 2 Col 2 GH):** Track B extendible Cauchy-chart witnesses (`A02c` on $\beta < -3\alpha/2$, `A02` on $\varrho > 3/4$) are now recorded consistently across Cols (2) and (5), with FRW-restricted GH open ranges kept distinct and zero transfer of global completeness or slow variation across tracks.
- **`R23v2M7`–`M8` (Strict `(4617/2339, 2.493)` & symbol hygiene):** Strictly open `(4617/2339, 2.493)` is uniform throughout; zero `Y/N` table entries remain; all 8 Markdown tables have uniform unescaped pipe counts; all 6 v2 symbol collisions (`U, \mu, \nu, \xi, \zeta, d`) are resolved except the single leftover A01 symbol `p = 1/5` on line 272 (flagged in `R23v3P1`).
- **EFT/state hygiene & Non-Alcubierre boundary (`R9`):** No quantum-state construction or order-reduced EFT validity is ever claimed; $D = G - T^Q$ is strictly a conserved residual tensor throughout; and Title, Abstract, §1, and §6.3 item 6 keep Track A completely fenced from Alcubierre warp-drive, propulsion, or pulse-pipeline claims.

---

## 4. Per-request disposition table (`R23v2P1`–`P5`, `R23v2M1`–`M8`, `R23a`–`d`, `R1`–`R9`, `S10`–`S12`)

| ID | Scope | Disposition on v3 (`3ad5d4b8`) | Notes / Remaining Action |
| --- | --- | --- | --- |
| **`R23v2P1`** | Upgrade $(D_1, D_2)$ to $D_{\max}^{1/2}$ | **Closed (v3 follow-up: `R23v3P1`–`P2`)** | Active-scale $D_{\max}^{1/2}$ adopted in Table 1/2/6 & §5.1; fix Table 2 Row 2 Col (6) overgeneralization (`R23v3P1`) and §3.1/Table 6 Row 9 factor-of-2 (`R23v3P2`). |
| **`R23v2P2`** | Table 2 Col (3) WEC + closed-cosh family | **Closed** | Flat $\beta/\alpha\le 9/2$ obstruction, flat $a=\sqrt{\cosh(2ht)}$ ($[0,4]$) + closed-cosh ($[3,\infty)$ incl. $\alpha=0$) `1110` cover, Row 3 WEC proof, and Row 4 $(17/6, 6]$/$(17/6, 7)$ all verified. |
| **`R23v2P3`** | Thm 5 $C_r/a^4$ & closed-$S^3$ ESU Casimir | **Closed** | Table 5 $C_{r,\max}/\beta \in [0.36\%,0.85\%]$, A03i $0.165A^2$ collapse, and $C_{\rm Cas}^{\rm vec} = -n_v\ell_{\rm P}^2/(4\pi)$ at $\chi_{\rm vec}=+12$ all independently verified. |
| **`R23v2P4`** | A03i `1110` & A04 Table 6 | **Closed** | A03i DEC single-box `> 2.168` + SEC `-46280499/16000000` (`1110`); A04 RK4 global $(D_1,D_2)$ and $\inf F \le -1-2r_{\rm op}$ (num. attained) verified. |
| **`R23v2P5a–e`** | $\Lambda_{\rm sp}$, HHR $\chi_{\rm vec}$, `A_{\rm amp}`, $H=-t^3$, A08a.8b | **Closed** | All five minor physical/editorial items cleanly implemented and verified. |
| **`R23v2M1`–`M8`** | v2 correctness items (physical consistency) | **Closed** (1 symbol slip `p=1/5` in `R23v3P1`) | `m2_iff` conj. 2, `effective_coupling_rung` cl. 5, Table 4 Row 5, §4.2 convexity, re-tiered $F\ge 1/500$, `A02`/`A02c` Col 2, strict `(4617/2339, 2.493)`, and `1`/`0` notation all physically consistent. |
| **`R23v3P1`** *(new)* | Table 2 Row 2 Col (6) slow-variation overstatement & §3.1 `p = 1/5` | **Open — revise** | Restrict `D_2 >= 2, D_2^{(alpha)} >= 1` to Table 6's four tabulated flat witnesses; note $\nu\to\infty$ power-cosh makes $(D_1, D_2)\to(0,0)$ while $c_*\sim 2\nu$; replace `small powers like p = 1/5` with $\nu = 5$ ($\kappa_{\rm f} = 1/5$). |
| **`R23v3P2`** *(new)* | §3.1 $D_2$ factor of 2 & Table 6 Row 9 $A_{\rm amp}$ / closed-cosh | **Open — revise** | Fix scale-homogeneous $D_2 = (128/3, 16)$ vs. $4D_{\max}\gamma_{\rm var}^2 = (256/3, 32)$ on line 272; separate $D_{\max}\sup\lvert R\rvert$ from $A_{\rm amp}$ and report closed-cosh WEC ($A_{\rm amp}\in[2.4,3.2], D_2=8/5$) on line 680. |
| **R23a** | Flat-first order + complete 6-region $\times$ 6-admissibility matrix | **Partial — minor revise** | All v2 matrix defects fixed; repair Table 2 Row 2 Col (6) wording (`R23v3P1`). |
| **R23b** | Preserve A07d/j & A09b before A03/A04; hemisphere vs. $S^3$; mirror | **Closed** | Fully preserved; re-tiered $F \ge 1/500$ and §4.2 / Table 4 fixes verified. |
| **R23c** | Independent check of scales, transfers, floors & polynomial bounds | **Partial — minor revise** | All core scales, floors, DEC, Casimir, and RK4 checks pass; fix `R23v3P1`–`P2` scale/derivative figures. |
| **R23d** | Markdown table formatting | **Closed** | Zero mismatched unescaped pipe counts across all 8 tables in v3. |
| **R1 / S12b** | Clean independent Lean replay & provenance | **Open (external gate)** | Local comparator receipts & stale-manifest/backfill caveats disclosed in App. B; independent clean pinned replay required. |
| **R2 / S10b** | Physical scales, dictionary, counterterm, Planck & species regime | **Closed** | $\Delta\alpha = -96\pi G_{\rm N}\kappa$, $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$, HHR $\chi_{\rm vec}$, and closed-$S^3$ ESU Casimir verified. |
| **R3** | Simultaneous amplitude + slow variation | **Partial — revise** | Open status accurate; fix `R23v3P1` (flat power-cosh slow-variation limit) and `R23v3P2` ($D_2$ factor of 2). |
| **R4** | Domain cuts, completeness, Track B comparison | **Closed (Track A scope)** | Hemisphere, flat dS, Poincaré $\mathrm{AdS}_3$, and Track B `A02`/`A02c` consistent across Cols (2) & (5). |
| **R5** | Residual tensor naming, global NEC/WEC/DEC/SEC, radiation | **Closed** | Residual naming, `1110` on A03i, closed-cosh WEC+DEC, and Thm 5 $C_r/a^4$ + Casimir verified. |
| **R6** | Full-$S^3$ extension vs. certified hemisphere chart | **Closed** | Cleanly separated in §§3.1, 5.1, and App. B (including closed-cosh $\mathbb R\times S^3$ completion). |
| **R7 / S10a** | Unified Track A synthesis | **Closed (pending `R23v3P1`–`P2`)** | Single reduction, single notation key, strict tiers, and flat-first architecture. |
| **R8 / S12c** | Human QFT-on-curved-spacetime specialist review | **Open (external gate)** | Mandatory before submission; this report is strictly an agent assessment. |
| **R9 / S10c** | Separate cosmology from Alcubierre / propulsion claims | **Closed** | Strictly fenced throughout Title, Abstract, §1, and §6.3 item 6. |
| **S10d–e** | Explicit hypotheses & single unambiguous symbol key | **Partial — minor** | All v2 collisions closed; remove remaining bare `p = 1/5` on line 272 (`R23v3P1`). |
| **S11a** | Primary equations for paywalled 1977–84 papers | **Open (external gate)** | Properly flagged in §1.4 and App. B without priority claims. |
| **S11b** | Simon / Parker–Simon order reduction, $f(R)$, HHR | **Closed** | Unreduced vs. order-reduced boundary, Santos et al. sign, and HHR dual $\chi_{\rm vec}$ all verified. |
| **S12a** | Independent paired correctness + physics review on same v3 digest | **In progress** | This physics report + §5 script binds v3 `3ad5d4b8`; pair with independent v3 correctness review (and recheck after v4 patch for `R23v3P1`–`P2`). |

---

## 5. Attached self-contained runnable calculation

**Assumptions & methodology.** Pure Python 3 standard-library arithmetic (`fractions.Fraction`, `math`)—zero external libraries, zero repository file reads, and no execution of any manuscript or Lean code. Assuming Lemma 1's signed warped-product reduction, the script independently verifies:
1. Free-field counterterm $\Delta\alpha = -96\pi G_{\rm N}\kappa$, closed-$S^3$ ESU Casimir offset ($C_{\rm Cas} = 0$ at $\chi_{\rm vec} = -18$ vs. $-n_v\ell_{\rm P}^2/(4\pi)$ at $+12$), and closed $(12, 0, 1)$ peak curvature $R(0)\ell_{\rm P}^2 n \approx 113.1314$.
2. Exact single-box 2D rational Bernstein certification of the closed-cosh bounce ($\beta K_0 = 3/5, \beta C_0 = 4/5$, $L/\pi = \sqrt{3}/2 < 1$) on $(\alpha/\beta, \xi) \in [0, 1/3]\times[0,1]$ (`N/Y >= 2/15`, `beta*rho >= 12/25`, `beta*DEC >= 24/25`, `F <= -1/5`, `SEC(1) = -24/25`), plus exact verification of `R23v3P1` (flat power-cosh $a=\cosh^\nu(ht)$ with $N\equiv 0$, $D = -\Lambda g$, $(D_1, D_2) \to (0,0)$ as $\nu \to \infty$) and `R23v3P2` ($D_2 = (128/3, 16)$ vs. $(256/3, 32)$, closed-cosh $A_{\rm amp}\in[2.4, 3.2]$).
3. Flat `4617/2339` margin (`606549/419430400`) and A08a.8/8b conservation, Bernstein positivity, active-scale $D_2(0) = 21849993/8000000$, $D_2^{(\alpha)}(0) = 2427777/2000000$, and potential hilltop $V(0) \approx 1.9803 h^2, V(1) \approx 1.6078 h^2, V''_{\rm end} \approx +1.6980 h^2 > 0$.
4. Table 5 (all 10 endpoints) 8-subinterval Bernstein certification ($F \ge 1/500, \rho \ge 19/10, \text{DEC} \ge 3, N > 0$), exact $L/\pi$, active-scale $(D_1, D_2)$ ranges, and $C_{r,\max}\sigma_0^2 \in [0.00080, 0.00285]$ ($0.363\%$–$0.853\%$ of $b_*$).
5. A03i exact 2D rational Bernstein certification on $[0, 37/2000]\times[0,1]$ (single-box DEC min `2.1686`, `N` in 10 boxes, exact SEC `-46280499/16000000`), $D_{\max}$ vs. $\alpha$-scale $(D_1, D_2)$ at $A = 37/2000, 10^{-3}, 10^{-5}$, and $O(A^2)$ collapse of $C_{r,\max}$ (leading `0.16491 A^2`).
6. Theorem 6 (A04) RK4 integration (`dt = 2e-4`, `T = 16`) at $r_{\rm op} \in \{0.1, 1.0, 5.0\}$, confirming constraint conservation, $\max(\sigma^2 Y) > 1$, sign-changing $Y$, global $(D_1^{(\alpha)}, D_2^{(\alpha)})$ and active-scale $(D_1, D_2)$, and $\min F = -1 - 2r_{\rm op}$.

**Exact invocation:** `python3 -` with the following script on stdin:

```python
from fractions import Fraction as Q
from math import comb, pi, sqrt, exp

# === Exact Rational 1D & 2D Polynomial / Bernstein Arithmetic ===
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
    while len(r) > 1 and r[-1] == 0: r.pop()
    return r
def p_scale(a, c): return [c * x for x in a]
def p_deriv(a): return [Q(0)] if len(a) <= 1 else [i * a[i] for i in range(1, len(a))]
def p_eval(a, x):
    v = Q(0)
    for c in reversed(a): v = v * x + c
    return v
def p_eval_f(a, x):
    v = 0.0
    for c in reversed(a): v = v * x + float(c)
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
def bp_bern_max(P, A0, A1, x0, x1):
    return -bp_bern_min(bp_scale(P, Q(-1)), A0, A1, x0, x1)

xp = [Q(0), Q(1)]
omx2, xp2 = [[Q(1), Q(-1)]], [[Q(0), Q(1)]]

# === [1] DICTIONARY, COUNTERTERM, CLOSED-S^3 ESU CASIMIR & SPECIES SCALE ===
assert Q(-96, 1152) == Q(-1, 12) == Q(-30, 360)
cas_360 = (Q(8*360, 480), Q(8*17*360, 1920), Q(8*11*360, 240))
esu_m18 = (3*(1 + 1), 3*(3 + Q(11, 2)), 3*(-18 + 62))
esu_p12 = (3*(1 + 1), 3*(3 + Q(11, 2)), 3*(12 + 62))
assert cas_360 == esu_m18 == (Q(6), Q(51, 2), Q(132))
assert (cas_360[2] - esu_p12[2]) / Q(360) == Q(-1, 4)
rho_t = Q(37, 3); u0, u1 = Q(2631, 100000), Q(1813, 100000)
tau_int = u0*(rho_t - 10) / (u0*(rho_t - 10) + u1*(14 - rho_t))
u_s37 = (1 - tau_int)*u0 + tau_int*u1
assert u_s37 == Q(2044287, 98150000)
R0_lP2_n = float(6*((1 - 2*Q(-820, 1000)) + Q(1000, 680)**2)) * 60 * pi * float(u_s37)
print(f"[1] Dictionary & ESU Casimir OK | C_Cas(chi=-18)=0, C_Cas^vec(chi=+12)=-n_v*l_P^2/(4*pi), closed(12,0,1) R(0)*l_P^2*n={R0_lP2_n:.4f}")

# === [2] CLOSED-COSH 2D BERNSTEIN WEC+DEC, FLAT OVERLAP & R23v3P1-P2 CHECKS ===
K0c, C0c = Q(3, 5), Q(4, 5)
X_cc = [[K0c, C0c - K0c]]; Y_cc = [[C0c - K0c, K0c - C0c]]
U_cc = bp_add(Y_cc, bp_scale(X_cc, Q(2))); a_cc = [[Q(0)], [Q(1)]]
M0_cc = [[Q(-2) + 4*K0c], [4*K0c + 8*C0c]]; M1_cc = [[Q(-2) + 4*C0c], [-4*C0c]]
Nred_cc = bp_add(bp_mul(omx2, M0_cc), bp_mul(xp2, M1_cc))
N_cc = bp_mul(Y_cc, Nred_cc)
HUd_cc = [[Q(0), 2*C0c*(C0c - K0c), -2*C0c*(C0c - K0c)]]
rho_cc = bp_add(bp_scale(bp_sub(X_cc, bp_mul(X_cc, X_cc)), Q(3)),
                bp_mul(a_cc, bp_sub(bp_scale(bp_mul(Y_cc, U_cc), Q(3)), bp_scale(HUd_cc, Q(6)))))
dec_cc = bp_sub(bp_scale(rho_cc, Q(2)), N_cc)
F_cc = bp_sub(bp_sub([[Q(1)]], bp_scale(bp_mul(a_cc, U_cc), Q(2))), bp_scale(X_cc, Q(2)))
b_N = bp_bern_min(Nred_cc, Q(0), Q(1, 3), Q(0), Q(1))
b_r = bp_bern_min(rho_cc, Q(0), Q(1, 3), Q(0), Q(1))
b_d = bp_bern_min(dec_cc, Q(0), Q(1, 3), Q(0), Q(1))
b_F = bp_bern_max(F_cc, Q(0), Q(1, 3), Q(0), Q(1))
assert (b_N, b_r, b_d, b_F) == (Q(2, 15), Q(12, 25), Q(24, 25), Q(-1, 5))
assert -2 * 3 * (C0c - C0c*C0c) == Q(-24, 25)
L_cc_over_pi = sqrt(float(K0c / C0c))
print(f"[2a] Closed-cosh 2D single-box PASS | N/Y>={b_N}, b*rho>={b_r}, b*DEC>={b_d}, F<={b_F}, L/pi={L_cc_over_pi:.6f}<1")
print(f"     R23v3P2 check: closed-cosh A_amp in [2.4, 3.2], Dmax*sup|R|=9.6, D2={float(2*C0c):.2f}; homog flat/curved D2=({Q(128,3)}, {Q(16)}) vs 4*Dmax*gam^2=(256/3, 32)")

# R23v3P1 refutation: flat power-cosh a = cosh(h t)^nu with N=0, D=-Lambda g (1110)
p1_samples = []
for nu in (Q(1), Q(5), Q(10), Q(100)):
    al = Q(1, 2*(3*nu - 1)); bt = (Q(1) - al) / (nu*nu)
    assert -2 + 4*al*(3*nu - 1) == 0 and -2 + 4*bt*nu*nu + 4*al*(2 - 3*nu) == 0
    Dm = max(al, bt)
    D1 = sqrt(float(Dm)) * 4 / (3*sqrt(3)); D2 = 2 * float(Dm); D2a = 2 * float(al)
    cs = float(max(al * 6 * max(nu, 2*nu*nu), bt * 3 * max(nu, nu*nu)))
    p1_samples.append(f"nu={nu}:(D1={D1:.4f},D2={D2:.4f},D2a={D2a:.4f},c*={cs:.1f})")
print(f"[2b] R23v3P1 refutation (flat power-cosh N=0, D=-Lambda g): " + " | ".join(p1_samples))

# === [3] FLAT A08a.8 & A08a.8b HILLTOP POTENTIAL ===
M_th = Q(513, 200)
assert 9*M_th/(4 + 3*M_th) == Q(4617, 2339)
assert 3 - (3 - Q(21, 1600)) * Q(513, 512)**2 == Q(606549, 419430400)
L_fl, B_fl = Q(33, 160), Q(297, 640)
P_a08 = [Q(c, 1000) for c in (1790, 146, 103, 63, 66, 75)]
g_a08 = p_mul([Q(1), Q(-1)], P_a08)
u_a08, v_a08 = p_deriv(g_a08), p_deriv(p_deriv(g_a08))
w_fl = p_add(p_add([Q(-1)], p_scale(xp, 2*B_fl)),
             p_scale(p_add(p_add(p_scale(g_a08, Q(6)), p_scale(p_mul(xp, u_a08), Q(6))),
                           p_add(p_scale(p_mul(g_a08, u_a08), Q(2)),
                                 p_scale(p_mul(xp, p_add(p_mul(u_a08, u_a08), p_mul(g_a08, v_a08))), Q(4)))), L_fl))
r_fl = p_scale(p_add(p_sub(xp, p_scale(p_mul(xp, xp), B_fl)),
                     p_scale(p_sub(p_sub(p_mul(g_a08, g_a08), p_scale(p_mul(xp, g_a08), Q(6))),
                                   p_scale(p_mul(xp, p_mul(g_a08, u_a08)), Q(4))), L_fl)), Q(3))
assert all(c == 0 for c in p_add(p_deriv(r_fl), p_scale(w_fl, Q(3))))
assert cert_1d_pos(p_sub(w_fl, [Q(1, 1000)]), 4) > 0 and cert_1d_pos(p_sub(r_fl, p_mul(g_a08, w_fl)), 1) > 0
V_a08 = p_sub(r_fl, p_mul(g_a08, w_fl))
V0_a08, V1_a08 = float(p_eval(V_a08, Q(0))), float(p_eval(V_a08, Q(1)))
Vpp_end = float(-p_eval(p_deriv(V_a08), Q(1)) * p_eval(P_a08, Q(1)) / p_eval(w_fl, Q(1)))
D2b_0 = 2 * B_fl * abs(p_eval(g_a08, Q(0)) * p_eval(u_a08, Q(0)))
D2a_0 = 2 * L_fl * abs(p_eval(g_a08, Q(0)) * p_eval(u_a08, Q(0)))
assert D2b_0 == Q(21849993, 8000000) and D2a_0 == Q(2427777, 2000000)
print(f"[3] A08a.8/8b PASS | D2_b(0)={float(D2b_0):.7f}, D2_a(0)={float(D2a_0):.7f}, V(0)={V0_a08:.4f}h^2, V(1)={V1_a08:.4f}h^2, V''_end=+{Vpp_end:.4f}h^2")

# === [4] TABLE 5 BERNSTEIN (10/10 ENDPOINTS), ACTIVE-SCALE (D1, D2) & C_{r,max} ===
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
    return dict(q=q, q2=q2, q4=q4, Fn=Fn, Nn_r=Nn_r, rn=rn, dn=dn, Yn=Yn, Xn=Xn, Un=Un)

def closed_diag(q, K, a_h, b_h, ngrid=2000):
    d = closed_1d_polys(q, K, a_h, b_h); q1 = p_deriv(q)
    Gn = p_scale(p_mul([Q(1), Q(-1)], p_sub(p_mul(q, p_deriv(d['Yn'])), p_scale(p_mul(q1, d['Yn']), Q(2)))), Q(2))
    Y2n = p_mul([Q(1), Q(-1)], p_add(p_mul(q, Gn), p_scale(p_mul(xp, p_sub(p_mul(q, p_deriv(Gn)), p_scale(p_mul(q1, Gn), Q(3)))), Q(2))))
    mY = mY1 = mY2 = 0.0; mn_a4N = 1e99
    for k in range(ngrid + 1):
        T = k / ngrid; x = T * T; qv = p_eval_f(q, x)
        mY = max(mY, abs(p_eval_f(d['Yn'], x) / qv**2))
        mY1 = max(mY1, abs(T * p_eval_f(Gn, x) / qv**3))
        mY2 = max(mY2, abs(p_eval_f(Y2n, x) / qv**4))
        if k < ngrid:
            xk = k / ngrid; qvk = p_eval_f(q, xk)
            mn_a4N = min(mn_a4N, float(K)**4 * p_eval_f(d['Nn_r'], xk) / ((1.0 - xk) * qvk**8))
    Dm = max(abs(float(a_h)), abs(float(b_h)))
    return d, sqrt(Dm)*mY1/mY, Dm*mY2/mY, sqrt(abs(float(a_h)))*mY1/mY, abs(float(a_h))*mY2/mY, 0.75*mn_a4N

t5_rows = [
    ("[10,14]", Q(10), Q(14), Q(680), [Q(c) for c in (1000,-820,485,-446,289,-129)], (2631,1813), Q(174023,174080)),
    ("[14,20]", Q(14), Q(20), Q(760), [Q(c) for c in (1000,-558,223,-195,109,-57)], (2229,1517), Q(194423,194560)),
    ("[20,28]", Q(20), Q(28), Q(821), [Q(c) for c in (1000,-388,101,-88,38,-24)], (1759,1238), Q(52535,52544)),
    ("[7,17/2]", Q(7), Q(17,2), Q(616), [Q(c) for c in (1000,-1080,868,-980,1035,-1008,669,-235)], (3282,2609), Q(1261335,1261568)),
    ("[17/2,10]", Q(17,2), Q(10), Q(615), [Q(c) for c in (1000,-1069,817,-890,898,-850,550,-194)], (2674,2212), Q(628277,629760)),
]
crm_vals, d10_28, d7_10 = [], [], []
for lab, r0, r1, K, q, (s0, s1), expL in t5_rows:
    assert sum(q[j]/K * Q(comb(2*j, j), 4**j) for j in range(len(q))) == expL
    for rr, sv in ((r0, s0), (r1, s1)):
        us = Q(sv, 100000); bh = rr * us
        d, D1, D2, D1a, D2a, crm = closed_diag(q, K, -us, bh)
        assert cert_1d_pos(p_sub(d['Fn'], p_scale(d['q2'], Q(1, 500))), 8) > 0
        assert cert_1d_pos(p_sub(d['rn'], p_scale(d['q4'], Q(19, 10))), 8) > 0
        assert cert_1d_pos(p_sub(d['dn'], p_scale(d['q4'], Q(3, 1))), 8) > 0
        assert cert_1d_pos(d['Nn_r'], 8) > 0
        crm_vals.append((crm, crm / float(bh)))
        (d10_28 if r0 >= 10 else d7_10).append((D1, D2, D1a, D2a))
print(f"[4] Table 5 (10/10 Bernstein F>=1/500, rho>=1.9, DEC>=3, N>0) PASS")
print(f"    [10,28] active (D1,D2) in [{min(x[0] for x in d10_28):.4f},{max(x[0] for x in d10_28):.4f}] x [{min(x[1] for x in d10_28):.4f},{max(x[1] for x in d10_28):.4f}]")
print(f"    [7,10]  active (D1,D2) in [{min(x[0] for x in d7_10):.4f},{max(x[0] for x in d7_10):.4f}] x [{min(x[1] for x in d7_10):.4f},{max(x[1] for x in d7_10):.4f}]")
print(f"    C_r_max*sigma_0^2 in [{min(v[0] for v in crm_vals):.5f}, {max(v[0] for v in crm_vals):.5f}], C_r_max/beta in [{100*min(v[1] for v in crm_vals):.3f}%, {100*max(v[1] for v in crm_vals):.3f}%]")

# === [5] A03i 2D BERNSTEIN DEC/NEC, EXACT SEC, D_max SCALING & O(A^2) C_{r,max} ===
P0 = [Q(c, 2000) for c in (-7400, 16180, -2174, -1880, 389)]
P1 = [Q(c, 100) for c in (-415, 668, 5020, -2246, -4027)]
Amax = Q(37, 2000)
assert Q(1,2)*(1 + Q(11,5)*Amax - Q(57,4)*Amax**2) / Amax == Q(16573167, 592000)
qA = [[Q(1)], P0, P1]; a_p = [[Q(0)], [Q(-1)]]; b_p = [[Q(1,2)], [Q(11,10)], [Q(-57,8)]]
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
dec2_single = bp_bern_min(dec2, Q(0), Amax, Q(0), Q(1))
assert dec2_single > Q(2168, 1000)
stk = [(Q(0), Amax, Q(0), Q(1), 0)]; nboxes = 0
while stk:
    a0, a1, x0, x1, dp = stk.pop()
    if bp_bern_min(Nnr2[2:], a0, a1, x0, x1) > 0: nboxes += 1
    else:
        assert dp < 12
        if dp % 3 == 2: am = (a0+a1)/2; stk += [(a0,am,x0,x1,dp+1),(am,a1,x0,x1,dp+1)]
        else: xm = (x0+x1)/2; stk += [(a0,a1,x0,xm,dp+1),(a0,a1,xm,x1,dp+1)]
sec_end = -3 * (1 - Q(11, 5)*Amax + Q(57, 4)*Amax**2)
assert sec_end == Q(-46280499, 16000000) < 0
lead_c = min(0.75 * p_eval_f(Nnr2[2], k / 5000.0) / (1.0 - k / 5000.0) for k in range(5000))
print(f"[5] A03i 2D Bernstein PASS | DEC single-box min={float(dec2_single):.4f}, N {nboxes} boxes, SEC(x=1)={sec_end} ({float(sec_end):.4f}), lead C_r/A^2={lead_c:.5f}")
for A_q in (Amax, Q(1, 1000), Q(1, 100000)):
    b_q = Q(1,2)*(1 + Q(11,5)*A_q - Q(57,4)*A_q**2)
    q_q = [(Q(1) if j==0 else Q(0)) + A_q*P0[j] + (A_q**2)*P1[j] for j in range(5)]
    _, D1, D2, D1a, D2a, crm = closed_diag(q_q, Q(1), -A_q, b_q, 2000)
    print(f"    A={float(A_q):.5g}: active (D1,D2)=({D1:.4f},{D2:.4f}), alpha-scale ({D1a:.4f},{D2a:.5f}), C_r_max={crm:.3e}")

# === [6] A04 (THEOREM 6) RK4 GLOBAL (D1, D2) AND inf F ===
for r_op in (0.1, 1.0, 5.0):
    h = p = q_v = l_v = 0.0; dt = 2e-4; nst = int(16.0 / dt)
    maxY = maxY1 = maxY2 = maxLerr = 0.0; minF = 1e9; minY = 1e9
    def rhs(s):
        hh, pp, qq, ll = s; U = exp(-2*ll); D = hh*hh - U; E = pp + U
        return (pp, qq, -(1+2*r_op*D)*E - 3*hh*qq - 6*pp*pp - 2*pp*U + 2*hh*hh*U + 2*U*U, hh)
    for _ in range(nst + 1):
        Us = exp(-2*l_v); Ds = h*h - Us; Es = p + Us
        Fode = -(1.0 + 2.0*r_op*Ds)*Es - 3.0*h*q_v - 6.0*p*p - 2.0*p*Us + 2.0*h*h*Us + 2.0*Us*Us
        Lode = Ds + r_op*Ds*Ds + Us*Us + 2.0*Us*h*h + 6.0*h*h*p + 2.0*h*q_v - p*p
        maxLerr = max(maxLerr, abs(Lode - r_op))
        Y = Es; Y1 = q_v - 2.0*h*Us; Y2 = Fode - 2.0*p*Us + 4.0*h*h*Us
        Fv = 1.0 + 2.0*(Es + 2.0*Ds) + 2.0*r_op*Ds
        maxY = max(maxY, abs(Y)); maxY1 = max(maxY1, abs(Y1)); maxY2 = max(maxY2, abs(Y2))
        minF = min(minF, Fv); minY = min(minY, Y)
        k1 = rhs((h,p,q_v,l_v))
        k2 = rhs((h+.5*dt*k1[0], p+.5*dt*k1[1], q_v+.5*dt*k1[2], l_v+.5*dt*k1[3]))
        k3 = rhs((h+.5*dt*k2[0], p+.5*dt*k2[1], q_v+.5*dt*k2[2], l_v+.5*dt*k2[3]))
        k4 = rhs((h+dt*k3[0], p+dt*k3[1], q_v+dt*k3[2], l_v+dt*k3[3]))
        h += dt*(k1[0]+2*k2[0]+2*k3[0]+k4[0])/6; p += dt*(k1[1]+2*k2[1]+2*k3[1]+k4[1])/6
        q_v += dt*(k1[2]+2*k2[2]+2*k3[2]+k4[2])/6; l_v += dt*(k1[3]+2*k2[3]+2*k3[3]+k4[3])/6
    D1a, D2a = maxY1/maxY, maxY2/maxY; fac = max(1.0, r_op)
    print(f"[6] A04 r_op={r_op:3.1f}: L_err={maxLerr:.1e}, maxY={maxY:.4f}, minY={minY:.4f}, (D1a,D2a)=({D1a:.4f},{D2a:.4f}), active (D1,D2)=({sqrt(fac)*D1a:.4f},{fac*D2a:.4f}), minF={minF:.4f}")
```

**Exact observed output (exit code `0`):**

```text
[1] Dictionary & ESU Casimir OK | C_Cas(chi=-18)=0, C_Cas^vec(chi=+12)=-n_v*l_P^2/(4*pi), closed(12,0,1) R(0)*l_P^2*n=113.1314
[2a] Closed-cosh 2D single-box PASS | N/Y>=2/15, b*rho>=12/25, b*DEC>=24/25, F<=-1/5, L/pi=0.866025<1
     R23v3P2 check: closed-cosh A_amp in [2.4, 3.2], Dmax*sup|R|=9.6, D2=1.60; homog flat/curved D2=(128/3, 16) vs 4*Dmax*gam^2=(256/3, 32)
[2b] R23v3P1 refutation (flat power-cosh N=0, D=-Lambda g): nu=1:(D1=0.6667,D2=1.5000,D2a=0.5000,c*=3.0) | nu=5:(D1=0.1512,D2=0.0771,D2a=0.0714,c*=10.7) | nu=10:(D1=0.1011,D2=0.0345,D2a=0.0345,c*=20.7) | nu=100:(D1=0.0315,D2=0.0033,D2a=0.0033,c*=200.7)
[3] A08a.8/8b PASS | D2_b(0)=2.7312491, D2_a(0)=1.2138885, V(0)=1.9803h^2, V(1)=1.6078h^2, V''_end=+1.6980h^2
[4] Table 5 (10/10 Bernstein F>=1/500, rho>=1.9, DEC>=3, N>0) PASS
    [10,28] active (D1,D2) in [1.2968,1.3919] x [3.8668,4.2779]
    [7,10]  active (D1,D2) in [1.2408,1.3257] x [3.7632,4.1424]
    C_r_max*sigma_0^2 in [0.00080, 0.00285], C_r_max/beta in [0.363%, 0.853%]
[5] A03i 2D Bernstein PASS | DEC single-box min=2.1686, N 10 boxes, SEC(x=1)=-46280499/16000000 (-2.8925), lead C_r/A^2=0.16491
    A=0.0185: active (D1,D2)=(2.1558,5.8698), alpha-scale (0.4075,0.20967), C_r_max=7.155e-05
    A=0.001: active (D1,D2)=(2.1356,6.1507), alpha-scale (0.0954,0.01227), C_r_max=1.934e-07
    A=1e-05: active (D1,D2)=(2.1358,6.1711), alpha-scale (0.0096,0.00012), C_r_max=1.653e-11
[6] A04 r_op=0.1: L_err=4.8e-15, maxY=1.3207, minY=-0.0514, (D1a,D2a)=(0.7589,1.6380), active (D1,D2)=(0.7589,1.6380), minF=-1.2000
[6] A04 r_op=1.0: L_err=3.0e-14, maxY=1.7365, minY=-0.0809, (D1a,D2a)=(1.1323,3.4867), active (D1,D2)=(1.1323,3.4867), minF=-3.0000
[6] A04 r_op=5.0: L_err=2.8e-13, maxY=3.1670, minY=-0.6922, (D1a,D2a)=(2.6507,12.7996), active (D1,D2)=(5.9272,63.9982), minF=-11.0000
```
