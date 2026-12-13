import Mathlib

open MeasureTheory FourierTransform Set

abbrev NullSpace28 := EuclideanSpace ℝ (Fin 3)
noncomputable abbrev NullField28 := Lp ℂ 2 (volume : Measure NullSpace28)

def traceSymbol28 (h s : ℝ) : ℝ := 1 - h * s
noncomputable def spinSymbol28 (b a s : ℝ) : ℝ := 1 + b * s * (Real.log s - a)

private theorem traceRoots28 (h : ℝ) : {s : ℝ | 0 ≤ s ∧ traceSymbol28 h s = 0}.Finite := by
  refine (Set.finite_singleton (1 / h)).subset ?_
  rintro s ⟨_, hs⟩
  unfold traceSymbol28 at hs
  have hn : h ≠ 0 := by intro he; simp [he] at hs
  exact (eq_div_iff hn).mpr (by linarith)

private theorem spinRoots28 (b a : ℝ) : {s : ℝ | 0 ≤ s ∧ spinSymbol28 b a s = 0}.Finite := by
  by_cases hb : b = 0
  · simp [spinSymbol28, hb]
  let f : ℝ → ℝ := fun s => s * Real.log s - a * s
  have hc : StrictConvexOn ℝ (Ici 0) f :=
    Real.strictConvexOn_mul_log.sub_concaveOn ((LinearMap.mul ℝ ℝ a).concaveOn (convex_Ici 0))
  let S := {s : ℝ | 0 ≤ s ∧ spinSymbol28 b a s = 0}
  have level (x : S) : f x = -1 / b := by
    have hx := x.property.2
    unfold spinSymbol28 at hx
    apply (eq_div_iff hb).mpr
    dsimp [f]
    linarith
  -- A strict convex level cannot contain three ordered points, even at tangency.
  have triple (x y z : S) (hxy : x < y) (hyz : y < z) : False := by
    have hxz : (x : ℝ) < z := lt_trans hxy hyz
    have hy : (y : ℝ) ∈ openSegment ℝ (x : ℝ) (z : ℝ) := by
      rw [openSegment_eq_Ioo hxz]
      exact ⟨hxy, hyz⟩
    have hlt := hc.lt_on_openSegment x.property.1 z.property.1 hxz.ne hy
    rw [level x, level y, level z, max_self] at hlt
    exact (lt_irrefl _) hlt
  by_contra hi
  let : Infinite S := Set.Infinite.to_subtype hi
  obtain ⟨u, hu | hu⟩ := Infinite.exists_strictMono_or_strictAnti S
  · exact triple (u 0) (u 1) (u 2) (hu (by decide)) (hu (by decide))
  · exact triple (u 2) (u 1) (u 0) (hu (by decide)) (hu (by decide))

private theorem avoidRoots28 (F : ℝ → ℝ) (h : {s : ℝ | 0 ≤ s ∧ F s = 0}.Finite) :
    ∀ᵐ k : NullSpace28, (F (‖k‖ ^ 2) : ℂ) ≠ 0 := by
  let S := {s : ℝ | 0 ≤ s ∧ F s = 0}
  let : Countable S := h.countable.to_subtype
  have ha : ∀ᵐ k : NullSpace28, ∀ s : S, k ∉ Metric.sphere (0 : NullSpace28) (Real.sqrt s) := by
    refine ae_all_iff.mpr fun s => ae_iff.mpr ?_
    simp only [not_not, Set.ofPred_mem_eq]
    exact Measure.addHaar_sphere volume _ _
  filter_upwards [ha] with k hk
  apply Complex.ofReal_ne_zero.mpr
  intro hz
  apply hk ⟨‖k‖ ^ 2, sq_nonneg _, hz⟩
  change dist k 0 = Real.sqrt (‖k‖ ^ 2)
  rw [dist_zero_right, Real.sqrt_sq (norm_nonneg _)]

private theorem byFourier28 (Y : NullField28) (hy : ∀ᵐ k : NullSpace28, (𝓕 Y) k = 0) :
    Y = 0 := by
  apply (Lp.fourierTransformₗᵢ NullSpace28 ℂ).injective
  change 𝓕 Y = 𝓕 (0 : NullField28)
  rw [FourierTransform.fourier_zero]
  apply Lp.ext
  filter_upwards [hy, Lp.coeFn_zero ℂ 2 (volume : Measure NullSpace28)] with k hk h0
  exact hk.trans h0.symm

/-- Homogeneous static channel equations, with arbitrary trace coupling. Frequencies
use Mathlib's Fourier convention; constants absorb the conversion to angular units. -/
theorem staticFourierRigidity28 (h b a : ℝ) (C : NullSpace28 → ℂ)
    (T X : NullField28)
    (ht : ∀ᵐ k : NullSpace28, (traceSymbol28 h (‖k‖ ^ 2) : ℂ) * (𝓕 T) k = 0)
    (hx : ∀ᵐ k : NullSpace28,
      (spinSymbol28 b a (‖k‖ ^ 2) : ℂ) * (𝓕 X) k = C k * (𝓕 T) k) :
    T = 0 ∧ X = 0 ∧
      ∀ g d : ℝ → ℝ, g 0 = 0 → ContinuousOn g (Ici 0) → ContinuousOn d (Ici 0) →
        (∀ r > 0, HasDerivAt g (d r) r) →
        (∀ᵐ x : NullSpace28, (‖x‖ : ℂ) ^ 2 * X x = 2 * (d ‖x‖ : ℂ)) →
        ∀ r ≥ 0, g r = 0 := by
  have ht0 : ∀ᵐ k : NullSpace28, (𝓕 T) k = 0 := by
    filter_upwards [ht, avoidRoots28 _ (traceRoots28 h)] with k hk hn
    exact (mul_eq_zero.mp hk).resolve_left hn
  have hx0 : X = 0 := by
    apply byFourier28
    filter_upwards [hx, ht0, avoidRoots28 _ (spinRoots28 b a)] with k hk ht' hn
    rw [ht', mul_zero] at hk
    exact (mul_eq_zero.mp hk).resolve_left hn
  refine ⟨byFourier28 T ht0, hx0, ?_⟩
  intro g d hg0 hg hd hder hmass r hr
  have hd0 : (fun x : NullSpace28 => d ‖x‖) = fun _ => 0 := by
    apply Measure.eq_of_ae_eq (μ := volume) _
      (hd.comp_continuous continuous_norm (fun x => norm_nonneg x)) continuous_const
    rw [hx0] at hmass
    filter_upwards [hmass] with x hx'
    simpa using hx'.symm
  rcases hr.eq_or_lt with rfl | hp
  · exact hg0
  obtain ⟨c, hc, hs⟩ := exists_hasDerivAt_eq_slope g d hp
    (hg.mono (Icc_subset_Ici_self)) (fun x hx' => hder x hx'.1)
  obtain ⟨x, he⟩ := exists_norm_eq NullSpace28 hc.1.le
  have hdc : d c = 0 := by simpa only [he] using congrFun hd0 x
  rw [hdc, hg0, sub_zero, sub_zero] at hs
  exact (div_eq_zero_iff.mp hs.symm).resolve_right hp.ne'
