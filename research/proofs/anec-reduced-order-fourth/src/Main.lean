import Mathlib

open Real MeasureTheory

noncomputable section
namespace MasterConjecture

/-- The line functional of the conformally flat anomaly model. For `g = ψ⁻² η` on the flat chart
(`η = -2 du dv + dx²`) and the null direction `k = ∂_v`, the classical part of the stress tensor of
a solution of `G = S_cl + ε T^Q[α, β; g]` obeys, at every point,
`ψ · S_cl(k, k) = 2 ψ_vv (1 - ε c) + ε (α/3) (ψ R_vv + 2 ψ_v R_v) + 4 ε β ψ w`,
with `R` the curvature scalar, `c = (α/3) R + β b`, `b = 2 ψ Δ_⊥ψ - 2 |∇_⊥ψ|² + 4 ψ_u ψ_v` and
`w = |∇_⊥ ψ_v|²`. The arguments are the values of `ψ, ψ_v, ψ_vv, R_v, R_vv, c, w` at the point. -/
def lineS (α β ε psi psi' psi'' R' R'' c w : ℝ) : ℝ :=
  2 * psi'' * (1 - ε * c) + ε * (α / 3) * (psi * R'' + 2 * psi' * R') + 4 * ε * β * psi * w


/-- If `0 ≤ t + B η` for all small `η > 0`, then `0 ≤ t`. -/
private theorem nonneg_of_small (t B ε₀ r : ℝ) (hε : 0 < ε₀) (hr : 0 < r) (hB : 0 ≤ B)
    (h : ∀ η : ℝ, 0 < η → η < 1 → η < ε₀ → η < r → 0 ≤ t + B * η) : 0 ≤ t := by
  by_contra ht0
  have ht : t < 0 := not_le.1 ht0
  have hB1 : 0 < 2 * (B + 1) := by linarith
  have h4 : 0 < -t / (2 * (B + 1)) := div_pos (by linarith) hB1
  obtain ⟨η, hη0, hη1, hη2, hη3, hη4⟩ :
      ∃ η : ℝ, 0 < η ∧ η < 1 ∧ η < ε₀ ∧ η < r ∧ η ≤ -t / (2 * (B + 1)) := by
    refine ⟨min (1 / 2) (min (ε₀ / 2) (min (r / 2) (-t / (2 * (B + 1))))), ?_, ?_, ?_, ?_, ?_⟩
    · exact lt_min (by norm_num) (lt_min (by linarith) (lt_min (by linarith) h4))
    · exact lt_of_le_of_lt (min_le_left _ _) (by norm_num)
    · exact lt_of_le_of_lt ((min_le_right _ _).trans (min_le_left _ _)) (by linarith)
    · exact lt_of_le_of_lt
        ((min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))) (by linarith)
    · exact (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  have h5 := h η hη0 hη1 hη2 hη3
  have h6 : η * (2 * (B + 1)) ≤ -t := by rwa [le_div_iff₀ hB1] at hη4
  nlinarith

private theorem scaling_kernel (f0 f1 : ℝ → ℝ) (ℓ b C r ε₀ : ℝ) (hr : 0 < r) (hε : 0 < ε₀)
    (hC : 0 ≤ C)
    (h1 : ∀ ε z : ℝ, 0 < ε → ε < ε₀ → |z| < r → -(C * ε ^ 2) ≤ f0 z + ε * f1 z)
    (h2 : ∀ z : ℝ, |z| < r → f0 z ≤ C * |z| ^ 5)
    (h3 : ∀ z : ℝ, |z| < r → f1 z ≤ ℓ * z + b * z ^ 2 + C * |z| ^ 3) :
    ℓ = 0 ∧ 0 ≤ b := by
  have key : ∀ (σ η : ℝ), (σ = 1 ∨ σ = -1) → 0 < η → η < 1 → η < ε₀ → η < r →
      0 ≤ ℓ * σ * η ^ 7 + b * η ^ 9 + 2 * C * η ^ 10 + C * η ^ 11 := by
    intro σ η hσ hη0 hη1 hη2 hη3
    have hp2 : 0 < η ^ 2 := by positivity
    have habs : |σ * η ^ 2| = η ^ 2 := by
      rcases hσ with rfl | rfl
      · rw [one_mul, abs_of_pos hp2]
      · rw [neg_one_mul, abs_neg, abs_of_pos hp2]
    have hz : |σ * η ^ 2| < r := by rw [habs]; nlinarith
    have hε5 : η ^ 5 < ε₀ := by
      have h5 : η ^ 5 ≤ η ^ 1 := pow_le_pow_of_le_one hη0.le hη1.le (by norm_num)
      rw [pow_one] at h5
      linarith
    have a1 := h1 (η ^ 5) (σ * η ^ 2) (by positivity) hε5 hz
    have a2 := h2 (σ * η ^ 2) hz
    have a3 := h3 (σ * η ^ 2) hz
    rw [habs] at a2 a3
    have hσ2 : σ ^ 2 = 1 := by rcases hσ with rfl | rfl <;> norm_num
    have a4 : η ^ 5 * f1 (σ * η ^ 2) ≤
        η ^ 5 * (ℓ * (σ * η ^ 2) + b * (σ * η ^ 2) ^ 2 + C * (η ^ 2) ^ 3) :=
      mul_le_mul_of_nonneg_left a3 (by positivity)
    have e1 : (σ * η ^ 2) ^ 2 = η ^ 4 := by rw [mul_pow, hσ2]; ring
    rw [e1] at a4
    have e2 : η ^ 5 * (ℓ * (σ * η ^ 2) + b * η ^ 4 + C * (η ^ 2) ^ 3) =
        ℓ * σ * η ^ 7 + b * η ^ 9 + C * η ^ 11 := by ring
    have e3 : C * (η ^ 2) ^ 5 = C * η ^ 10 := by ring
    have e4 : C * (η ^ 5) ^ 2 = C * η ^ 10 := by ring
    rw [e2] at a4
    rw [e3] at a2
    rw [e4] at a1
    linarith
  have small : ∀ (t B : ℝ), 0 ≤ B →
      (∀ η : ℝ, 0 < η → η < 1 → η < ε₀ → η < r → ∃ n : ℕ, 0 ≤ η ^ n * (t + B * η)) → 0 ≤ t := by
    intro t B hB h
    apply nonneg_of_small t B ε₀ r hε hr hB
    intro η hη0 hη1 hη2 hη3
    obtain ⟨n, hn⟩ := h η hη0 hη1 hη2 hη3
    by_contra hneg0
    have hneg : t + B * η < 0 := not_le.1 hneg0
    have : η ^ n * (t + B * η) < 0 := mul_neg_of_pos_of_neg (pow_pos hη0 n) hneg
    linarith
  have hpow : ∀ η : ℝ, 0 < η → η < 1 → η ^ 8 ≤ η ^ 7 ∧ η ^ 9 ≤ η ^ 8 ∧ η ^ 10 ≤ η ^ 8 ∧
      η ^ 11 ≤ η ^ 8 ∧ η ^ 10 ≤ η ^ 10 ∧ η ^ 11 ≤ η ^ 10 := by
    intro η hη0 hη1
    exact ⟨pow_le_pow_of_le_one hη0.le hη1.le (by norm_num),
      pow_le_pow_of_le_one hη0.le hη1.le (by norm_num),
      pow_le_pow_of_le_one hη0.le hη1.le (by norm_num),
      pow_le_pow_of_le_one hη0.le hη1.le (by norm_num), le_refl _,
      pow_le_pow_of_le_one hη0.le hη1.le (by norm_num)⟩
  have hℓ : ∀ σ : ℝ, (σ = 1 ∨ σ = -1) → 0 ≤ ℓ * σ := by
    intro σ hσ
    apply small (ℓ * σ) (|b| + 3 * C) (by positivity)
    intro η hη0 hη1 hη2 hη3
    refine ⟨7, ?_⟩
    have k := key σ η hσ hη0 hη1 hη2 hη3
    obtain ⟨_, p9, p10, p11, _, _⟩ := hpow η hη0 hη1
    have hb : b * η ^ 9 ≤ |b| * η ^ 8 :=
      (mul_le_mul_of_nonneg_right (le_abs_self b) (by positivity)).trans
        (mul_le_mul_of_nonneg_left p9 (abs_nonneg b))
    have h10 : C * η ^ 10 ≤ C * η ^ 8 := mul_le_mul_of_nonneg_left p10 hC
    have h11 : C * η ^ 11 ≤ C * η ^ 8 := mul_le_mul_of_nonneg_left p11 hC
    have e : η ^ 7 * (ℓ * σ + (|b| + 3 * C) * η) =
        ℓ * σ * η ^ 7 + |b| * η ^ 8 + 3 * (C * η ^ 8) := by ring
    rw [e]
    linarith
  have hℓ0 : ℓ = 0 := by
    have h1' := hℓ 1 (Or.inl rfl)
    have h2' := hℓ (-1) (Or.inr rfl)
    linarith
  refine ⟨hℓ0, ?_⟩
  apply small b (3 * C) (by positivity)
  intro η hη0 hη1 hη2 hη3
  refine ⟨9, ?_⟩
  have k := key 1 η (Or.inl rfl) hη0 hη1 hη2 hη3
  rw [hℓ0] at k
  obtain ⟨_, _, _, _, _, p11⟩ := hpow η hη0 hη1
  have h11 : C * η ^ 11 ≤ C * η ^ 10 := mul_le_mul_of_nonneg_left p11 hC
  have e : η ^ 9 * (b + 3 * C * η) = b * η ^ 9 + 3 * (C * η ^ 10) := by ring
  rw [e]
  linarith

private theorem bdd_convex (f f' f'' : ℝ → ℝ) (C : ℝ) (hf : ∀ v, HasDerivAt f (f' v) v)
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

