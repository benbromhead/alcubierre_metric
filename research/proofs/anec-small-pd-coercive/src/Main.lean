import Mathlib

namespace ProperDistanceCoercive

theorem aux_z (x y z E r K θ : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hE : 0 ≤ E) (hr : 0 < r)
    (hK : 0 ≤ K) (hθ : 0 < θ) (hI : z ^ 2 ≤ r / 2 * x * y + K * x ^ 2 + 2 * E * x * z) :
    8 * E * x * z ≤ θ * ((x ^ 2 + y ^ 2) / 2) + θ * (2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2)
      + (16 * (E ^ 2 + E ^ 2 * r) / θ) * x ^ 2 := by
  have h1 : 2 * E * x * z ≤ z ^ 2 / 2 + 2 * E ^ 2 * x ^ 2 := by nlinarith [sq_nonneg (z - 2 * E * x)]
  have h2 : z ^ 2 ≤ r * x * y + 2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2 := by
    have : r / 2 * x * y = (r * x * y) / 2 := by ring
    linarith only [hI, h1, this]
  obtain ⟨μ, hμ⟩ : ∃ μ : ℝ, μ = θ / (1 + r) := ⟨_, rfl⟩
  have hμpos : 0 < μ := by rw [hμ]; positivity
  have hμr : μ * r ≤ θ := by
    rw [hμ, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
  have hμθ : μ ≤ θ := by
    rw [hμ, div_le_iff₀ (by positivity)]; nlinarith
  have hθne : θ ≠ 0 := hθ.ne'
  have hmuinv : μ * ((1 + r) / θ) = 1 := by rw [hμ]; field_simp
  have h3 : 8 * E * x * z ≤ μ * z ^ 2 + 16 * E ^ 2 * x ^ 2 * ((1 + r) / θ) := by
    have hsq := sq_nonneg (μ * z - 4 * E * x)
    have key : μ * (8 * E * x * z) ≤ μ * (μ * z ^ 2 + 16 * E ^ 2 * x ^ 2 * ((1 + r) / θ)) := by
      have e1 : μ * (μ * z ^ 2 + 16 * E ^ 2 * x ^ 2 * ((1 + r) / θ)) =
          μ ^ 2 * z ^ 2 + 16 * E ^ 2 * x ^ 2 * (μ * ((1 + r) / θ)) := by ring
      rw [e1, hmuinv]; nlinarith
    exact le_of_mul_le_mul_left key hμpos
  have hxy : x * y ≤ (x ^ 2 + y ^ 2) / 2 := by nlinarith [sq_nonneg (x - y)]
  have hKK : 0 ≤ 2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2 := by positivity
  have m1 := mul_le_mul_of_nonneg_left h2 hμpos.le
  have a1 : μ * (r * x * y) ≤ θ * ((x ^ 2 + y ^ 2) / 2) := by
    have hxy0 : 0 ≤ x * y := mul_nonneg hx hy
    have : μ * (r * x * y) = (μ * r) * (x * y) := by ring
    rw [this]
    calc (μ * r) * (x * y) ≤ θ * (x * y) := mul_le_mul_of_nonneg_right hμr hxy0
      _ ≤ θ * ((x ^ 2 + y ^ 2) / 2) := mul_le_mul_of_nonneg_left hxy hθ.le
  have a2 : μ * (2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2) ≤ θ * (2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2) :=
    mul_le_mul_of_nonneg_right hμθ hKK
  have e2 : μ * (r * x * y + 2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2) =
      μ * (r * x * y) + μ * (2 * K * x ^ 2 + 4 * E ^ 2 * x ^ 2) := by ring
  have e3 : 16 * E ^ 2 * x ^ 2 * ((1 + r) / θ) = (16 * (E ^ 2 + E ^ 2 * r) / θ) * x ^ 2 := by ring
  linarith only [h3, m1, a1, a2, e2, e3]

theorem aux_coef (η c s E ew ew' ρ r : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) (hc : 0 < c) (hcη : c ≤ η / 400)
    (hE : 0 ≤ E) (hE2 : E ≤ 2 * c) (hEr : E ^ 2 * r ≤ 49 * c ^ 2) (hs : 0 ≤ s) (hs2 : s ^ 2 = 2 * c / 3)
    (hw1 : ew ≤ η / 64) (hw1' : ew' ≤ η / 64) (hρ1 : ρ ≤ η / 16) :
    20 * c + 16 * s * E + ew + (η / 8) * (2 * (6 * c + 6 * s * E + ew') + 4 * E ^ 2)
      + (16 * (E ^ 2 + E ^ 2 * r) / (η / 8)) + ρ ≤ η / 4 := by
  have hc1 : c ≤ 1 / 400 := by linarith only [hcη, hη1]
  have hE4 : E ^ 2 ≤ 4 * c ^ 2 := by
    calc E ^ 2 ≤ (2 * c) ^ 2 := pow_le_pow_left₀ hE hE2 2
      _ = 4 * c ^ 2 := by ring
  have hc2 : c ^ 2 ≤ c * (η / 400) := by
    calc c ^ 2 = c * c := by ring
      _ ≤ c * (η / 400) := mul_le_mul_of_nonneg_left hcη hc.le
  have hs1 : s ^ 2 ≤ 1 / 600 := by linarith only [hs2, hc1]
  have hs10 : s ≤ 1 / 10 := by nlinarith only [hs1, hs]
  have hsE : s * E ≤ c / 5 := by
    have h' : s * E ≤ (1 / 10) * E := mul_le_mul_of_nonneg_right hs10 hE
    linarith only [h', hE2]
  have hc3 : c ^ 2 ≤ c / 400 := by
    calc c ^ 2 = c * c := by ring
      _ ≤ c * (1 / 400) := mul_le_mul_of_nonneg_left hc1 hc.le
      _ = c / 400 := by ring
  have hE2' : E ^ 2 ≤ c / 100 := by linarith only [hE4, hc3]
  have hθp : 0 < η / 8 := by linarith only [hη]
  have h6 : 16 * (E ^ 2 + E ^ 2 * r) / (η / 8) ≤ 848 * c / 50 := by
    rw [div_le_iff₀ hθp]
    have : 16 * (E ^ 2 + E ^ 2 * r) ≤ 848 * c ^ 2 := by linarith only [hE4, hEr]
    have e : 848 * c / 50 * (η / 8) = 848 * (c * (η / 400)) := by ring
    linarith only [this, hc2, e]
  have b1 : (η / 8) * (2 * (6 * c + 6 * s * E + ew') + 4 * E ^ 2) ≤ (η / 8) * (η / 14) := by
    apply mul_le_mul_of_nonneg_left _ hθp.le
    linarith only [hsE, hw1', hE2', hcη, hη, hc]
  have b3 : (η / 8) * (η / 14) ≤ η / 112 := by
    have := mul_le_mul_of_nonneg_left hη1 (show (0:ℝ) ≤ η / 112 by linarith only [hη])
    nlinarith only [this]
  linarith only [b1, b3, h6, hsE, hcη, hw1, hρ1, hη, hc]

/-- Constant chase of the proper-distance weighted generator Riccati (small12 sec. 9), weight `psi^(-k) exp(-eps |sigma|)`,
`k = 1 - eta`, chi-exponent `2 - k/2`. `x = ||psi_u||`, `y = ||psi e_u||`, `z = sqrt(beta)||psi psi_ux||`, `E = sup sqrt(beta) psi |e_x|`,
`r = beta/|alpha|`, `s = sqrt(2c/3)`. `F` = form + weight-derivative terms, bounded below by the eta-form minus `rho (x^2+y^2)`;
`T`, the interpolation inequality and the Landau bounds as in `anec-small-slice-kernels`. Conclusion: `F + T >= (eta/8)(x^2+y^2)`. -/
theorem pd_coercive :
    ∀ (η x y z E r c s F T ew ew' ρ : ℝ), 0 < η → η ≤ 1 → 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ E → 0 < r → 0 < c →
      c ≤ η / 400 → E ≤ 2 * c → E ^ 2 * r ≤ 49 * c ^ 2 → 0 ≤ s → s ^ 2 = 2 * c / 3 →
      0 ≤ ew → ew ≤ η / 64 → 0 ≤ ew' → ew' ≤ η / 64 → 0 ≤ ρ → ρ ≤ η / 16 →
      z ^ 2 ≤ r / 2 * x * y + (6 * c + 6 * s * E + ew') * x ^ 2 + 2 * E * x * z →
      2 * η * x ^ 2 - 2 * η * x * y + (5 / 4 + η / 2) * y ^ 2 - ρ * (x ^ 2 + y ^ 2) ≤ F →
      -((20 * c + 16 * s * E + ew) * x ^ 2) - 8 * E * x * z ≤ T →
      η / 8 * (x ^ 2 + y ^ 2) ≤ F + T := by
  intro η x y z E r c s F T ew ew' ρ hη hη1 hx hy hz hE hr hc hcη hE2 hEr hs hs2 hw0 hw1 hw0' hw1' hρ0 hρ1 hI hF hT
  have hsE0 : 0 ≤ s * E := mul_nonneg hs hE
  have hK : 0 ≤ 6 * c + 6 * s * E + ew' := by linarith only [hc, hsE0, hw0']
  have hθ : 0 < η / 8 := by linarith only [hη]
  have hz8 := aux_z x y z E r (6 * c + 6 * s * E + ew') (η / 8) hx hy hz hE hr hK hθ hI
  have hA := aux_coef η c s E ew ew' ρ r hη hη1 hc hcη hE hE2 hEr hs hs2 hw1 hw1' hρ1
  have hx2 : 0 ≤ x ^ 2 := sq_nonneg x
  have hy2 : 0 ≤ y ^ 2 := sq_nonneg y
  have hAx := mul_le_mul_of_nonneg_right hA hx2
  have hform : 2 * η * x * y ≤ η * (3 / 2) * x ^ 2 + η * (2 / 3) * y ^ 2 := by
    have := mul_nonneg hη.le (sq_nonneg (3 * x - 2 * y))
    nlinarith only [this]
  have hρy : ρ * y ^ 2 ≤ η / 16 * y ^ 2 := mul_le_mul_of_nonneg_right hρ1 hy2
  have hηy : 0 ≤ η * y ^ 2 := mul_nonneg hη.le hy2
  have hηy1 : η * y ^ 2 ≤ y ^ 2 := by nlinarith only [hη1, hy2]
  have expand : (20 * c + 16 * s * E + ew + (η / 8) * (2 * (6 * c + 6 * s * E + ew') + 4 * E ^ 2)
      + (16 * (E ^ 2 + E ^ 2 * r) / (η / 8)) + ρ) * x ^ 2
      = (20 * c + 16 * s * E + ew) * x ^ 2 + (η / 8) * (2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2)
        + (16 * (E ^ 2 + E ^ 2 * r) / (η / 8)) * x ^ 2 + ρ * x ^ 2 := by ring
  have e4 : (η / 8) * ((x ^ 2 + y ^ 2) / 2) = η / 16 * x ^ 2 + η / 16 * y ^ 2 := by ring
  have e5 : ρ * (x ^ 2 + y ^ 2) = ρ * x ^ 2 + ρ * y ^ 2 := by ring
  have e6 : η / 4 * x ^ 2 = η * x ^ 2 / 4 := by ring
  have e7 : η / 8 * (x ^ 2 + y ^ 2) = η * x ^ 2 / 8 + η * y ^ 2 / 8 := by ring
  have e8 : (5 / 4 + η / 2) * y ^ 2 = 5 / 4 * y ^ 2 + η * y ^ 2 / 2 := by ring
  have e9 : η * (3 / 2) * x ^ 2 = 3 / 2 * (η * x ^ 2) := by ring
  have e10 : η * (2 / 3) * y ^ 2 = 2 / 3 * (η * y ^ 2) := by ring
  have e11 : 2 * η * x ^ 2 = 2 * (η * x ^ 2) := by ring
  have e12 : η / 16 * x ^ 2 = (η * x ^ 2) / 16 := by ring
  have e13 : η / 16 * y ^ 2 = (η * y ^ 2) / 16 := by ring
  linarith only [hF, hT, hz8, hAx, expand, hform, hρy, hηy, hηy1, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, hη, hx2, hy2, mul_nonneg hη.le hx2]

end ProperDistanceCoercive
