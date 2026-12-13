import Mathlib

open Set

theorem mono_Ici_aux (g g' : ℝ → ℝ) (a : ℝ)
    (hd : ∀ t, a ≤ t → HasDerivAt g (g' t) t) (hn : ∀ t, a ≤ t → 0 ≤ g' t) :
    MonotoneOn g (Ici a) := by
  apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici a) (f' := g')
  · intro t ht
    exact (hd t ht).continuousAt.continuousWithinAt
  · intro t ht
    rw [interior_Ici] at ht
    exact (hd t (le_of_lt ht)).hasDerivWithinAt
  · intro t ht
    rw [interior_Ici] at ht
    exact hn t (le_of_lt ht)

theorem ray_bound (f f1 f2 : ℝ → ℝ) (G p : ℝ)
    (hp : 2 < p) (hG : 0 ≤ G)
    (hf : ∀ t, HasDerivAt f (f1 t) t) (hf1 : ∀ t, HasDerivAt f1 (f2 t) t)
    (hlow : ∀ t, 0 ≤ t → -G * (1 + t) ^ (-p) ≤ f2 t)
    (hsub : ∀ ε > 0, ∃ T, ∀ t ≥ T, f t ≤ ε * t) :
    ∀ t, 0 ≤ t → f t ≤ f 0 + G / ((p - 1) * (p - 2)) := by
  have hcpos : 0 < (p - 1) * (p - 2) := by nlinarith
  have hp1 : (p - 1) ≠ 0 := by linarith
  have hp2 : (p - 2) ≠ 0 := by linarith
  set φ : ℝ → ℝ := fun t => (1 + t) ^ (2 - p) / ((p - 1) * (p - 2)) with hφdef
  set φ1 : ℝ → ℝ := fun t => -(1 + t) ^ (1 - p) / (p - 1) with hφ1def
  have hlin : ∀ t : ℝ, HasDerivAt (fun t : ℝ => 1 + t) 1 t := by
    intro t
    simpa using (hasDerivAt_id t).const_add 1
  have hφ : ∀ t, 0 ≤ t → HasDerivAt φ (φ1 t) t := by
    intro t ht
    have h2 := (hlin t).rpow_const (p := 2 - p) (Or.inl (by linarith))
    have h3 := h2.div_const ((p - 1) * (p - 2))
    convert h3 using 1
    have e1 : (2 - p - 1) = 1 - p := by ring
    rw [e1, hφ1def, div_eq_div_iff hp1 hcpos.ne']
    ring
  have hφ1 : ∀ t, 0 ≤ t → HasDerivAt φ1 ((1 + t) ^ (-p)) t := by
    intro t ht
    have h2 := (hlin t).rpow_const (p := 1 - p) (Or.inl (by linarith))
    have h3 := (h2.neg).div_const (p - 1)
    convert h3 using 1
    have e1 : (1 - p - 1) = -p := by ring
    rw [e1, eq_div_iff hp1]
    ring
  have hφnn : ∀ t, 0 ≤ t → 0 ≤ φ t := by
    intro t ht
    simp only [hφdef]
    positivity
  have hφ0 : φ 0 = 1 / ((p - 1) * (p - 2)) := by
    simp [hφdef]
  -- F = f + G φ is convex on [0, ∞)
  set F : ℝ → ℝ := fun t => f t + G * φ t with hFdef
  set F1 : ℝ → ℝ := fun t => f1 t + G * φ1 t with hF1def
  have hF : ∀ t, 0 ≤ t → HasDerivAt F (F1 t) t := by
    intro t ht
    exact (hf t).add ((hφ t ht).const_mul G)
  have hF1 : ∀ t, 0 ≤ t → HasDerivAt F1 (f2 t + G * (1 + t) ^ (-p)) t := by
    intro t ht
    exact (hf1 t).add ((hφ1 t ht).const_mul G)
  have hF1mono : MonotoneOn F1 (Ici 0) :=
    mono_Ici_aux F1 _ 0 hF1 (fun t ht => by have := hlow t ht; linarith)
  -- F1 ≤ 0 on [0, ∞)
  have hF1nonpos : ∀ t, 0 ≤ t → F1 t ≤ 0 := by
    intro t0 ht0
    by_contra hpos
    push Not at hpos
    set δ := F1 t0 with hδ
    -- F - δ id is monotone on [t0, ∞)
    have hmono : MonotoneOn (fun t => F t - δ * t) (Ici t0) := by
      apply mono_Ici_aux _ (fun t => F1 t - δ) t0
      · intro t ht
        exact (hF t (le_trans ht0 ht)).sub ((hasDerivAt_id t).const_mul δ |>.congr_deriv (by simp))
      · intro t ht
        have := hF1mono (show t0 ∈ Ici (0:ℝ) from ht0) (show t ∈ Ici (0:ℝ) from le_trans ht0 ht) ht
        linarith
    obtain ⟨T, hT⟩ := hsub (δ / 2) (by linarith)
    set K := δ * t0 + G * φ 0 - F t0 with hK
    set t := max T t0 + 2 * |K| / δ + 1 with ht
    have hδpos : 0 < δ := hpos
    have htT : T ≤ t := by
      have : 0 ≤ 2 * |K| / δ := by positivity
      have := le_max_left T t0
      linarith
    have htt0 : t0 ≤ t := by
      have : 0 ≤ 2 * |K| / δ := by positivity
      have := le_max_right T t0
      linarith
    have h1 := hmono (show t0 ∈ Ici t0 from le_refl t0) (show t ∈ Ici t0 from htt0) htt0
    simp only at h1
    have h2 := hT t htT
    have h3 : φ t ≤ φ 0 := by
      rw [hφ0]
      simp only [hφdef]
      apply div_le_div_of_nonneg_right _ hcpos.le
      have hb : (1:ℝ) ≤ 1 + t := by linarith
      exact Real.rpow_le_one_of_one_le_of_nonpos hb (by linarith : 2 - p ≤ 0)
    have hFt : F t = f t + G * φ t := rfl
    have hGφ : G * φ t ≤ G * φ 0 := mul_le_mul_of_nonneg_left h3 hG
    -- f t ≥ F t0 + δ (t - t0) - G φ 0, and f t ≤ δ t / 2
    have key : δ * t / 2 ≤ K := by
      simp only [hK]
      nlinarith
    have hKa : K ≤ |K| := le_abs_self K
    have : δ * (2 * |K| / δ) = 2 * |K| := by field_simp
    have hmax : 0 ≤ max T t0 := le_trans ht0 (le_max_right T t0)
    nlinarith
  -- F antitone on [0, ∞)
  have hFanti : AntitoneOn F (Ici 0) := by
    have hm : MonotoneOn (fun t => -F t) (Ici 0) :=
      mono_Ici_aux _ (fun t => -F1 t) 0 (fun t ht => (hF t ht).neg)
        (fun t ht => by have := hF1nonpos t ht; linarith)
    intro a ha b hb hab
    have := hm ha hb hab
    simp only at this
    linarith
  intro t ht
  have h1 := hFanti (Set.mem_Ici.mpr (le_refl (0:ℝ))) (show t ∈ Ici (0:ℝ) from ht) ht
  simp only [hFdef] at h1
  have h2 := hφnn t ht
  have h3 : G * φ 0 = G / ((p - 1) * (p - 2)) := by rw [hφ0]; ring
  nlinarith
