import Mathlib

open Real MeasureTheory Polynomial

noncomputable section
namespace MasterConjecture

/-- The line functional of the conformally flat anomaly model (as in `anec-reduced-order-fourth`).
For `g = ψ⁻² η` (`η = -2 du dv + dx²`) and `k = ∂_v`, the classical part of a solution of
`G = S_cl + ε T^Q[α, β; g]` obeys, at every point, `ψ · S_cl(k, k) = lineS α β ε ψ ψ_v ψ_vv R_v R_vv c w`
with `R` the curvature scalar, `c = (α/3) R + β b`, `b = 2 ψ Δ_⊥ψ - 2 |∇_⊥ψ|² + 4 ψ_u ψ_v`,
`w = |∇_⊥ ψ_v|²`. -/
def lineS (α β ε psi psi' psi'' R' R'' c w : ℝ) : ℝ :=
  2 * psi'' * (1 - ε * c) + ε * (α / 3) * (psi * R'' + 2 * psi' * R') + 4 * ε * β * psi * w

/-- The truncated series `Σ_{i ≤ N} a_i ε^i`, as a polynomial in `ε`. -/
def trunc (N : ℕ) (a : ℕ → ℝ) : ℝ[X] := ∑ i ∈ Finset.range (N + 1), C (a i) * X ^ i

