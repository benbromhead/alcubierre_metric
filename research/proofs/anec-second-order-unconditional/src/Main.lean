import Mathlib

open MeasureTheory Filter Topology Real Set

/-- Angular helicity-2 moment of a function `A θ φ` given in polar coordinates `(θ, φ)` around a
direction (the pole `θ = 0`): `helicity2 A θ = ∫₀^{2π} A θ φ cos (2φ) dφ`. -/
noncomputable def helicity2 (A : ℝ → ℝ → ℝ) (θ : ℝ) : ℝ :=
  ∫ φ in (0:ℝ)..2 * π, A θ φ * Real.cos (2 * φ)

lemma integral_cos_two_mul_zero : ∫ φ in (0:ℝ)..2 * π, Real.cos (2 * φ) = 0 := by
  rw [intervalIntegral.integral_comp_mul_left (fun x => Real.cos x) (by norm_num : (2:ℝ) ≠ 0)]
  simp [integral_cos]
  have : Real.sin (2 * (2 * π)) = 0 := by
    rw [show 2 * (2 * π) = ((4:ℕ):ℝ) * π by push_cast; ring]
    exact Real.sin_nat_mul_pi 4
  simp [this]

lemma helicity2_bound (A : ℝ → ℝ → ℝ) (a0 K : ℝ) (hA : Continuous (Function.uncurry A))
    (hlip : ∀ θ ∈ Icc (0:ℝ) 1, ∀ φ, |A θ φ - a0| ≤ K * θ) :
    ∀ θ ∈ Icc (0:ℝ) 1, |helicity2 A θ| ≤ 2 * π * K * θ := by
  intro θ hθ
  have hc : Continuous fun φ => A θ φ := hA.comp (continuous_const.prodMk continuous_id)
  have h1 : helicity2 A θ = ∫ φ in (0:ℝ)..2 * π, (A θ φ - a0) * Real.cos (2 * φ) := by
    have e : ∀ φ, (A θ φ - a0) * Real.cos (2 * φ)
        = A θ φ * Real.cos (2 * φ) - a0 * Real.cos (2 * φ) := fun φ => by ring
    simp_rw [e]
    rw [intervalIntegral.integral_sub, intervalIntegral.integral_const_mul,
      integral_cos_two_mul_zero, mul_zero, sub_zero]
    · rfl
    · exact (hc.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))).intervalIntegrable _ _
    · exact (continuous_const.mul (Real.continuous_cos.comp
        (continuous_const.mul continuous_id))).intervalIntegrable _ _
  rw [h1]
  have hb := intervalIntegral.norm_integral_le_of_norm_le_const
    (a := (0:ℝ)) (b := 2 * π) (C := K * θ)
    (f := fun φ => (A θ φ - a0) * Real.cos (2 * φ)) (fun φ _ => by
      rw [Real.norm_eq_abs, abs_mul]
      calc |A θ φ - a0| * |Real.cos (2 * φ)| ≤ (K * θ) * 1 :=
            mul_le_mul (hlip θ hθ φ) (Real.abs_cos_le_one _) (abs_nonneg _)
              ((abs_nonneg _).trans (hlip θ hθ φ))
        _ = K * θ := by ring)
  rw [Real.norm_eq_abs] at hb
  have hpi : |2 * π - 0| = 2 * π := by rw [sub_zero, abs_of_pos (by positivity)]
  rw [hpi] at hb
  linarith

