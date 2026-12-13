# corner.md — the corner {α = 0, β < 0}, NEC law, chart A_gh: fully formal (task #334 CORNER-LEAN, worker Wgh; auditor AuditH)

**STATUS: FORMAL (plain verify id 166 accepted, exit_code 0; see the VERIFY line at the end).** Project `anec-corner-nec-gh`, root `MasterConjecture.corner_nec_gh`. Challenge /tmp/r2_334/chal.lean (273 lines, sha256 14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c), statement audit AuditH SOUND #1620, locked after the whole-file scratch check was clean. Lines 1-261 are byte-identical to the locked `anec-wgh-full` Challenge (Master prelude, IsRicEigen/A_small [unused here], IsCausalFD/CauchyTime/A_gh).

## 0. Theorem (Lean)
`theorem corner_nec_gh (β : ℝ) (hβ : β < 0) : ¬ MC (T_anom 0 β) A_gh`.
Reading: for every β < 0 the Master Conjecture fails for the anomaly model with α = 0 (T^Q = −β ⁽³⁾H; classical part Ein − T^Q smooth, symmetric, conserved, pointwise NEC) on spacetimes whose chart time x⁰ is a Cauchy time. So the cell "α = 0, β < 0 | NEC | A_gh (chart)" of m2gh.md §20 moves from "FALSE [H + chart INFERENCE]" to FALSE [L], with no hand bridge.
Does NOT certify: the WEC law (the classical part is (3/(2L²))g on the wave region: negative energy density); the physical reading (the chart is the extendible lens region of anec-wgh-full, null-incomplete off the axis); small curvature (R = −12/L² on the wave region); that T^Q is a quantum stress tensor (decision 7).

