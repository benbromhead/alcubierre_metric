# reduced5.md — Lean kernel of RefD's globally hyperbolic small-curvature witness W_GH; M3 for smooth non-analytic families; ratio lemma (task #116, lane RO5; auditors RefD statement, RefB3 final source + paranoid)

STATUS: FORMAL. Project `anec-wgh-kernel`, root `WghKernel.wgh_kernel`, Challenge 143 lines, sha256 1f935b39781451f3c5f79684699670f1db7fd825bff37e3d48b687733cba860b (copy /tmp/r2_116/chal.lean). Statement audit by RefD: SOUND (#593). `proof_submit_lemma` accepted on the first call, axioms [propext, Classical.choice, Quot.sound]. `proof_verify` plain id 116: **accepted, exit_code 0** (nanoda, lean-default). Solution sha256 7690759aac6f6a8c66b4e181ff6be894c3bdcd0c0d6cc18d315a1b491843cab4 (1030 lines, `import Mathlib`, Challenge definitions first and in order; copy /tmp/r2_116/main.lean). Final-source re-check + paranoid: RefB3 (pending).

## 0. Verdict
1. **The kernel of RefD's exact witness W_GH (audit-D.md §3.7) is Lean-verified.** α = −1, g = e^{2w}η, w = G_γ(F) = F + γF², F = ε f(s) eˣ, f Gaussian. By the exact identity (Ein − T^Q[−1,β])(n,n) = ξ²P + (ln f)″ n_s² Q (computer algebra, NOT Lean; RefD script f, re-run RefB3 #502, brackets GH2/RefD #574; I re-checked P = 2Fe^{−2G}Pbr, Q = −2Fe^{−2G}Qbr for generic γ, sympy residual 0):
   - clause 1: for EVERY 1/4 < γ < β/3 there is F₀ > 0 with P ≥ 0, Q ≤ 0 on (0, F₀], hence the null form ξ²P + L n_s²Q ≥ 0 for every L ≤ 0 (log-concave f). This covers the whole wedge β > (3/4)|α| (α = −1), not only the instance β = 2.
   - clause 2 (sharpness): if P ≥ 0, Q ≤ 0 on some (0, F₀], then 1/4 ≤ γ ≤ β/3, so β ≥ 3/4: the threshold (3/4)|α| is exact for this family.
   - clause 3: U_d (Minkowski null coordinates, I⁺/J⁺ algebraic) is open, contains the null axis Γ₀, is causally convex in point form (p, q ∈ U_d, z ∈ J⁺(p) ∩ J⁻(q) ⇒ z ∈ U_d), satisfies x² + y² < 2d₀(√(1+s²) + 2d₀), and no two axis points are chronologically related.
   - clause 4: f(s)eˣ(1 + s²) is bounded on U_d (so F and all curvature components, which are F × polynomials of degree ≤ 2 in s/ℓ², are O(ε) there).
   - clause 5: on Γ₀ (γ ≥ 0, every ε, ℓ > 0) the affine parameter λ(s) = ∫₀ˢ e^{2w} is a bijection ℝ → ℝ (complete), 2ψψ″ and ψ′² are integrable, ∫2ψψ″ = −2∫ψ′² < 0 (ψ = e^{−w}).
2. **Consequence (Lean kernel + listed hand steps, §2): `MC[T_anom α β, A_small(c) ∧ A_GH-region]` is FALSE for every α < 0, β > (3/4)|α| and every c > 0**, where A_GH-region = "the spacetime is a causally convex open region of Minkowski (hence globally hyperbolic) carrying a conformally flat metric". This is NOT the literal chart predicate A_gh = CauchyTime of decision GH (no chart ℝ⁴ → U_d is constructed; Bernal–Sánchez splitting, INFERENCE, audit-D §3.7). It is not `¬ MC` in the Master chart language.
3. **M3, smooth non-analytic families (clauses 6, 7): FALSE beyond all orders, kernel Lean-verified.** With α = εα̂ (a = |α̂|), λ = √(εa), F_ε = e^{−1/ε} f(s/λ) e^{x/λ}: for every F₀ > 0 and all small ε, F_ε(1 + (s/λ)²) ≤ F₀ on the FIXED domain U_d (clause 6), so each member is an exact NEC solution of T_anom(εα̂, εβ̂) on U_d (hand: scaling w ↦ w(·/λ)); G_γ(F_ε(p)) = o(εᴺ) for every point p and every N (clause 7: the formal family is Minkowski, all Taylor coefficients vanish); on Γ₀ the member is exactly clause 5's form with amplitude e^{−1/ε} > 0 and width ℓλ, so its ANEC integral is < 0 for every ε > 0. Hence RO4's clause 6 ("A = 0 for families analytic in ħ") is sharp: analyticity cannot be weakened to smoothness. (The amplitude e^{−1/ε} replaces RO4's e^{−c/√ε}; both work, e^{−1/ε} = Mathlib's `expNegInvGlue`.)
4. **Ratio lemma (clause 8, RO4 §2, family F, unrelated to W_GH):** q″ → Q > 0, q′/v → Q, q/v² → Q/2 as v → −∞ and u > 0 ⇒ for all sufficiently negative v the null form (q″u²/2)nv² + q nu² + 2(q′u + κ)nu nv is negative at some nu, nv ≥ 0. The asymptotic step of RO4's "F has no globally hyperbolic home" is now Lean; Lemma C (causal-homotopy lifting) is still hand (audited PASS #573).

## 1. What Lean certifies and what it does NOT
Certified (clauses 1-8 above, as real analysis / Minkowski point-set statements).
NOT certified (hand / CAS; RefD wording #593):
- (H1) the identity E_nn = ξ²P + (ln f)″n_s²Q and the conformal formulas of audit-D §3.1 against the Master prelude's tensors (CAS: RefD c5 jet validation, three independent derivations);
- (H2) null geodesics of e^{2w}η are η-null lines with dλ/ds = e^{2w}; ANEC = ∫R_kk dλ = ∫2ψψ_ss ds (R_ss = −2(w_ss − w_s²) on the axis);
- (H3) Minkowski J⁺ via causal curves = the algebraic `Cau`; a timelike curve of e^{2w}η is η-timelike, so clause 3e gives achronality of Γ₀ in (U_d, g); causally convex open ⇒ globally hyperbolic;
- (H4) A_small from clause 4/6: |αR| and |β|·|real eigenvalues of R^a_b| ≤ C·F(1 + s²/ℓ⁴) (row-sum bound on eigenvalues), so ε small gives every c > 0;
- (H5) scaling: w(x) ∈ T_anom(−1, β) ⇒ w(x/λ) ∈ T_anom(−λ², λ²β); conservation of S_cl (conformally flat: div H1 = div H3 = 0);
- (H6) no chart ℝ⁴ → U_d (so not the literal `A_gh`), no statement about inextendible or null-complete spacetimes (U_d is extendible; decision SMALL restatement 2 moved the open rung to A_small ∧ A_complete);
- (H7) T^Q is a model tensor, not ⟨T_ab⟩ of a quantum state (decision 7).

## 2. Proof sketch (Lean)
- Clauses 1-2: Pbr(F) = F·3(4γ−1) + F²A₂(F) + B(F)(e^y − 1 − y), y = 2F + 2γF² (ring identity); |e^y − 1 − y| ≤ y² (`Real.abs_exp_sub_one_sub_id_le`) ⇒ Pbr/F → 3(4γ−1) as F → 0⁺; same for Qbr with limit 2(β − 3γ). Positive slope ⇒ positive on (0, F₀]; negative slope ⇒ negative somewhere in every (0, F₀].
- Clause 3: cone addition (Cauchy–Schwarz + AM-GM) gives I⁺∘J⁺ ⊆ I⁺; transverse bound by the case split u ≤ 0 / u ≥ 0 and 2(s−σ)e(σ) ≤ d₀(s + √(1+s²)) (a perfect square, (s+r)(r−s) = 1).
- Clause 4/6: x ≤ d₀|s| + K on U_d, 1 + t ≤ (1+4ℓ²)e^{t/(4ℓ²)}, −t²/(4ℓ²) + d₀t ≤ d₀²ℓ²; clause 6 adds K/λ ≤ 1/(2ε) and e^{−1/(2ε)} ≤ 2ε.
- Clause 5: explicit ψ′, ψ″ (HasDerivAt), domination by (1+4ℓ²)e^{−s²/(4ℓ²)}, FTC on ℝ (`integral_of_hasDerivAt_of_tendsto`) for (ψψ′)′ = ψ′² + ψψ″ with ψψ′ → 0; positivity from ψ′ > 0 on (0, ∞); λ strictly monotone, λ(s) ≥ s (s ≥ 0), ≤ s (s ≤ 0), IVT.
- Clause 7: |G_γ(F)| ≤ (1+|γ|)F, F_ε(p) ≤ e^{−1/(2ε)} for small ε, xᴺe^{−x} → 0.
- Clause 8: (B/v)² − A·(C/v²) → (3/4)Q²u² > 0, B/v → Qu > 0 with v < 0; witness nu = −B, nv = C gives Hq = −C·v²·D < 0.

## 3. Log
lean_check rel_path `src/Scratch_r2_anec-wgh-kernel.lean`: Challenge 0 errors, 1 sorry (5.6 s); full Main 0 errors, 0 sorry (15.8 s), `#print axioms` → [propext, Classical.choice, Quot.sound]. Repairs during proving (honest list): one redundant `ring` after `field_simp`; `fun_prop` could not infer open-set shapes (rewrote with `show`); two `nlinarith` timeouts (replaced by explicit `calc`/`linarith`); `Pi`-function forms from `HasDerivAt.neg/pow` (normalised with `Pi.*_apply`). No dead ends in the mathematics. Scripts: math_python /tmp/r2_116/{a,b,c}.py (bracket expansion, generic-γ check of P, Q vs audit-D §3.7, slope decomposition).

## 4. Not done / for a successor
- Lemma C (causal-homotopy lifting in a globally hyperbolic (M, g)) needs causal-curve machinery absent from the prelude; still hand (audited PASS #573).
- A literal `¬ MC[T_anom, A_small ∧ A_gh]` in the Master chart language needs a chart ℝ⁴ → U_d with x⁰ Cauchy and the tensor identity on the pulled-back metric (naturality of the prelude's Ric under diffeomorphisms); not attempted.
