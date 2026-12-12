import Mathlib

/-- Quasiglobal static spherical data on [0,S]. v=r', a=v', J=r⁴W', j=J'.
The inverse optical coordinate X and W=N²/r² are only used off center. -/
structure ArealData (S R M : ℝ) (r v a X W J j : ℝ → ℝ) : Prop where
  hS : 0 < S
  hM : 0 < M
  outside : 2 * M < R
  center : r 0 = 0
  fluxCenter : J 0 = 0
  radius : r S = R
  slope : v S = 1
  anchor : X S = 1 / R
  potential : W S = 1 / R ^ 2 - 2 * M / R ^ 3
  dr : ∀ s ∈ Set.Icc 0 S, HasDerivAt r (v s) s
  dv : ∀ s ∈ Set.Icc 0 S, HasDerivAt v (a s) s
  dJ : ∀ s ∈ Set.Icc 0 S, HasDerivAt J (j s) s
  dX : ∀ s ∈ Set.Ioc 0 S, HasDerivAt X (-1 / r s ^ 2) s
  dW : ∀ s ∈ Set.Ioc 0 S, HasDerivAt W (J s / r s ^ 4) s

private lemma rise {D : Set ℝ} (c : Convex ℝ D) {f g : ℝ → ℝ}
    (d : ∀ x ∈ D, HasDerivAt f (g x) x) (sg : ∀ x ∈ interior D, 0 ≤ g x) : MonotoneOn f D :=
  monotoneOn_of_hasDerivWithinAt_nonneg c
    (fun x hx => (d x hx).continuousAt.continuousWithinAt)
    (fun x hx => (d x (interior_subset hx)).hasDerivWithinAt) sg

private lemma fall {D : Set ℝ} (c : Convex ℝ D) {f g : ℝ → ℝ}
    (d : ∀ x ∈ D, HasDerivAt f (g x) x) (sg : ∀ x ∈ interior D, g x ≤ 0) : AntitoneOn f D :=
  antitoneOn_of_hasDerivWithinAt_nonpos c
    (fun x hx => (d x hx).continuousAt.continuousWithinAt)
    (fun x hx => (d x (interior_subset hx)).hasDerivWithinAt) sg