theorem bdd_convex (f f' f'' : ℝ → ℝ) (C : ℝ) (hf : ∀ v, HasDerivAt f (f' v) v)
    (hf' : ∀ v, HasDerivAt f' (f'' v) v) (h0 : ∀ v, 0 ≤ f'' v) (hb : ∀ v, |f v| ≤ C) :
    (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0) := by
  have hmono : Monotone f' := by
    apply monotone_of_deriv_nonneg
    · exact fun v => (hf' v).differentiableAt
    · intro v
      rw [(hf' v).deriv]
      exact h0 v
  have hcont : Continuous f := continuous_iff_continuousAt.2 fun v => (hf v).continuousAt
  have hC : 0 ≤ C := (abs_nonneg _).trans (hb 0)
  have hz : ∀ v, f' v = 0 := by
    intro a
    by_contra hne
    rcases lt_or_gt_of_ne hne with hneg | hpos
    · have hd : 0 < (2 * C + 1) / (-(f' a)) := div_pos (by linarith) (by linarith)
      have hwa : a - (2 * C + 1) / (-(f' a)) < a := by linarith
      obtain ⟨ξ, hξ, hξe⟩ := exists_hasDerivAt_eq_slope f f' hwa hcont.continuousOn
        (fun x _ => hf x)
      have hξa : f' ξ ≤ f' a := hmono hξ.2.le
      have hsub : a - (a - (2 * C + 1) / (-(f' a))) = (2 * C + 1) / (-(f' a)) := by ring
      rw [hsub] at hξe
      have h1 : f a - f (a - (2 * C + 1) / (-(f' a))) = f' ξ * ((2 * C + 1) / (-(f' a))) := by
        rw [hξe]; field_simp
      have h2 : f' ξ * ((2 * C + 1) / (-(f' a))) ≤ f' a * ((2 * C + 1) / (-(f' a))) :=
        mul_le_mul_of_nonneg_right hξa hd.le
      have h3 : f' a * ((2 * C + 1) / (-(f' a))) = -(2 * C + 1) := by
        field_simp
      have b1 := abs_le.1 (hb a)
      have b2 := abs_le.1 (hb (a - (2 * C + 1) / (-(f' a))))
      linarith [b1.1, b1.2, b2.1, b2.2]
    · have hd : 0 < (2 * C + 1) / f' a := div_pos (by linarith) hpos
      have hwa : a < a + (2 * C + 1) / f' a := by linarith
      obtain ⟨ξ, hξ, hξe⟩ := exists_hasDerivAt_eq_slope f f' hwa hcont.continuousOn
        (fun x _ => hf x)
      have hξa : f' a ≤ f' ξ := hmono hξ.1.le
      have hsub : a + (2 * C + 1) / f' a - a = (2 * C + 1) / f' a := by ring
      rw [hsub] at hξe
      have h1 : f (a + (2 * C + 1) / f' a) - f a = f' ξ * ((2 * C + 1) / f' a) := by
        rw [hξe]; field_simp
      have h2 : f' a * ((2 * C + 1) / f' a) ≤ f' ξ * ((2 * C + 1) / f' a) :=
        mul_le_mul_of_nonneg_right hξa hd.le
      have h3 : f' a * ((2 * C + 1) / f' a) = 2 * C + 1 := by
        field_simp
      have b1 := abs_le.1 (hb a)
      have b2 := abs_le.1 (hb (a + (2 * C + 1) / f' a))
      linarith [b1.1, b1.2, b2.1, b2.2]
  refine ⟨hz, fun v => ?_⟩
  have hfun : f' = fun _ => (0 : ℝ) := funext hz
  have h := hf' v
  rw [hfun] at h
  exact h.unique (hasDerivAt_const v (0 : ℝ))

theorem trunc_eval (N : ℕ) (a : ℕ → ℝ) (ε : ℝ) :
    (trunc N a).eval ε = ∑ i ∈ Finset.range (N + 1), a i * ε ^ i := by
  simp [trunc, eval_finsetSum]

theorem trunc_dvd (N j : ℕ) (a : ℕ → ℝ) (h : ∀ i, i < j → a i = 0) :
    (X : ℝ[X]) ^ j ∣ trunc N a := by
  unfold trunc
  apply Finset.dvd_sum
  intro i _
  by_cases hij : i < j
  · simp [h i hij]
  · exact Dvd.dvd.mul_left (pow_dvd_pow X (not_lt.1 hij)) _

theorem trunc_coeff (N j : ℕ) (a : ℕ → ℝ) (hj : j ≤ N) : (trunc N a).coeff j = a j := by
  unfold trunc
  rw [finsetSum_coeff]
  simp only [coeff_C_mul, coeff_X_pow]
  rw [Finset.sum_eq_single j]
  · simp
  · intro i _ hi; simp [Ne.symm hi]
  · intro hj'; exact absurd (Finset.mem_range.2 (Nat.lt_succ_of_le hj)) hj'

theorem coeff_kernel (α β : ℝ) (N j : ℕ) (a a1 a2 r1 r2 c w : ℕ → ℝ) (hj : j ≤ N)
    (h : ∀ i, i < j → a1 i = 0 ∧ a2 i = 0 ∧ r1 i = 0 ∧ r2 i = 0 ∧ w i = 0) :
    ∃ L : ℝ[X], (∀ ε : ℝ, L.eval ε = lineS α β ε ((trunc N a).eval ε) ((trunc N a1).eval ε)
          ((trunc N a2).eval ε) ((trunc N r1).eval ε) ((trunc N r2).eval ε)
          ((trunc N c).eval ε) ((trunc N w).eval ε)) ∧
        X ^ j ∣ L ∧ L.coeff j = 2 * a2 j := by
  set P := trunc N a
  set P1 := trunc N a1
  set P2 := trunc N a2
  set R1 := trunc N r1
  set R2 := trunc N r2
  set Cc := trunc N c
  set W := trunc N w
  have d1 : X ^ j ∣ P1 := trunc_dvd N j a1 fun i hi => (h i hi).1
  have d2 : X ^ j ∣ P2 := trunc_dvd N j a2 fun i hi => (h i hi).2.1
  have d3 : X ^ j ∣ R1 := trunc_dvd N j r1 fun i hi => (h i hi).2.2.1
  have d4 : X ^ j ∣ R2 := trunc_dvd N j r2 fun i hi => (h i hi).2.2.2.1
  have d5 : X ^ j ∣ W := trunc_dvd N j w fun i hi => (h i hi).2.2.2.2
  set Q : ℝ[X] := -(2 * P2 * Cc) + C (α / 3) * (P * R2 + 2 * P1 * R1) + 4 * C β * P * W
  have dQ : X ^ j ∣ Q := by
    refine dvd_add (dvd_add (dvd_neg.2 ?_) ?_) ?_
    · exact Dvd.dvd.mul_right (Dvd.dvd.mul_left d2 _) _
    · exact Dvd.dvd.mul_left (dvd_add (Dvd.dvd.mul_left d4 _) (Dvd.dvd.mul_left d3 _)) _
    · exact Dvd.dvd.mul_left d5 _
  refine ⟨2 * P2 + X * Q, ?_, ?_, ?_⟩
  · intro ε
    simp only [Q, lineS, eval_add, eval_mul, eval_neg, eval_C, eval_X, eval_ofNat]
    ring
  · exact dvd_add (Dvd.dvd.mul_left d2 _) (Dvd.dvd.mul_left (dvd_trans (pow_dvd_pow X (by omega)) dQ) _)
  · obtain ⟨M, hM⟩ := dQ
    have hXQ : X * Q = M * X ^ (j + 1) := by rw [hM]; ring
    rw [coeff_add, hXQ, coeff_mul_X_pow', if_neg (by omega)]
    simp only [add_zero]
    rw [show (2 : ℝ[X]) * P2 = C 2 * P2 by rw [← C_ofNat], coeff_C_mul, trunc_coeff N j a2 hj]

theorem sign_kernel (f : ℝ → ℝ) (L : ℝ[X]) (j : ℕ) (K ε₀ : ℝ) (hε : 0 < ε₀)
    (h1 : ∀ ε, 0 < ε → ε < ε₀ → |f ε - L.eval ε| ≤ K * ε ^ (j + 1))
    (h2 : ∀ ε, 0 < ε → ε < ε₀ → -(K * ε ^ (j + 1)) ≤ f ε)
    (hd : X ^ j ∣ L) : 0 ≤ L.coeff j := by
  obtain ⟨M, rfl⟩ := hd
  have hc : (X ^ j * M).coeff j = M.eval 0 := by
    have := coeff_mul_X_pow M j 0
    rw [zero_add] at this
    rw [mul_comm, this, coeff_zero_eq_eval_zero]
  rw [hc]
  have hev : ∀ ε, 0 < ε → ε < ε₀ → -(2 * K * ε) ≤ M.eval ε := by
    intro ε he he'
    have a1 := abs_le.1 (h1 ε he he')
    have a2 := h2 ε he he'
    have hp : 0 < ε ^ j := pow_pos he j
    have key : ε ^ j * (-(2 * K * ε)) ≤ ε ^ j * M.eval ε := by
      have : (X ^ j * M).eval ε = ε ^ j * M.eval ε := by simp [eval_mul]
      rw [this] at a1
      have e : ε ^ (j + 1) = ε ^ j * ε := pow_succ ε j
      rw [e] at a1 a2
      nlinarith [a1.1, a1.2, a2]
    exact le_of_mul_le_mul_left key hp
  have t1 : Filter.Tendsto (fun ε => M.eval ε) (nhdsWithin 0 (Set.Ioi 0)) (nhds (M.eval 0)) :=
    (M.continuous.tendsto 0).mono_left nhdsWithin_le_nhds
  have t2 : Filter.Tendsto (fun ε : ℝ => -(2 * K * ε)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
    have : Filter.Tendsto (fun ε : ℝ => -(2 * K * ε)) (nhds 0) (nhds (-(2 * K * 0))) :=
      ((continuous_const.mul continuous_id).neg).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  have ev : ∀ᶠ ε in nhdsWithin 0 (Set.Ioi 0), -(2 * K * ε) ≤ M.eval ε := by
    have : Set.Ioo (0 : ℝ) ε₀ ∈ nhdsWithin 0 (Set.Ioi 0) := Ioo_mem_nhdsGT hε
    filter_upwards [this] with ε hε'
    exact hev ε hε'.1 hε'.2
  exact le_of_tendsto_of_tendsto t2 t1 ev

/-- **Rung M3, all orders, uniform (tube) reading: the kernels.**
(1) A bounded function on the whole line with non-negative second derivative is constant.
(2) Order-`j` coefficient of the line functional: if the coefficients of order `< j` of
`ψ_v, ψ_vv, R_v, R_vv, w` vanish, the line functional of the truncated series is a polynomial in `ε`
divisible by `ε^j` whose `ε^j`-coefficient is `2 ψ_j''`.
(3) Lowest-order sign: a function bounded below by `-C ε^(j+1)` and within `C ε^(j+1)` of a
polynomial divisible by `ε^j` forces the `ε^j`-coefficient to be `≥ 0`.
(4) Theorem T (all orders, every `α, β`): on a tube `ℝ_v × B` (one line `v ↦ (v, b)` per `b ∈ B`),
let the exact quantity `S_ε(b, v) = ψ S_cl(k, k)` be non-negative up to `K ε^(N+1)` and equal, up to
`K ε^(N+1)`, to the line functional of the truncated Taylor series of `ψ, ψ_v, ψ_vv, R_v, R_vv, c, w`
(coefficients `ψ j, ψ1 j, ψ2 j, r1 j, r2 j, c j, w j`). Assume every coefficient `ψ j` (`j ≤ N`) is
bounded on every line, and the jet closure: if `ψ_v`'s coefficients of order `< j` vanish on the whole
tube, so do those of `R_v, R_vv, w`. Then `ψ_v` and `ψ_vv` vanish to order `N` on the whole tube.
(5) ANEC to order `N`: if `ψ_v` vanishes to order `N` and the remainder is bounded by
`C ε^(N+1) h(v)` with `h²` integrable, then the ANEC integral `-2 ∫ ψ_v² dv` is
`O(ε^(2N+2))`.
(6) Analytic families: if `ψ_v` is the sum of its Taylor series in `ε` and every coefficient
vanishes, the ANEC integral `-2 ∫ ψ_v² dv` is `0`. -/
theorem ro_all_orders_kernel :
    -- (1) bounded and convex on the whole line
    (∀ (f f' f'' : ℝ → ℝ) (K : ℝ), (∀ v, HasDerivAt f (f' v) v) →
      (∀ v, HasDerivAt f' (f'' v) v) → (∀ v, 0 ≤ f'' v) → (∀ v, |f v| ≤ K) →
      (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0)) ∧
    -- (2) order-j coefficient of the line functional
    (∀ (α β : ℝ) (N j : ℕ) (a a1 a2 r1 r2 c w : ℕ → ℝ), j ≤ N →
      (∀ i, i < j → a1 i = 0 ∧ a2 i = 0 ∧ r1 i = 0 ∧ r2 i = 0 ∧ w i = 0) →
      ∃ L : ℝ[X], (∀ ε : ℝ, L.eval ε = lineS α β ε ((trunc N a).eval ε) ((trunc N a1).eval ε)
          ((trunc N a2).eval ε) ((trunc N r1).eval ε) ((trunc N r2).eval ε)
          ((trunc N c).eval ε) ((trunc N w).eval ε)) ∧
        X ^ j ∣ L ∧ L.coeff j = 2 * a2 j) ∧
    -- (3) lowest-order sign
    (∀ (f : ℝ → ℝ) (L : ℝ[X]) (j : ℕ) (K ε₀ : ℝ), 0 < ε₀ →
      (∀ ε, 0 < ε → ε < ε₀ → |f ε - L.eval ε| ≤ K * ε ^ (j + 1)) →
      (∀ ε, 0 < ε → ε < ε₀ → -(K * ε ^ (j + 1)) ≤ f ε) →
      X ^ j ∣ L → 0 ≤ L.coeff j) ∧
    -- (4) Theorem T: all orders on a tube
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
    -- (5) the ANEC integral is O(ε^(2N+2))
    (∀ (N : ℕ) (dψ : ℝ → ℝ → ℝ) (ψ1 : ℕ → ℝ → ℝ) (h : ℝ → ℝ) (K ε : ℝ),
      (∀ j, j ≤ N → ∀ v, ψ1 j v = 0) →
      (∀ v, |dψ ε v - ∑ j ∈ Finset.range (N + 1), ψ1 j v * ε ^ j| ≤ K * |ε| ^ (N + 1) * h v) →
      Integrable (fun v => h v ^ 2) →
      |-2 * ∫ v, dψ ε v ^ 2| ≤ 2 * K ^ 2 * |ε| ^ (2 * N + 2) * ∫ v, h v ^ 2) ∧
    -- (6) analytic families: the ANEC integral vanishes
    (∀ (dψ : ℝ → ℝ → ℝ) (ψ1 : ℕ → ℝ → ℝ) (ε : ℝ),
      (∀ v, HasSum (fun j => ψ1 j v * ε ^ j) (dψ ε v)) → (∀ j v, ψ1 j v = 0) →
      -2 * ∫ v, dψ ε v ^ 2 = 0) := by
  refine ⟨bdd_convex, coeff_kernel, sign_kernel, ?_, ?_, ?_⟩
  · intro B α β ε₀ N S ψ ψ1 ψ2 r1 r2 c w K hε hd hb hcl hS hpos
    have main : ∀ j, j ≤ N → ∀ b v, ψ1 j b v = 0 ∧ ψ2 j b v = 0 := by
      intro j
      induction j using Nat.strong_induction_on with
      | _ j ih =>
        intro hjN
        have hlow : ∀ i, i < j → ∀ b v, ψ1 i b v = 0 :=
          fun i hi b v => (ih i hi (by omega) b v).1
        have hlow2 : ∀ i, i < j → ∀ b v, ψ2 i b v = 0 :=
          fun i hi b v => (ih i hi (by omega) b v).2
        have hc := hcl j hjN hlow
        have hnn : ∀ b v, 0 ≤ ψ2 j b v := by
          intro b v
          obtain ⟨L, hL, hdv, hco⟩ := coeff_kernel α β N j (fun i => ψ i b v) (fun i => ψ1 i b v)
            (fun i => ψ2 i b v) (fun i => r1 i b v) (fun i => r2 i b v) (fun i => c i b v)
            (fun i => w i b v) hjN (fun i hi => ⟨hlow i hi b v, hlow2 i hi b v,
              (hc i hi b v).1, (hc i hi b v).2.1, (hc i hi b v).2.2⟩)
          have e1 : 0 < min ε₀ 1 := lt_min hε one_pos
          have hK : 0 ≤ K b v := by
            have h3 := hS (min ε₀ 1 / 2) b v (by positivity)
              (by linarith [min_le_left ε₀ 1])
            have hp : 0 < (min ε₀ 1 / 2) ^ (N + 1) := by positivity
            have h0 := (abs_nonneg _).trans h3
            exact le_of_mul_le_mul_right (by rw [zero_mul]; exact h0) hp
          have hpow : ∀ ε : ℝ, 0 < ε → ε < min ε₀ 1 → ε ^ (N + 1) ≤ ε ^ (j + 1) := by
            intro ε he he'
            exact pow_le_pow_of_le_one he.le (le_trans he'.le (min_le_right _ _)) (by omega)
          have key := sign_kernel (fun ε => S ε b v) L j (K b v) (min ε₀ 1) e1
            (by
              intro ε he he'
              rw [hL ε]
              simp only [trunc_eval]
              exact le_trans (hS ε b v he (lt_of_lt_of_le he' (min_le_left _ _)))
                (mul_le_mul_of_nonneg_left (hpow ε he he') hK))
            (by
              intro ε he he'
              have := hpos ε b v he (lt_of_lt_of_le he' (min_le_left _ _))
              have := mul_le_mul_of_nonneg_left (hpow ε he he') hK
              linarith)
            hdv
          rw [hco] at key
          linarith
        intro b v
        obtain ⟨M, hM⟩ := hb j b hjN
        have hcv := bdd_convex (ψ j b) (ψ1 j b) (ψ2 j b) M (fun v => (hd j b v).1)
          (fun v => (hd j b v).2) (hnn b) hM
        exact ⟨hcv.1 v, hcv.2 v⟩
    intro j b v hj
    exact main j hj b v
  · intro N dψ ψ1 h K ε hz hr hint
    have hsum : ∀ v, ∑ j ∈ Finset.range (N + 1), ψ1 j v * ε ^ j = 0 := fun v =>
      Finset.sum_eq_zero (fun j hj => by
        rw [hz j (Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)) v, zero_mul])
    have hb : ∀ v, |dψ ε v| ≤ K * |ε| ^ (N + 1) * h v := fun v => by
      simpa [hsum v] using hr v
    have hsq : ∀ v, ‖dψ ε v ^ 2‖ ≤ K ^ 2 * |ε| ^ (2 * N + 2) * h v ^ 2 := by
      intro v
      rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _), ← sq_abs]
      calc |dψ ε v| ^ 2 ≤ (K * |ε| ^ (N + 1) * h v) ^ 2 :=
            pow_le_pow_left₀ (abs_nonneg _) (hb v) 2
        _ = K ^ 2 * |ε| ^ (2 * N + 2) * h v ^ 2 := by ring
    have hI := norm_integral_le_of_norm_le (hint.const_mul (K ^ 2 * |ε| ^ (2 * N + 2)))
      (Filter.Eventually.of_forall hsq)
    rw [integral_const_mul, Real.norm_eq_abs] at hI
    rw [abs_mul, abs_neg, abs_two]
    linarith
  · intro dψ ψ1 ε hs hz
    have hzero : ∀ v, dψ ε v = 0 := fun v => by
      have h0 : HasSum (fun j => ψ1 j v * ε ^ j) 0 := by
        simpa [hz] using (hasSum_zero : HasSum (fun _ : ℕ => (0 : ℝ)) 0)
      exact (hs v).unique h0
    simp [hzero]

end MasterConjecture
