import Mathlib

open Filter Topology

private theorem implicitJet28
    {X Y Z : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] [CompleteSpace Z]
    {P : X × Y → Z} {D : X × Y →L[ℝ] Z} {u x : X} {w y : Y}
    (hd : HasStrictFDerivAt P D (u, w))
    (hi : (D.comp (ContinuousLinearMap.inr ℝ X Y)).IsInvertible) (hv : D (x, y) = 0) :
    ∃ (f : X → Y) (d : X →L[ℝ] Y), f u = w ∧ HasFDerivAt f d u ∧ d x = y ∧
      (∀ᶠ t in 𝓝 u, ContinuousAt f t ∧ P (t, f t) = P (u, w)) ∧
      (∀ᶠ p in 𝓝 (u, w), P p = P (u, w) ↔ f p.1 = p.2) := by
  have hu := hd.eventually_apply_eq_iff_implicitFunctionOfProdDomain hi
  have hf := hd.hasStrictFDerivAt_implicitFunctionOfProdDomain hi
  refine ⟨_, _, hu.self_of_nhds.mp rfl, hf.hasFDerivAt, ?_, ?_, hu⟩
  · change -((D.comp (ContinuousLinearMap.inr ℝ X Y)).inverse (D (x, 0))) = y
    rw [neg_eq_iff_eq_neg, hi.inverse_apply_eq]
    change D (x, 0) = D (0, -y)
    rw [← sub_eq_zero, ← map_sub, show ((x, 0) : X × Y) - (0, -y) = (x, y) by simp, hv]
  · obtain ⟨K, s, hs, hl⟩ := hf.exists_lipschitzOnWith
    have hs' : ∀ᶠ t in 𝓝 u, s ∈ 𝓝 t := eventually_eventually_nhds.mpr hs
    filter_upwards [hs', hd.eventually_apply_implicitFunctionOfProdDomain hi] with t ht hp
    exact ⟨hl.continuousOn.continuousAt ht, hp⟩

private theorem shorter28 {f : ℝ → ℝ} {R a : ℝ} (h : HasDerivAt f a 0)
    (h0 : f 0 = R) (hr : 0 < R) (ha : a < 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < f t ∧ f t < R := by
  have hp := h.continuousAt.eventually (eventually_gt_nhds (h0.symm ▸ hr : 0 < f 0))
  have hm := (h.tendsto_slope.mono_left (nhdsGT_le_nhdsNE 0)).eventually (eventually_lt_nhds ha)
  filter_upwards [hp.filter_mono nhdsWithin_le_nhds, hm, self_mem_nhdsWithin] with t ht hs hpos
  rw [slope_def_field, sub_zero, h0, div_lt_iff₀ (show 0 < t from hpos), zero_mul, sub_neg] at hs
  exact ⟨ht, hs⟩

/-- An implicit field equation and an implicit fixed-areal-radius endpoint.
Only derivatives of ambient maps are supplied, not derivatives along a branch. -/
theorem compactClockLift28
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (Φ : ℝ × E → F) (D : ℝ × E →L[ℝ] F) (v : E)
    (h0 : Φ (0, 0) = 0) (hd : HasStrictFDerivAt Φ D (0, 0))
    (hi : (D.comp (ContinuousLinearMap.inr ℝ ℝ E)).IsInvertible) (hv : D (1, v) = 0)
    (R I U V : ℝ) (hr : 0 < R)
    (A J N : E × ℝ → ℝ) (DA DJ DN : E × ℝ →L[ℝ] ℝ)
    (ha0 : A (0, R) = R) (ha : HasStrictFDerivAt A DA (0, R))
    (hav : DA (v, 0) = R * V) (hal : DA (0, 1) = 1)
    (hj0 : J (0, R) = R) (hj : HasFDerivAt J DJ (0, R))
    (hjv : DJ (v, 0) = I) (hjl : DJ (0, 1) = 1)
    (hn0 : N (0, R) = 1) (hn : HasFDerivAt N DN (0, R))
    (hnv : DN (v, 0) = -U) (hnl : DN (0, 1) = 0)
    (hinf : I - R * V < 0) (hrec : I - R * (U + V) < 0) :
    ∃ (γ : ℝ → E) (l : ℝ → ℝ), γ 0 = 0 ∧ l 0 = R ∧
      HasDerivAt γ v 0 ∧ HasDerivAt l (-(R * V)) 0 ∧
      (∀ᶠ t in 𝓝 (0 : ℝ), ContinuousAt γ t ∧ ContinuousAt l t ∧
        Φ (t, γ t) = 0 ∧ A (γ t, l t) = R ∧ 0 < l t) ∧
      (∀ᶠ p in 𝓝 ((0, 0) : ℝ × E), Φ p = 0 ↔ γ p.1 = p.2) ∧
      HasDerivAt (fun t => J (γ t, l t)) (I - R * V) 0 ∧
      HasDerivAt (fun t => N (γ t, l t) * J (γ t, l t)) (I - R * (U + V)) 0 ∧
      (∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < J (γ t, l t) ∧ J (γ t, l t) < R ∧
        0 < N (γ t, l t) * J (γ t, l t) ∧ N (γ t, l t) * J (γ t, l t) < R) := by
  obtain ⟨γ, d, hγ, hγd, hdv, he, hu⟩ := implicitJet28 hd hi hv
  have hγv : HasDerivAt γ v 0 := hdv ▸ hγd.hasDerivAt
  have hlin (L : E × ℝ →L[ℝ] ℝ) (s : ℝ) : L (v, s) = L (v, 0) + s * L (0, 1) := by
    rw [show (v, s) = (v, (0 : ℝ)) + s • ((0, 1) : E × ℝ) by simp, map_add, map_smul, smul_eq_mul]
  have hai : (DA.comp (ContinuousLinearMap.inr ℝ E ℝ)).IsInvertible := by
    refine ⟨ContinuousLinearEquiv.refl ℝ ℝ, ?_⟩
    ext
    exact hal.symm
  have hdir : DA (v, -(R * V)) = 0 := by rw [hlin, hav, hal, mul_one, add_neg_cancel]
  obtain ⟨L, dL, hL, hLd, hLv, hLe, _⟩ := implicitJet28 ha hai hdir
  have hl : HasDerivAt (L ∘ γ) (-(R * V)) 0 := by
    rw [← hLv]
    exact hLd.comp_hasDerivAt_of_eq 0 hγv hγ.symm
  have hl0 : (L ∘ γ) 0 = R := by simp [hγ, hL]
  let p := fun t => (γ t, (L ∘ γ) t)
  have hp : (0, R) = p 0 := by simp only [p, hγ, hl0]
  have hJ : HasDerivAt (J ∘ p) (I - R * V) 0 := by
    have q := hj.comp_hasDerivAt_of_eq 0 (hγv.prodMk hl) hp
    rwa [hlin, hjv, hjl, mul_one, ← sub_eq_add_neg] at q
  have hN : HasDerivAt (N ∘ p) (-U) 0 := by
    have q := hn.comp_hasDerivAt_of_eq 0 (hγv.prodMk hl) hp
    rwa [hlin, hnv, hnl, mul_zero, add_zero] at q
  have hJ0 : (J ∘ p) 0 = R := by rw [Function.comp_apply, ← hp, hj0]
  have hN0 : (N ∘ p) 0 = 1 := by rw [Function.comp_apply, ← hp, hn0]
  have hNJ : HasDerivAt ((N ∘ p) * (J ∘ p)) (I - R * (U + V)) 0 := by
    have q := hN.mul hJ
    rwa [hN0, hJ0, show -U * R + 1 * (I - R * V) = I - R * (U + V) by ring] at q
  refine ⟨γ, L ∘ γ, hγ, hl0, hγv, hl, ?_, ?_, hJ, hNJ, ?_⟩
  · have ht : Tendsto γ (𝓝 0) (𝓝 0) := by simpa [hγ] using hγv.continuousAt.tendsto
    have hpos := hl.continuousAt.eventually (eventually_gt_nhds (hl0.symm ▸ hr : 0 < (L ∘ γ) 0))
    filter_upwards [he, ht.eventually hLe, hpos] with t h1 h2 h3
    exact ⟨h1.1, h2.1.comp h1.1, h1.2.trans h0, h2.2.trans ha0, h3⟩
  · rwa [h0] at hu
  · have hNJ0 : ((N ∘ p) * (J ∘ p)) 0 = R := by rw [Pi.mul_apply, hN0, hJ0, one_mul]
    filter_upwards [shorter28 hJ hJ0 hr hinf, shorter28 hNJ hNJ0 hr hrec] with t h1 h2
    exact ⟨h1.1, h1.2, h2⟩
