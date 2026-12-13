import Mathlib

namespace EndDrift

/-- One-ended Riccati with a drift term (small14 sec. 14). `F` = psi0^-k F_k (normalised k-functional on
the slices u >= u1 where H_phys holds), `F1` its derivative, `P` = psi0^-k times the positive form,
`v0` = psi_u on the generator x0, `psi0` = psi on that generator. Hypotheses: the drift form of the
derivative (h1), the critical Cauchy-Schwarz bound (h2), the pointwise bound on v0 (h3), the smallness
4 k^2 K K0 <= theta^2, and affine completeness of the generator at +infinity (hcomp). Conclusion: F u1 <= 0. -/
theorem end_drift_riccati (F F1 P v0 psi0 : ℝ → ℝ) (θ K K0 k u1 : ℝ)
    (hθ : 0 < θ) (hK : 0 < K) (hK0 : 0 ≤ K0) (hk : 0 ≤ k) (hsmall : 4 * k ^ 2 * K * K0 ≤ θ ^ 2)
    (hψc : Continuous psi0) (hψpos : ∀ t, 0 < psi0 t)
    (hF : ∀ t, u1 ≤ t → HasDerivAt F (F1 t) t)
    (hP : ∀ t, u1 ≤ t → 0 ≤ P t)
    (h1 : ∀ t, u1 ≤ t → θ * P t - k * (|v0 t| / psi0 t) * |F t| ≤ F1 t)
    (h2 : ∀ t, u1 ≤ t → F t ^ 2 ≤ K * psi0 t ^ 2 * P t)
    (h3 : ∀ t, u1 ≤ t → v0 t ^ 2 ≤ K0 * P t)
    (hcomp : ∀ M : ℝ, ∃ t, u1 ≤ t ∧ M ≤ ∫ s in u1..t, 1 / psi0 s ^ 2) :
    F u1 ≤ 0 := by
  -- pointwise: F1 t >= (θ/(2K)) * (1/psi0 t^2) * F t^2 for t >= u1
  have hpt : ∀ t, u1 ≤ t → θ / (2 * K) * (1 / psi0 t ^ 2) * F t ^ 2 ≤ F1 t := by
    intro t ht
    have hψ := hψpos t
    have hPt := hP t ht
    have hdrift : k * (|v0 t| / psi0 t) * |F t| ≤ θ / 2 * P t := by
      have hl : 0 ≤ k * (|v0 t| / psi0 t) * |F t| := by positivity
      have hr : 0 ≤ θ / 2 * P t := by positivity
      have hsq : (k * (|v0 t| / psi0 t) * |F t|) ^ 2 ≤ (θ / 2 * P t) ^ 2 := by
        have e : (k * (|v0 t| / psi0 t) * |F t|) ^ 2 = k ^ 2 * v0 t ^ 2 * (F t ^ 2 / psi0 t ^ 2) := by
          rw [mul_pow, mul_pow, div_pow, sq_abs, sq_abs]; field_simp
        rw [e]
        have hF2 : F t ^ 2 / psi0 t ^ 2 ≤ K * P t := by
          rw [div_le_iff₀ (by positivity)]; nlinarith [h2 t ht]
        have hF2n : 0 ≤ F t ^ 2 / psi0 t ^ 2 := by positivity
        calc k ^ 2 * v0 t ^ 2 * (F t ^ 2 / psi0 t ^ 2)
            ≤ k ^ 2 * (K0 * P t) * (K * P t) := by
              apply mul_le_mul (mul_le_mul_of_nonneg_left (h3 t ht) (by positivity)) hF2 hF2n
              positivity
          _ = (k ^ 2 * K * K0) * P t ^ 2 := by ring
          _ ≤ (θ ^ 2 / 4) * P t ^ 2 := by
              apply mul_le_mul_of_nonneg_right _ (by positivity); linarith
          _ = (θ / 2 * P t) ^ 2 := by ring
      exact (pow_le_pow_iff_left₀ hl hr (by norm_num)).1 hsq
    have hPF : θ / (2 * K) * (1 / psi0 t ^ 2) * F t ^ 2 ≤ θ / 2 * P t := by
      have : F t ^ 2 / psi0 t ^ 2 ≤ K * P t := by
        rw [div_le_iff₀ (by positivity)]; nlinarith [h2 t ht]
      calc θ / (2 * K) * (1 / psi0 t ^ 2) * F t ^ 2 = θ / (2 * K) * (F t ^ 2 / psi0 t ^ 2) := by ring
        _ ≤ θ / (2 * K) * (K * P t) := mul_le_mul_of_nonneg_left this (by positivity)
        _ = θ / 2 * P t := by field_simp
    linarith [h1 t ht]
  by_contra hpos
  push_neg at hpos
  set c := θ / (2 * K) with hc
  have hcpos : 0 < c := by positivity
  set g : ℝ → ℝ := fun s => 1 / psi0 s ^ 2 with hg
  have hgc : Continuous g := by
    have : ∀ s, psi0 s ^ 2 ≠ 0 := fun s => by have := hψpos s; positivity
    exact continuous_const.div (hψc.pow 2) this
  have hgpos : ∀ s, 0 < g s := fun s => by have := hψpos s; simp only [hg]; positivity
  -- F is monotone on [u1, ∞)
  have hFcont : ContinuousOn F (Set.Ici u1) := fun t ht => (hF t ht).continuousAt.continuousWithinAt
  have hmono : MonotoneOn F (Set.Ici u1) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici u1) hFcont
    · intro t ht
      rw [interior_Ici] at ht
      exact (hF t (le_of_lt ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Ici] at ht
      rw [(hF t (le_of_lt ht)).deriv]
      have := hpt t (le_of_lt ht)
      have : 0 ≤ c * g t * F t ^ 2 := by have := hgpos t; positivity
      simp only [hc, hg] at *
      linarith
  have hFpos : ∀ t, u1 ≤ t → 0 < F t := fun t ht =>
    lt_of_lt_of_le hpos (hmono (Set.self_mem_Ici) ht ht)
  -- H t = 1/F t + c ∫ g is antitone on [u1, ∞)
  set H : ℝ → ℝ := fun t => (F t)⁻¹ + c * ∫ s in u1..t, g s with hH
  have hHd : ∀ t, u1 ≤ t → HasDerivAt H (-(F1 t) / F t ^ 2 + c * g t) t := by
    intro t ht
    have h1' := (hF t ht).inv (ne_of_gt (hFpos t ht))
    have h2' := ((hgc.integral_hasStrictDerivAt u1 t).hasDerivAt).const_mul c
    convert h1'.add h2' using 1
  have hHanti : AntitoneOn H (Set.Ici u1) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici u1)
    · intro t ht; exact (hHd t ht).continuousAt.continuousWithinAt
    · intro t ht
      rw [interior_Ici] at ht
      exact (hHd t (le_of_lt ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Ici] at ht
      rw [(hHd t (le_of_lt ht)).deriv]
      have hF2 : 0 < F t ^ 2 := by have := hFpos t (le_of_lt ht); positivity
      have := hpt t (le_of_lt ht)
      have key : c * g t * F t ^ 2 ≤ F1 t := by simpa [hc, hg] using this
      rw [div_add' _ _ _ (ne_of_gt hF2), div_nonpos_iff]
      right
      exact ⟨by nlinarith, hF2.le⟩
  obtain ⟨t, ht, hM⟩ := hcomp ((F u1)⁻¹ / c + 1)
  have hle := hHanti (Set.self_mem_Ici) ht ht
  simp only [hH, intervalIntegral.integral_same, mul_zero, add_zero] at hle
  have hinvt : 0 < (F t)⁻¹ := inv_pos.mpr (hFpos t ht)
  have : c * ((F u1)⁻¹ / c + 1) ≤ c * ∫ s in u1..t, g s := mul_le_mul_of_nonneg_left hM hcpos.le
  have e : c * ((F u1)⁻¹ / c + 1) = (F u1)⁻¹ + c := by field_simp
  linarith

end EndDrift
