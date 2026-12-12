import Mathlib

open Set

namespace WindowRiccati

/-- Finite-window Riccati bound (small12 sec. 7). On `[-U, U]` let `f' >= q >= 0` and `f^2 <= T0 f'` (`T0 > 0`), and let `I` be a
primitive of `q`. Then the total `q`-mass on the middle half is at most `4 T0 / U`:
`I (U/2) - I (-U/2) <= 4 T0 / U`. -/
theorem window_riccati :
    ∀ (T0 U : ℝ) (f f1 I q : ℝ → ℝ), 0 < T0 → 0 < U →
      (∀ u ∈ Icc (-U) U, HasDerivAt f (f1 u) u) →
      (∀ u ∈ Icc (-U) U, HasDerivAt I (q u) u) →
      (∀ u ∈ Icc (-U) U, q u ≤ f1 u) →
      (∀ u ∈ Icc (-U) U, 0 ≤ q u) →
      (∀ u ∈ Icc (-U) U, f u ^ 2 ≤ T0 * f1 u) →
      I (U / 2) - I (-(U / 2)) ≤ 4 * T0 / U := by
  intro T0 U f f1 I q hT hU hf hI hqf hq0 hric
  have hf1nn : ∀ u ∈ Icc (-U) U, 0 ≤ f1 u := fun u hu => le_trans (hq0 u hu) (hqf u hu)
  have hfmono : MonotoneOn f (Icc (-U) U) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
      (fun x hx => (hf x hx).continuousAt.continuousWithinAt)
      (fun x hx => (hf x (interior_subset hx)).hasDerivWithinAt)
      (fun x hx => hf1nn x (interior_subset hx))
  -- derivative of -1/f where f ≠ 0
  have hg : ∀ u ∈ Icc (-U) U, f u ≠ 0 → HasDerivAt (fun y => -(f y)⁻¹) (f1 u / f u ^ 2) u := by
    intro u hu hne
    have := ((hf u hu).inv hne).neg
    convert this using 1; field_simp
  have hgd : ∀ u ∈ Icc (-U) U, f u ≠ 0 → 1 / T0 ≤ f1 u / f u ^ 2 := by
    intro u hu hne
    have hpos : 0 < f u ^ 2 := by positivity
    rw [div_le_div_iff₀ hT hpos]; linarith [hric u hu]
  have hUh : -U ≤ U / 2 ∧ U / 2 ≤ U := ⟨by linarith, by linarith⟩
  have hUh' : -U ≤ -(U / 2) ∧ -(U / 2) ≤ U := ⟨by linarith, by linarith⟩
  -- upper bound at U/2
  have hup : f (U / 2) ≤ 2 * T0 / U := by
    rcases le_or_gt (f (U / 2)) 0 with h | h
    · have : 0 < 2 * T0 / U := by positivity
      linarith
    · have hposI : ∀ u ∈ Icc (U / 2) U, 0 < f u := by
        intro u hu
        have := hfmono ⟨hUh.1, hUh.2⟩ ⟨by linarith [hu.1], hu.2⟩ hu.1
        linarith
      have hsub : Icc (U / 2) U ⊆ Icc (-U) U := fun u hu => ⟨by linarith [hu.1], hu.2⟩
      have hm : MonotoneOn (fun y => -(f y)⁻¹ - y / T0) (Icc (U / 2) U) := by
        apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
          (fun x hx => ((hg x (hsub hx) (hposI x hx).ne').sub
            ((hasDerivAt_id x).div_const T0)).continuousAt.continuousWithinAt)
          (fun x hx => ((hg x (hsub (interior_subset hx)) (hposI x (interior_subset hx)).ne').sub
            ((hasDerivAt_id x).div_const T0)).hasDerivWithinAt)
        intro x hx
        have := hgd x (hsub (interior_subset hx)) (hposI x (interior_subset hx)).ne'
        linarith
      have hmm := hm ⟨le_refl _, by linarith⟩ ⟨by linarith, le_refl _⟩ (by linarith)
      simp only at hmm
      have hfU := hposI U ⟨by linarith, le_refl _⟩
      have hinvU : 0 < (f U)⁻¹ := inv_pos.mpr hfU
      have key : U / (2 * T0) < (f (U / 2))⁻¹ := by
        have : U / T0 - U / 2 / T0 = U / (2 * T0) := by field_simp; ring
        linarith
      have h2 : 0 < U / (2 * T0) := by positivity
      have := (lt_inv_comm₀ h2 h).mp key
      rw [inv_div] at this
      linarith
  -- lower bound at -U/2
  have hlow : -(2 * T0 / U) ≤ f (-(U / 2)) := by
    rcases le_or_gt 0 (f (-(U / 2))) with h | h
    · have : 0 < 2 * T0 / U := by positivity
      linarith
    · have hnegI : ∀ u ∈ Icc (-U) (-(U / 2)), f u < 0 := by
        intro u hu
        have := hfmono ⟨hu.1, by linarith [hu.2]⟩ ⟨hUh'.1, hUh'.2⟩ hu.2
        linarith
      have hsub : Icc (-U) (-(U / 2)) ⊆ Icc (-U) U := fun u hu => ⟨hu.1, by linarith [hu.2]⟩
      have hm : MonotoneOn (fun y => -(f y)⁻¹ - y / T0) (Icc (-U) (-(U / 2))) := by
        apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
          (fun x hx => ((hg x (hsub hx) (hnegI x hx).ne).sub
            ((hasDerivAt_id x).div_const T0)).continuousAt.continuousWithinAt)
          (fun x hx => ((hg x (hsub (interior_subset hx)) (hnegI x (interior_subset hx)).ne).sub
            ((hasDerivAt_id x).div_const T0)).hasDerivWithinAt)
        intro x hx
        have := hgd x (hsub (interior_subset hx)) (hnegI x (interior_subset hx)).ne
        linarith
      have hmm := hm ⟨le_refl _, by linarith⟩ ⟨by linarith, le_refl _⟩ (by linarith)
      simp only at hmm
      have hfU := hnegI (-U) ⟨le_refl _, by linarith⟩
      have hinvU : (f (-U))⁻¹ < 0 := inv_lt_zero.mpr hfU
      have key : U / (2 * T0) < -(f (-(U / 2)))⁻¹ := by
        have : -(U / 2) / T0 - (-U) / T0 = U / (2 * T0) := by field_simp; ring
        linarith
      have h2 : 0 < U / (2 * T0) := by positivity
      have hnf : 0 < -f (-(U / 2)) := by linarith
      have e1 : -(f (-(U / 2)))⁻¹ = (-f (-(U / 2)))⁻¹ := by rw [inv_neg]
      rw [e1] at key
      have := (lt_inv_comm₀ h2 hnf).mp key
      rw [inv_div] at this
      linarith
  -- f - I monotone
  have hfI : MonotoneOn (fun y => f y - I y) (Icc (-U) U) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
      (fun x hx => ((hf x hx).sub (hI x hx)).continuousAt.continuousWithinAt)
      (fun x hx => ((hf x (interior_subset hx)).sub (hI x (interior_subset hx))).hasDerivWithinAt)
    intro x hx
    have := hqf x (interior_subset hx); linarith
  have := hfI ⟨hUh'.1, hUh'.2⟩ ⟨hUh.1, hUh.2⟩ (by linarith)
  simp only at this
  have e : 4 * T0 / U = 2 * T0 / U + 2 * T0 / U := by ring
  linarith

end WindowRiccati