## 1. Witness (as formalised)
L := √(−2β). Minkowski Cartesian p = (t, z, x, y), s = t + z.
- T(x) := smoothTransition(x − ln 2) (0 for x ≤ ln 2, 1 for x ≥ ln 2 + 1, monotone); P(x) := −x + ∫₀ˣ T; P′ = −1 + T ∈ [−1, 0], P″ = T′ ≥ 0, P ≥ P(ln 2 + 1).
- U(p) := fb(s) + 1 + (P(x) − P(ln 2 + 1))/L ≥ 1 (fb = the compactly supported bump of anec-wgh-full), w := −ln U, h := e^{2w}η = U⁻²η, g := φW^*h on the lens chart φW of anec-wgh-full, S := Ein g, Γ := the s-axis in affine parameter (`ΓW w`).
- Where eˣ < 2: U = fb(s) + const − x/L exactly (Ripple's conformally flat Siklos AdS_L wave, ripple_findings §1; algebra AuditH #1497). Where s² ≥ 1: U = 1 + B(x), static plane. The chart image lies in the union (`region_W`).
- This differs from the profile proposed in the findings file only in the transition function: ∫ smoothTransition instead of y·expNegInvGlue(y) (convexity and |P′| ≤ 1 are then immediate from monotonicity and 0 ≤ T ≤ 1; no second derivative of expNegInvGlue is needed). The proposed profile did not fail; it was not tried.

## 2. Key identity (Lean `scl_null` + `nec_alg`; sympy residual 0 before Lean, math_python /tmp/r2_334/a.py, b.py)
For U = A(s) + B(x) > 0, g = U⁻²η and every η-null v (v_s := v⁰ + v¹):
(Ein − T^Q[0, β])(v, v) = −4β A″B″ v_s² + (2 + 4β B′²)(A″ v_s² + B″ v_x²)/U.
With L² = −2β and B′ = (−1 + T)/L: 2 + 4βB′² = 2(1 − (1 − T)²) ≥ 0. On eˣ < 2: T = 0, B″ = 0, so the form is 0 (NEC with equality). On s² ≥ 1: A″ = 0, form = 2(1 − (1 − T)²)(T′/L) v_x²/U ≥ 0. This is the criterion "Hess_(s,x) u ⪰ 0 where |u_x| < 1/L" that AuditH flagged as not audited (#1620): it is now a Lean lemma for separable U. `nec_alg` is closed by `linear_combination` with the two cofactors computed by sympy `reduced` modulo (η(v,v), U·U⁻¹ − 1).

## 3. Lean layout (Main 3945 lines, /tmp/r2_334/Main.lean)
1. lines 1-261 Challenge prelude; then sections N (naturality under a chart) and C (conformal metrics e^{2w}η) of anec-wgh-full, textually unchanged.
2. NEW section J: `PlaneW w` (w smooth, ∂₁w = ∂₀w, ∂₃w = 0), jets `Jg w m n := ∂₀^m ∂₂^n w` as iterated coordinate derivatives, `pd_Jg` (from Schwarz), and the jet-expression machinery of anec-wgh-full (`JE`, `ev`, `pd_ev`, `ric_wW`, `scal_wW`, `ein_wW`, `h3_wW`, `divS_ein_wW`, `divS_h3_wW`, `rvv_wW`) re-instantiated for an ARBITRARY w in `PlaneW` (generated from the verified text by substitution Jt ε γ f ↦ Jg w, script /tmp/r2_334/gen.py; the ⁽¹⁾H part, the sign kernel, E_nn and the rescaling section are dropped). So div Ein = 0 and div ⁽³⁾H = 0 are Lean theorems for every conformal factor w(t + z, x).
3. `tq_null`, the bump fb, lens, G1, R4 (chart), R6 (IsSpacetime, ConfFlat, CauchyTime for every w), R7a (geodesics under a chart map): unchanged from anec-wgh-full.
4. G7b: the axis section of anec-wgh-full made generic: `AxisOK w` (PlaneW; e^{2w} ≥ m > 0 on the axis; ∂_s w, ∂_s² w vanish on the axis for s² ≥ 1; ∂_s w ≠ 0 somewhere) ⇒ `ΓW_geod`, `ΓW_null`, `ΓW_achronal`, `ΓW_anec` (integrable, anec = −∫2 w_s² S′² < 0).
5. W0-W4 new: `stress_pull`, `divS_lin`, symmetry lemmas (from R9); profile T, P (`Pw_ge`); separable functions (`pd_sep`, `hess_sep`); w = −ln U (`pd_nlog`, `pd2_nlog`, `ric_nlog`: Ric = 2∂∂U/U + η(□U/U − 3|∂U|²/U²), `scal_nlog`: R = 6U□U − 12|∂U|²); `nec_alg`, `scl_null`, `nec_C`, `SclC_*`, `axisOK_C`; root.

## 4. Checks
- Challenge: lean_check 0 errors, 1 sorry (5.5 s); AuditH SOUND #1620 for the exact text.
- Each new section scratch-checked against a stubbed base (rel_path src/Scratch_r2_anec-corner-nec-gh.lean); whole Main: ok, 0 errors, 0 sorry, 46.4 s. No `sorry`, `axiom`, `set_option`, `native_decide`, macros.
- Repairs (honest list): `I` is a Mathlib notation (unit interval) — renamed to `iU`; `Set.left_mem_Ici` does not exist (used `Set.mem_Ici.2 le_rfl`); one `rw` needed explicit function arguments (`pd_const_mul`); one rewrite order (`deriv2_Bw` before `deriv_Bw`); a shadowed variable in the generic axis lemmas. No mathematical dead end.

**VERIFY: FORMAL.** `proof_submit_lemma` accepted (axioms propext, Classical.choice, Quot.sound); `proof_verify` plain id 166: **accepted, exit_code 0** (nanoda, lean-default); solution sha256 9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01 (= /tmp/r2_334/Main.lean, 3945 lines, one file). Final-source re-check and paranoid: AuditH (requested on the board).