private theorem inv_sq_integral :
    Integrable (fun v : ℝ => (1 / (1 + v ^ 2)) ^ 2) ∧ ∫ v : ℝ, (1 / (1 + v ^ 2)) ^ 2 = π / 2 := by
  have hden : ∀ v : ℝ, (1 + v ^ 2) ≠ 0 := fun v => by positivity
  have hG : ∀ v : ℝ, HasDerivAt
      (fun t : ℝ => (Real.sin (Real.arctan t) * Real.cos (Real.arctan t) + Real.arctan t) / 2)
      ((1 / (1 + v ^ 2)) ^ 2) v := by
    intro v
    have hq : HasDerivAt (fun t : ℝ => 1 + t ^ 2) (2 * v) v := by
      have := ((hasDerivAt_id' v).pow 2).const_add 1
      simpa using this
    have h1 := (hasDerivAt_id' v).div hq (hden v)
    have h2 := (h1.add (Real.hasDerivAt_arctan v)).div_const 2
    have hfun : (fun t : ℝ => (Real.sin (Real.arctan t) * Real.cos (Real.arctan t)
        + Real.arctan t) / 2) = fun t : ℝ => (t / (1 + t ^ 2) + Real.arctan t) / 2 := by
      funext t
      rw [Real.sin_arctan, Real.cos_arctan]
      have hs : Real.sqrt (1 + t ^ 2) * Real.sqrt (1 + t ^ 2) = 1 + t ^ 2 :=
        Real.mul_self_sqrt (by positivity)
      have hs0 : Real.sqrt (1 + t ^ 2) ≠ 0 := by
        have : 0 < Real.sqrt (1 + t ^ 2) := Real.sqrt_pos.2 (by positivity)
        exact this.ne'
      congr 2
      rw [div_mul_div_comm, mul_one, hs]
    rw [hfun]
    convert h2 using 1
    have := hden v
    field_simp
    ring
  have hint : Integrable (fun v : ℝ => (1 / (1 + v ^ 2)) ^ 2) := by
    refine integrable_inv_one_add_sq.mono' ?_ (Filter.Eventually.of_forall fun v => ?_)
    · exact (Continuous.aestronglyMeasurable (by
        have : Continuous fun v : ℝ => (1 + v ^ 2) := by fun_prop
        exact (continuous_const.div this hden).pow 2))
    · have hp : 0 < 1 + v ^ 2 := by positivity
      rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
      rw [one_div]
      have h1 : (1 + v ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by nlinarith [sq_nonneg v])
      have h0 : 0 ≤ (1 + v ^ 2)⁻¹ := by positivity
      nlinarith
  have htop : Filter.Tendsto
      (fun t : ℝ => (Real.sin (Real.arctan t) * Real.cos (Real.arctan t) + Real.arctan t) / 2)
      Filter.atTop (nhds (π / 4)) := by
    have ha : Filter.Tendsto Real.arctan Filter.atTop (nhds (π / 2)) :=
      Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds
    have hs : Filter.Tendsto (fun t : ℝ => Real.sin (Real.arctan t)) Filter.atTop
        (nhds (Real.sin (π / 2))) := (Real.continuous_sin.tendsto (π / 2)).comp ha
    have hc : Filter.Tendsto (fun t : ℝ => Real.cos (Real.arctan t)) Filter.atTop
        (nhds (Real.cos (π / 2))) := (Real.continuous_cos.tendsto (π / 2)).comp ha
    have h := ((hs.mul hc).add ha).div_const 2
    have e : (Real.sin (π / 2) * Real.cos (π / 2) + π / 2) / 2 = π / 4 := by
      rw [Real.sin_pi_div_two, Real.cos_pi_div_two]; ring
    rw [e] at h
    exact h
  have hbot : Filter.Tendsto
      (fun t : ℝ => (Real.sin (Real.arctan t) * Real.cos (Real.arctan t) + Real.arctan t) / 2)
      Filter.atBot (nhds (-(π / 4))) := by
    have ha : Filter.Tendsto Real.arctan Filter.atBot (nhds (-(π / 2))) :=
      Real.tendsto_arctan_atBot.mono_right nhdsWithin_le_nhds
    have hs : Filter.Tendsto (fun t : ℝ => Real.sin (Real.arctan t)) Filter.atBot
        (nhds (Real.sin (-(π / 2)))) := (Real.continuous_sin.tendsto (-(π / 2))).comp ha
    have hc : Filter.Tendsto (fun t : ℝ => Real.cos (Real.arctan t)) Filter.atBot
        (nhds (Real.cos (-(π / 2)))) := (Real.continuous_cos.tendsto (-(π / 2))).comp ha
    have h := ((hs.mul hc).add ha).div_const 2
    have e : (Real.sin (-(π / 2)) * Real.cos (-(π / 2)) + -(π / 2)) / 2 = -(π / 4) := by
      rw [Real.sin_neg, Real.cos_neg, Real.sin_pi_div_two, Real.cos_pi_div_two]; ring
    rw [e] at h
    exact h
  refine ⟨hint, ?_⟩
  rw [integral_of_hasDerivAt_of_tendsto hG hint hbot htop]
  ring

/-- **Rung M3 at fourth order, conformally flat anomaly model: the one-dimensional kernels.**
(1) Transverse scaling kernel (first-order rigidity). Let `f0 + ε f1` be bounded below by `-C ε²`
for small `ε > 0` on `|z| < r` (the null energy condition of the classical source to first order,
along a transverse line `z` through a point of the null line), let `f0 ≤ C |z|⁵` (the background
term is flat to fourth order) and `f1 ≤ ℓ z + b z² + C |z|³`. Then `ℓ = 0` and `b ≥ 0`.
(2) A bounded function on the whole line with non-negative second derivative has vanishing first
and second derivative.
(3) Fourth-order coefficient of the line functional. For a family `ψ = 1 + ε² Y₂ + ε³ Y₃ + ε⁴ Y₄`,
`R = R₀ + ε R₁ + ε² R₂ + ε³ R₃` (`R₀` constant), `c = c₀ + ε c₁ + ε² c₂` with
`c₁ = (α/3) R₁ + β b₁`, `w = ε⁴ w₄`, and with the second- and third-order saturation relations
`Y₂ = -(α/6) R₁ + k₂`, `Y₃'' = -(α/6) (R₂'' + c₀ R₁'')`, the line functional is, as a polynomial
in `ε`, `ε⁴ (Φ'' - (α²/6) R₁'² + (α β/3) b₁ R₁'') + ε⁵ (…)`, where
`Φ = 2 Y₄ - 2 c₀ Y₃ + (α/3) R₃ + (α k₂/3) R₁ + (α²/36) R₁²` (stated for the values of the functions
and their derivatives at one point; primes are `d/dv`).
(4) Fourth-order balance. If `Ψ` is bounded and `Ψ'' = S + (α²/6) ρ² + (α β/3) b' ρ` with `S ≥ 0`
(`S` the fourth-order classical source on the line, `ρ = R₁'`, `b' = b₁'`) and
`α β b' ρ ≥ 0` pointwise (e.g. `β = 0` or `b' = 0`), then `S = 0` and `α ρ = 0` on the line.
In general, if `Ψ' → 0` at both ends, `∫ (S + (α²/6) ρ² + (α β/3) b' ρ) = 0`.
(5) Explicit data violating saturation, for every `α > 0` and every `β`: with `m = arctan`
(first-order transverse Hessian `ψ₁,AB = m δ_AB`), background `ψ₀,uu = q` with
`q'' = qh + (3α + β)/(6α²) arctan` and `ψ₀ ∋ (gh v²/16) |x|⁴`: `q'' > 0`, the transverse
coefficient `W = 2 m'' + 8 α gh > 0`, `ρ = R₁' = 12 m' - 24 α q''' = -(4β/α) m'`, the fourth-order
source `J = -(α²/6) ρ² - (α β/3) (4 m') ρ = (8/3) β² m'² ≥ 0`, `Y₂ = -(α/6) R₁` is bounded with
`Y₂' = (2β/3) m'`, and the fourth-order ANEC coefficient is
`A₄ = -2 ∫ Y₂'² dv = -(4π/9) β²`. -/
theorem ro_fourth_order_kernel :
    -- (1) transverse scaling kernel
    (∀ (f0 f1 : ℝ → ℝ) (ℓ b C r ε₀ : ℝ), 0 < r → 0 < ε₀ → 0 ≤ C →
      (∀ ε z : ℝ, 0 < ε → ε < ε₀ → |z| < r → -(C * ε ^ 2) ≤ f0 z + ε * f1 z) →
      (∀ z : ℝ, |z| < r → f0 z ≤ C * |z| ^ 5) →
      (∀ z : ℝ, |z| < r → f1 z ≤ ℓ * z + b * z ^ 2 + C * |z| ^ 3) →
      ℓ = 0 ∧ 0 ≤ b) ∧
    -- (2) bounded and convex on the whole line
    (∀ (f f' f'' : ℝ → ℝ) (C : ℝ), (∀ v, HasDerivAt f (f' v) v) →
      (∀ v, HasDerivAt f' (f'' v) v) → (∀ v, 0 ≤ f'' v) → (∀ v, |f v| ≤ C) →
      (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0)) ∧
    -- (3) fourth-order coefficient of the line functional
    (∀ (α β c0 c2 b1 k2 r1 r1' r1'' r2' r2'' r3' r3'' y3 y3' y4 y4' y4'' w4 : ℝ),
      ∃ q0 q1 q2 q3 q4 : ℝ, ∀ ε : ℝ,
        lineS α β ε
          (1 + ε ^ 2 * (-(α / 6) * r1 + k2) + ε ^ 3 * y3 + ε ^ 4 * y4)
          (ε ^ 2 * (-(α / 6) * r1') + ε ^ 3 * y3' + ε ^ 4 * y4')
          (ε ^ 2 * (-(α / 6) * r1'') + ε ^ 3 * (-(α / 6) * (r2'' + c0 * r1'')) + ε ^ 4 * y4'')
          (ε * r1' + ε ^ 2 * r2' + ε ^ 3 * r3')
          (ε * r1'' + ε ^ 2 * r2'' + ε ^ 3 * r3'')
          (c0 + ε * (α / 3 * r1 + β * b1) + ε ^ 2 * c2)
          (ε ^ 4 * w4)
        = ε ^ 4 * ((2 * y4'' - 2 * c0 * (-(α / 6) * (r2'' + c0 * r1'')) + α / 3 * r3''
              + α * k2 / 3 * r1'' + α ^ 2 / 36 * (2 * r1 * r1'' + 2 * r1' ^ 2))
            - α ^ 2 / 6 * r1' ^ 2 + α * β / 3 * b1 * r1'')
          + ε ^ 5 * (q0 + ε * q1 + ε ^ 2 * q2 + ε ^ 3 * q3 + ε ^ 4 * q4)) ∧
    -- (4) fourth-order balance
    (∀ (Ψ Ψ' Ψ'' S ρ b' : ℝ → ℝ) (α β C : ℝ), (∀ v, HasDerivAt Ψ (Ψ' v) v) →
      (∀ v, HasDerivAt Ψ' (Ψ'' v) v) → (∀ v, |Ψ v| ≤ C) → (∀ v, 0 ≤ S v) →
      (∀ v, Ψ'' v = S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) →
      (∀ v, 0 ≤ α * β * (b' v * ρ v)) →
      (∀ v, S v = 0) ∧ (∀ v, α * ρ v = 0)) ∧
    (∀ (Ψ' Ψ'' S ρ b' : ℝ → ℝ) (α β : ℝ), (∀ v, HasDerivAt Ψ' (Ψ'' v) v) →
      (∀ v, Ψ'' v = S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) →
      Integrable Ψ'' → Filter.Tendsto Ψ' Filter.atTop (nhds 0) →
      Filter.Tendsto Ψ' Filter.atBot (nhds 0) →
      ∫ v, (S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) = 0) ∧
    -- (5) explicit data with negative fourth-order ANEC coefficient
    (∀ (α β qh gh : ℝ), 0 < α → 1 < 4 * α * gh → |3 * α + β| * π < 12 * α ^ 2 * qh →
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => 1 / (1 + t ^ 2)) (-(2 * v) / (1 + v ^ 2) ^ 2) v) ∧
      (∀ v : ℝ, 0 < qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan v) ∧
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan t)
        ((3 * α + β) / (6 * α ^ 2) * (1 / (1 + v ^ 2))) v) ∧
      (∀ v : ℝ, 0 < 2 * (-(2 * v) / (1 + v ^ 2) ^ 2) + 8 * α * gh) ∧
      (∀ v : ℝ, 12 * (1 / (1 + v ^ 2))
          - 24 * α * ((3 * α + β) / (6 * α ^ 2) * (1 / (1 + v ^ 2)))
        = -(4 * β / α) * (1 / (1 + v ^ 2))) ∧
      (∀ v : ℝ, -(α ^ 2 / 6) * (-(4 * β / α) * (1 / (1 + v ^ 2))) ^ 2
          - α * β / 3 * (4 * (1 / (1 + v ^ 2)) * (-(4 * β / α) * (1 / (1 + v ^ 2))))
        = 8 / 3 * β ^ 2 * (1 / (1 + v ^ 2)) ^ 2) ∧
      (∀ v : ℝ, -(α / 6) * (12 * Real.arctan v
          - 24 * α * (qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan v))
        = 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v) ∧
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan t)
        (2 * β / 3 * (1 / (1 + v ^ 2))) v) ∧
      (∀ v : ℝ, |4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v - 4 * α ^ 2 * qh| ≤ |β| * π / 3) ∧
      Integrable (fun v : ℝ => (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2) ∧
      -2 * ∫ v : ℝ, (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2 = -(4 * π / 9) * β ^ 2) := by
  refine ⟨scaling_kernel, bdd_convex, ?_, ?_, ?_, ?_⟩
  · -- (3)
    intro α β c0 c2 b1 k2 r1 r1' r1'' r2' r2'' r3' r3'' y3 y3' y4 y4' y4'' w4
    refine ⟨b1*c0*r1''*α*β/3 + b1*r2''*α*β/3 + c0*r1*r1''*α^2/9 - 2*c0*y4'' + c2*r1''*α/3
        + k2*r2''*α/3 + r1*r2''*α^2/18 - r1'*r2'*α^2/9 + 2*r1'*y3'*α/3 + r1''*y3*α/3 + 4*w4*β,
      -2*b1*y4''*β + c0*c2*r1''*α/3 + c2*r2''*α/3 + k2*r3''*α/3 - r1*r3''*α^2/18
        - 2*r1*y4''*α/3 - r1'*r3'*α^2/9 + 2*r1'*y4'*α/3 + r1''*y4*α/3 + 2*r2'*y3'*α/3
        + r2''*y3*α/3,
      -2*c2*y4'' + 4*k2*w4*β - 2*r1*w4*α*β/3 + 2*r2'*y4'*α/3 + r2''*y4*α/3 + 2*r3'*y3'*α/3
        + r3''*y3*α/3,
      2*r3'*y4'*α/3 + r3''*y4*α/3 + 4*w4*y3*β,
      4*w4*y4*β, fun ε => ?_⟩
    unfold lineS
    ring
  · -- (4a)
    intro Ψ Ψ' Ψ'' S ρ b' α β C hd hd' hb hS he hsign
    have hnn : ∀ v, 0 ≤ Ψ'' v := by
      intro v
      rw [he v]
      have h1 : 0 ≤ α ^ 2 / 6 * ρ v ^ 2 := by positivity
      have h2 := hsign v
      have h3 := hS v
      nlinarith
    obtain ⟨_, h2⟩ := bdd_convex Ψ Ψ' Ψ'' C hd hd' hnn hb
    have hall : ∀ v, S v = 0 ∧ α * ρ v = 0 := by
      intro v
      have h := h2 v
      rw [he v] at h
      have h1 : 0 ≤ α ^ 2 / 6 * ρ v ^ 2 := by positivity
      have h3 := hsign v
      have h4 := hS v
      have h5 : S v = 0 := by nlinarith
      have h6 : (α * ρ v) ^ 2 = 0 := by nlinarith
      exact ⟨h5, by simpa using h6⟩
    exact ⟨fun v => (hall v).1, fun v => (hall v).2⟩
  · -- (4b)
    intro Ψ' Ψ'' S ρ b' α β hd he hint htop hbot
    have h := integral_of_hasDerivAt_of_tendsto hd hint hbot htop
    rw [sub_zero] at h
    rw [← h]
    congr 1
    funext v
    rw [he v]
  · -- (5)
    intro α β qh gh hα hg hq
    have hden : ∀ v : ℝ, (1 + v ^ 2) ≠ 0 := fun v => by positivity
    have hα0 : α ≠ 0 := hα.ne'
    have harc : ∀ v : ℝ, |Real.arctan v| ≤ π / 2 := fun v =>
      abs_le.2 ⟨(Real.neg_pi_div_two_lt_arctan v).le, (Real.arctan_lt_pi_div_two v).le⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro v
      have hq' : HasDerivAt (fun t : ℝ => 1 + t ^ 2) (2 * v) v := by
        have := ((hasDerivAt_id' v).pow 2).const_add 1
        simpa using this
      have h := (hasDerivAt_const v (1 : ℝ)).div hq' (hden v)
      convert h using 1
      ring
    · intro v
      have h1 : |(3 * α + β) / (6 * α ^ 2) * Real.arctan v| ≤ |3 * α + β| / (6 * α ^ 2) * (π / 2) := by
        rw [abs_mul, abs_div, abs_of_pos (show (0 : ℝ) < 6 * α ^ 2 by positivity)]
        exact mul_le_mul_of_nonneg_left (harc v) (by positivity)
      have h2 : |3 * α + β| / (6 * α ^ 2) * (π / 2) < qh := by
        have : |3 * α + β| / (6 * α ^ 2) * (π / 2) = |3 * α + β| * π / (12 * α ^ 2) := by
          field_simp; ring
        rw [this, div_lt_iff₀ (by positivity)]
        linarith
      have h3 := neg_abs_le ((3 * α + β) / (6 * α ^ 2) * Real.arctan v)
      linarith
    · intro v
      exact ((Real.hasDerivAt_arctan v).const_mul ((3 * α + β) / (6 * α ^ 2))).const_add qh
    · intro v
      have hp : 0 < (1 + v ^ 2) ^ 2 := by positivity
      have h1 : -1 ≤ -(2 * v) / (1 + v ^ 2) ^ 2 := by
        rw [le_div_iff₀ hp]
        nlinarith [sq_nonneg (v - 1), sq_nonneg v, sq_nonneg (v ^ 2)]
      linarith
    · intro v
      have := hden v
      field_simp
      ring
    · intro v
      have := hden v
      field_simp
      ring
    · intro v
      field_simp
      ring
    · intro v
      exact ((Real.hasDerivAt_arctan v).const_mul (2 * β / 3)).const_add (4 * α ^ 2 * qh)
    · intro v
      have e : 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v - 4 * α ^ 2 * qh
          = 2 * β / 3 * Real.arctan v := by ring
      rw [e, abs_mul, abs_div, abs_mul, abs_of_pos (show (0 : ℝ) < 2 by norm_num),
        abs_of_pos (show (0 : ℝ) < 3 by norm_num)]
      have := harc v
      have hβ := abs_nonneg β
      nlinarith
    · have h := inv_sq_integral.1.const_mul ((2 * β / 3) ^ 2)
      refine h.congr (Filter.Eventually.of_forall fun v => ?_)
      simp only [mul_pow]
    · have e : (fun v : ℝ => (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2)
          = fun v : ℝ => (2 * β / 3) ^ 2 * (1 / (1 + v ^ 2)) ^ 2 := by
        funext v; ring
      rw [e, integral_const_mul, inv_sq_integral.2]
      ring

end MasterConjecture
