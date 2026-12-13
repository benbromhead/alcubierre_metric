<!-- review: correctness 57a6261f36c3e4884bcac1cb950c974a61d7350ae1b3d05571fc18e3b5ec94ee -->
# Consolidated Paper 1 (Track A: `frw-anec-classification.md` v2) — Independent Mathematical Correctness Review (R23)

**Agent verdict: revise; hold submission. Agent review, not peer review.**
The core mathematical engine of Paper 1 is sound: I find no counterexample to the master signed warped-product reduction (Lemma 1), the unrestricted full-plane equivalence (Theorem 1), the complete flat-FRW rigidity theorems and analytical bracket $[4617/2339, 2.493)$ with the A08a.8 non-power bounce and bounded-expansion end proof (Theorems 2a–2b), the all-curvature tachyonic $\alpha > 0$ blowup proof (Theorem 3), the closed-FRW quartic and Hardy-shifted calibrations plus A07j.3's corrected $11/9$ infimum (Theorem 4), the closed physical-$\beta > 0$ bounces across $[7, 28]$ and A03i's 2D-certified large-ratio tail with A03i.1's fixed-profile obstruction (Theorem 5), the segregated open-FRW $\beta < 0$ vacuum bounce (Theorem 6), or the static $\mathrm{AdS}_3$ sign-flip mirror (Proposition A.1). Every single one of the 22 SHA-256 digests in Appendix B Table B.1 and 6 digests in Table B.2 matches on-disk files byte-for-byte, and all 8 Markdown tables have repaired pipe alignment (closing R23d).

However, adversarial checking against the exact `Challenge.lean` theorem statements and independent coordinate/calculus derivations exposes **six substantive defects (`R23v2M1`–`R23v2M6`)** and **two minor precision defects (`R23v2M7`–`R23v2M8`)** that must be corrected before Paper 1 can advance:
1. Table 2 Column `(3)` (Residual WEC) contradicts the already-certified conjunct 2 of `MasterConjecture.m2_iff` (`anec-m2-iff`) in three coefficient regions (marking $\alpha>0, \beta+9\alpha\le 0$ as `Open`, omitting the $\alpha=0, \beta>0$ WEC counterexample, and omitting $\varrho\in(6,7)$).
2. Table 2 Row $\alpha=0, \beta\ne 0$ Columns `(4a)`–`(4b)` mark non-FRW as `Open`, contradicting `MasterConjecture.effective_coupling_rung` clause 5 (`anec-effective-coupling`), which already certifies `MC (T_anom 0 β) (A_F 0 β)` on **all** $\mathcal A_F$ chart metrics.
3. Table 4 Row 5 prints a mathematically **false** conformal image $(\sinh\vartheta,\cosh\vartheta,0,0)$ for the open-FRW horospheric null line—dropping $w = e^{-\vartheta}$ and turning a null line into a timelike hyperbola!
4. §4.2's closed-FRW corollary of Theorem 3 prints a **false** second-derivative identity $[(v/\cos\eta)']' = (v''+v)\cos\eta$ (the true $\tan\eta$ second derivative is $(v''+v)\cos^3\eta$).
5. The uniform floor $F \ge 1/500$ is tagged `[Lean: 4D chart]` in the Abstract, Table 2 col `(4b)`, Table 3, and Theorem 5(1), whereas none of the three `Challenge.lean` files (`wide`, `wide2`, `static-wide`) exposes `1/500` or $\mathcal A_{F \ge F_0}$—only pointwise $F > 0$.
6. Table 2 Column `(2)` (Global hyperbolicity) omits Track B's non-FRW Cauchy-chart counterexamples (`A02c` on $\beta < -3\alpha/2$ and `A02` on $\varrho > 3/4$) that Table 2 itself includes in Column `(5)`.

This is strictly an **agent mathematical correctness review**, not human peer review. **Independent clean Lean replay (R1)**, a **separate physical-relevance review on these exact bytes (S12a)**, **human QFT-on-curved-spacetime specialist review (R8)**, and **primary-equation retrieval for paywalled 1979–84 papers (S11a)** all remain explicitly open.

---

## 1. Evidence Lock & Notation

### 1.1. Evidence Lock
- **Reviewed manuscript:** [`frw-anec-classification.md`](frw-anec-classification.md) (792 lines), SHA-256 `57a6261f36c3e4884bcac1cb950c974a61d7350ae1b3d05571fc18e3b5ec94ee` (superseding v1 digest `81a63e388cc797980ce050412bde4d1318af48a2074fa1aed415fd876b34babe`).
- **Register & logs consulted:**
  - [`DISCOVERIES.md`](../../DISCOVERIES.md) SHA-256 `33594e4645d27149db5e625af2a235a634f70cf1de3f5e48233edf186d4fd75c`.
  - [`logs/035-manuscript-reconciliation-after-consolidation.md`](../../logs/035-manuscript-reconciliation-after-consolidation.md) (R23a–d, R19a–b).
  - [`logs/002-six-draft-review.md`](../../logs/002-six-draft-review.md) (S01–S04, S08, S10–S12).
  - [`logs/003-review-requests.md`](../../logs/003-review-requests.md) (R1–R19).
  - Constituent closeouts: [`046-review-frw-classification.md`](../../logs/046-review-frw-classification.md), [`047-review-anomaly-classification.md`](../../logs/047-review-anomaly-classification.md), [`048-review-closed-frw-rigidity.md`](../../logs/048-review-closed-frw-rigidity.md), [`050-review-flat-frw-rigidity.md`](../../logs/050-review-flat-frw-rigidity.md).
- **Constituent drafts on disk (all verified against Table B.2 prefixes):**
  - A01 [`anomaly-classification.md`](anomaly-classification.md): `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24`
  - A08a [`flat-frw-rigidity.md`](flat-frw-rigidity.md): `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d`
  - A09b [`frw-classification.md`](frw-classification.md): `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c`
  - A07d [`closed-frw-rigidity.md`](closed-frw-rigidity.md): `6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be`
  - A03 [`positive-coupling.md`](positive-coupling.md): `1a361122c5e2d158ec4536d9d21f392e9b4abd47515307d0234e7ac27c0c9d52`
  - A04 [`open-vacuum-bounce.md`](open-vacuum-bounce.md): `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d`
