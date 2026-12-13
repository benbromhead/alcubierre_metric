# small5.md — Theorem A kernel; Theorem B: MC[T_anom, A_bdd′] TRUE in every sign sector; what remains of A_small ∧ A_complete (tasks #131/#137/#153, Small5/Small5-2/SmallB; auditors RefG-2, AuditH)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, S_cl := Ein − T^Q.
g = ψ⁻²η on the chart, η = −2 ds du + dx² + dy². On N = {u = u₀}: k = ψ²∂_s (affine null), v := ψ_s, q := ψ_u,
h := |∇⊥ψ|², f := 1 − (α/3)R, τ := ψΔ⊥ψ + 2vq − h (screen trace of the Schouten tensor), D := ψ²v² (= θ², θ = k ln(1/ψ)).

## 0. Verdict
1. **Theorem A kernel: FORMAL.** Project `anec-small-complete-3`, root `BentEndComplete.bent_end_complete`, Challenge sha
   7a7d2552…c8158 (RefG-2 SOUND #748), submit accepted, **plain verify id 130 accepted exit 0** (reconciled by one poll after
   the restart), **paranoid id 132 accepted exit 0** (AuditH #800, 6 kernels), solution sha 1c4229aa (399 lines).
   Statement: α < 0, β ≠ 0, c(46|α| + 20|β|) ≤ 3|β|, ψ > 0 three times differentiable on ℝ, the three A_small(c) bounds;
   Q ≤ 0 on ℝ ⇒ ∫₀ᵗψ⁻² → +∞ (t → +∞); Q ≥ 0 ⇒ ∫ₜ⁰ψ⁻² → +∞ (t → −∞). Certifies: the unseen end of a bent profile is
   null complete (small4 item 1, steps (i)-(v)). Not certified: tensor reduction E(n,n) = ξ²P + φ″n_s²Q (sympy), seen-end
   completeness (from A_complete, hand), Small's plane theorem (FORMAL `anec-small-plane`).
2. **THEOREM B: TRUE for every (α, β); kernel FORMAL at jet level.** Project `anec-small-bdd-2`, root
   `WeightedHyperplane.weighted_hyperplane`, Challenge sha e0f2e0ad…98ab (AuditH SOUND #842), submit accepted (axioms
   propext, Classical.choice, Quot.sound), **plain verify id 137 accepted exit 0**, solution sha 37118bc8…5e64 (886 lines;
   read with proof_status file=src/Main.lean); **paranoid id 138 accepted exit 0** (AuditH #860, 6 kernels). Clauses (N3 = ℝ×ℝ×ℝ ∋ (s, x, y); a JET is 16
   functions p = ψ, v, vs = ψ_ss, q, qs = ψ_us, px, py, pxx, pyy, vx, vy, vxx = ψ_sxx, vyy, f, fs, fss with the 17
   line-derivative relations `IsJet`; q and f are free functions):
   (1) **Weighted NEC identity** with genuine derivatives: G, U (twice), J₁, J₂ are differentiable along ∂_s, ∂_x, ∂_y and
   **Sk = ∂_sG − ∂_s²U + ∂_xJ₁ + ∂_yJ₂ − (6f − 4βB)ψ²v²**, where Sk := 2(f − 2βτ)ψ³ψ_ss − (ψ⁴f_ss + 2ψ³vf_s) + 4βψ⁴|∇⊥v|²
   (= S_cl(k,k), small2 item 2), G := ψ³v(6f − 4β(ψΔ⊥ψ − h + vq)), U := ψ⁴f, J := 2β∇⊥(ψ⁴v²) − 20βψ³v²∇⊥ψ,
   B := 7ψΔ⊥ψ + 6h + 3qv + ψψ_us.
   (2) **Divergence-form Liouville theorem on ℝ³:** δD ≤ ∂_sG − ∂_s²U + ∂_xJ₁ + ∂_yJ₂, δ > 0, D ≥ 0, G² ≤ K²D,
   J_i = 2β∂_iF − Dm_i, |F| ≤ M₂D, all 15 functions continuous and bounded ⇒ D ≡ 0.
   (3) **Theorem B (jet level):** all 16 jet functions continuous and bounded, ψ > 0, Sk ≥ 0 and 6f − 4βB ≥ δ > 0 on the
   whole hyperplane ⇒ ψ_s ≡ 0 on it.
   **New proof of (2) (replaces the doubling recursion; AuditH redid it by hand, #842).** c(t) := 1/(1+t²): |c′| ≤ c,
   |c″| ≤ 6c, ∫c < ∞. ω := c(ks)c(εx)c(εy), 0 < k ≤ 1. Multiply by ω, integrate over ℝ³, integrate by parts in each
   coordinate direction (Mathlib `integral_bilinear_hasLineDerivAt_right_eq_neg_left_of_integrable`):
   δ∫ωD ≤ −∫ω_sG − ∫ω_ssU + 2β∫(ω_xx + ω_yy)F + ∫(ω_xm₁ + ω_ym₂)D. Pointwise: |ω_sG| ≤ kω|G| ≤ ω(δD/4 + K²k²/δ) (Young),
   |ω_ssU| ≤ 6k²U₀ω, transverse terms ≤ (24|β|M₂ε² + 2ε sup|m|)ωD ≤ (δ/4)ωD for ε small (the transverse ABSORPTION:
   here exponential transverse growth is excluded). So (δ/2)∫ωD ≤ (K²/δ + 6U₀)k²∫ω = O(k), and ω_k ≥ ω₁ for k ≤ 1:
   ∫ω₁D = 0, D ≡ 0 by continuity. No Cauchy–Schwarz, no growth bound on W, no |v| ≤ V. (3) = (1) + (2) with D = ψ²v²,
   F = ψ⁴v² (≤ C²D), m_i = 20βψψ_i, G² = D(ψ²K_G)².
   **Corollary (rung).** A_bdd′[α,β;c] := g = ψ⁻²η on all of ℝ⁴ (ConfFlat with φ = id), ψ smooth, ψ ≤ M, first and second
   chart derivatives of ψ bounded, and at every point |α||R| ≤ c, |β|(15ψ|D²ψ|_op + 6|Dψ|²) ≤ c (Euclidean chart norms).
   For c < 1 (c₀ = 9/10), in the null frame of any spatial rotation of the chart: |B| ≤ 15ψ|D²ψ|_op + 6|Dψ|²,
   6f − 4βB ≥ 6 − 6c > 0; (3) on every null hyperplane ⇒ ψ constant along every null line ⇒ dψ = 0 ⇒ g flat, S = 0.
   **MC[T_anom α β, A_bdd′(9/10)] is TRUE for every (α, β), rigid (only flat members; anec = 0).** NEC is used in one null
   direction per hyperplane; no lower bound on ψ.
   LEVELS (decision 7 wording, AuditH #842): Lean = clauses (1)-(3). NOT Lean: (a) the tensor reduction S_cl(k,k) = Sk
   (sympy residual 0 by Small2 + RefD #591, RefG-2 #760, AuditH #800/#842, each with own code from the Challenge
   formulas); (b) the Corollary glue above (hand; AuditH PASS #800); (c) REGULARITY: clause (3) assumes all 16 jet
   functions bounded, i.e. for f = 1 − αR/3 also the chart derivatives of ψ of orders 3 and 4 (reading A_bdd″ := A_bdd′ +
   bounded 3rd/4th derivatives: Lean + (a) + (b)). Under A_bdd′ itself (C²_b) the same inequality holds by hand: insert a
   compact cut-off ζ_ρ → 1, integrate by parts on compact support, let ρ → ∞ (G, U, F, Dm bounded; monotone convergence
   for the δωD term); AuditH's repair #800.
   HONEST READING (RefG-2 #760/#761): A_bdd′ demands that the conformal chart is ALL of Minkowski with ψ bounded above;
   the rung is true by collapse to flat members.
3. **A_bdd′ versus A_small ∧ A_complete (spec item 3; hand, formula VERIFIED §1 script A). AUDIT: AuditH #863 PASS
   ((I1)-(I3), witness clauses, script B reproduced independently with identical numbers; the chart-independence of the
   closed-FRW clause stays INFERENCE).**
   (I1) A_bdd′(c) ⇒ A_complete: null geodesics are η-lines with dλ = ψ⁻²dσ ≥ M⁻²dσ.
   (I2) A_bdd′(c) ⇒ A_small(c): ψ²R_ab = 2ψψ_ab + η_ab(ψ□ψ − 3N), N = η(dψ,dψ); a real eigenvalue of g⁻¹Ric is
   λ = 2ψμ + ψ□ψ − 3N with μ a real eigenvalue of η⁻¹D²ψ, so |λ| ≤ 6ψ|D²ψ|_op + 3|Dψ|², |β||λ| ≤ c/2.
   Hence **A_bdd′(c) ⇒ A_small(c) ∧ A_complete; Theorem B is a sub-rung of the literal rung** (MC is monotone, master.md
   clause 1). (I3) The converse fails as a predicate on metrics: ψ = (1 + ε²x²)^{1/4} is A_small ∧ A_complete for small ε
   (∫ψ⁻² = ∞ on every null line) with ψ unbounded; bent profiles ψ(x + φ(s)) have |D²ψ| ∋ ψ′φ″ unbounded at fixed Ricci
   eigenvalues (small4 item 1); B's gradient part (25/2)h − 10qv = 5N + (15/2)h is not a curvature scalar.
   Theorem B is hyperplane-local: for one Γ it needs its hypotheses only on the null hyperplane through Γ, in any Lorentz
   frame of η (B and the hypotheses are invariant under boosts along k).
   **Witnesses against A_bdd′ (which clause fails):**
   - cosh bounce (M2 witness): |α||R| ≥ 3 > c₀ everywhere (chart independent); also FORM (conformal image a slab).
   - RefD's W_D, W_GH on the tube / on U_d: FORM (the conformal image contains no full null hyperplane, audit-D 3.7), and
     chart-independently by (I1): they are null-incomplete. Their formulas extended to all of ℝ⁴: W_D: ψ = e^{−w}
     unbounded (w ∋ −(3/2)ε²|x⊥|²): clause ψ ≤ M. W_GH (w = F + γF², F = εf(s)eˣ): ψ ∈ (0, 1], |ψ_x| ≤ 0.47 on N —
     bounded (CORRECTION of the earlier line "ψ or ∇ψ unbounded on N"); what fails is MEMBERSHIP in T_anom and smallness:
     VERIFIED §1 script B (ε = 0.02, β = 2, γ = 9/20, N = {u = 0}): Sk ≥ 0 at all grid points with F ≤ 0.08 (agrees with
     RefD), Sk < 0 first at F ≈ 0.097 (min Sk/F² = −13.8), 6f − 4βB down to −10.4 (F ≈ 0.95), |αR| = 2.6 at F = 0.5.
     By Theorem B this is forced: no extension with bounded jets keeps both NEC(k) and 6f − 4βB ≥ δ on a full hyperplane.
   - Closed FRW (k = +1: α = 0, β > 0; α < 0, β = −9α; Feff's Λ-vacuum violators): on ℝ × S³, outside ConfFlat charts
     (feff3 item 5). On the Minkowski diamond of the Einstein cylinder g = ψ⁻²η on all of ℝ⁴ with
     ψ = √((1+u²)(1+v²))/(2a) (u, v = t ∓ r): clause ψ ≤ M fails (and |Dψ| unbounded); chart-independently by (I1): every
     such chart is null-incomplete (hand; INFERENCE for charts other than the diamond/hemisphere).
   - Flat FRW with ∫dt/a = ∞ at both ends and a ≥ a_min (conformal-time chart): admitted by form; then Theorem B gives
     a ≡ const. So GH's complete flat bounces violate a smallness clause (consistent with Small's flat theorem, c₀ = 9/11).
4. **Literal A_small(c₀) ∧ A_complete, αβ ≠ 0: OPEN.** Settled inside it: bent class α < 0 (Theorem A); plane-symmetric
   and FRW_k (Small); every member whose null hyperplane through Γ satisfies Theorem B's hypotheses in some Lorentz frame.
   Not settled: (a) conformal image not containing the hyperplane (developing map not onto); (b) ψ unbounded on N
   (A_complete gives only ∫ψ⁻² = ∞ on lines); (c) the gradient part of B large at small curvature (conformal-gauge
   freedom: special conformal maps change ψ, B, not the curvature). §2 records why the method stops there.

| class | A | verdict | level |
|---|---|---|---|
| bent ψ(x + φ(s)), α < 0 | A_small(c_A(r)) ∧ A_complete | TRUE, rigid | identities sympy + hand; kernels FORMAL (plain 130, paranoid 132; `anec-small-plane`) |
| all (α, β), g = ψ⁻²η on ℝ⁴ | A_bdd′(9/10) | TRUE, rigid (flat) | kernel FORMAL `anec-small-bdd-2` (plain 137, paranoid 138); tensor reduction sympy ×3; glue hand; audited |
| αβ ≠ 0, general conformally flat | literal A_small ∧ A_complete | OPEN | — |

## 1. Checks (math_python, /tmp/r2_153.py, deleted after use; earlier: /tmp/r2_137.py)
- Jet form of the identity (ψ(s,x,y), free q(s,x,y), f(s,x,y), symbolic β): `residual: 0` for
  G_s − U_ss + ∂_xJ₁ + ∂_yJ₂ − (6f − 4βB)ψ²v² − Sk; weight: `c1+2tc^2: 0`, `c2: 0` (c″ = c²(−2 + 8t²c)).
- Script A: `rho formula residual: True` (ψ²Ric = 2ψ Hess ψ + η(ψ□ψ − 3N) for generic ψ(s,u,x,y)).
- Script B (extended W_GH, 49 × 321 grid, 30 digits): `min Sk/F^2: -13.8229 at s=-6, x=10.5, F=0.24365`,
  `min 6f-4bB: -10.3951 at F=0.950362`, `smallest F with Sk<0: 0.0968836`, `Sk>=0 for all grid points with F<=0.08: True`,
  `psi range, max|psi_x|: 3.3e-280764 0.46373`, `|alpha R| at F=0.5: 2.6009`.
- Earlier (Small5-2): `B - curvature form: 0` (B = (7/2)(ρ_xx + ρ_yy) − (13/12)tr ρ + ½ρ_us + (25/2)h − 10qv),
  `tau - Schouten screen trace: 0`, `R_kk - 2 p^3 p_ss: 0`. Second-order limit ψ = 1 + w₁: −6v² + 2βΔ⊥v² + ∂_s(…),
  RefD/Small's ∫S⁽²⁾ = 2βΔ⊥V − 6V; absorption threshold = growth rate e^{x√(3/β)} of the second-order obstruction.

## 2. What Theorem B does not say; why the method stops (for a successor on item 4; argument-level INFERENCE, AuditH #863)
- Not a statement about literal A_small (item 4) nor about quantum fields (decision 7).
- The multiplier ψ⁴ is FORCED (hand): multiplying E = Sk/ψ⁴ by ψ^m leaves (m − 4)ψ^{m−1}v f_s, which no divergence
  absorbs for a free scalaron f; so B, including its gradient part, is determined. Multipliers ψ⁴f^b bring β f^{b−1}∇⊥f·∇⊥v²
  (transverse gradient of R, not controlled by A_small).
- The natural measure is physical: ψ²v² ds d²x = θ² dλ dA_g. A cut-off in the affine parameter λ or in physical
  transverse distance (needed when ψ is unbounded: F/D = ψ²) brings ∇⊥λ = −2∫ψ⁻³∇⊥ψ ds and ∫ωψ⁴, which A_small ∧
  A_complete do not bound (tried: ω = c(ks)c(ε(s)x)c(ε(s)y) with ψ ≤ M(1+|s|)^a: the term ε′/ε ~ a/|s| does not vanish as
  k → 0). INFERENCE: a Möbius-covariant version would be Theorem B on null CONES (a hyperplane is a cone with vertex at
  infinity); not worked out.
- Violator route (small3 §4 (b)): boosted scalaron packets with transverse boost growth; nothing constructed. A violator
  must fail Theorem B's hypotheses on EVERY full hyperplane through its line, with NEC intact.

## 3. Lean records
- `anec-small-complete-3`: plain 130 accepted, paranoid 132 accepted (AuditH #800). Source /tmp/r2_131/main.lean.
- `anec-small-bdd` (older last step `CutoffLiouville.cutoff_liouville`, Challenge sha 41418f78…733b0, RefG-2 SOUND #760):
  submit accepted, plain 131 accepted exit 0, paranoid 133 accepted (AuditH #800), solution sha e4edae8a. Superseded by
  clause (2) of `anec-small-bdd-2` (no recursion needed) but still valid.
- `anec-small-bdd-2`: locked sha e0f2e0ad3c4cdb044d0d7a634c4b54480df2b7b4b36febf602fa51019a1598ab; plain 137 accepted
  exit 0 (nanoda, lean-default); AuditH final-source re-check PASS (#850); paranoid id 138 accepted exit 0 (#860).
  Proof layout: weight lemmas (`cw`, `sc0/1/2`), product weights `W3` with line derivatives, `ibp`, `intg`,
  `energy_step`, `liouville_cb`, tactic macros `ld`/`cb` (line-derivative / bounded-continuity closure), `jet_core`.

## 4. Final lines per rung
MC[T_anom α β, A_small(c_A(r)) ∧ A_complete] on the bent class, α < 0: TRUE, rigid; kernels FORMAL (plain 130 + paranoid 132; `anec-small-plane`), reduction sympy + hand (RefF PASS).
MC[T_anom α β, A_bdd′(9/10)], every (α, β): TRUE, rigid (flat only); kernel FORMAL `anec-small-bdd-2` (plain 137, paranoid 138) at jet level, tensor reduction sympy ×3, glue hand (AuditH PASS); Lean covers the C⁴_b reading A_bdd″, the C²_b reading by a hand cut-off.
MC[T_anom α β, A_small(c₀) ∧ A_complete] literal, αβ ≠ 0: OPEN; A_bdd′ ⇒ A_small ∧ A_complete, so Theorem B is a proved sub-rung; α = 0: TRUE (small2, FORMAL plain 113).