theorem staticArealComparison (S R M : ℝ) (r v a X W J j : ℝ → ℝ)
    (h : ArealData S R M r v a X W J j)
    (radial : ∀ s ∈ Set.Ioo 0 S, a s ≤ 0)
    (angular : ∀ s ∈ Set.Ioo 0 S, -2 ≤ j s)
    (flux : J S = -2 * R + 6 * M) :
    (∀ s ∈ Set.Icc 0 S, 1 ≤ v s ∧ s * v s ≤ r s ∧ 0 ≤ J s + 2 * s) ∧
    AntitoneOn (fun s => X s - (r s * v s)⁻¹) (Set.Ioc 0 S) ∧
    MonotoneOn (fun s => W s - X s ^ 2) (Set.Ioc 0 S) ∧
    (∀ s ∈ Set.Ioc 0 S, 1 ≤ X s * r s * v s ∧
      W s ≤ X s ^ 2 - 2 * M / R ^ 3 ∧
      (s < S → W s < X s ^ 2 - 2 * M / R ^ 3)) := by
  have hR : 0 < R := by linarith [h.outside, h.hM]
  have left : (0 : ℝ) ∈ Set.Icc 0 S := ⟨le_rfl, h.hS.le⟩
  have right : S ∈ Set.Ioc 0 S := ⟨h.hS, le_rfl⟩
  have va : AntitoneOn v (Set.Icc 0 S) := fall (convex_Icc 0 S) h.dv (by rwa [interior_Icc])
  have v1 (s) (hs : s ∈ Set.Icc 0 S) : 1 ≤ v s := by
    rw [← h.slope]; exact va hs ⟨h.hS.le, le_rfl⟩ hs.2
  have rmono : MonotoneOn (fun s => r s - s * v s) (Set.Icc 0 S) := by
    apply rise (convex_Icc 0 S) (g := fun s => v s - (1 * v s + s * a s))
    · exact fun s hs => (h.dr s hs).fun_sub ((hasDerivAt_id' s).fun_mul (h.dv s hs))
    · rw [interior_Icc]; intro s hs
      linarith [mul_nonpos_of_nonneg_of_nonpos hs.1.le (radial s hs)]
  have jmono : MonotoneOn (fun s => J s + 2*s) (Set.Icc 0 S) := by
    apply rise (convex_Icc 0 S) (g := fun s => j s + 2 * 1)
    · exact fun s hs => (h.dJ s hs).fun_add ((hasDerivAt_id' s).const_mul 2)
    · rw [interior_Icc]; intro s hs; linarith [angular s hs]
  have base (s) (hs : s ∈ Set.Icc 0 S) : 1 ≤ v s ∧ s * v s ≤ r s ∧ 0 ≤ J s + 2*s := by
    refine ⟨v1 s hs, ?_, ?_⟩
    · simpa [h.center, sub_nonneg] using rmono left hs hs.1
    · simpa [h.fluxCenter] using jmono left hs hs.1
  have pos (s) (hs : s ∈ Set.Ioc 0 S) : 0 < r s ∧ 0 < v s := by
    obtain ⟨hv, hr, _⟩ := base s (Set.Ioc_subset_Icc_self hs)
    have vp := zero_lt_one.trans_le hv
    exact ⟨(mul_pos hs.1 vp).trans_le hr, vp⟩
  have gm : AntitoneOn (fun s => X s - (r s * v s)⁻¹) (Set.Ioc 0 S) := by
    apply fall (convex_Ioc 0 S) (g := fun s => a s / (r s * v s ^ 2))
    · intro s hs
      have hc := Set.Ioc_subset_Icc_self hs
      obtain ⟨hr, hv⟩ := pos s hs
      have dp := (h.dr s hc).fun_mul (h.dv s hc)
      convert (h.dX s hs).fun_sub (dp.inv (mul_pos hr hv).ne') using 1
      field_simp; ring
    · rw [interior_Ioc]; intro s hs
      obtain ⟨hr, hv⟩ := pos s ⟨hs.1, hs.2.le⟩
      exact div_nonpos_of_nonpos_of_nonneg (radial s hs) (by positivity)
  have xrv (s) (hs : s ∈ Set.Ioc 0 S) : 1 ≤ X s * r s * v s := by
    obtain ⟨hr, hv⟩ := pos s hs
    have z := gm hs right hs.2
    simp only [h.anchor, h.radius, h.slope, mul_one, one_div, sub_self, sub_nonneg] at z
    rw [mul_assoc]
    exact (inv_le_iff_one_le_mul₀ (mul_pos hr hv)).mp z
  let H := fun s => W s - X s ^ 2
  have dh (s) (hs : s ∈ Set.Ioc 0 S) :
      HasDerivAt H ((J s + 2 * X s * r s ^ 2) / r s ^ 4) s := by
    have hr := (pos s hs).1
    convert (h.dW s hs).fun_sub ((h.dX s hs).fun_pow 2) using 1
    norm_num
    field_simp; ring
  have hm : MonotoneOn H (Set.Ioc 0 S) := by
    apply rise (convex_Ioc 0 S) (g := fun s => (J s + 2 * X s * r s ^ 2) / r s ^ 4) dh
    intro s hi
    have hs := interior_subset hi
    obtain ⟨hr, hv⟩ := pos s hs
    obtain ⟨_, hrv, hj⟩ := base s (Set.Ioc_subset_Icc_self hs)
    have hx : s ≤ X s * r s ^ 2 := by
      apply le_of_mul_le_mul_right _ hv
      linarith only [hrv, mul_le_mul_of_nonneg_right (xrv s hs) hr.le]
    exact div_nonneg (by linarith only [hj, hx]) (by positivity)
  refine ⟨base, gm, hm, ?_⟩
  intro s hs
  have edge : H S = -(2 * M / R ^ 3) := by
    dsimp [H]; rw [h.potential, h.anchor]; ring
  have bound := hm hs right hs.2
  rw [edge] at bound
  change W s - X s ^ 2 ≤ _ at bound
  refine ⟨xrv s hs, by linarith only [bound], ?_⟩
  intro lt
  have strict : H s < H S := by
    refine lt_of_le_of_ne (hm hs right hs.2) ?_
    intro eq
    have flat : HasDerivWithinAt H 0 (Set.Icc s S) S := by
      apply (hasDerivAt_const S (H S)).hasDerivWithinAt.congr _ rfl
      intro t ht
      have ht' : t ∈ Set.Ioc 0 S := ⟨hs.1.trans_le ht.1, ht.2⟩
      exact le_antisymm (hm ht' right ht.2) (eq ▸ hm hs ht' ht.1)
    have zz := (uniqueDiffOn_Icc lt S ⟨lt.le, le_rfl⟩).eq_deriv _
      (dh S right).hasDerivWithinAt flat
    rw [h.radius, h.anchor, flux] at zz
    field_simp at zz
    linarith [h.hM]
  rw [edge] at strict
  change W s - X s ^ 2 < _ at strict
  linarith only [strict]
