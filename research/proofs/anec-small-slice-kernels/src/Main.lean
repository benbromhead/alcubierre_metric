import Mathlib

open Set

namespace SliceRiccati

theorem landau_part :
    (∀ (A B P h x0 : ℝ) (G G1 e ψ : ℝ → ℝ), 0 < A → 0 < B → 0 < h → B * h ^ 2 = 4 * A * P ^ 2 →
      (∀ x ∈ Icc (x0 - h) x0, HasDerivAt e (G x / ψ x ^ 2) x) →
      (∀ x ∈ Icc (x0 - h) x0, HasDerivAt G (G1 x) x) →
      (∀ x ∈ Icc (x0 - h) x0, G1 x ≤ B) →
      (∀ x ∈ Icc (x0 - h) x0, 0 < ψ x ∧ ψ x ≤ P) →
      (∀ x ∈ Icc (x0 - h) x0, |e x| ≤ A) →
      G x0 ≤ B * h) ∧
    (∀ (A B P h x0 : ℝ) (G G1 e ψ : ℝ → ℝ), 0 < A → 0 < B → 0 < h → B * h ^ 2 = 4 * A * P ^ 2 →
      (∀ x ∈ Icc x0 (x0 + h), HasDerivAt e (G x / ψ x ^ 2) x) →
      (∀ x ∈ Icc x0 (x0 + h), HasDerivAt G (G1 x) x) →
      (∀ x ∈ Icc x0 (x0 + h), G1 x ≤ B) →
      (∀ x ∈ Icc x0 (x0 + h), 0 < ψ x ∧ ψ x ≤ P) →
      (∀ x ∈ Icc x0 (x0 + h), |e x| ≤ A) →
      -(B * h) ≤ G x0) := by
  constructor
  · intro A B P h x0 G G1 e ψ hA hB hh hBh he hG hG1 hψ hea
    by_contra hcon
    push_neg at hcon
    have hP : 0 < P := by
      have := hψ x0 ⟨by linarith, le_refl _⟩; linarith [this.1, this.2]
    -- G x - B x is antitone on the interval
    have hanti : AntitoneOn (fun x => G x - B * x) (Icc (x0 - h) x0) := by
      apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _)
        (fun x hx => ((hG x hx).sub ((hasDerivAt_id x).const_mul B)).continuousAt.continuousWithinAt)
        (fun x hx => ((hG x (interior_subset hx)).sub ((hasDerivAt_id x).const_mul B)).hasDerivWithinAt)
      intro x hx
      have := hG1 x (interior_subset hx)
      simp only [mul_one]; linarith
    have hGlow : ∀ x ∈ Icc (x0 - h) x0, G x0 - B * (x0 - x) ≤ G x := by
      intro x hx
      have := hanti hx ⟨by linarith, le_refl _⟩ hx.2
      simp only at this; linarith
    -- e - Q is monotone, Q' = (G x0 + B (x - x0)) / P^2
    set Q : ℝ → ℝ := fun x => (G x0 * (x - x0) + B * (x - x0) ^ 2 / 2) / P ^ 2 with hQ
    have hQd : ∀ x, HasDerivAt Q ((G x0 + B * (x - x0)) / P ^ 2) x := by
      intro x
      have h1 : HasDerivAt (fun x => x - x0) 1 x := (hasDerivAt_id x).sub_const x0
      have h2 := ((h1.const_mul (G x0)).add ((h1.pow 2).const_mul B |>.div_const 2)).div_const (P ^ 2)
      convert h2 using 1
      push_cast; ring
    have hmono : MonotoneOn (fun x => e x - Q x) (Icc (x0 - h) x0) := by
      apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
        (fun x hx => ((he x hx).sub (hQd x)).continuousAt.continuousWithinAt)
        (fun x hx => ((he x (interior_subset hx)).sub (hQd x)).hasDerivWithinAt)
      intro x hx
      have hx' := interior_subset hx
      have hpos := (hψ x hx').1
      have hle := (hψ x hx').2
      have hGx := hGlow x hx'
      have hnum : 0 ≤ G x0 + B * (x - x0) := by nlinarith [hx'.1]
      have hGnn : 0 ≤ G x := by linarith
      have hsq : ψ x ^ 2 ≤ P ^ 2 := by nlinarith
      have hdiv : G x / P ^ 2 ≤ G x / ψ x ^ 2 := div_le_div_of_nonneg_left hGnn (by positivity) hsq
      have hdiv2 : (G x0 + B * (x - x0)) / P ^ 2 ≤ G x / P ^ 2 := by
        apply div_le_div_of_nonneg_right _ (by positivity); linarith
      linarith
    have hm := hmono ⟨le_refl _, by linarith⟩ ⟨by linarith, le_refl _⟩ (by linarith)
    simp only [hQ] at hm
    have e1 := (abs_le.mp (hea (x0 - h) ⟨le_refl _, by linarith⟩)).1
    have e2 := (abs_le.mp (hea x0 ⟨by linarith, le_refl _⟩)).2
    have hkey : (G x0 * h - B * h ^ 2 / 2) / P ^ 2 ≤ 2 * A := by
      have : e (x0 - h) - (G x0 * (x0 - h - x0) + B * (x0 - h - x0) ^ 2 / 2) / P ^ 2 ≤
          e x0 - (G x0 * (x0 - x0) + B * (x0 - x0) ^ 2 / 2) / P ^ 2 := hm
      have hz : (G x0 * (x0 - x0) + B * (x0 - x0) ^ 2 / 2) / P ^ 2 = 0 := by simp
      have hw : (G x0 * (x0 - h - x0) + B * (x0 - h - x0) ^ 2 / 2) / P ^ 2 =
          -((G x0 * h - B * h ^ 2 / 2) / P ^ 2) := by ring
      rw [hz, hw] at this; linarith
    rw [div_le_iff₀ (by positivity)] at hkey
    nlinarith [mul_lt_mul_of_pos_right hcon hh]
  · intro A B P h x0 G G1 e ψ hA hB hh hBh he hG hG1 hψ hea
    by_contra hcon
    push_neg at hcon
    have hP : 0 < P := by
      have := hψ x0 ⟨le_refl _, by linarith⟩; linarith [this.1, this.2]
    have hanti : AntitoneOn (fun x => G x - B * x) (Icc x0 (x0 + h)) := by
      apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _)
        (fun x hx => ((hG x hx).sub ((hasDerivAt_id x).const_mul B)).continuousAt.continuousWithinAt)
        (fun x hx => ((hG x (interior_subset hx)).sub ((hasDerivAt_id x).const_mul B)).hasDerivWithinAt)
      intro x hx
      have := hG1 x (interior_subset hx)
      simp only [mul_one]; linarith
    have hGup : ∀ x ∈ Icc x0 (x0 + h), G x ≤ G x0 + B * (x - x0) := by
      intro x hx
      have := hanti ⟨le_refl _, by linarith⟩ hx hx.1
      simp only at this; linarith
    set Q : ℝ → ℝ := fun x => (G x0 * (x - x0) + B * (x - x0) ^ 2 / 2) / P ^ 2 with hQ
    have hQd : ∀ x, HasDerivAt Q ((G x0 + B * (x - x0)) / P ^ 2) x := by
      intro x
      have h1 : HasDerivAt (fun x => x - x0) 1 x := (hasDerivAt_id x).sub_const x0
      have h2 := ((h1.const_mul (G x0)).add ((h1.pow 2).const_mul B |>.div_const 2)).div_const (P ^ 2)
      convert h2 using 1
      push_cast; ring
    have hanti2 : AntitoneOn (fun x => e x - Q x) (Icc x0 (x0 + h)) := by
      apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _)
        (fun x hx => ((he x hx).sub (hQd x)).continuousAt.continuousWithinAt)
        (fun x hx => ((he x (interior_subset hx)).sub (hQd x)).hasDerivWithinAt)
      intro x hx
      have hx' := interior_subset hx
      have hpos := (hψ x hx').1
      have hle := (hψ x hx').2
      have hGx := hGup x hx'
      have hnum : G x0 + B * (x - x0) ≤ 0 := by nlinarith [hx'.2]
      have hGnp : G x ≤ 0 := by linarith
      have hsq : ψ x ^ 2 ≤ P ^ 2 := by nlinarith
      have hdiv : G x / ψ x ^ 2 ≤ G x / P ^ 2 := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_le_mul_of_nonpos_left hsq hGnp]
      have hdiv2 : G x / P ^ 2 ≤ (G x0 + B * (x - x0)) / P ^ 2 := by
        apply div_le_div_of_nonneg_right hGx (by positivity)
      linarith
    have hm := hanti2 ⟨le_refl _, by linarith⟩ ⟨by linarith, le_refl _⟩ (by linarith)
    simp only [hQ] at hm
    have e1 := (abs_le.mp (hea x0 ⟨le_refl _, by linarith⟩)).1
    have e2 := (abs_le.mp (hea (x0 + h) ⟨by linarith, le_refl _⟩)).2
    have hkey : -(2 * A) ≤ (G x0 * h + B * h ^ 2 / 2) / P ^ 2 := by
      have : e (x0 + h) - (G x0 * (x0 + h - x0) + B * (x0 + h - x0) ^ 2 / 2) / P ^ 2 ≤
          e x0 - (G x0 * (x0 - x0) + B * (x0 - x0) ^ 2 / 2) / P ^ 2 := hm
      have hz : (G x0 * (x0 - x0) + B * (x0 - x0) ^ 2 / 2) / P ^ 2 = 0 := by simp
      have hw : (G x0 * (x0 + h - x0) + B * (x0 + h - x0) ^ 2 / 2) / P ^ 2 =
          (G x0 * h + B * h ^ 2 / 2) / P ^ 2 := by ring
      rw [hz, hw] at this
      have e3 := (abs_le.mp (hea (x0 + h) ⟨by linarith, le_refl _⟩)).1
      have e4 := (abs_le.mp (hea x0 ⟨le_refl _, by linarith⟩)).2
      linarith
    rw [le_div_iff₀ (by positivity)] at hkey
    nlinarith [mul_lt_mul_of_pos_right hcon hh]

theorem coercive_part :
    ∀ (x y z E r c s F T ew ew' : ℝ), 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ E → 0 < r → 0 < c → c ≤ 1 / 200 →
      E ≤ 2 * c → E ^ 2 * r ≤ 49 * c ^ 2 → 0 ≤ s → s ^ 2 = 2 * c / 3 →
      0 ≤ ew → ew ≤ 1 / 40 → 0 ≤ ew' → ew' ≤ 1 / 40 →
      z ^ 2 ≤ r / 2 * x * y + (6 * c + 6 * s * E + ew') * x ^ 2 + 2 * E * x * z →
      (1 - 12 * c) * (x ^ 2 + y ^ 2) ≤ F →
      -((20 * c + 16 * s * E + ew) * x ^ 2) - 8 * E * x * z ≤ T →
      (x ^ 2 + y ^ 2) / 4 ≤ F + T := by
  intro x y z E r c s F T ew ew' hx hy hz hE hr hc hc1 hE2 hEr hs hs2 hw0 hw1 hw0' hw1' hI hF hT
  have hs1 : s ≤ 1 / 10 := by nlinarith
  have h1 : 2 * E * x * z ≤ z ^ 2 / 2 + 2 * E ^ 2 * x ^ 2 := by nlinarith [sq_nonneg (z - 2 * E * x)]
  have hxy : x * y ≤ (x ^ 2 + y ^ 2) / 2 := by nlinarith [sq_nonneg (x - y)]
  have h2 : z ^ 2 ≤ r * x * y + 2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2 := by
    have : r / 2 * x * y = (r * x * y) / 2 := by ring
    linarith
  set μ : ℝ := 1 / (8 * (1 + r)) with hμ
  have hμpos : 0 < μ := by rw [hμ]; positivity
  have hμr : μ * r ≤ 1 / 8 := by
    rw [hμ, div_mul_eq_mul_div, one_mul, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hμ1 : μ ≤ 1 / 8 := by
    rw [hμ, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hmuinv : μ * (8 * (1 + r)) = 1 := by rw [hμ]; field_simp
  have h3 : 8 * E * x * z ≤ μ * z ^ 2 + 16 * E ^ 2 * x ^ 2 * (8 * (1 + r)) := by
    have hsq := sq_nonneg (μ * z - 4 * E * x)
    have hR : 0 < 8 * (1 + r) := by positivity
    have key : μ * (8 * E * x * z) ≤ μ * (μ * z ^ 2 + 16 * E ^ 2 * x ^ 2 * (8 * (1 + r))) := by
      have e1 : μ * (μ * z ^ 2 + 16 * E ^ 2 * x ^ 2 * (8 * (1 + r))) =
          μ ^ 2 * z ^ 2 + 16 * E ^ 2 * x ^ 2 * (μ * (8 * (1 + r))) := by ring
      rw [e1, hmuinv]; nlinarith
    exact le_of_mul_le_mul_left key hμpos
  have hK : 0 ≤ 2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2 := by positivity
  have h4 : μ * z ^ 2 ≤ (x ^ 2 + y ^ 2) / 16 + (2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2) / 8 := by
    have m1 := mul_le_mul_of_nonneg_left h2 hμpos.le
    have a1 : μ * (r * x * y) ≤ (x ^ 2 + y ^ 2) / 16 := by
      have hxy0 : 0 ≤ x * y := mul_nonneg hx hy
      have : μ * (r * x * y) = (μ * r) * (x * y) := by ring
      rw [this]
      calc (μ * r) * (x * y) ≤ (1 / 8) * (x * y) := mul_le_mul_of_nonneg_right hμr hxy0
        _ ≤ (x ^ 2 + y ^ 2) / 16 := by linarith
    have a2 : μ * (2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2) ≤
        (2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2) / 8 := by
      have := mul_le_mul_of_nonneg_right hμ1 hK; linarith
    have : μ * (r * x * y + 2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2) =
        μ * (r * x * y) + μ * (2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2) := by ring
    linarith
  have hE4 : E ^ 2 ≤ 4 * c ^ 2 := by nlinarith
  have h5 : 16 * E ^ 2 * x ^ 2 * (8 * (1 + r)) ≤ 6784 * c ^ 2 * x ^ 2 := by
    have : 16 * E ^ 2 * x ^ 2 * (8 * (1 + r)) = 128 * x ^ 2 * (E ^ 2 + E ^ 2 * r) := by ring
    rw [this]
    have hx2 : 0 ≤ 128 * x ^ 2 := by positivity
    have := mul_le_mul_of_nonneg_left (show E ^ 2 + E ^ 2 * r ≤ 53 * c ^ 2 by linarith) hx2
    linarith
  have hsE : s * E ≤ c / 5 := by
    have := mul_le_mul hs1 hE2 hE (by norm_num : (0:ℝ) ≤ 1 / 10); linarith only [this]
  have hc2 : c ^ 2 ≤ c / 200 := by
    calc c ^ 2 = c * c := by ring
      _ ≤ c * (1 / 200) := mul_le_mul_of_nonneg_left hc1 hc.le
      _ = c / 200 := by ring
  have hE2' : E ^ 2 ≤ c / 50 := by linarith only [hE4, hc2]
  have x2 : 0 ≤ x ^ 2 := sq_nonneg x
  have y2 : 0 ≤ y ^ 2 := sq_nonneg y
  have k1 : c * x ^ 2 ≤ x ^ 2 / 200 := by
    have := mul_le_mul_of_nonneg_right hc1 x2; linarith only [this]
  have k1y : c * y ^ 2 ≤ y ^ 2 / 200 := by
    have := mul_le_mul_of_nonneg_right hc1 y2; linarith only [this]
  have k2 : s * E * x ^ 2 ≤ x ^ 2 / 1000 := by
    have := mul_le_mul_of_nonneg_right (show s * E ≤ 1 / 1000 by linarith only [hsE, hc1]) x2; linarith only [this]
  have k3 : ew * x ^ 2 ≤ x ^ 2 / 40 := by
    have := mul_le_mul_of_nonneg_right hw1 x2; linarith only [this]
  have k3' : ew' * x ^ 2 ≤ x ^ 2 / 40 := by
    have := mul_le_mul_of_nonneg_right hw1' x2; linarith only [this]
  have k4 : E ^ 2 * x ^ 2 ≤ x ^ 2 / 10000 := by
    have := mul_le_mul_of_nonneg_right (show E ^ 2 ≤ 1 / 10000 by linarith only [hE2', hc1]) x2; linarith only [this]
  have k5 : c ^ 2 * x ^ 2 ≤ x ^ 2 / 40000 := by
    have := mul_le_mul_of_nonneg_right (show c ^ 2 ≤ 1 / 40000 by linarith only [hc2, hc1]) x2; linarith only [this]
  have hFT : (1 - 12 * c) * (x ^ 2 + y ^ 2) - ((20 * c + 16 * s * E + ew) * x ^ 2) - 8 * E * x * z ≤ F + T := by
    linarith only [hF, hT]
  have e1 : (1 - 12 * c) * (x ^ 2 + y ^ 2) = x ^ 2 + y ^ 2 - 12 * (c * x ^ 2) - 12 * (c * y ^ 2) := by ring
  have e2 : (20 * c + 16 * s * E + ew) * x ^ 2 = 20 * (c * x ^ 2) + 16 * (s * E * x ^ 2) + ew * x ^ 2 := by ring
  have e3 : (2 * (6 * c + 6 * s * E + ew') * x ^ 2 + 4 * E ^ 2 * x ^ 2) / 8 =
      (12 * (c * x ^ 2) + 12 * (s * E * x ^ 2) + 2 * (ew' * x ^ 2) + 4 * (E ^ 2 * x ^ 2)) / 8 := by ring
  have e4 : 6784 * c ^ 2 * x ^ 2 = 6784 * (c ^ 2 * x ^ 2) := by ring
  rw [e1, e2] at hFT
  rw [e3] at h4
  rw [e4] at h5
  linarith only [hFT, h3, h4, h5, k1, k1y, k2, k3, k3', k4, k5, x2, y2]

/-- Kernels of the x-integrated generator Riccati for beta > 0 (small12 sec. 5).
(1)-(2) one-sided Landau bound: `G = psi^2 e_x` with `G' <= B` (slice NEC in divergence form), `e' = G/psi^2`,
`0 < psi <= P`, `|e| <= A`, room `h` with `B h^2 = 4 A P^2` on the left gives `G x0 <= B h`, on the right `-B h <= G x0`.
(3) constant chase: interpolation inequality + form bound + remainder bound give `F + T >= (x^2 + y^2)/4`. -/
theorem slice_kernels :
    (∀ (A B P h x0 : ℝ) (G G1 e ψ : ℝ → ℝ), 0 < A → 0 < B → 0 < h → B * h ^ 2 = 4 * A * P ^ 2 →
      (∀ x ∈ Icc (x0 - h) x0, HasDerivAt e (G x / ψ x ^ 2) x) →
      (∀ x ∈ Icc (x0 - h) x0, HasDerivAt G (G1 x) x) →
      (∀ x ∈ Icc (x0 - h) x0, G1 x ≤ B) →
      (∀ x ∈ Icc (x0 - h) x0, 0 < ψ x ∧ ψ x ≤ P) →
      (∀ x ∈ Icc (x0 - h) x0, |e x| ≤ A) →
      G x0 ≤ B * h) ∧
    (∀ (A B P h x0 : ℝ) (G G1 e ψ : ℝ → ℝ), 0 < A → 0 < B → 0 < h → B * h ^ 2 = 4 * A * P ^ 2 →
      (∀ x ∈ Icc x0 (x0 + h), HasDerivAt e (G x / ψ x ^ 2) x) →
      (∀ x ∈ Icc x0 (x0 + h), HasDerivAt G (G1 x) x) →
      (∀ x ∈ Icc x0 (x0 + h), G1 x ≤ B) →
      (∀ x ∈ Icc x0 (x0 + h), 0 < ψ x ∧ ψ x ≤ P) →
      (∀ x ∈ Icc x0 (x0 + h), |e x| ≤ A) →
      -(B * h) ≤ G x0) ∧
    (∀ (x y z E r c s F T ew ew' : ℝ), 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ E → 0 < r → 0 < c → c ≤ 1 / 200 →
      E ≤ 2 * c → E ^ 2 * r ≤ 49 * c ^ 2 → 0 ≤ s → s ^ 2 = 2 * c / 3 →
      0 ≤ ew → ew ≤ 1 / 40 → 0 ≤ ew' → ew' ≤ 1 / 40 →
      z ^ 2 ≤ r / 2 * x * y + (6 * c + 6 * s * E + ew') * x ^ 2 + 2 * E * x * z →
      (1 - 12 * c) * (x ^ 2 + y ^ 2) ≤ F →
      -((20 * c + 16 * s * E + ew) * x ^ 2) - 8 * E * x * z ≤ T →
      (x ^ 2 + y ^ 2) / 4 ≤ F + T) := by
  exact ⟨landau_part.1, landau_part.2, coercive_part⟩

end SliceRiccati