/-- Kernel of task #114 (second-order rung M5, last technical hypotheses).
(1) Polar cancellation (radiation with momenta along the line). If `A` is jointly continuous and
Lipschitz at the pole in the sense `|A θ φ - a0| ≤ K θ` for `θ ∈ [0, 1]` (the pole value `a0` does not
depend on `φ`: `A` is continuous in Cartesian coordinates there), then the helicity-2 moment is
`O(θ)`, and the principal-value integral `∫_{θ0}^1 helicity2 A θ / θ dθ` converges as `θ0 → 0⁺`, with
limit bounded by `2πK`.
(2) Lorenz-gauge improvement (one-variable core of the weak-null estimate). If `|F'(q)| ≤ C/(1+q²)`
and `F → 0` as `q → -∞`, then `|F| ≤ π C` everywhere.
(3) Charge sandwich. If a constant `P` equals `N c - D c` for every `c`, with `N c ≥ 0` and
`D c → 0` as `c → -∞`, then `P ≥ 0`; if moreover `N c → 0`, then `P = 0`. -/
theorem second_order_unconditional_kernel :
    (∀ (A : ℝ → ℝ → ℝ) (a0 K : ℝ), Continuous (Function.uncurry A) →
      (∀ θ ∈ Icc (0:ℝ) 1, ∀ φ, |A θ φ - a0| ≤ K * θ) →
      (∀ θ ∈ Icc (0:ℝ) 1, |helicity2 A θ| ≤ 2 * π * K * θ) ∧
      ∃ L : ℝ, |L| ≤ 2 * π * K ∧
        Tendsto (fun θ0 => ∫ θ in θ0..1, helicity2 A θ / θ) (𝓝[>] 0) (𝓝 L)) ∧
    (∀ (F F' : ℝ → ℝ) (C : ℝ), (∀ q, HasDerivAt F (F' q) q) →
      (∀ q, |F' q| ≤ C / (1 + q ^ 2)) → Tendsto F atBot (𝓝 0) →
      ∀ q, |F q| ≤ π * C) ∧
    (∀ (P : ℝ) (N D : ℝ → ℝ), (∀ c, P = N c - D c) → (∀ c, 0 ≤ N c) →
      Tendsto D atBot (𝓝 0) →
      0 ≤ P ∧ (Tendsto N atBot (𝓝 0) → P = 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro A a0 K hA hlip
    have hb := helicity2_bound A a0 K hA hlip
    refine ⟨hb, ?_⟩
    have hK : 0 ≤ K := by
      have := hlip 1 ⟨zero_le_one, le_rfl⟩ 0
      linarith [abs_nonneg (A 1 0 - a0)]
    have hF : Continuous (helicity2 A) := by
      unfold helicity2
      exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
        (hA.mul (Real.continuous_cos.comp (continuous_const.mul continuous_snd))) _ _
    set g : ℝ → ℝ := fun θ => helicity2 A θ / θ with hg
    have hgb : ∀ θ ∈ Ioc (0:ℝ) 1, ‖g θ‖ ≤ 2 * π * K := by
      intro θ hθ
      simp only [hg, Real.norm_eq_abs]
      rw [abs_div, abs_of_pos hθ.1, div_le_iff₀ hθ.1]
      exact hb θ ⟨hθ.1.le, hθ.2⟩
    have hgm : Measurable g := hF.measurable.div measurable_id
    have hI : IntervalIntegrable g volume 0 1 := by
      rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one]
      have : IsFiniteMeasure (volume.restrict (Ioc (0:ℝ) 1)) :=
        isFiniteMeasure_restrict.2 (by simp)
      exact Integrable.of_bound hgm.aestronglyMeasurable (2 * π * K)
        (ae_restrict_of_forall_mem measurableSet_Ioc hgb)
    have hsmall : ∀ t ∈ Ioc (0:ℝ) 1, ‖∫ θ in (0:ℝ)..t, g θ‖ ≤ 2 * π * K * t := by
      intro t ht
      have := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0:ℝ)) (b := t)
        (C := 2 * π * K) (f := g) (fun θ hθ => by
          rw [Set.uIoc_of_le ht.1.le] at hθ
          exact hgb θ ⟨hθ.1, hθ.2.trans ht.2⟩)
      rwa [sub_zero, abs_of_pos ht.1] at this
    refine ⟨∫ θ in (0:ℝ)..1, g θ, ?_, ?_⟩
    · have := hsmall 1 ⟨zero_lt_one, le_rfl⟩
      rw [Real.norm_eq_abs] at this
      linarith
    · rw [← tendsto_sub_nhds_zero_iff]
      refine squeeze_zero_norm' ?_ ?_ (a := fun t => 2 * π * K * t)
      · filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0:ℝ) < 1)] with t ht
        have hIt : IntervalIntegrable g volume 0 t :=
          hI.mono_set (Set.uIcc_subset_uIcc (by simp) (by simp [ht.1.le, ht.2.le]))
        have e := intervalIntegral.integral_interval_sub_left hI hIt
        have : (∫ θ in t..1, g θ) - ∫ θ in (0:ℝ)..1, g θ = -∫ θ in (0:ℝ)..t, g θ := by
          linarith
        rw [this, norm_neg]
        exact hsmall t ⟨ht.1, ht.2.le⟩
      · have : Tendsto (fun t : ℝ => 2 * π * K * t) (𝓝 0) (𝓝 (2 * π * K * 0)) :=
          (continuous_const.mul continuous_id).tendsto 0
        rw [mul_zero] at this
        exact this.mono_left nhdsWithin_le_nhds
  · intro F F' C hF hb hlim q
    have hC : 0 ≤ C := by
      have := hb 0
      norm_num at this
      linarith [abs_nonneg (F' 0)]
    have key : ∀ p, p ≤ q → |F q - F p| ≤ π * C := by
      intro p hpq
      have hG : ∀ s : ℝ, s = 1 ∨ s = -1 → Monotone (fun x => C * Real.arctan x - s * F x) := by
        intro s hs
        have hd : ∀ x, HasDerivAt (fun x => C * Real.arctan x - s * F x)
            (C * (1 / (1 + x ^ 2)) - s * F' x) x := fun x =>
          ((Real.hasDerivAt_arctan x).const_mul C).sub ((hF x).const_mul s)
        refine monotone_of_deriv_nonneg (fun x => (hd x).differentiableAt) (fun x => ?_)
        rw [(hd x).deriv]
        have h1 := hb x
        have hpos : (0:ℝ) < 1 + x ^ 2 := by positivity
        have h2 : C * (1 / (1 + x ^ 2)) = C / (1 + x ^ 2) := by ring
        rw [h2]
        rcases hs with rfl | rfl
        · linarith [le_abs_self (F' x)]
        · linarith [neg_abs_le (F' x)]
      have m1 := hG 1 (Or.inl rfl) hpq
      have m2 := hG (-1) (Or.inr rfl) hpq
      simp only at m1 m2
      have ha1 := Real.arctan_lt_pi_div_two q
      have ha2 := Real.neg_pi_div_two_lt_arctan p
      rw [abs_le]
      constructor <;> nlinarith
    have ht : Tendsto (fun p => |F q - F p|) atBot (𝓝 |F q - 0|) :=
      (tendsto_const_nhds.sub hlim).abs
    rw [sub_zero] at ht
    exact le_of_tendsto ht (by filter_upwards [eventually_le_atBot q] with p hp using key p hp)
  · intro P N D hP hN hD
    have hNP : Tendsto N atBot (𝓝 P) := by
      have : Tendsto (fun c => P + D c) atBot (𝓝 (P + 0)) := tendsto_const_nhds.add hD
      rw [add_zero] at this
      refine this.congr (fun c => ?_)
      have := hP c; linarith
    refine ⟨ge_of_tendsto' hNP hN, fun h0 => tendsto_nhds_unique hNP h0⟩
