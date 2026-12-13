import Mathlib

open Filter

/-- Dyadic box iteration with a constant absorption ratio (growth.md sec. 8, Theorem GL).
a j = integral of psi^2 psi_k^2 over the j-th box around a slowly growing null line (nested, so a is
monotone), theta = absorption ratio of the transverse b-flux (O(c)), G j = gauge/end flux of box j,
r = a-priori growth ratio of a, q = decay ratio of G. If theta * r < 1, q < 1 and r >= 1, every a j vanishes. -/
theorem dyadic_const (a G : ℕ → ℝ) (θ r q C : ℝ) (hθ : 0 ≤ θ) (hr : 1 ≤ r) (hθr : θ * r < 1)
    (hq0 : 0 ≤ q) (hq : q < 1) (ha0 : ∀ j, 0 ≤ a j) (hmono : Monotone a)
    (hstep : ∀ j, a j ≤ θ * a (j + 1) + G j) (hG : ∀ j, G j ≤ C * q ^ j)
    (hgrow : ∀ j, a j ≤ C * r ^ j) : ∀ j, a j = 0 := by
  have hC : 0 ≤ C := by have := hgrow 0; simp at this; linarith [ha0 0]
  have hθ1 : θ < 1 := by nlinarith
  have hθq : θ * q < 1 := by nlinarith [mul_le_mul_of_nonneg_left hq.le hθ]
  set D := C / (1 - θ * q) with hD
  have hDpos : 0 ≤ D := div_nonneg hC (by linarith)
  have hDeq : θ * D * q + C = D := by
    rw [hD]; field_simp; ring
  -- a j ≤ D q^j + C r^j (θ r)^n for all n, j
  have key : ∀ n j, a j ≤ D * q ^ j + C * r ^ j * (θ * r) ^ n := by
    intro n
    induction n with
    | zero =>
      intro j
      have := hgrow j
      have : 0 ≤ D * q ^ j := mul_nonneg hDpos (pow_nonneg hq0 j)
      simp; linarith
    | succ n ih =>
      intro j
      have h1 := hstep j
      have h2 := ih (j + 1)
      have h3 := hG j
      calc a j ≤ θ * a (j + 1) + G j := h1
        _ ≤ θ * (D * q ^ (j + 1) + C * r ^ (j + 1) * (θ * r) ^ n) + C * q ^ j := by
          have := mul_le_mul_of_nonneg_left h2 hθ
          linarith
        _ = (θ * D * q + C) * q ^ j + C * r ^ j * (θ * r) ^ (n + 1) := by ring
        _ = D * q ^ j + C * r ^ j * (θ * r) ^ (n + 1) := by rw [hDeq]
  -- let n → ∞
  have lim : ∀ j, a j ≤ D * q ^ j := by
    intro j
    have ht : Tendsto (fun n : ℕ => D * q ^ j + C * r ^ j * (θ * r) ^ n) atTop
        (nhds (D * q ^ j + C * r ^ j * 0)) := by
      apply tendsto_const_nhds.add
      apply Tendsto.const_mul
      apply tendsto_pow_atTop_nhds_zero_of_lt_one
      · exact mul_nonneg hθ (by linarith)
      · exact hθr
    rw [mul_zero, add_zero] at ht
    exact ge_of_tendsto' ht (fun n => key n j)
  intro j
  apply le_antisymm _ (ha0 j)
  have ht : Tendsto (fun m : ℕ => D * q ^ (j + m)) atTop (nhds (D * 0)) := by
    apply Tendsto.const_mul
    have := tendsto_pow_atTop_nhds_zero_of_lt_one hq0 hq
    exact this.comp (tendsto_atTop_atTop_of_monotone (fun a b h => by omega)
      (fun b => ⟨b, by omega⟩))
  rw [mul_zero] at ht
  exact ge_of_tendsto' ht (fun m => le_trans (hmono (Nat.le_add_right j m)) (lim (j + m)))
