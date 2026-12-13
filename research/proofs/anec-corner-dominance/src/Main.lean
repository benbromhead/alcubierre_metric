import Mathlib

/-!
# anec-corner-dominance (task #643, corner {α = 0, β < 0}, NEC law): dominance lemma for departures

corner3.md §7. A departure w = f(ρ) from an AdS_L 2-jet across a hypersurface (f(0) = f′(0) = 0, f″ of
one sign on (0, δ), any order of contact, flat included) has N_E = 2u f″f′·geom + O(f′² + |f f″|).
The lemma gives points ξ → 0 where f′² + f f″ ≤ 2ρ f″ f′, so the remainder is negligible there and
NEC forces geom ≥ 0. Stated for f″ > 0 (the case f″ < 0 is the same lemma applied to −f).
-/

namespace Corner3D

/-- For f with f(0) = f′(0) = 0 and f″ > 0 on (0, δ): for every ρ ∈ (0, δ) there is ξ ∈ (0, ρ) with
0 < f′(ξ), f′(ξ) ≤ ρ f″(ξ), f(ξ) ≤ ρ f′(ξ), and hence f′(ξ)² + f(ξ) f″(ξ) ≤ 2ρ f″(ξ) f′(ξ). -/
theorem dominance (f f' f'' : ℝ → ℝ) (δ : ℝ)
    (hf : ∀ x, HasDerivAt f (f' x) x) (hf' : ∀ x, HasDerivAt f' (f'' x) x)
    (h0 : f 0 = 0) (h1 : f' 0 = 0) (hpos : ∀ x, 0 < x → x < δ → 0 < f'' x) :
    ∀ ρ, 0 < ρ → ρ < δ → ∃ ξ, 0 < ξ ∧ ξ < ρ ∧ 0 < f' ξ ∧ f' ξ ≤ ρ * f'' ξ ∧ f ξ ≤ ρ * f' ξ ∧
      f' ξ ^ 2 + f ξ * f'' ξ ≤ 2 * ρ * (f'' ξ * f' ξ) := by
  intro ρ hρ hρδ
  have mono : ∀ x y, 0 ≤ x → x < y → y < δ → f' x < f' y := by
    intro x y hx hxy hy
    obtain ⟨c, hc, hceq⟩ := exists_hasDerivAt_eq_slope f' f'' hxy
      (fun z _ => (hf' z).continuousAt.continuousWithinAt) (fun z _ => hf' z)
    have hcpos : 0 < f'' c := hpos c (by linarith [hc.1]) (by linarith [hc.2])
    rw [hceq] at hcpos
    have hyx : 0 < y - x := by linarith
    have := (div_pos_iff_of_pos_right hyx).mp hcpos
    linarith
  obtain ⟨ξ, hξ, hξeq⟩ := exists_hasDerivAt_eq_slope f' f'' hρ
    (fun z _ => (hf' z).continuousAt.continuousWithinAt) (fun z _ => hf' z)
  rw [h1, sub_zero, sub_zero] at hξeq
  have hρf : ρ * f'' ξ = f' ρ := by rw [hξeq]; field_simp
  have hξ0 : 0 < ξ := hξ.1
  have hξρ : ξ < ρ := hξ.2
  have hfp : 0 < f' ξ := by have := mono 0 ξ le_rfl hξ0 (by linarith); rwa [h1] at this
  have hfle : f' ξ ≤ ρ * f'' ξ := by rw [hρf]; exact (mono ξ ρ hξ0.le hξρ hρδ).le
  obtain ⟨η, hη, hηeq⟩ := exists_hasDerivAt_eq_slope f f' hξ0
    (fun z _ => (hf z).continuousAt.continuousWithinAt) (fun z _ => hf z)
  rw [h0, sub_zero, sub_zero] at hηeq
  have hfξ : f ξ = ξ * f' η := by rw [hηeq]; field_simp
  have hηle : f' η ≤ f' ξ := (mono η ξ hη.1.le hη.2 (by linarith)).le
  have hηpos : 0 ≤ f' η := by
    have := mono 0 η le_rfl hη.1 (by linarith [hη.2]); rw [h1] at this; exact this.le
  have hfρ : f ξ ≤ ρ * f' ξ := by
    rw [hfξ]
    calc ξ * f' η ≤ ξ * f' ξ := mul_le_mul_of_nonneg_left hηle hξ0.le
      _ ≤ ρ * f' ξ := mul_le_mul_of_nonneg_right hξρ.le hfp.le
  have hf2 : 0 < f'' ξ := hpos ξ hξ0 (by linarith)
  refine ⟨ξ, hξ0, hξρ, hfp, hfle, hfρ, ?_⟩
  have a1 : f' ξ ^ 2 ≤ ρ * f'' ξ * f' ξ := by
    rw [sq]; exact mul_le_mul_of_nonneg_right hfle hfp.le
  have a2 : f ξ * f'' ξ ≤ ρ * f' ξ * f'' ξ := mul_le_mul_of_nonneg_right hfρ hf2.le
  nlinarith

end Corner3D
