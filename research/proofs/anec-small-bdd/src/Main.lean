import Mathlib

open Real

noncomputable section
namespace CutoffLiouville

/-- Cut-off energy kernel: a monotone non-negative `W` with linear growth and
`W L ≤ a / L + b * √(W (2L) / L)` for all `L > 0` vanishes on `(0, ∞)`. -/
theorem cutoff_liouville (W : ℝ → ℝ) (a b C : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hmono : ∀ L L' : ℝ, 0 < L → L ≤ L' → W L ≤ W L')
    (hnn : ∀ L : ℝ, 0 < L → 0 ≤ W L)
    (hlin : ∀ L : ℝ, 0 < L → W L ≤ C * L)
    (hrec : ∀ L : ℝ, 0 < L → W L ≤ a / L + b * Real.sqrt (W (2 * L) / L)) :
    ∀ L : ℝ, 0 < L → W L = 0 := by
  have hC : 0 ≤ C := by have := hlin 1 one_pos; have := hnn 1 one_pos; linarith
  set K := a + b * Real.sqrt (2 * C) with hK
  have hK0 : 0 ≤ K := by positivity
  have hbd : ∀ L : ℝ, 1 ≤ L → W L ≤ K := by
    intro L hL
    have hL0 : 0 < L := by linarith
    have h1 := hrec L hL0
    have h2 : W (2 * L) / L ≤ 2 * C := by
      rw [div_le_iff₀ hL0]; have := hlin (2 * L) (by linarith); linarith
    have h3 : a / L ≤ a := div_le_self ha hL
    have h4 := Real.sqrt_le_sqrt h2
    nlinarith [mul_le_mul_of_nonneg_left h4 hb]
  intro L0 hL0
  refine le_antisymm ?_ (hnn L0 hL0)
  by_contra hpos
  push_neg at hpos
  set w := W L0
  -- choose L large
  set L := max (max 1 L0) (max (4 * a / w) (4 * b ^ 2 * K / w ^ 2 + 1)) with hL
  have hL1 : 1 ≤ L := le_trans (le_max_left _ _) (le_max_left _ _)
  have hLL0 : L0 ≤ L := le_trans (le_max_right _ _) (le_max_left _ _)
  have hLa : 4 * a / w ≤ L := le_trans (le_max_left _ _) (le_max_right _ _)
  have hLb : 4 * b ^ 2 * K / w ^ 2 + 1 ≤ L := le_trans (le_max_right _ _) (le_max_right _ _)
  have hLp : 0 < L := by linarith
  have h1 := hrec L hLp
  have hw : w ≤ W L := hmono L0 L hL0 hLL0
  have ha' : a / L ≤ w / 4 := by
    rw [div_le_iff₀ hLp]; rw [div_le_iff₀ hpos] at hLa; linarith
  have h2 : W (2 * L) / L ≤ K / L := by
    gcongr; exact hbd _ (by linarith)
  have hs : b * Real.sqrt (W (2 * L) / L) ≤ w / 2 := by
    have h3 : b * Real.sqrt (W (2 * L) / L) ≤ b * Real.sqrt (K / L) :=
      mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt h2) hb
    have h4 : b * Real.sqrt (K / L) ≤ w / 2 := by
      have : b * Real.sqrt (K / L) = Real.sqrt (b ^ 2 * (K / L)) := by
        rw [Real.sqrt_mul (sq_nonneg b), Real.sqrt_sq hb]
      rw [this]
      apply Real.sqrt_le_iff.2
      refine ⟨by linarith, ?_⟩
      have h5 : 4 * b ^ 2 * K / w ^ 2 < L := by linarith
      rw [div_lt_iff₀ (pow_pos hpos 2)] at h5
      have : b ^ 2 * (K / L) = b ^ 2 * K / L := by ring
      rw [this, div_le_iff₀ hLp]
      nlinarith
    linarith
  linarith

end CutoffLiouville
