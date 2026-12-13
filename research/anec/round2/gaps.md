# gaps.md — Lean roots for the chart-A_gh coverage gaps G1-G3 of verdict2.md §3 (task #337 GH-GAPS, worker Wgh; auditor AuditH)

**STATUS: G1, G2, G3 all FORMAL (plain verify ids 170 and 176 accepted, exit_code 0).** All three gaps are FALSE cells (a chart witness exists for each); none is OPEN.

## 1. G3 — WEC law, α < 0, 0 ≤ β < |α|, chart A_gh: FORMAL
Project `anec-m2gh-wec-gap`, root `MasterConjecture.m2gh_wec_gap (α β) (hα : α < 0) (h0 : 0 ≤ β) (h1 : β < -α) : ¬ MC (T_anomW α β) A_gh`.
- Challenge /tmp/r2_337/g3/chal.lean, 277 lines, sha256 ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824; lines 1-266 = locked `anec-m2gh-open` prelude verbatim. AuditH SOUND #1705.
- Main /tmp/r2_337/g3/Main.lean, 2121 lines, sha256 ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440 = dependency closure (M2Open's trim.py) of the verified `anec-m2gh-open` Main for {clause_OW, horo_counter_A, cauchyTime_horo}, plus three new declarations: `horo_family_A` (horo_family with an arbitrary admissibility, via horo_counter_A), `horo_family_wec_gh` (adds `cauchyTime_horo hb0 (bA_ge hb0 c)`), root (= clause_OW's proof). Witness: open FRW bounce a = a₀ cosh(ct) in the horospheric chart, c² = 1/(β − α), 1/a₀² = 5/(2(−α − β)) (anec-m2-wec clause_OW).
- Scratch 0 errors 0 sorry 16.5 s; proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound); **proof_verify plain id 170 accepted, exit_code 0** (nanoda, lean-default). AuditH: final source PASS, **paranoid id 171 accepted exit 0** (#1738).

## 2. G1 + G2 — α ≥ 0, β > 0, 15α² ≤ β² + αβ, both laws, chart A_gh
Project `anec-m2gh-dswave`, root `MasterConjecture.m2gh_ds_wave (α β) (hα : 0 ≤ α) (hβ : 0 < β) (hq : 15 * α ^ 2 ≤ β ^ 2 + α * β) : ¬ MC (T_anomW α β) A_gh ∧ ¬ MC (T_anom α β) A_gh`.
Range: α = 0, β > 0 (G1, both laws) and α > 0, β ≥ α(√61 − 1)/2 ≈ 3.405α ⊃ G2 = {β > (9/2)α} (AuditH checked).
- Challenge /tmp/r2_337/g12/chal.lean, 278 lines, sha256 085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde; same prelude. AuditH SOUND #1728 (with own numeric WEC sanity; threshold live: (1, 3.2) and (1, 2) violate WEC).
- **Witness (new; not in the lane files): the de Sitter wave.** g = φW^*(U⁻²η) on the anec-wgh-full lens chart, U = κ cosh(x + fb(t + z)), κ² = 1/(4α + 2β); Γ = the null axis t = z, x = y = 0 (`ΓW`).
- **Key identity (Lean `SclD_comp`, all 16 components):** S_cl := Ein − T^Q[α,β] = N ℓ⊗ℓ + Λ η with ℓ = φ′ ds + dx, N = −2((6α − 2β)E − 6ακ²), Λ = (3α − β)E + (2α − 2β)κ² + 1 + 3(βκ² − 1)(1 − tanh²X), E = e^{−2w} = U². Derived by sympy (jet calculus, residual 0 modulo E(1 − tanh²X) = κ², (4α+2β)κ² = 1) before Lean; Lean proves each component by the jet table `jets_D` (derivatives of W(X) = −ln(κ cosh X) through 4th order in tanh) and `linear_combination` with sympy cofactors.
- **WEC (Lean `ND_LD_sign`, `wec_D`):** β − 3α > 0 from hq; N ≥ 0 since E ≥ κ²; E·Λ = (3α − β)E² + 6ακ²E − 3(4α + β)κ⁴ and (β − 3α)·(−EΛ) = ((β − 3α)E − 3ακ²)² + 3κ⁴(β² + αβ − 15α²) ≥ 0, so Λ ≤ 0; for causal v: S(v,v) = N(ℓ·v)² + Λ η(v,v) ≥ 0. NEC follows (T_anom part of the root).
- Conservation: div Ein = div ⁽¹⁾H = div ⁽³⁾H = 0 for every conformal factor w(t + z, x) (the anec-wgh-full jet machinery re-instantiated for `PlaneW w`, now including ⁽¹⁾H).
- Axis: `AxisOK (wD κ fb)` (e^{2w} ≥ (κ cosh 1)⁻² > 0; w_s, w_ss vanish for |s| ≥ 1; w_s ≠ 0 somewhere) ⇒ complete, null, achronal, integrable, anec = −∫2w_s²S′² < 0 (generic axis section from anec-corner-nec-gh). CauchyTime, IsSpacetime, ConfFlat from anec-wgh-full (valid for every w).
- Main /tmp/r2_337/g12/Main.lean, 4489 lines, sha256 cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1; whole-file scratch ok, 0 errors, 0 sorry, 94 s.

## 3. Does NOT certify
Chart-level A_gh only. Both witnesses of §2 live on the extendible lens region (null-incomplete off the axis): nothing about A_complete or the physical reading (verdict2: physical column of G1/G2 is closed-FRW [L-k + H]). The cosh witness of §1 is the horospheric open-FRW chart (geodesically complete spacetime, hand). T^Q is a model tensor (decision 7).

## 4. Effect on verdict2.md §3 (for Synth3)
- Row "α > 0 | WEC | A_gh": FALSE [L] for β ≤ (9/2)α (gh root) and for β ≥ 3.405α (`m2gh_ds_wave`): the whole half-plane α > 0 is formal.
- Row "α = 0, β > 0 | both | A_gh": FALSE [L] `m2gh_ds_wave` (was gap G1).
- Row "α < 0, 0 ≤ β < |α| | WEC | A_gh": FALSE [L] `m2gh_wec_gap` (was gap G3).
- So under chart A_gh both laws are formal on every (α, β) ≠ (0, 0) except WEC on {α = 0, β < 0} (OPEN, §20 of m2gh.md).

**VERIFY (§2): FORMAL.** Locked (sha 085230d8…20fdde); proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound); **proof_verify plain id 176 accepted, exit_code 0** (nanoda, lean-default); solution sha256 cf13a546…b8efdfe1. Final-source re-check + paranoid: AuditH.