- **Lean proof archive audited on disk (read-only inspection, no Lean execution):** All 11 projects listed in Appendix B Table B.1 under [`research/proofs/`](../proofs/) (`Challenge.lean`, `src/Main.lean`, `receipts.json`, `SHA256SUMS`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`).

### 1.2. Notation Table (This Report)
| Symbol | Meaning in this report |
| --- | --- |
| $G = S,\; T^Q,\; D$ | Einstein tensor, local anomaly stress $-(\alpha/6)H^{(1)} - \beta H^{(3)}$, conserved residual $G - T^Q$ (`Scl` in Lean) |
| $(\alpha,\beta),\; (\tilde\alpha,\tilde\beta)$ | Anomaly coefficients (length$^2$); signed pair $(\varepsilon\alpha,\varepsilon\beta)$ for $\varepsilon \in \{+1,-1\}$ |
| $a(r), H, X, Y, U$ | Scale/warp factor, $a'/a$, $H^2 + k/a^2$, $H' - k/a^2$, $Y + 2X$ ($R = 6\varepsilon U$) |
| $f, F, \Pi, N$ | $1 - 2\tilde\alpha U$, $f - 2\tilde\beta X$, $D_{rr}$, $D_{ll}/(l^r)^2$ |
| $c_*, A_{\rm amp}, D_1, D_2$ | Joint curvature-eigenvalue supremum ($c_*$ flat, $A_{\rm amp}$ general); derivative ratios $\lvert\alpha\rvert^{j/2}\lVert\partial_r^j Y\rVert_\infty/\lVert Y\rVert_\infty$ |
| $\varrho, C_\star, \Xi, B, B_s, Q_s$ | Closed ratio $\beta/\lvert\alpha\rvert$ ($\alpha<0$), $2\beta+4\alpha$, calibration factor $\Xi$, unshifted/shifted boundary functionals, shifted bracket |
| $\mathcal T_N, \mathcal T_W, \mathcal T_\Lambda$ | Residual pointwise NEC, WEC, and vacuum $+\,\Lambda \ge 0$ (`T_anom`, `T_anomW`, `T_anomL` in Lean) |
| $\mathcal A_{\rm true}, \mathcal A_{\rm gh}, \mathcal A_{\rm small}(c), \mathcal A_F, \mathcal A_+, \mathcal A_{F \ge F_0}$ | Unrestricted, Cauchy time, small curvature, pointwise $F > 0$ (Schouten rank-$\le 1$), $F > 0 \wedge f > 0$, uniform floor $F \ge F_0 > 0$ |

---

## 2. Numbered Findings (`R23v2M1`–`R23v2M8`)

### Substantive Findings

**`R23v2M1` — Substantive (Table 2, Column `(3)` Residual WEC, lines 105–109; Appendix B Table B.1, line 710): Misclassification of three coefficient regions relative to the already-certified conjunct 2 of `MasterConjecture.m2_iff`.**
In [`anec-m2-iff/Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean#L253-L258), `MasterConjecture.m2_iff` proves three conjuncts; conjunct 2 formally certifies (`[Lean: 4D chart]`, receipts 67/71):
```lean
∀ α β : ℝ, (0 < α ∨ (α = 0 ∧ β ≠ 0) ∨ (α < 0 ∧ (β < 0 ∨ -6 * α < β))) → ¬ MC (T_anomW α β) A_true
```
Table 2 Column `(3)` (`Residual WEC (T_W)`) contradicts or omits this certified scope in four rows:
1. **Row $\alpha > 0, \beta < 0$ (line 106):** Prints `**Open** on \beta+9\alpha \le 0 (App. A static mirror fails WEC)`. **Incorrect:** `anec-m2-iff/src/Main.lean` (`clause_W2` on static plane for $\beta < -9\alpha$ and `clause_A2` on static $\mathrm{AdS}_3$ for $\beta = -9\alpha$) already certifies **Counterexample** (`[Lean: 4D chart]`) for **all** $\alpha > 0, \beta < 0$, including $\beta + 9\alpha \le 0$! (Only *FRW-restricted* or *globally hyperbolic* WEC on $\beta+9\alpha \le 0$ is open—not unrestricted chart $\mathcal T_W$.)
2. **Row $\alpha = 0, \beta \ne 0$ (line 109):** Prints `**Counterexample** for \beta < 0 on static chart (Y/Y/N/N); closed \beta > 0 witness of Thm 1 fails WEC (Y/N/N/Y) [Analytical]`. **Incorrect / incomplete:** `clause_HW1` in `anec-m2-iff/src/Main.lean` (closed hemisphere with $K_0 = 1/(2\beta), C_0 = 1/\beta$, `hemi_family_wec`) already certifies **Counterexample** (`[Lean: 4D chart]`) for $\alpha = 0, \beta > 0$ (and `clause_A1` certifies $\beta < 0$). Failing WEC on the fixed-ratio $C_0 = 2K_0$ recipe (14) does not leave $\alpha = 0, \beta > 0$ without a WEC counterexample!
3. **Row $\alpha < 0, \beta > 0$ (line 107):** Lists WEC counterexamples only for $\varrho \ge 7$ (Theorem 5 / A03i), omitting the certified `[Lean: 4D chart]` WEC counterexample range $\varrho > 6$ (`clause_HW2` in `anec-m2-iff`, closed hemisphere with $F < 0$ somewhere), which settles $\varrho \in (6, 7)$ in Column `(3)` while leaving $(17/6, 6]$ open under WEC and $(2, 7)$ open under NEC+$F>0$ in Column `(4a)`.
4. **Row $\alpha > 0, \beta \ge 0$ (line 105):** Tags WEC counterexamples solely `[Analytical]` (Theorem 2a flat bounces), omitting that `m2_iff` conjunct 2 (`clause_W1`, `clause_HW1`) certifies `¬ MC (T_anomW α β) A_true` across the entire quadrant `[Lean: 4D chart]`.
*Required fix:* Cite conjunct 2 of `MasterConjecture.m2_iff` explicitly in §3 and Appendix B Table B.1, and update all four cells of Table 2 Column `(3)` (distinguishing general-chart $\mathcal T_W$ counterexamples from FRW-restricted or GH+WEC open subcases).

**`R23v2M2` — Substantive (Table 2, Row $\alpha = 0, \beta \ne 0$, Columns `(4a)` and `(4b)`, line 109): Marks non-FRW as `Open`, contradicting `anec-effective-coupling` clause 5.**
Line 109 writes `**Rigidity** algebraically on all FRW_k ...; complete flat static for \beta > 0 [Lean: 4D chart] (Thm 2a); **Open** non-FRW` in Column `(4a)` (and repeats `**Open** non-FRW` in Column `(4b)`). Yet [`anec-effective-coupling/Challenge.lean`](../proofs/anec-effective-coupling/Challenge.lean#L286-L287) (`MasterConjecture.effective_coupling_rung`, clause 5, `[Lean: 4D chart]`, receipts 57/58,60) formally certifies:
```lean
∀ β : ℝ, MC (T_anom 0 β) (A_F 0 β)
```
on **every** spacetime metric of the chart obeying $\mathcal A_F(0, \beta)$—including non-FRW conformally flat metrics with Schouten rank-$\le 1$ remainder! (By clause 1 of the same theorem, at $\alpha = 0$, $D_{kk} = F R_{kk} \ge 0$ and $F > 0$ force $G_{kk} = R_{kk} \ge 0$ pointwise everywhere, hence $\mathcal I \ge 0$ on every null line.)
*Required fix:* Change Columns `(4a)` and `(4b)` of Row $\alpha = 0, \beta \ne 0$ from `Open non-FRW` to **Rigidity** on all $\mathcal A_F$ charts (`[Lean: 4D chart]`, `anec-effective-coupling` clause 5), noting separately that metrics outside the Schouten rank-$\le 1$ class are not admitted by $\mathcal A_F$.

**`R23v2M3` — Substantive (§2.1, Table 4, Row 5, line 215): Mathematically false conformal image $\phi(\Gamma)$ for the open-FRW horospheric null line.**
Table 4 Row 5 defines $\phi = (w\sinh\vartheta, w\cosh\vartheta, y, z)$ with $w = e^{-x}$ and distinguished null line $\Gamma = (t, \vartheta, 0, 0)$ (so $x = \vartheta$, $y = z = 0$, and $w = e^{-\vartheta}$), then prints `Conformal image \phi(\Gamma): (\sinh\vartheta, \cosh\vartheta, 0, 0)`. That omits the factor $w = e^{-\vartheta}$. Moreover, $(\sinh\vartheta, \cosh\vartheta, 0, 0)$ is not even null in Minkowski space: $-d(\sinh\vartheta)^2 + d(\cosh\vartheta)^2 = (-\cosh^2\vartheta + \sinh^2\vartheta)\,d\vartheta^2 = -d\vartheta^2 < 0$ (a timelike hyperbola!). The true conformal image is
$$
\phi(\Gamma) = \bigl(e^{-\vartheta}\sinh\vartheta,\; e^{-\vartheta}\cosh\vartheta,\; 0,\; 0\bigr)
= \tfrac12\bigl(1 - e^{-2\vartheta},\; 1 + e^{-2\vartheta},\; 0,\; 0\bigr),
$$
which is a straight future-directed Minkowski null line segment ($\phi_0 + \phi_1 = 1$, $d\phi_0 = -d\phi_1 = e^{-2\vartheta}d\vartheta > 0$). (The direct $\vartheta - x$ achronality argument in line 217 is unaffected and valid.)
*Required fix:* Replace `(\sinh\vartheta,\cosh\vartheta,0,0)` in Table 4 Row 5 with `(e^{-\vartheta}\sinh\vartheta, e^{-\vartheta}\cosh\vartheta, 0, 0) = \tfrac12(1 - e^{-2\vartheta}, 1 + e^{-2\vartheta}, 0, 0)`.

**`R23v2M4` — Substantive (§4.2, line 428): False second-derivative identity in the closed-FRW corollary of Theorem 3.**
Line 428 asserts: `$v/\cos\eta$ is a convex function of $\tan\eta$ (since $[(v/\cos\eta)']' = (v''+v)\cos\eta = -Y\cos\eta/v \ge 0$)`. As written, $[(v/\cos\eta)']' = (v''+v)\cos\eta$ is algebraically false under either interpretation of the prime:
- With $' = d/d\eta$: $\frac{d^2}{d\eta^2}(v/\cos\eta) = (v'' + v)/\cos\eta + 2\tan\eta\,(v/\cos\eta)' \ne (v'' + v)\cos\eta$.
- With $T = \tan\eta$ and $d/dT = \cos^2\eta\,d/d\eta$:
  $$
  \frac{d}{dT}\!\left(\frac{v}{\cos\eta}\right) = v'\cos\eta + v\sin\eta,
  \qquad
  \frac{d^2}{dT^2}\!\left(\frac{v}{\cos\eta}\right) = (v'' + v)\cos^3\eta = -\frac{Y}{v}\cos^3\eta \ge 0.
  $$
  (Only the mixed derivative $\frac{d}{d\eta}\!\left[\frac{d}{dT}(v/\cos\eta)\right]$ equals $(v''+v)\cos\eta$.)
The convexity conclusion and the resulting de Sitter uniqueness ($d\eta/v = dT/(\sqrt{1+T^2}\,g(T))$, whose divergence at both ends of $(-T_0, T_0)$ forces a positive convex $g(T) = v/\cos\eta$ to be constant) are sound once the identity is corrected.
*Required fix:* Replace `[(v/\cos\eta)']' = (v''+v)\cos\eta = -Y\cos\eta/v \ge 0` with `\frac{d^2}{d(\tan\eta)^2}(v/\cos\eta) = (v''+v)\cos^3\eta = -Y\cos^3\eta/v \ge 0` (and briefly note why $\int dT/(\sqrt{1+T^2}g(T)) = \infty$ at both ends forces constant $g$).

**`R23v2M5` — Substantive (Abstract line 3; Table 2 col `(4b)` lines 106–107; Table 3 lines 120, 122; Theorem 5(1) line 496; Appendix A line 696): Provenance-tier overstatement for the uniform floor $F \ge 1/500$.**
In all three closed/static Lean chart projects—[`anec-effective-coupling-wide/Challenge.lean`](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278), [`anec-effective-coupling-wide2/Challenge.lean`](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281), and [`anec-effective-coupling-static-wide/Challenge.lean`](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276)—the comparator-checked target theorems expose **only** pointwise `A_F` (`0 < 1 - α/3 * scal g x - 4 * β * lam`) and `0 < f`. Neither `1/500` nor any uniform-floor predicate $\mathcal A_{F \ge F_0}$ appears anywhere in those three `Challenge.lean` files! Although internal Bernstein lemmas in `src/Main.lean` / `src/Lemmas/W2PaCert.lean` establish positive rational lower bounds on $P_F$ (and my independent script below verifies $F \ge 1/500$ on all 10 paired endpoints of Table 5), tagging the uniform-floor $F_0 \le 1/500$ claims directly as `[Lean: 4D chart]` (especially in Table 2 Column `(4b)`, lines 106–107, and inside Theorem 5(1), line 496) blurs the comparator-checked `Challenge.lean` specification boundary.
*Required fix:* Tag `¬ MC (T_anomW, A_+)` / `¬ MC (T_anom, A_+)` (pointwise $F > 0, f > 0$) as `[Lean: 4D chart]`, and tag the uniform floor $F \ge 1/500$ (and the tighter enclosures $F \ge 0.0065$ / $0.01$) explicitly as `[Analytical]` / internal-proof Bernstein deductions from the certified witness polynomials.

**`R23v2M6` — Substantive (Table 2, Column `(2)` Global hyperbolicity, lines 106–107): Inconsistent omission of Track B non-FRW Cauchy-chart counterexamples (`A02` and `A02c`) included in Column `(5)`.**
Table 2 Column `(5)` explicitly enters Track B's non-FRW extendible Cauchy-chart counterexamples: `A02c` (`anec-wgh-mirror`, receipts 374/376, `[Lean: 4D chart]`) on $\alpha > 0, \beta < -3\alpha/2$ and `A02` (`anec-wgh-full`, `[Lean: 4D chart]`) on $\alpha < 0, \beta > 3\lvert\alpha\rvert/4$. Both `Challenge.lean` statements explicitly include `A_gh` (`CauchyTime g`) as a conjunctive admissibility hypothesis. Yet Column `(2)` (`Global hyperbolicity (A_gh)`) omits both:
- In Row $\alpha > 0, \beta < 0$ (line 106), Column `(2)` leaves $\beta + 9\alpha \le 0$ as `Open FRW` without stating that on general conformally flat charts `A02c` covers all of $\beta < -3\alpha/2 \supset \{\beta + 9\alpha \le 0\}$, making the entire quadrant $\alpha > 0, \beta < 0$ **Counterexample** for general-chart $\mathcal A_{\rm gh}$ (leaving only *FRW-restricted* $\mathcal A_{\rm gh}$ open on $\beta+9\alpha \le 0$).
- In Row $\alpha < 0, \beta > 0$ (line 107), Column `(2)` cites only closed FRW ($\varrho \ge 7$) and flat Theorem 1 ($\varrho > 9$), omitting that on extendible non-FRW Cauchy charts `A02` covers all $\varrho > 3/4$ (leaving $\varrho \in (0, 7)$ open on FRW and $\varrho \in (0, 3/4]$ open on general charts).
*Required fix:* Record both FRW and general-chart (Track B) status consistently across Columns `(2)` and `(5)` in rows $\alpha > 0, \beta < 0$ and $\alpha < 0, \beta > 0$.

### Minor Findings

**`R23v2M7` — Minor (Table 2 line 105 col `(5)`; §4.1 eq. (24) line 383; Table 6 lines 661, 663): Endpoint strictness at $4617/2339$, Theorem 6 central vs. global $D_2$, and A03i DEC.**
1. Because $c_* \le 4617/2339$ is proved rigid inclusively with a strict uniform determinant margin $\Delta \ge 606549/419430400 > 0$, Table 2 line 105 col `(5)` should write `Open flat in (4617/2339, 2.493)` rather than `[4617/2339, 2.493)` (and by continuity in $M$, the infimum in (24) also satisfies $c_{\rm inf}^{\rm flat} > 4617/2339$ strictly).
2. In Table 6 line 663 (Theorem 6 open vacuum bounce), the `(D_1, D_2)` cell writes `2r_{\rm op} + 1 at 0`. That quantity is the central ratio $\lvert\alpha\rvert\lvert\ddot Y(0)/Y(0)\rvert = \lvert\alpha\rvert\lvert\ddot R(0)/R(0)\rvert$, not the global supremum ratio $D_2 = \lvert\alpha\rvert\lVert\ddot Y\rVert_\infty / \lVert Y\rVert_\infty$ defined in Table 1 (since $\ddot Y(0) > 0$ implies $\lVert Y\rVert_\infty > Y(0)$; e.g. at $r_{\rm op}=1$, $Y(0)=1$, $\lVert Y\rVert_\infty \approx 1.737$, global $D_2 \approx 3.487$ vs. central $3$). Clarify in the cell that this is the central ratio at $t = 0$.
3. In Table 6 line 661 (A03i), residual $D$ is conservatively marked `11??`. My independent 2D exact rational Bernstein script below certifies `2 P_rho - (1-x) P_N > 0` on $[0, 37/2000] \times [0, 1]$ in a single box (min Bernstein coeff $> 2.168$), while SEC fails as $x \to 1$ ($N = 0, \rho > 0$), so A03i actually obeys `1110` (no defect in keeping `11??`, noted as an optional tightening).

**`R23v2M8` — Minor (Table 1 lines 71–92; Table 2 line 109; §§2–6 & Appendix A): Remaining symbol collisions (S10e) and `Y/N` notation inconsistency.**
While v2 cleanly resolved $\chi_{\rm vec}$ vs. $\varrho$, $z_{\rm sc}$ vs. $\tan\eta$, $V(\phi)$ vs. $V_\phi$, and $W_{\rm fl}$ vs. $W_{\rm cl}$ (and repaired all Markdown table bars from R23d), Table 1's claim of "one meaning per symbol" still has six local collisions:
- $U$: curvature invariant $Y + 2X$ (Table 1) vs. $S^3$ embedding coordinates $(U_1,U_2,U_3,U_4)$ (Table 4, §§3.1, 5.1);
- $\mu$: Schouten metric coefficient $\tfrac12\varepsilon X$ (§1.2, §2) vs. inverse width $\mu > 0$ in $a = \cosh(\mu r)^{h/\mu}$ (§3, §3.1);
- $\nu$: inverse variation length $\nu \in \{\mu, c_0\}$ (§3.1) vs. power exponent $\nu > 0$ in $a = \cosh^\nu(ht)$ (§4.1);
- $\xi$: $\tanh^2(\cdot)$ (§3, §3.1) vs. normalized $H^2$ variable $m/M$ (§4.1) vs. Minkowski coordinate $y\cos\eta$ (Appendix A);
- $\zeta$: normalized $\dot H$ variable (§4.1) vs. Minkowski coordinate $y\sin\eta$ (App. A line 696) vs. $\widetilde{\mathrm{AdS}}_3$ radial angle (App. A line 698);
- $d$: Schouten rank-1 coefficient (§1.2), $\tilde\beta + 9\tilde\alpha$ (§3), blowup constant (§4.2), conformal distance (§4.3), $\Lambda\sigma^2/3$ (§5.2), and de Sitter constant $V_g(d)$ (§6.2).
Also standardize `(Y/Y/N/N)` / `(Y/N/N/Y)` in Table 2 line 109 to the `1100` / `1001` notation of Table 6.

---

## 3. Section-by-Section Adversarial Mathematical Audit

- **§2 Master signed warped-product reduction (Lemma 1 & Table 4):** Independently reconstructed from 4D metric components through Christoffel, Riemann, Ricci, scalar curvature, Einstein, $\nabla^2 R$, $\Box R$, $H^{(1)}$, $H^{(3)}$, $T^Q$, $D$, trace (2), Schouten (6), $N$ (8), and $\Pi$ (9) via exact 4th-order multivariate jet arithmetic on all five Table 4 metrics (flat FRW, static plane, closed $S^3$ in stereographic coordinates, static $\mathrm{AdS}_3$ Poincaré, and open horospheric $\mathbb H^3$). Every component matches Lemma 1 identically. Conservation $\Pi' + 3HN = 0$ holds without dividing by $H$; sign-flip duality $(\varepsilon,\alpha,\beta)\mapsto(-\varepsilon,-\alpha,-\beta)$ holds identically. In Table 4, Rows 1–4 conformal pullbacks and null-line images check out; Row 5's conformal map pullback $\Omega^2\phi^*m = -dt^2 + a^2(dx^2+e^{2x}(dy^2+dz^2))$ is correct, but its printed image $\phi(\Gamma)$ drops $w = e^{-\vartheta}$ (**`R23v2M3`**).
- **§3 Unrestricted baseline (Theorem 1 & §3.1):** Equations (13)–(14), the explicit parameter recipes for $L_0, L_1 > 0$ and $M_0, M_1 > 0$ (including the sign of $\tilde\alpha(3-\kappa_{\rm f})(2\kappa_{\rm f}+3) > 0$ for both signs of $\tilde\alpha$), the scale-homogeneous cover ($L_0=26/3, L_1\ge 2/3$; $M_0>2/3, M_1>74/3$), the Nakayama static-plane reduction (line 257), the flat $\alpha=0$ completeness rigidity argument (§3.1.1), the scale lower bound $D_{\max} K_0 \ge (7+2\sqrt{10})/24 \approx 0.55519$ ($D_{\max}\sup\lvert R\rvert > 13.3$, $2D_{\max}c_0^2 > 2.22$), the curved $\alpha=0$ values ($\lvert\beta R\rvert\in[27/2,18)$, $4\lvert\beta\rvert c_0^2 = 6$, $F \in (-2,-1/2]$), and homogeneous curved $\alpha/\beta = 1/28$ giving $f = (1-2\xi)/7$ all verify exactly. However, Theorem 1's prose cites only conjunct 1 of `m2_iff`, while Table 2 misses conjunct 2's WEC classifications (**`R23v2M1`**).
- **§4.1 Complete flat-FRW rigidity (Theorems 2a–2b & A08a.6–10):**
  - Equations (15)–(17) ($9/11$ and $\beta\ge 0, F>0$ Riccati square completions) and (18)–(19) (flat monotone kernel $\Omega_{\rm fl}, Q_{\rm fl}$) check identically across unisolvent polynomial grids.
  - The bounded-expansion end proof (Theorem 2b(2), A08a.6) and integrable-contraction end proof (Theorem 2b(3), A09b §3.1) are mathematically sound: averaging the unweighted numerator $J_{\rm fl}$ avoids scale blowup, $\dot\Psi = N_0 - 6\alpha\dot H^2 \ge 0$ handles $\alpha < 0$ without assuming derivative limits, and the contracting tail conservation step $\dot\rho = 3zN_0 \ge 0 \implies \rho \le 0 \implies (\dot z - \tfrac32 z^2)^{\displaystyle\cdot} \ge z/(2\alpha)$ handles $\alpha > 0$. The $H=-t^3$ ($\alpha=1, \beta=-9$) control verifies $(N_0(0), N_0(1)) = (-12, 246)$, establishing necessity of global NEC in Theorem 2b.
  - Whole-axis overlap (20) ($3\lvert\beta\rvert H^2 \le c$, $12\lvert\alpha\rvert H^2 \le c$, $F \ge 1 - c \ge 2/11$), A08a.7's contracting upper envelope and join polynomial $25K^2\Delta_{\rm join}(M_0) = 27/64 - 3j/4 + (587+768j)j^2$, raising $M$ to $513/200$ ($c = 4617/2339$, strict floor $\Delta \ge 606549/419430400 > 0$), and the $189/95$ fixed-multiplier obstruction (discriminant $-1252$) all verify identically.
  - A08a.8's non-power bounce (22)–(23) passes exact rational conservation $dr_{\rm fl}/dx = -3w_{\rm fl}$ and all seven exact Bernstein positivity tests ($w_{\rm fl}-1/1000$ on 4 cells, $r_{\rm fl}-3/2$, $r_{\rm fl}-gw_{\rm fl}$, $-(g+x)'$, $(g+3x)'$, $-F_x$, and $-g'$ confirming $\lVert Y\rVert_\infty = Y(0)$), with $\inf F = -241/320$, $D_2(0) = 1.2138885$, $3B_{\rm fl}g(0)=2.492015625$, $3B_{\rm fl}=1.3921875$, $p_{\rm sc}'' < -1/10$, and $p_{\rm sc}(87/100) + 5p_{\rm sc}'(87/100)^2 < 2.492964 < 2.493$. A08a.9's power degeneracy ($\widehat\alpha=1/2$, $\widehat\beta=9/8+\delta$, $0 \le \delta \le 5/24$) verifies $c_* = 8/3$, $\inf F = -8(1+\delta)/9$, and residual `1110`.
  - Equation (25) ($Z' \le -Z^2/3$ at $\beta=0$) avoids weighted-completeness assumptions cleanly.
- **§4.2 All-curvature $\alpha > 0$ conditional rigidity (Theorem 3):** Equations (27) and the finite-time blowup argument ($(P_0 v_s - ba^6)' \ge 0$, $(v_s^3 - da^4)' \ge 0$, $(a^{-1/3})' \le -d^{1/3}/3$) are completely rigorous using only the MVT on compact intervals. The open ($k<0$) and flat ($k=0$) corollaries and both necessity controls ($a = e^{t^2/2}$ on $\lvert t\rvert < 1/2$; $a = \sqrt{\cosh 2ht}$ with $F \equiv 0$) check out; the closed ($k=+1$) corollary contains the false derivative identity **`R23v2M4`**, though its convexity conclusion holds.
- **§4.3 Closed-FRW calibration (Theorem 4, A07d/A07j/A07j.3):** Identities (29) and (30) verify across 1536 exact rational jets; clauses 4–5 of `ClosedRigid2.closed_rigid2` match `anec-m2-gh-7/Challenge.lean` exactly; the regular-end arcsine bound $\Xi \le 6S_X$ and $2\beta S_X \le A_{\rm amp}$ ($\varrho < 36/7$ at $A_{\rm amp} \le 9/11$) check out; the noncosine WEC maximum exclusion $S_X \le 1/\beta$ (using arcsine equality to rule out $H=0$ maxima for noncosines) supports $\varrho \le 17/6$ inclusive analytically; A07j.3's eq. (31) lower bound $11/9$ and counterexample $4397/3591 < 1.225$, the $s = 9/20$ value $34817/23670 < 1.49$, the polynomial control $v = 1 - \eta^2 + \eta^4$ ($Y(0)=1, N(0)=26, N(1)=-1582, R \sim +6\eta^8$), and the unshifted free-field bounds ($\beta h^2 < 31/52$, $1 - \beta h^2 > 21/52$) all verify exactly.
- **§5.1 Closed bounces (Theorem 5, Table 5, A03i, A03i.1) & Appendix A:** All five exact conformal lifetimes $L/\pi$ in Table 5 match eq. (35). At all 10 paired endpoints, independent rational Bernstein checks confirm conservation, $F \ge 1/500$, $\rho/\sigma_0^2 \ge 19/10$, $2\rho - N \ge 3\sigma_0^2$ (DEC), and $N > 0$; all reported scale/derivative enclosures in lines 568 and 572–573 match. For A03i (eqs. (37)–(38)), exact arcsine means (`-77617/256000`, `-193/12800`), $\varrho(37/2000) = 16573167/592000 < 28$, $F_\infty(A) = A(9/5 + 57A/4)$, and **full 2D bivariate rational Bernstein positivity** on $[0, 37/2000]\times[0,1]$ all certify (`q_A`, `f_num`, `F_num/A`, `P_rho` in 1 box each; `P_N/A^2` in 13 boxes; plus `DEC_num` in 1 box). A03i.1's fixed-profile obstruction proof and eq. (39)'s calibration crossing inequality are completely rigorous. Full-sphere $\mathbb R\times S^3$ and $\widetilde{\mathrm{AdS}}_3$ analytical extensions (and static mirror SEC `1001`) are sound and clearly segregated from the open-hemisphere and Poincaré charts. See **`R23v2M5`** for the `1/500` provenance tier.
- **§5.2 Open-FRW vacuum bounce (Theorem 6):** Equations (40)–(41), $h_s V_{\rm ode}$ identity, $V_{\rm ode}'$ upper bound, asymptotic $h_*^2 = (\sqrt{1+4r_{\rm op}^2}-1)/(2r_{\rm op}) < r_{\rm op}$, quartic Taylor expansion, $\lvert\alpha R(0)\rvert = 6$, $\lvert\alpha\ddot R(0)/R(0)\rvert = 2r_{\rm op}+1$, and A15's turning-point identity $F = -r_{\rm op}U_s - d/U_s - (p_s-U_s)^2/U_s < 0$ all verify exactly.
- **§6.1–6.3 Scales, scheme normalization, and Table 6:** The action-to-coefficient normalization $\Delta\alpha = -96\pi G_{\rm N}\kappa$ (eq. (43), fixing A09b.4's factor of 2), vector-scheme shift $\kappa = +n_v/(1152\pi^2)$, A08a.10 unshifted mixtures ($n=82, 28$ giving $h^2\ell_{\rm P}^2 = \frac{297}{256}\pi, \frac{297}{160}\pi$), scalar-only scales $(18, 405, 360, 167.0625)\pi/n_s$, and $\varrho = 37/3$ values ($u_* = 2044287/98150000$, $H_\infty^2\ell_{\rm P}^2 \approx 3.926/n$, $R(0)\ell_{\rm P}^2 \approx 113.13/n$) all verify exactly. Table 6's energy-condition bit strings verify across all rows (with minor notes in **`R23v2M7`**).

---

## 4. Lean Provenance Audit (Appendix B)

Read-only on-disk inspection of all 11 projects listed in Table B.1 (no Lean execution performed):

| Project | `Challenge.lean` & `Main.lean` SHA-256 vs. Table B.1 | `SHA256SUMS` & `receipts.json` intact | Exact `Challenge` = `Main` theorem body | Comparator target, axioms, Lean/Mathlib pin | Prose-vs-`Challenge.lean` audit |
| --- | --- | --- | --- | --- | --- |
| `anec-m2-iff` | Exact 64-hex match | Yes (67/71, exit 0) | Exact match | `MasterConjecture.m2_iff`; 3 std axioms; v4.35.0 / `56a00585...` | Conjunct 2 proves WEC counterexamples omitted/contradicted in Table 2 (**`R23v2M1`**) |
| `anec-small-curvature` | Exact 64-hex match | Yes (79/91, exit 0) | Exact match | `MasterConjecture.small_curvature_rung`; 3 std axioms | Clauses 1–3 match Thm 2a(1); $c \le 9/11$ only |
| `anec-effective-coupling` | Exact 64-hex match | Yes (57/58,60, exit 0) | Exact match | `MasterConjecture.effective_coupling_rung`; 3 std axioms | Clauses 2–4 match Thm 2a(2); Clause 5 (`α=0`, all `A_F` metrics) contradicts Table 2 (**`R23v2M2`**) |
| `anec-frw-rigidity-kernels` | Exact 64-hex match | Yes (150/152, exit 0) | Exact match | `FRWRigid.frw_rigidity_kernels`; 3 std axioms | Scalar ODE only; conditional I vs global II accurately distinguished |
| `anec-m2-gh-6` | Exact 64-hex match | Yes (146/148, exit 0) | Exact match | `ClosedRigid.closed_rigid`; 3 std axioms | Scalar ODE on $(\eta_-,\eta_+)$, strict $C_\star\Xi < 3$, $B\to 0$; matches Thm 4 |
| `anec-m2-gh-7` | Exact 64-hex match | Yes (160/167, exit 0) | Exact match | `ClosedRigid2.closed_rigid2`; 3 std axioms | Scalar ODE with shifted $B_s \to 0$, clauses 4–5 match prose verbatim |
| `anec-effective-coupling-wide` | Exact 64-hex match | Yes (120/121, exit 0) | Exact match | `MasterConjecture.effective_coupling_wide`; 3 std axioms | Exposes pointwise `A_F ∧ f > 0`, **not** `F ≥ 1/500` (**`R23v2M5`**) |
| `anec-effective-coupling-wide2` | Exact 64-hex match | Yes (155/161, 34 files) | Exact match | `MasterConjecture.effective_coupling_wide2`; 3 std axioms | 27 lemma modules intact; exposes pointwise `A_F ∧ f > 0`, **not** `F ≥ 1/500` (**`R23v2M5`**) |
| `anec-effective-coupling-static-wide` | Exact 64-hex match | Yes (123/128, exit 0) | Exact match | `MasterConjecture.effective_coupling_static_wide`; 3 std axioms | NEC-only (`T_anom`), pointwise `A_F ∧ f > 0`, **not** `F ≥ 1/500` (**`R23v2M5`**) |
| `anec-m2gh-u3-all` | Exact 64-hex match | Yes (141/142, exit 0) | Exact match | `MasterConjecture.m2gh_open_neg_all`; 3 std axioms | Matches Thm 6 (`T_anomL`, `T_anomW`, `T_anom` with `A_gh`) |
| `anec-wgh-mirror` *(Track B)* | Exact 64-hex match | Yes (374/376, exit 0) | Exact match | `MasterConjecture.wgh_mirror`; 3 std axioms | Proves `A_small ∧ A_gh` counterexample for $\alpha>0,\beta<-3\alpha/2$; omitted in Table 2 col (2) (**`R23v2M6`**) |

All 11 projects have `autoImplicit = false`, `relaxedAutoImplicit = false`, `enable_nanoda = true`, `build_sidecar_matched = true`, Lean `v4.35.0`, Mathlib resolved `rev = 56a005855ea17e0b0958f73ec801ae140b0a1679`, and manifest `inputRev = "v4.35.0"` (the documented stale-manifest mismatch). **R1 (independent clean replay on the pinned toolchain) remains open.**

---

## 5. Primary-Text Literature Audit

Publicly accessible preprints checked via web search and verified against manuscript citations:
1. **Woolgar & Wylie** (arXiv:1707.09058, *J. Geom. Phys.* **132**, 131–145, 2018): Confirmed Theorem 1.6 (null splitting under Bakry–Émery $\mathrm{NCD}(N)$) and the role of weighted ($f$-)completeness in the proof; supports §4.1's caveat that Paper 1's direct Riccati proof avoids weighted-completeness assumptions.
2. **Burwig & Easson** (arXiv:2605.18965v2; arXiv:2510.13971): Confirmed title/scope ("Affine ANEC selects the closed FRW branch for geodesically complete cosmology") for total-Einstein affine ANEC.
3. **Galloway & Solis** (arXiv:gr-qc/0703131, *Class. Quantum Grav.* **24**, 3125–3138, 2007): Confirmed Theorem 1.2 (globally hyperbolic asymptotically de Sitter $\Lambda > 0$ vacuum with a null line is isometric to an **open subset** of de Sitter containing a Cauchy surface) and Theorem 4.1 (non-vacuum matter extension). Accurately contrasted in §1.4 and §4.3.
4. **Folkestad & Hernández-Cuenca** (arXiv:2106.09037, *Class. Quantum Grav.* **38**, 215005, 2021): Confirmed Theorems 1 and 2 (bounded $C^2$ conformal factor $\omega$ and null curvature condition / null completeness). Accurately contrasted in §4.3.
5. **Galloway, Ling & Sbierski** (arXiv:1704.00353, *Commun. Math. Phys.* **359**, 937–949, 2018): Confirmed Theorem 1 (globally hyperbolic and timelike complete spacetimes are $C^0$-inextendible). Correctly applied in §§3.1, 5.1, 5.2 to the full $\mathbb R\times S^3$ and $\mathbb H^3$ completions (and withheld from non-GH static walls and open hemispheres).
6. **Gao & Wald** (arXiv:gr-qc/0007021, *Class. Quantum Grav.* **17**, 4999–5008, 2000): Confirmed Theorem 1 and Corollary 1 (NEC + null generic condition + compact Cauchy surface eliminates late-time particle horizons; exact de Sitter fails genericity). Accurately cited in §4.3.
7. **Graham & Olum** (arXiv:0705.3193, *Phys. Rev. D* **76**, 064001, 2007): Confirmed self-consistent achronal ANEC formulation for semiclassical gravity.
8. **Nakayama** (arXiv:1211.4628): Confirmed domain-wall ansatz $ds^2 = dr^2 + e^{2A(r)}\eta_{\mu\nu}dx^\mu dx^\nu$ and NEC violation vs. modified $c$-function; Paper 1 §3 makes no allegation of error in his Eq. (15) (respecting S01c).
9. **Hawking, Hertog & Reall** (arXiv:hep-th/0010232), **Santos et al.** (arXiv:0708.0411), **Gao, Anderson & Link** (arXiv:2308.11040): Confirmed trace anomaly species weights $(N_S + 11 N_F + 62 N_V)/360$ (Dirac vs. Majorana convention matches §6.1), $f(R)$ energy-condition framework, and order-reduction context.

**Unchecked / Paywalled Primary Sources (S11a still OPEN):** Full primary texts and equations behind publisher paywalls were **not** obtained in this review for **Brown & Cassidy** [8], **Fischetti, Hartle & Hu** [14], **Starobinsky (1980)** [13], **Anderson I–II** [17, 18], and the published journal version of **Parker & Simon** [28] (compared against arXiv preprint `gr-qc/9211002`). Paper 1 Appendix B properly records this S11a blocker and refrains from historical priority claims against these unchecked originals.

---

## 6. Per-Request Disposition Table

| Request ID | Status on v2 (`57a6261f...`) | Assessment & Remaining Action |
| --- | --- | --- |
| **R23a** | **Partial — revise** | Flat-first ordering, shared notation table, and 6-region $\times$ 6-admissibility Table 2 are present, **but** Table 2 has substantive errors in Col (3) (**`R23v2M1`**), Row $\alpha=0$ Cols (4a)–(4b) (**`R23v2M2`**), Col (4b) provenance (**`R23v2M5`**), Col (2) vs Col (5) Track B consistency (**`R23v2M6`**), and endpoint `[4617/2339` (**`R23v2M7`**). |
| **R23b** | **Partial — revise** | Preserves A07d/j and A09b before A03/A04, separates hemisphere from full $S^3$, checks Woolgar–Wylie caveat and static mirror hypotheses separately. Must fix §4.2 closed derivative identity (**`R23v2M4`**), Table 4 Row 5 $\phi(\Gamma)$ (**`R23v2M3`**), and `1/500` provenance (**`R23v2M5`**). |
| **R23c** | **Verified (math); S11a/physics open** | Independent script verified all Table 5 density/DEC/scale/derivative bounds, A03i 2D Bernstein certificates, A08a.7–10, A07j.3, and §6.1 scales (including corrected $\Delta\alpha = -96\pi G_{\rm N}\kappa$). Separate physics report (S12a) and S11a primary texts remain open. |
| **R23d** | **Closed** | All 8 Markdown tables have uniform pipe counts (`\lvert`/`\rvert` used cleanly); equations (1)–(43) and references [1]–[48] are cleanly ordered with zero broken relative links. |
| **R19a–b** | **Closed** | Abstract, Table 3, and §§4.1–4.2 clearly separate conditional signs on $\{Y>0\}$ (Thm 3) from global $N_0 \ge 0$ (Thm 2b, with $H=-t^3$ control), and state exact flat-slice + Woolgar–Wylie caveats. |
| **R1** | **OPEN** | On-disk hashes, `SHA256SUMS`, `receipts.json`, and `Challenge`=`Main` bodies all match, and stale-manifest warning is disclosed; **independent clean pinned replay** remains required. |
| **R2** | **Closed (math)** | Exact dimensionless ratios, species weights, both $\chi_{\rm vec}$ schemes, corrected $\Delta\alpha = -96\pi G_{\rm N}\kappa$, and Planck scales verified. |
| **R3** | **Closed (Track A scope)** | Joint amplitude + derivative diagnostics $(D_1, D_2)$ verified across all FRW families; open simultaneous question explicitly retained; minor clarification on Thm 6 central ratio (**`R23v2M7`**). |
| **R4** | **Closed (Track A scope)** | Hemisphere, Poincaré, and Track B A02/A02c domain cuts explicitly disclosed and separated from global extensions. |
| **R5** | **Closed (math)** | "Residual tensor" terminology enforced; Table 6 tabulates NEC/WEC/DEC/SEC for $G, D, T^Q$ separately (`1`/`0`/`?`); fix `Y/N` slip in Table 2 line 109 (**`R23v2M8`**). |
| **R6** | **Closed (Track A scope)** | Full $\mathbb R\times S^3$ extension, round distance $< L < \pi$, geodesic completeness, and $C^0$-inextendibility rigorously separated from certified hemisphere charts. |
| **R7 / S10a** | **Closed (subject to R23a)** | Single Track A synthesis with one reduction, one notation table, and unified phase map (once **`R23v2M1`–`M2`**, **`M5`–`M6`** are repaired). |
| **R8 / S12c** | **OPEN** | Agent review only; independent human QFT-on-curved-spacetime specialist review remains mandatory before submission. |
| **R9 / S10c** | **Closed** | Title, abstract, and §6.3 explicitly separate this conditional cosmological classification from Alcubierre warp/propulsion (Track C / P05) and reproducibility-pipeline claims. |
| **S01–S04, S08** | **Closed (subject to `R23v2M1`–`M8`)** | All constituent mathematical items (A01 scales/Nakayama, A03 DEC/floors/mirror in App. A, A04 ODE/scales/A15, A08a overlap/bracket/A08a.6–10) are properly integrated; Track B A02 items remain with Paper 2. |
| **S10b,d,e** | **Partial — minor revise** | Physical dictionary and hypothesis precision verified; resolve remaining 6 local symbol collisions in Table 1 (**`R23v2M8`**). |
| **S11a–b** | **S11b verified; S11a OPEN** | Accessible preprints verified; paywalled 1979–84 primary equations remain unchecked and explicitly disclosed as a blocker. |
| **S12a–b** | **OPEN** | This report provides the independent correctness check + runnable calculation on `57a6261f...`; a **separate physical-relevance report** on the same digest (S12a) and clean Lean replay (S12b/R1) remain required. |

---

## 7. Independent Runnable Calculation

### Assumptions & Scope
- **Environment:** Standard-library Python 3.12 (`fractions.Fraction`, `math`, `itertools`, `hashlib`, `json`, `pathlib`, `re`), fresh interpreter, assertions enabled; no manuscript or proof-repo code executed.
- **Exactness:** Part A computes 4th-order exact rational coordinate jets from 4D metrics $g_{ab}$ through $\Gamma^a_{bc}, R^a{}_{bcd}, R_{ab}, R, G_{ab}, \nabla^2 R, \Box R, H^{(1)}, H^{(3)}, T^Q, D$ on all five Table 4 geometries (generic rational jet $(a_0,\dots,a_4) = (3/2, 1/2, -2/3, 5/4, -7/5)$ and $(\alpha,\beta) = (3/7,-5/11)$). Parts B–D use exact rational unisolvent polynomial grids and exact 1D/2D rational Bernstein positivity certificates (sufficient global proofs on compact intervals/boxes, not sampled extrema). Part E hashes on-disk proof files directly. None of these checks constitutes a Lean kernel replay.
- **Command:** `python3 -` with the code block below on stdin.

### Standalone Python Script
```python
import hashlib, json, math, pathlib, re
from fractions import Fraction as F
from itertools import product
from math import comb

# ==============================================================================
# PART A: 4D COORDINATE TENSOR REDUCTION (ALL 5 TABLE 4 GEOMETRIES) + ROW 5 BUG
# ==============================================================================
class Poly4:
    __slots__ = ('c',)
    def __init__(self, c=None):
        if c is None:
            self.c = {}
        elif isinstance(c, (int, F)):
            v = F(c)
            self.c = {(0,0,0,0): v} if v != 0 else {}
        else:
            self.c = {k: F(v) for k, v in c.items() if v != 0 and sum(k) <= 4}
    def __add__(self, o):
        if not isinstance(o, Poly4): o = Poly4(o)
        r = dict(self.c)
        for k, v in o.c.items():
            nv = r.get(k, F(0)) + v
            if nv == 0: r.pop(k, None)
            else: r[k] = nv
        return Poly4(r)
    def __radd__(self, o): return self + o
    def __neg__(self): return Poly4({k: -v for k, v in self.c.items()})
    def __sub__(self, o): return self + (-o if isinstance(o, Poly4) else Poly4(-o))
    def __rsub__(self, o): return Poly4(o) - self
    def __mul__(self, o):
        if not isinstance(o, Poly4): o = Poly4(o)
        r = {}
        for k1, v1 in self.c.items():
            s1 = sum(k1)
            for k2, v2 in o.c.items():
                if s1 + sum(k2) <= 4:
                    k = (k1[0]+k2[0], k1[1]+k2[1], k1[2]+k2[2], k1[3]+k2[3])
                    r[k] = r.get(k, F(0)) + v1*v2
        return Poly4(r)
    def __rmul__(self, o): return self * o
    def val(self): return self.c.get((0,0,0,0), F(0))
    def deriv(self, mu):
        r = {}
        for k, v in self.c.items():
            if k[mu] > 0:
                nk = list(k); nk[mu] -= 1
                r[tuple(nk)] = v * k[mu]
        return Poly4(r)
    def inv(self):
        c0 = self.val()
        u = (self - c0) * (F(1)/c0)
        u2 = u*u; u3 = u2*u; u4 = u2*u2
        return (Poly4(1) - u + u2 - u3 + u4) * (F(1)/c0)

def pvar(mu):
    k = [0,0,0,0]; k[mu] = 1
    return Poly4({tuple(k): F(1)})

def pexp(p):
    assert p.val() == 0
    p2 = p*p; p3 = p2*p; p4 = p2*p2
    return Poly4(1) + p + p2*F(1,2) + p3*F(1,6) + p4*F(1,24)

def inv4(M):
    A = [[M[i][j] for j in range(4)] for i in range(4)]
    I = [[Poly4(1 if i==j else 0) for j in range(4)] for i in range(4)]
    for col in range(4):
        piv = next(r for r in range(col, 4) if A[r][col].val() != 0)
        A[col], A[piv] = A[piv], A[col]; I[col], I[piv] = I[piv], I[col]
        ip = A[col][col].inv()
        for j in range(4): A[col][j] *= ip; I[col][j] *= ip
        for i in range(4):
            if i != col and A[i][col].c:
                fac = A[i][col]
                for j in range(4): A[i][j] -= fac*A[col][j]; I[i][j] -= fac*I[col][j]
    return I

def verify_4d_metric(eps, k_curv, base_idx, g_mat, a_jets, alpha, beta):
    ginv = inv4(g_mat)
    dg = [[[g_mat[i][j].deriv(m) for m in range(4)] for j in range(4)] for i in range(4)]
    Gam = [[[[sum((ginv[i][l]*(dg[l][k][j]+dg[l][j][k]-dg[j][k][l])*F(1,2)
                   for l in range(4) if ginv[i][l].c), Poly4(0))
              for k in range(4)] for j in range(4)] for i in range(4)]]
    Gam = Gam[0]
    Ric = [[sum((Gam[c][b][d].deriv(c) - Gam[c][b][c].deriv(d) +
                 sum((Gam[c][c][e]*Gam[e][b][d] - Gam[c][d][e]*Gam[e][b][c]
                      for e in range(4)), Poly4(0))
                 for c in range(4)), Poly4(0))
            for d in range(4)] for b in range(4)]
    R = sum((ginv[i][j]*Ric[i][j] for i in range(4) for j in range(4) if ginv[i][j].c), Poly4(0))
    g0 = [[g_mat[i][j].val() for j in range(4)] for i in range(4)]
    gi0 = [[ginv[i][j].val() for j in range(4)] for i in range(4)]
    Ric0 = [[Ric[i][j].val() for j in range(4)] for i in range(4)]
    R0 = R.val()
    dR = [R.deriv(m) for m in range(4)]
    HessR0 = [[dR[j].deriv(i).val() - sum(Gam[k][i][j].val()*dR[k].val() for k in range(4))
               for j in range(4)] for i in range(4)]
    BoxR0 = sum(gi0[i][j]*HessR0[i][j] for i in range(4) for j in range(4))
    RicSq0 = sum(gi0[c][e]*gi0[d][f]*Ric0[c][d]*Ric0[e][f]
                 for c in range(4) for d in range(4) for e in range(4) for f in range(4))
    Ein0 = [[Ric0[i][j] - R0*g0[i][j]/2 for j in range(4)] for i in range(4)]
    H1_0 = [[2*HessR0[i][j] - 2*g0[i][j]*BoxR0 + g0[i][j]*R0*R0/2 - 2*R0*Ric0[i][j]
             for j in range(4)] for i in range(4)]
    H3_0 = [[sum(gi0[c][e]*Ric0[i][c]*Ric0[e][j] for c in range(4) for e in range(4))
             - F(2,3)*R0*Ric0[i][j] - F(1,2)*RicSq0*g0[i][j] + F(1,4)*R0*R0*g0[i][j]
             for j in range(4)] for i in range(4)]
    TQ0 = [[-alpha*H1_0[i][j]/6 - beta*H3_0[i][j] for j in range(4)] for i in range(4)]
    D0 = [[Ein0[i][j] - TQ0[i][j] for j in range(4)] for i in range(4)]
    a0, a1, a2, a3, a4 = a_jets
    H = a1/a0
    H1 = (a2*a0 - a1*a1)/(a0*a0)
    H2 = (a3*a0*a0 - 3*a2*a1*a0 + 2*a1**3)/(a0**3)
    H3 = (a4*a0**3 - 4*a3*a1*a0**2 - 3*a2*a2*a0**2 + 12*a2*a1**2*a0 - 6*a1**4)/(a0**4)
    X = H*H + k_curv/(a0*a0); Y = H1 - k_curv/(a0*a0); U = Y + 2*X
    Y1 = H2 + 2*k_curv*H/(a0*a0); Y2 = H3 + 2*k_curv*(H1 - 2*H*H)/(a0*a0)
    U1 = Y1 + 4*H*Y; U2 = Y2 + 4*H1*Y + 4*H*Y1
    ta, tb = eps*alpha, eps*beta
    f_v = 1 - 2*ta*U; F_v = f_v - 2*tb*X
    N_v = -2*Y*F_v + 2*ta*(U2 - H*U1)
    assert N_v == -2*Y*F_v + 2*ta*(Y2 + 3*H*Y1 + 4*Y*(Y + k_curv/(a0*a0) - H*H))
    Pi_v = 3*X - 3*tb*X*X + ta*(3*Y*U - 6*H*U1)
    assert R0 == 6*eps*U
    trTQ = sum(gi0[i][j]*TQ0[i][j] for i in range(4) for j in range(4))
    assert trTQ == alpha*BoxR0 - beta*(F(2,3)*R0*R0 - 2*RicSq0)/2
    for i in range(4):
        for j in range(4):
            assert (Ric0[i][j] - R0*g0[i][j]/6)/2 == eps*X*g0[i][j]/2 - (Y if (i==base_idx and j==base_idx) else 0)
            expD = Pi_v if (i==base_idx and j==base_idx) else (0 if (i==base_idx or j==base_idx) else eps*(N_v - Pi_v)*g0[i][j])
            assert D0[i][j] == expD

a_jets = (F(3,2), F(1,2), F(-2,3), F(5,4), F(-7,5))
alpha, beta = F(3,7), F(-5,11)
r0, r1, r2, r3 = pvar(0), pvar(1), pvar(2), pvar(3)
def make_a(rv):
    a0,a1,a2,a3,a4 = a_jets
    return Poly4(a0) + a1*rv + a2*rv*rv*F(1,2) + a3*rv*rv*rv*F(1,6) + a4*rv*rv*rv*rv*F(1,24)

# 1..5 Table 4 geometries
a = make_a(r0); a2 = a*a
g1 = [[Poly4(0)]*4 for _ in range(4)]; g1[0][0] = Poly4(-1); g1[1][1] = g1[2][2] = g1[3][3] = a2
verify_4d_metric(1, 0, 0, g1, a_jets, alpha, beta)
a = make_a(r1); a2 = a*a
g2 = [[Poly4(0)]*4 for _ in range(4)]; g2[0][0] = -a2; g2[1][1] = Poly4(1); g2[2][2] = g2[3][3] = a2
verify_4d_metric(-1, 0, 1, g2, a_jets, alpha, beta)
a = make_a(r0); a2 = a*a; x,y,z = r1+F(1,2), r2-F(1,3), r3+F(1,4)
s3 = Poly4(4)*((Poly4(1)+x*x+y*y+z*z).inv())*((Poly4(1)+x*x+y*y+z*z).inv())
g3 = [[Poly4(0)]*4 for _ in range(4)]; g3[0][0] = Poly4(-1); g3[1][1] = g3[2][2] = g3[3][3] = a2*s3
verify_4d_metric(1, 1, 0, g3, a_jets, alpha, beta)
a = make_a(r1); a2 = a*a; em2y = pexp(Poly4(-2)*r2)
g4 = [[Poly4(0)]*4 for _ in range(4)]; g4[0][0] = -a2*em2y; g4[1][1] = Poly4(1); g4[2][2] = a2; g4[3][3] = a2*em2y
verify_4d_metric(-1, 1, 1, g4, a_jets, alpha, beta)
a = make_a(r0); a2 = a*a; e2x = pexp(Poly4(2)*r1)
g5 = [[Poly4(0)]*4 for _ in range(4)]; g5[0][0] = Poly4(-1); g5[1][1] = a2; g5[2][2] = g5[3][3] = a2*e2x
verify_4d_metric(1, -1, 0, g5, a_jets, alpha, beta)
# Table 4 Row 5 conformal image check at theta = 1/2
th = 0.5
v_printed = (math.cosh(th), math.sinh(th))
norm_printed = -v_printed[0]**2 + v_printed[1]**2
v_true = (math.exp(-2*th), -math.exp(-2*th))
norm_true = -v_true[0]**2 + v_true[1]**2
assert abs(norm_printed - (-1.0)) < 1e-15 and abs(norm_true) < 1e-15
print("PART A OK: all 5 Table-4 4D metrics matched Lemma 1; Row 5 printed phi(Gamma) norm =", round(norm_printed, 6), "(timelike), true norm =", norm_true)

# ==============================================================================
# PART B: FLAT-FRW RIGIDITY, 4617/2339, 189/95, A08a.8 BERNSTEIN, A08a.9
# ==============================================================================
def p_trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0: p.pop()
    return p if p else [F(0)]
def p_add(a, b): return p_trim([(a[i] if i<len(a) else F(0))+(b[i] if i<len(b) else F(0)) for i in range(max(len(a),len(b)))])
def p_sub(a, b): return p_trim([(a[i] if i<len(a) else F(0))-(b[i] if i<len(b) else F(0)) for i in range(max(len(a),len(b)))])
def p_mul(a, b):
    r = [F(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i+j] += x*y
    return p_trim(r)
def p_scale(a, c): return p_trim([x*c for x in a])
def p_deriv(a): return [F(0)] if len(a)<=1 else p_trim([a[i]*i for i in range(1,len(a))])
def p_eval(a, x):
    s = F(0)
    for c in reversed(a): s = s*x + c
    return s
def p_comp_lin(p, c0, c1):
    res = [F(0)]; lin = [F(c0), F(c1)]
    for c in reversed(p): res = p_add(p_mul(res, lin), [c])
    return res
def to_bern(p):
    d = len(p)-1
    return [sum(p[j]*F(comb(k,j), comb(d,j)) for j in range(k+1)) for k in range(d+1)]
def bern_range(p, a=F(0), b=F(1), nsub=1):
    lo = hi = None
    for i in range(nsub):
        bc = to_bern(p_comp_lin(p, a+(b-a)*F(i,nsub), (b-a)*F(1,nsub)))
        lo = min(bc) if lo is None else min(lo, min(bc))
        hi = max(bc) if hi is None else max(hi, max(bc))
    return lo, hi

for H, d, e, g, A, B in product(range(-2,3), range(-1,2), range(-1,2), (-1,1), (-1,1), (-1,1)):
    U = d+2*H*H; U1 = e+4*H*d; U2 = g+4*d*d+4*H*e
    N = -2*d*(1-2*A*U-2*B*H*H) + 2*A*(U2 - H*U1)
    rho = 3*H*H - 3*B*H**4 + 3*A*(U*d - 2*H*U1)
    drho = 6*H*d - 12*B*H**3*d + 3*A*(U*e - d*U1 - 2*H*U2)
    assert drho + 3*H*N == 0
    b9 = B + 9*A
    J = 2*H - F(4,3)*b9*H**3 - 2*A*(e + 6*H*d)
    dJ = (2 - 4*b9*H*H)*d - 2*A*(g + 6*d*d + 6*H*e)
    assert dJ - 3*H*J == -N - 6*H*H + 4*b9*H**4

def qdet(M, s, r, xi, z):
    k = 2 - r*M*xi
    return s*(k - 3*M*(1-r)*z) - (s*k/2 - 1)**2
M0, M1 = F(64,25), F(513,200)
for K in map(F, range(1, 5)):
    t = K - F(7,8)
    assert 25*K*K*qdet(M0, 2, F(5,8)/K, 2*K-1, 2-2*K) == F(27,64) - 3*t/4 + (587 + 768*t)*t*t
c1 = 9*M1/(4+3*M1)
margin_4617 = 3 - (M1/M0)**2*(3 - F(21,1600))
assert c1 == F(4617,2339) and margin_4617 == F(606549, 419430400) > 0
C_obs = F(189,95); B_obs = F(7,2); A_obs = F(1); M_obs = 4*C_obs/(9 - 3*C_obs)
jets = [(4*B_obs*p/(3*M_obs*(1-2*A_obs*(d+2*p))), 4*B_obs*d/(3*M_obs*(1-2*A_obs*(d+2*p))))
        for p, d in [(0, C_obs/(3*B_obs)), (C_obs/(4*B_obs), C_obs/(12*B_obs))]]
for s, x in product(map(F,(1,2,3)), map(F,(0,1,2))):
    d0, d1 = [qdet(M_obs, s, 1-x/s, h, v) for h, v in jets]
    assert 472*d0 + 4096*d1 + (s+63*x-48)**2 == 8*(-7 + 20*(s-2) - 59*(s-2)**2)

P_np = [F(1790,1000), F(146,1000), F(103,1000), F(63,1000), F(66,1000), F(75,1000)]
g_np = p_mul([F(1), F(-1)], P_np); ug = p_deriv(g_np); vg = p_deriv(ug); xp = [F(0), F(1)]
Lfl, Bfl = F(33,160), F(297,640)
w_fl = p_add(p_add([F(-1)], p_scale(xp, 2*Bfl)),
             p_scale(p_add(p_add(p_scale(g_np, 6), p_scale(p_mul(xp, ug), 6)),
                           p_add(p_scale(p_mul(g_np, ug), 2),
                                 p_scale(p_mul(xp, p_add(p_mul(ug, ug), p_mul(g_np, vg))), 4))), Lfl))
r_fl = p_scale(p_add(p_sub(xp, p_scale(p_mul(xp, xp), Bfl)),
                     p_scale(p_sub(p_sub(p_mul(g_np, g_np), p_scale(p_mul(xp, g_np), 6)),
                                   p_scale(p_mul(p_mul(xp, g_np), ug), 4)), Lfl)), 3)
assert p_deriv(r_fl) == p_scale(w_fl, -3)
F_fl = p_sub(p_sub([F(1)], p_scale(p_add(g_np, p_scale(xp, 2)), 2*Lfl)), p_scale(xp, 2*Bfl))
assert bern_range(p_sub(w_fl, [F(1,1000)]), nsub=4)[0] > 0
assert bern_range(p_sub(r_fl, [F(3,2)]), nsub=1)[0] > 0
assert bern_range(p_sub(r_fl, p_mul(g_np, w_fl)), nsub=1)[0] > 0
assert bern_range(p_scale(p_deriv(p_add(g_np, xp)), -1), nsub=1)[0] > 0
assert bern_range(p_deriv(p_add(g_np, p_scale(xp, 3))), nsub=1)[0] > 0
assert bern_range(p_scale(p_deriv(F_fl), -1), nsub=1)[0] > 0
assert bern_range(p_scale(ug, -1), nsub=1)[0] > 0
assert p_eval(F_fl, F(1)) == F(-241, 320)
assert 2*Lfl*abs(p_eval(g_np, F(0))*p_eval(ug, F(0))) == F(12138885, 10000000)
p_sc = p_scale(p_add(g_np, p_scale(xp, 2)), 6*Lfl)
assert bern_range(p_deriv(p_deriv(p_sc)), nsub=1)[1] < F(-1, 10)
x0 = F(87, 100); v0 = p_eval(p_sc, x0); vp0 = p_eval(p_deriv(p_sc), x0)
assert v0 == F(199437053908021875, 80000000000000000) and v0 + 5*vp0*vp0 < F(2493, 1000)
print(f"PART B OK: c1={c1} (margin={margin_4617}), 189/95 disc=-1252, A08a.8 c*<{float(v0+5*vp0*vp0):.7f}, infF={p_eval(F_fl,F(1))}")

# ==============================================================================
# PART C: CLOSED CALIBRATION (THM 4, A07j.3) & THM 3 CLOSED COROLLARY DERIVATIVE
# ==============================================================================
c_t, s_t = F(3,5), F(4,5); t_t = s_t/c_t
v_v, v1_v, v2_v = F(7,11), F(-5,13), F(19,17)
d2_dT2 = (v2_v + v_v) * c_t**3
d_deta_d_dT = (v2_v + v_v) * c_t
d2_deta2 = (v2_v + v_v)/c_t + 2*t_t*(v1_v*c_t + v_v*s_t)/(c_t*c_t)
assert d2_dT2 != d_deta_d_dT and d2_deta2 != d_deta_d_dT
assert F(1,3) + (F(1,3) + 2*F(1,2))**2 / (6*F(1,2) - 1 - 2*F(1,100)*F(1,4)) == F(4397, 3591)
Cs_t = 2*F(249,100) - 4; s_t9 = F(9,20); ds_t = 6*s_t9 - 2*s_t9**2 - Cs_t
assert Cs_t/3 + (Cs_t/3 + 2*s_t9)**2 / ds_t == F(34817, 23670)
for a,b,s,v,u,z,j,j1,T in product((-1,0),(-1,1),(0,F(1,2),1),(-1,1),(-1,1),(-1,1),(-1,1),(-1,1),(-1,1)):
    Cs = 2*b+4*a; W = u+v*T; Xi = (u-v*T)**2+2*v**2*T**2+6*v**2; X = u**2+v**2; Y = -v*(z+v)
    Y1 = -u*(z+v)-v*(j+u); Y2 = -z*(z+v)-2*u*(j+u)-v*(j1+z)
    rc1 = 2*v*u*Y1+v**2*Y2-4*(u**2+v*z)*Y-4*v*u*Y1
    N = -2*(1-Cs*X-2*a*Y)*Y + 2*a*rc1
    T1 = 1+T**2; W1 = z+v+T*W
    Q1 = -F(1,3)*u**4-v*u**2*z-3*v**2*u**2-v**3*z-(T**2*T1+T1)*v**4-(F(1,3)*T**3+T)*4*v**3*u
    B1 = 2*a*rc1 + 2*(u*W+v*W1) + 2*Cs*Q1
    assert B1 == N + F(2,3)*(3-Cs*Xi)*W**2 - 4*a*Y**2
    ba = -a
    Bs1 = B1 + 4*ba*s*(2*v*u*W**2*T + 2*v**2*W*W1*T + v**2*W**2*T1)
    Qs = 1-(2*Cs-2*ba*s)*v**2-(2*Cs-2*ba*s*(1-s))*v**2*T**2+(F(4,3)*Cs+4*ba*s)*v*W*T-F(1,3)*Cs*W**2
    assert Bs1 == N + 2*W**2*Qs + 4*ba*(Y - s*v*W*T)**2
print(f"PART C OK: Thm 4 (29)-(30) x1536 jets, A07j.3=4397/3591, Thm 3 closed d2/dT2={(v2_v+v_v)*c_t**3} != (v''+v)cos={(v2_v+v_v)*c_t}")

# ==============================================================================
# PART D: TABLE 5 (ALL 10 ENDPOINTS), A03i 2D BERNSTEIN, THM 6 (40)-(41)
# ==============================================================================
def closed_polys(K, q_c, A_v, B_v):
    q = [F(c) for c in q_c]; x = [F(0),F(1)]; omx = [F(1),F(-1)]; qp = p_deriv(q)
    h_n = p_sub(q, p_scale(p_mul(omx, qp), 2)); q2 = p_mul(q,q); q4 = p_mul(q2,q2)
    Xn = p_add(p_mul(x, p_mul(h_n,h_n)), p_scale(p_mul(omx, q4), F(1,K*K)))
    dh = p_sub(p_mul(p_deriv(h_n),q), p_mul(h_n,qp))
    Yb = p_sub(p_add(p_mul(h_n,q), p_scale(p_mul(x,dh), 2)), p_scale(q4, F(1,K*K)))
    Yn = p_mul(omx, Yb); Un = p_add(Yn, p_scale(Xn, 2))
    fn = p_sub(q2, p_scale(Un, 2*A_v)); Fn = p_sub(fn, p_scale(Xn, 2*B_v))
    U1b = p_sub(p_mul(p_deriv(Un),q), p_scale(p_mul(Un,qp), 2))
    dU1 = p_sub(p_mul(p_deriv(U1b),q), p_scale(p_mul(U1b,qp), 3))
    U2b = p_scale(p_add(p_mul(p_mul([F(1),F(-3)],U1b),q), p_scale(p_mul(p_mul(x,omx),dU1), 2)), 2)
    HU1b = p_scale(p_mul(p_mul(x,h_n),U1b), 2)
    PN = p_add(p_scale(p_mul(Yb,Fn), -2), p_scale(p_sub(U2b, HU1b), 2*A_v))
    Pr = p_add(p_sub(p_scale(p_mul(Xn,q2),3), p_scale(p_mul(Xn,Xn),3*B_v)),
               p_sub(p_scale(p_mul(Yn,Un),3*A_v), p_scale(p_mul(omx,HU1b),6*A_v)))
    assert p_scale(p_sub(p_mul(p_deriv(Pr),q), p_scale(p_mul(Pr,qp),4)), 2) == p_scale(p_mul(h_n,PN), -3)
    return q2, q4, Fn, Pr, PN

t5_rows = [
    (F(10), F(14), 680, [1000,-820,485,-446,289,-129], (2631,1813), F(174023,174080)),
    (F(14), F(20), 760, [1000,-558,223,-195,109,-57], (2229,1517), F(194423,194560)),
    (F(20), F(28), 821, [1000,-388,101,-88,38,-24], (1759,1238), F(52535,52544)),
    (F(7), F(17,2), 616, [1000,-1080,868,-980,1035,-1008,669,-235], (3282,2609), F(1261335,1261568)),
    (F(17,2), F(10), 615, [1000,-1069,817,-890,898,-850,550,-194], (2674,2212), F(628277,629760)),
]
for r0, r1, K, qc, (s0, s1), Lexp in t5_rows:
    assert sum(F(qc[j])*F(comb(2*j,j), 4**j) for j in range(len(qc)))/K == Lexp
    for rr, ss in [(r0,s0), (r1,s1)]:
        u = F(ss, 100000); b = rr*u
        q2, q4, Fn, Pr, PN = closed_polys(K, qc, -u, b)
        assert bern_range(p_sub(Fn, p_scale(q2, F(1,500))), nsub=8)[0] > 0
        assert bern_range(p_sub(Pr, p_scale(q4, F(19,10))), nsub=8)[0] > 0
        assert bern_range(p_sub(p_sub(p_scale(Pr,2), p_mul([F(1),F(-1)],PN)), p_scale(q4,3)), nsub=8)[0] > 0
        assert bern_range(PN, nsub=16)[0] > 0

def b_trim(p): return {k: v for k, v in p.items() if v != 0}
def b_add(a, b):
    r = dict(a)
    for k, v in b.items(): r[k] = r.get(k, F(0)) + v
    return b_trim(r)
def b_sub(a, b):
    r = dict(a)
    for k, v in b.items(): r[k] = r.get(k, F(0)) - v
    return b_trim(r)
def b_mul(a, b):
    r = {}
    for (i1,j1), v1 in a.items():
        for (i2,j2), v2 in b.items():
            k = (i1+i2, j1+j2); r[k] = r.get(k, F(0)) + v1*v2
    return b_trim(r)
def b_scale(a, c): return b_trim({k: v*c for k, v in a.items()})
def b_dx(a): return b_trim({(i,j-1): v*j for (i,j), v in a.items() if j > 0})
def b_divA(a, p):
    assert all(i >= p for i, _ in a)
    return {(i-p, j): v for (i,j), v in a.items()}
def bern2d_min(poly, a0, a1, x0, x1):
    da = max(i for i,_ in poly); dx = max(j for _,j in poly)
    wa, wx = a1-a0, x1-x0
    c = [[F(0)]*(dx+1) for _ in range(da+1)]
    for (i,j), val in poly.items():
        pa = [comb(i,r)*(a0**(i-r))*(wa**r) for r in range(i+1)]
        px = [comb(j,s)*(x0**(j-s))*(wx**s) for s in range(j+1)]
        for r in range(i+1):
            va = val*pa[r]
            if va:
                for s in range(j+1): c[r][s] += va*px[s]
    tmp = [[sum(c[i][j]*F(comb(q_i,j),comb(dx,j)) for j in range(q_i+1) if c[i][j])
            for q_i in range(dx+1)] for i in range(da+1)]
    return min(sum(tmp[i][q_i]*F(comb(p_i,i),comb(da,i)) for i in range(p_i+1) if tmp[i][q_i])
               for p_i in range(da+1) for q_i in range(dx+1))
def cert2d(poly, Amax):
    st = [(F(0), Amax, F(0), F(1))]; boxes = 0
    while st:
        a0,a1,x0,x1 = st.pop()
        if bern2d_min(poly, a0, a1, x0, x1) > 0: boxes += 1
        else:
            if (x1-x0) >= (a1-a0)/Amax:
                xm = (x0+x1)/2; st += [(a0,a1,x0,xm), (a0,a1,xm,x1)]
            else:
                am = (a0+a1)/2; st += [(a0,am,x0,x1), (am,a1,x0,x1)]
    return boxes

P0 = [F(-7400,2000), F(16180,2000), F(-2174,2000), F(-1880,2000), F(389,2000)]
P1 = [F(-415,100), F(668,100), F(5020,100), F(-2246,100), F(-4027,100)]
w_arc = [F(comb(2*j,j), 4**j) for j in range(5)]
assert sum(P0[j]*w_arc[j] for j in range(5)) == F(-77617, 256000)
assert sum(P1[j]*w_arc[j] for j in range(5)) == F(-193, 12800)
Amax = F(37, 2000)
assert (F(1,2)*(1+F(11,5)*Amax-F(57,4)*Amax*Amax))/Amax == F(16573167, 592000)
qA = b_trim({(0,0):F(1), **{(1,j):P0[j] for j in range(5)}, **{(2,j):P1[j] for j in range(5)}})
al_p = {(1,0):F(-1)}; be_p = {(0,0):F(1,2),(1,0):F(11,10),(2,0):F(-57,8)}
xb = {(0,1):F(1)}; omxb = {(0,0):F(1),(0,1):F(-1)}; om3xb = {(0,0):F(1),(0,1):F(-3)}
qAp = b_dx(qA); hAb = b_sub(qA, b_scale(b_mul(omxb, qAp), 2))
qA2 = b_mul(qA,qA); qA4 = b_mul(qA2,qA2)
XAb = b_add(b_mul(xb, b_mul(hAb,hAb)), b_mul(omxb, qA4))
dhA = b_sub(b_mul(b_dx(hAb),qA), b_mul(hAb,qAp))
YAb = b_sub(b_add(b_mul(hAb,qA), b_scale(b_mul(xb,dhA),2)), qA4)
YAn = b_mul(omxb, YAb); UAn = b_add(YAn, b_scale(XAb, 2))
fAn = b_sub(qA2, b_scale(b_mul(al_p, UAn), 2)); FAn = b_sub(fAn, b_scale(b_mul(be_p, XAb), 2))
U1A = b_sub(b_mul(b_dx(UAn),qA), b_scale(b_mul(UAn,qAp), 2))
dU1A = b_sub(b_mul(b_dx(U1A),qA), b_scale(b_mul(U1A,qAp), 3))
U2A = b_scale(b_add(b_mul(b_mul(om3xb,U1A),qA), b_scale(b_mul(b_mul(xb,omxb),dU1A),2)), 2)
HU1A = b_scale(b_mul(b_mul(xb,hAb),U1A), 2)
PNA = b_add(b_scale(b_mul(YAb,FAn),-2), b_scale(b_mul(al_p, b_sub(U2A,HU1A)), 2))
PrA = b_add(b_sub(b_scale(b_mul(XAb,qA2),3), b_scale(b_mul(be_p, b_mul(XAb,XAb)),3)),
            b_sub(b_scale(b_mul(al_p, b_mul(YAn,UAn)),3), b_scale(b_mul(al_p, b_mul(omxb,HU1A)),6)))
boxes_A03i = [cert2d(p, Amax) for p in (qA, fAn, b_divA(FAn,1), PrA, b_divA(PNA,2), b_sub(b_scale(PrA,2), b_mul(omxb,PNA)))]
for r, h, p, qv, U in product((F(1,2),1,2), (-1,1), (-1,1), (-1,1), (F(1,2),1)):
    D = h*h-U; E = p+U
    Lode = D + r*D*D + U*U + 2*U*h*h + 6*h*h*p + 2*h*qv - p*p
    Fode = -(1+2*r*D)*E - 3*h*qv - 6*p*p - 2*p*U + 2*h*h*U + 2*U*U
    Vode = 2*qv + 6*h*p + (2 - 2*(r-1)*U)*h + F(4,3)*r*h**3
    assert h*Vode - (p*p + (1-U)*(r+(r+1)*U) + h*h + F(r,3)*h**4) == Lode - r
    Cop = F(1,6)*(r-1)**2 + 4*(r+1)
    assert 2*Fode+6*p*p+6*h*qv+4*(r-1)*h*h*U+(2-2*(r-1)*U)*p+4*r*h*h*p == Cop*U*U - 2*U - F(1,6)*((r-1)*U - 6*p)**2
    d_tp = (r+1)*U*U - U - p*p
    F_tp = 1 + 2*(p-U) - 2*r*U
    assert F_tp == -r*U - d_tp/U - (p-U)**2/U
print(f"PART D OK: Table 5 (10/10 endpoints F>=1/500, rho>=19/10, DEC>=3, N>0), A03i 2D boxes={boxes_A03i}, Thm 6 (40)-(41)+A15 verified")

# ==============================================================================
# PART E: LEAN PROVENANCE & STATEMENT AUDIT (ALL 11 PROJECTS IN APPENDIX B)
# ==============================================================================
root = pathlib.Path('/home/ben/git/exotic_matter')
paper_p = root / 'research/papers/frw-anec-classification.md'
paper_sha = hashlib.sha256(paper_p.read_bytes()).hexdigest()
text = paper_p.read_text()
b1_block = re.search(r'\*\*Table B\.1\.\*\*.*?\n\n(.*?)\n\n', text, flags=re.S).group(1).splitlines()[2:]
matched_projs = 0
floor500_in_challenge = []
for line in b1_block:
    proj = re.search(r'\[\`([^`]+)\`\]', line).group(1)
    h_ch, h_mn = re.findall(r'`([0-9a-f]{64})`', line)
    d = root / 'research/proofs' / proj
    ch_bytes = (d / 'Challenge.lean').read_bytes()
    mn_bytes = (d / 'src/Main.lean').read_bytes()
    assert hashlib.sha256(ch_bytes).hexdigest() == h_ch
    assert hashlib.sha256(mn_bytes).hexdigest() == h_mn
    rec = json.loads((d / 'receipts.json').read_text())
    assert all(hashlib.sha256((d/k).read_bytes()).hexdigest() == v for k, v in rec['sha256'].items())
    if '500' in ch_bytes.decode(): floor500_in_challenge.append(proj)
    matched_projs += 1
ch_iff = (root / 'research/proofs/anec-m2-iff/Challenge.lean').read_text()
ch_eff = (root / 'research/proofs/anec-effective-coupling/Challenge.lean').read_text()
assert '¬ MC (T_anomW α β) A_true' in ch_iff
assert '(∀ β : ℝ, MC (T_anom 0 β) (A_F 0 β))' in ch_eff
print(f"PART E OK: manuscript={paper_sha[:16]}..., {matched_projs}/11 Lean projects matched SHA-256 & receipts, 1/500 in Challenge.lean={floor500_in_challenge}")
```

### Exact Observed Output
```text
PART A OK: all 5 Table-4 4D metrics matched Lemma 1; Row 5 printed phi(Gamma) norm = -1.0 (timelike), true norm = 0.0
PART B OK: c1=4617/2339 (margin=606549/419430400), 189/95 disc=-1252, A08a.8 c*<2.4929637, infF=-241/320
PART C OK: Thm 4 (29)-(30) x1536 jets, A07j.3=4397/3591, Thm 3 closed d2/dT2=8856/23375 != (v''+v)cos=984/935
PART D OK: Table 5 (10/10 endpoints F>=1/500, rho>=19/10, DEC>=3, N>0), A03i 2D boxes=[1, 1, 1, 1, 13, 1], Thm 6 (40)-(41)+A15 verified
PART E OK: manuscript=57a6261f36c3e488..., 11/11 Lean projects matched SHA-256 & receipts, 1/500 in Challenge.lean=[]
```
