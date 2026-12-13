# reduced4.md — rung M3 at all orders: saturation theorem, promotion of family F (task #108, lane RO4; auditor RefB3)

STATUS: Lean root `MasterConjecture.ro_all_orders_kernel` (slug `anec-reduced-order-allorders`), Challenge 83 lines, sha256 8c554f715e88066c0b0a02153a7032f9b6a6de3b5075a97b5b70e6ea6187f9a0 (Appendix A): statement audited SOUND by RefB3 (#571); locked with that hash (draft d-58888a17); `proof_submit_lemma` accepted (first call), axioms [propext, Classical.choice, Quot.sound]; `proof_verify` plain id 103: **accepted, exit_code 0** (nanoda, lean-default); solution sha256 218fc366767472762e36f7767a87b036d1793572362adb40a85538e71e7a63bc (300 lines, `import Mathlib`, Challenge definitions first and in order; copy /tmp/r2_108/main.lean; ledger: `proof_status --project-id anec-reduced-order-allorders --file src/Main.lean`). Final-source re-check + paranoid: RefB3.

## 0. Verdict
Chart g = ψ⁻²η, η = −2du dv + dx², Γ₀ = {u = 0, x = 0}, k = ∂_v, ε ∝ ħ, T_anom(εα, εβ). A family g_ε solves the model exactly (S_cl := G − εT^Q, null energy of S_cl) or through order N (S_cl ≥ −Kε^{N+1}). Exact ANEC integral on Γ₀: A(ε) = −2∫(∂_vψ_ε)² dv (reduced2.md §3).
1. **Reading (U), uniform/tube: SATURATED AT EVERY ORDER, every (α, β), THEOREM (Lean kernel, §1).** If the Taylor coefficients ψ_j (j ≤ N) are bounded on every line {(u,x) = b} of a tube ℝ_v × B around Γ₀, then ∂_vψ_j ≡ ∂_v²ψ_j ≡ 0 on the tube for all j ≤ N (clause 4: induction on the order; the only structural input is the jet closure "∂_vψ_i ≡ 0 for i < j on an open tube ⇒ ∂_vR_i, ∂_v²R_i, w_i ≡ 0", true because R_i, w_i are polynomials in the jets of ψ_0..ψ_i and ∂_v commutes with transverse derivatives). Consequences: with a remainder bound |∂_vψ_ε − Σ ε^jψ_j,v| ≤ Kε^{N+1}h(v), h ∈ L², A(ε) = O(ε^{2N+2}) (clause 5); for families analytic in ε (Flanagan–Wald's J = ∞, convergent series of ∂_vψ) A(ε) = 0 EXACTLY (clause 6). No sign condition on α or β is used anywhere: Theorem T of reduced3.md is confirmed for all orders and all (α, β).
2. **Sharpness of (U): "saturated to all orders" is NOT "MC" for merely smooth families (non-analytic, beyond all orders), α < 0, β > (3/4)|α|** (§3; exact identity of RefD #489, re-run PASS by RefB3 #502, plus the scaling of §3; not Lean). The RefD profile rescaled to ħ-units, w_ε = G(δ(ε) f(s) e^{x/√(ε|α̂|)}), δ(ε) ~ e^{−c/√ε}, is an EXACT member of T_anom(εα̂, εβ̂) for each small ε on a tube (A_true) and on a pinched globally hyperbolic U_d (A_gh), every Taylor coefficient at ε = 0 vanishes (the formal family is Minkowski, trivially a reduced-order solution at every order), A(ε) = O(ε^∞) as Theorem T says, but A(ε) < 0 for every ε > 0. So MC[T_anom, A_ro] holds exactly only under analyticity (clause 6); with smoothness alone the violation is non-perturbative and invisible to every order.
3. **Reading (F), formal hierarchy, family F of reduced3.md: CANNOT be promoted to a globally hyperbolic spacetime (THEOREM, hand proof §2, audited PASS by RefB3 #573).** Lemma C: every causally convex open neighbourhood of a complete null line of a conformally flat spacetime that contains a coordinate ball of radius r at Γ₀(0) contains the past half-lines {u = u₁, x = 0, v ≤ 0} for 0 < u₁ < r/2 (and the future half-lines with u₁ < 0). On them F's background violates the null energy condition for v → −∞: (q′u₁ + κ)²/(q q″ u₁²/2) → 4 > 1 (§2). Hence no extension of F's background is admitted by A_gh; an exact family whose ε⁰ member is F's background is excluded when its neighbourhoods contain a coordinate ball of radius r independent of ε (v*(u₁) → −∞ as u₁ → 0, so the strict background violation is inherited only at fixed r; RefB3 #573 fix 2). F stays what RefB2's wording says: a statement about the formal hierarchy on a thin tube.
4. **Audits:** Lean statement SOUND (RefB3 #571, wording: (5), (6) are elementary; the content is (4) plus the two bridges (E) and (C), which are hypotheses, not certified); §2-§3 PASS with two fixes applied (RefB3 #573).
5. **One-line M3 verdict for the synthesis:** M3 (reduced order, all orders): TRUE to all orders for tube-bounded families, any (α, β) [Lean `anec-reduced-order-allorders` clauses 1-5], and EXACTLY TRUE (A = 0) for families analytic in ħ [clause 6]; FALSE for merely smooth families (α < 0, β > (3/4)|α|; exact, beyond all orders, tube and globally hyperbolic U_d; not Lean); the formal fourth-order violator F (α > 0, β ≠ 0) lives on no globally hyperbolic neighbourhood of its line [hand proof].

## 1. Theorem T, exact form (Lean clauses 1-6)
Data: B any set (transverse cross-section of the tube), for each order j and b ∈ B functions of v: ψ_j, ψ_j′, ψ_j″ (Taylor coefficients in ε of ψ, ∂_vψ, ∂_v²ψ at (b, v)), r1_j, r2_j (of ∂_vR, ∂_v²R), c_j (of c = (α/3)R + βb), w_j (of |∇_⊥ψ_v|²); S_ε(b,v) = ψ·S_cl(k,k) exact.
Hypotheses: (D) ψ_j′, ψ_j″ are the v-derivatives; (B) each ψ_j (j ≤ N) bounded on each line; (C) jet closure as in §0.1; (E) |S_ε − lineS(truncated series)| ≤ K(b,v)ε^{N+1} for 0 < ε < ε₀ (pointwise expansion of the exact identity Ŝ(k) = lineS, reduced3.md §1, VERIFIED there and by RefB2 §8.2); (P) S_ε ≥ −K(b,v)ε^{N+1} (null energy of S_cl in direction k through order N; = 0 for exact solutions).
Conclusion: ψ_j′ = ψ_j″ = 0 on the tube for all j ≤ N.
Proof (Lean). Clause 2: if the coefficients of order < j of ψ_v, ψ_vv, R_v, R_vv, w vanish, lineS of the truncated series is a polynomial L in ε with X^j | L and coeff_j L = 2ψ_j″ (every other term carries an explicit factor ε times something divisible by ε^j). Clause 3: f ≥ −Kε^{j+1}, |f − L(ε)| ≤ Kε^{j+1}, X^j | L ⇒ coeff_j L ≥ 0 (L = X^jM, M(ε) ≥ −2Kε, let ε → 0⁺). Clause 4 = strong induction on j: (C) + clauses 2, 3 give ψ_j″ ≥ 0, (B) + clause 1 (bounded convex ⇒ constant) give ψ_j′ = ψ_j″ = 0. Clause 5: Cauchy–Schwarz-free bound |∫(∂_vψ_ε)²| ≤ K²ε^{2N+2}∫h². Clause 6: a convergent series of zeros sums to 0.
What is NOT certified by Lean: hypotheses (C) and (E) as properties of the tensor calculus (hand + VERIFIED sympy of reduced3.md §5 A and RefB2 §8.2 A); existence of the family; that T^Q is a quantum stress tensor (decision 7).
Why the tube matters: on a pinched globally hyperbolic neighbourhood (RefD's U_d) no tube exists and (B) is unavailable off Γ₀; Theorem J (reduced3.md §3) is the on-line substitute at order 4 and needs bounded background jets on Γ₀.

## 2. Family F has no globally hyperbolic home (hand proof)
Lemma C (causal convexity). (M, g) globally hyperbolic, φ: M → Minkowski a conformal local diffeomorphism, Γ a complete null geodesic mapped onto Γ₀, and φ invertible on a neighbourhood W of Γ ∪ B_r(Γ(0)) (as in a chart g = ψ⁻²η on an open U ⊂ ℝ⁴ ⊃ Γ₀ ∪ B_r). For V > 0, 0 < u₁ < r/2, −V < v < 0 the point z = (u₁, v, 0) lies on the broken causal curve Γ(−V) → z → q := (r/2, 0, 0) (both legs η-causal and future directed: displacements (u₁, v + V, 0) and (r/2 − u₁, −v, 0) with non-negative u, v components). Deform it continuously from the curve Γ[−V, 0] ∪ [Γ(0), q] (which lies in M) through causal curves with the same end points: first slide the vertex along Γ from (0, 0, 0) to (0, v, 0) (each Γ[−V, v′] ∪ [(0, v′, 0), q] is causal: displacement (r/2, −v′, 0) with −v′ ≥ 0), then move it on a straight line from (0, v, 0) to z (RefB3 #573 fix 1); every intermediate curve is η-causal; the set of parameters whose curve lifts to M is open (local diffeomorphism, compact image) and closed (every lift is a causal curve from p = Γ(−V) to q, so it lies in the compact J⁺(p) ∩ J⁻(q) of M; limits of lifts are lifts). Hence z ∈ M for all such z: the past half-lines {u = u₁ ∈ (0, r/2), x = 0, v < 0} lie in M (in the chart: in U). Symmetric statement for u₁ ∈ (−r/2, 0), v > 0. [Status: hand proof, audited PASS by RefB3 #573 with fix 1 applied; ratio → 4 re-run independently there (3.99996 at v = −10⁶).]
NEC on those half-lines. On the axis x = 0 F's background ψ₀ = 1 + κr²/2 + q(v)u²/2 + ĝv²r⁴/16 has Hess_ηψ₀ restricted to null n = (n^u, n^v, n_⊥), 2n^un^v = |n_⊥|²: H(n) = (q″u²/2)(n^v)² + q(n^u)² + 2(q′u + κ)n^un^v (the r-terms contribute κ|n_⊥|² = 2κn^un^v; ĝ-terms vanish at x = 0). With n^u, n^v ≥ 0, H ≥ 0 for all such n iff q′u + κ ≥ 0 or (q′u + κ)² ≤ q q″u²/2. Classical NEC of a conformally flat background is H ≥ 0 (R_nn = 2Hessψ(n,n)/ψ). In F, q″ → Q₋ := q̂ − (3α+β)π/(12α²) > 0 as v → −∞ (hypothesis 12α²q̂ > |3α+β|π), so q′ = Q₋v + O(ln|v|), q = Q₋v²/2 + O(|v| ln|v|) for any integration constants, and at fixed u₁ > 0: q′u₁ + κ → −∞ and (q′u₁ + κ)²/(q q″u₁²/2) → (Q₋²v²)/(Q₋²v²/4) = 4. So H < 0 for some null n at every point (u₁, v, 0) with v ≤ v*(u₁): NEC fails inside every causally convex neighbourhood. ∎ (The same computation at v → +∞, u₁ < 0 uses Q₊ = q̂ + (3α+β)π/(12α²) > 0.)
Scope: this kills F and every family whose ε⁰ member has a 2-jet ψ₀,uu growing quadratically along Γ₀ with ψ₀,uv-term q′ of the same order. It does not by itself exclude other formal fourth-order violators on pinched globally hyperbolic domains (Theorem J needs bounded 2- AND 4-jets; F's growth is in both).

## 3. The beyond-all-orders family (sharpness of clause 6)
RefD's exact identity (#489, re-run RefB3 #502): α = −1, F = δ f(s) eˣ, w = G(F) = F + γF², g = e^{2w}η: (Ein − TQ)(n,n) = ξ²P(F) + (ln f)″ n_s² Q(F), P = (24γ − 6)F² + …, Q = (12γ − 4β)F² + …; for 1/4 < γ < β/3 (β > 3/4) and log-concave f > 0, NEC holds exactly where 0 < F < F₀(β, γ) (β = 2, γ = 9/20: F₀ = 0.0905). Scaling: for a metric e^{2w}η, w ↦ w(·/λ) maps T_anom(α, β)-members to T_anom(λ²α, λ²β)-members (Ein ∝ λ⁻², H1, H3 ∝ λ⁻⁴); f(s) ↦ f(λs) stays log-concave. Hence for α = εα̂ < 0, λ = √(ε|α̂|): w_ε = G(δ(ε) f(s) e^{x/λ}) is an exact member on the tube |x|, |u|, |y| < ρ₀ when δ(ε) = (F₀/2)e^{−ρ₀/λ}/sup f, and on RefD's U_d with the corresponding bound. On every compact set strictly inside, w_ε and all its derivatives are O(e^{−c/√ε}): the family tends to Minkowski in C^∞_loc, all Taylor coefficients vanish, Theorem T's hypotheses hold pointwise, and on Γ₀ (x = 0) A(ε) = −2∫ψ_s² ds ≈ −δ²√π/l·(…) < 0, O(ε^∞). [Status: the identity and the sign scan are VERIFIED by RefD/RefB3 (#489, #502); the scaling step is a hand argument here, audited PASS by RefB3 #573 (g → λ²g leaves Ein invariant and scales H1, H3 by λ⁻²).]
Numerics for §2 (math_python /tmp/r2_108_a.py, deleted; α = β = 1, κ = 1/4, q̂ = 2, q(0) = 1, q′(0) = 0, 40 digits): B²/(AC) = 3.536, 3.951, 3.995, 3.99995 at v = −10², −10³, −10⁴, −10⁶ (u₁ = 0.04); 2.25, 3.80, 3.979 (u₁ = 0.01). My angular-grid minimum of H was positive at large |v| because the negative cone has angular width ~ A/|B| → 0 (2000-point grid too coarse); the exact minimum over the quadrant is negative whenever ratio > 1 (RefB3's closed form b²(q″u²/2)(1 − ratio), b = n^v at the minimising n^u = −B n^v/q).

## 4. Lean (Appendix A): what is stated, certified, not certified
Clauses as in §1. Certifies: the all-orders induction (order by order, every α, β), the coefficient algebra of the exact line functional, the lowest-order sign lemma, the O(ε^{2N+2}) bound and the analytic vanishing. Does NOT certify: the jet closure (C) and expansion (E) as statements about the Master prelude's tensors; Lemma C; §3; anything about quantum fields.
Non-vacuity: Minkowski (ψ_j = 0 for j ≥ 1, S = 0) satisfies all hypotheses of clause 4; clause 1 fails without boundedness (f = v²); clause 3 fails without X^j | L (L = −X^{j−1}).
Lean log: `lean_check` rel_path `src/Scratch_r2_anec-reduced-order-allorders.lean`: Challenge 0 errors, 1 sorry (5.3 s); full proof 0 errors, 0 sorry (6.2 s), axioms [propext, Classical.choice, Quot.sound]. Repairs: `coeff_mul_X_pow` rewrite shape, `C_ofNat`, one redundant `simp only`.

## 5. Not Lean, and what a successor could formalise
- §2 (F has no globally hyperbolic home): Lemma C (lifting of a causal homotopy into a globally hyperbolic (M, g)) and the asymptotic ratio → 4 are hand proofs (audited PASS #573). A Lean kernel for the ratio is a short one-variable lemma (q″ → Q > 0, q′/v → Q, q/v² → Q/2 at −∞ ⇒ eventually q′u + κ < 0 and (q′u + κ)² > q q″u²/2 ⇒ the quadrant form takes a negative value); Lemma C needs causal-curve machinery not in the Master prelude.
- §3 (beyond-all-orders exact family): rests on RefD's exact identity (computer algebra, re-run by RefB3, RefC) and the scaling; GH2's lane is formalising related scalar inequalities (anec-m2-gh-3).
- Not decided here: formal (analytic) fourth-order violators OTHER than F on pinched globally hyperbolic domains without a tube (Theorem J needs bounded background 2- and 4-jets on Γ₀; §2 excludes the quadratic-growth mechanism of F only); the α < 0 formal analogue of F (reduced3.md §4.4).

## Appendix A. Challenge.lean (whole file; sha256 8c554f715e88066c0b0a02153a7032f9b6a6de3b5075a97b5b70e6ea6187f9a0; copy /tmp/r2_108/chal.lean)
Definitions `lineS` (verbatim from the locked `anec-reduced-order-fourth`) and `trunc N a := Σ_{i ≤ N} C (a i) X^i : ℝ[X]`; root statement:
```lean
theorem ro_all_orders_kernel :
    (∀ (f f' f'' : ℝ → ℝ) (K : ℝ), (∀ v, HasDerivAt f (f' v) v) →
      (∀ v, HasDerivAt f' (f'' v) v) → (∀ v, 0 ≤ f'' v) → (∀ v, |f v| ≤ K) →
      (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0)) ∧
    (∀ (α β : ℝ) (N j : ℕ) (a a1 a2 r1 r2 c w : ℕ → ℝ), j ≤ N →
      (∀ i, i < j → a1 i = 0 ∧ a2 i = 0 ∧ r1 i = 0 ∧ r2 i = 0 ∧ w i = 0) →
      ∃ L : ℝ[X], (∀ ε : ℝ, L.eval ε = lineS α β ε ((trunc N a).eval ε) ((trunc N a1).eval ε)
          ((trunc N a2).eval ε) ((trunc N r1).eval ε) ((trunc N r2).eval ε)
          ((trunc N c).eval ε) ((trunc N w).eval ε)) ∧
        X ^ j ∣ L ∧ L.coeff j = 2 * a2 j) ∧
    (∀ (f : ℝ → ℝ) (L : ℝ[X]) (j : ℕ) (K ε₀ : ℝ), 0 < ε₀ →
      (∀ ε, 0 < ε → ε < ε₀ → |f ε - L.eval ε| ≤ K * ε ^ (j + 1)) →
      (∀ ε, 0 < ε → ε < ε₀ → -(K * ε ^ (j + 1)) ≤ f ε) →
      X ^ j ∣ L → 0 ≤ L.coeff j) ∧
    (∀ (B : Type) (α β ε₀ : ℝ) (N : ℕ) (S : ℝ → B → ℝ → ℝ)
      (ψ ψ1 ψ2 r1 r2 c w : ℕ → B → ℝ → ℝ) (K : B → ℝ → ℝ), 0 < ε₀ →
      (∀ j b v, HasDerivAt (ψ j b) (ψ1 j b v) v ∧ HasDerivAt (ψ1 j b) (ψ2 j b v) v) →
      (∀ j b, j ≤ N → ∃ M : ℝ, ∀ v, |ψ j b v| ≤ M) →
      (∀ j, j ≤ N → (∀ i, i < j → ∀ b v, ψ1 i b v = 0) →
        ∀ i, i < j → ∀ b v, r1 i b v = 0 ∧ r2 i b v = 0 ∧ w i b v = 0) →
      (∀ ε b v, 0 < ε → ε < ε₀ →
        |S ε b v - lineS α β ε (∑ i ∈ Finset.range (N + 1), ψ i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), ψ1 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), ψ2 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), r1 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), r2 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), c i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), w i b v * ε ^ i)| ≤ K b v * ε ^ (N + 1)) →
      (∀ ε b v, 0 < ε → ε < ε₀ → -(K b v * ε ^ (N + 1)) ≤ S ε b v) →
      ∀ j b v, j ≤ N → ψ1 j b v = 0 ∧ ψ2 j b v = 0) ∧
    (∀ (N : ℕ) (dψ : ℝ → ℝ → ℝ) (ψ1 : ℕ → ℝ → ℝ) (h : ℝ → ℝ) (K ε : ℝ),
      (∀ j, j ≤ N → ∀ v, ψ1 j v = 0) →
      (∀ v, |dψ ε v - ∑ j ∈ Finset.range (N + 1), ψ1 j v * ε ^ j| ≤ K * |ε| ^ (N + 1) * h v) →
      Integrable (fun v => h v ^ 2) →
      |-2 * ∫ v, dψ ε v ^ 2| ≤ 2 * K ^ 2 * |ε| ^ (2 * N + 2) * ∫ v, h v ^ 2) ∧
    (∀ (dψ : ℝ → ℝ → ℝ) (ψ1 : ℕ → ℝ → ℝ) (ε : ℝ),
      (∀ v, HasSum (fun j => ψ1 j v * ε ^ j) (dψ ε v)) → (∀ j v, ψ1 j v = 0) →
      -2 * ∫ v, dψ ε v ^ 2 = 0) := by
  sorry
```
