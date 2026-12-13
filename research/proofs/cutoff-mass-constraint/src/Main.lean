import Mathlib

open MeasureTheory Filter Topology

noncomputable section
namespace ADM28

abbrev Space := EuclideanSpace ℝ (Fin 3)

def cut (u : ℝ) := Real.smoothTransition (2 - u)

def flux (g : ℝ → ℝ) (R : ℝ) : ℝ :=
  ∫ u in (0 : ℝ)..2, cut u * (deriv g (R * u) * R)

def pair (X A : Space → ℝ) (R : ℝ) : ℝ :=
  R * ∫ k : Space, X k * A (R • k)

def vacuum (X Y A B : Space → ℝ) (R : ℝ) : ℝ :=
  pair X A R + pair Y B R - 2 * Real.log R * pair Y A R

def energy (μ : Measure Space) (ρ : Space → ℝ) (R : ℝ) : ℝ :=
  ∫ x, cut (‖x‖ / R) * ρ x ∂μ

def dominant (t : Fin 4 → Fin 4 → ℝ) : Prop :=
  ∀ i j, 0 ≤ t 0 0 + t i 0 + t 0 j + t i j ∧
    0 ≤ t 0 0 + t i 0 - t 0 j - t i j ∧
    0 ≤ t 0 0 - t i 0 + t 0 j - t i j ∧
    0 ≤ t 0 0 - t i 0 - t 0 j + t i j

private theorem scaled {X A : Space → ℝ} (hx : MemLp X 2) (ha : MemLp A 2)
    (w : ℝ → ℝ) (hw : Tendsto (fun R => w R / Real.sqrt R) atTop (𝓝 0)) :
    Tendsto (fun R => w R * pair X A R) atTop (𝓝 0) := by
  let C := (∫ k, X k ^ 2) + (∫ k, A k ^ 2)
  have hlim : Tendsto (fun R => |w R / Real.sqrt R| * C) atTop (𝓝 0) := by
    simpa using hw.abs.mul_const C
  apply squeeze_zero_norm' _ hlim
  filter_upwards [eventually_gt_atTop (0:ℝ)] with R hR
  have hi := (integrable_comp_smul_iff volume (fun k => A k ^ 2) hR.ne').mpr ha.integrable_sq
  have hscale : (∫ k : Space, A (R • k) ^ 2) = (R^3)⁻¹ * ∫ k, A k ^ 2 := by
    simpa [Space, smul_eq_mul] using
      Measure.integral_comp_smul_of_nonneg volume (fun k => A k ^ 2) R (hR := hR.le)
  have hbound : ‖Real.sqrt R * pair X A R‖ ≤ C := by
    unfold pair
    rw [← mul_assoc, ← integral_const_mul]
    calc
      _ ≤ ∫ k, X k ^ 2 + R ^ 3 * A (R • k) ^ 2 := by
        apply norm_integral_le_of_norm_le (hx.integrable_sq.add (hi.const_mul (R ^ 3)))
        refine Eventually.of_forall fun k => ?_
        rw [Real.norm_eq_abs]
        have hsq : (Real.sqrt R * R * A (R • k)) ^ 2 = R ^ 3 * A (R • k) ^ 2 := by
          rw [mul_pow, mul_pow, Real.sq_sqrt hR.le]; ring
        change |Real.sqrt R * R * (X k * A (R • k))| ≤ X k ^ 2 + R ^ 3 * A (R • k) ^ 2
        rw [← hsq, abs_le]
        constructor <;> nlinarith [sq_nonneg (X k + Real.sqrt R * R * A (R • k)),
          sq_nonneg (X k - Real.sqrt R * R * A (R • k))]
      _ = C := by
        rw [integral_add hx.integrable_sq (hi.const_mul (R ^ 3)), integral_const_mul, hscale,
          ← mul_assoc, mul_inv_cancel₀ (pow_ne_zero 3 hR.ne'), one_mul]
  calc
    _ = |w R / Real.sqrt R| * ‖Real.sqrt R * pair X A R‖ := by
      rw [← Real.norm_eq_abs, ← norm_mul, ← mul_assoc, div_mul_cancel₀ _ (Real.sqrt_pos.mpr hR).ne']
    _ ≤ _ := mul_le_mul_of_nonneg_left hbound (abs_nonneg _)

private theorem vacuumLimit {X Y A B : Space → ℝ} (hx : MemLp X 2) (hy : MemLp Y 2)
    (ha : MemLp A 2) (hb : MemLp B 2) : Tendsto (vacuum X Y A B) atTop (𝓝 0) := by
  have hw := (tendsto_const_nhds (x := (1 : ℝ))).div_atTop Real.tendsto_sqrt_atTop
  have hl : Tendsto (fun R => 2 * Real.log R / Real.sqrt R) atTop (𝓝 0) := by
    have hh := (isLittleO_log_rpow_atTop (show (0 : ℝ) < 1 / 2 by norm_num)).tendsto_div_nhds_zero
    simpa only [Real.sqrt_eq_rpow, mul_div_assoc, mul_zero] using hh.const_mul 2
  unfold vacuum
  simpa only [one_mul, zero_add, sub_zero] using
    ((scaled hx ha (fun _ => 1) hw).add (scaled hy hb (fun _ => 1) hw)).sub
      (scaled hy ha (fun R => 2 * Real.log R) hl)

private theorem cutC : ContDiff ℝ 1 cut :=
  (Real.smoothTransition.contDiff (n := 1)).comp (contDiff_const.sub contDiff_id)

private theorem fluxLimit {g : ℝ → ℝ} {M : ℝ} (hg : ContDiff ℝ 1 g)
    (hc : g 0 = 0) (hend : Tendsto g atTop (𝓝 M)) : Tendsto (flux g) atTop (𝓝 M) := by
  have hcut : cut 2 = 0 := Real.smoothTransition.zero_of_nonpos (by norm_num)
  have h0 : cut 0 = 1 := Real.smoothTransition.one_of_one_le (by norm_num)
  have hcd := cutC.continuous_deriv le_rfl
  have hd (u : ℝ) := (cutC.differentiable one_ne_zero u).hasDerivAt
  have heq (R : ℝ) : flux g R = -(∫ u in (0:ℝ)..2, deriv cut u * g (R*u)) := by
    have hderiv (u : ℝ) : HasDerivAt (fun t : ℝ => g (R*t)) (deriv g (R*u) * R) u := by
      have h : HasDerivAt (fun t : ℝ => R*t) R u := by simpa using (hasDerivAt_id' u).const_mul R
      exact ((hg.differentiable one_ne_zero (R*u)).hasDerivAt).comp u h
    have hi : Continuous (fun u : ℝ => deriv g (R*u) * R) :=
      ((hg.continuous_deriv le_rfl).comp (continuous_const.mul continuous_id)).mul continuous_const
    unfold flux
    rw [intervalIntegral.integral_mul_deriv_eq_deriv_mul (fun u _ => hd u) (fun u _ => hderiv u)
      (hcd.intervalIntegrable 0 2) (hi.intervalIntegrable _ _)]
    simp [hcut, hc]
  obtain ⟨a, ha⟩ := eventually_atTop.1 (hend.norm.eventually (ge_mem_nhds (by linarith : ‖M‖ < ‖M‖ + 1)))
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0:ℝ)) (b := a)).exists_bound_of_continuousOn hg.continuous.continuousOn
  have hb (x : ℝ) (hx : 0 ≤ x) : ‖g x‖ ≤ max C (‖M‖+1) := by
    rcases le_total x a with h | h
    · exact le_max_of_le_left (hC x ⟨hx,h⟩)
    · exact le_max_of_le_right (ha x h)
  have ht : Tendsto (fun R => ∫ u in (0:ℝ)..2, deriv cut u * g (R*u)) atTop
      (𝓝 (∫ u in (0:ℝ)..2, deriv cut u * M)) := by
    apply intervalIntegral.tendsto_integral_filter_of_dominated_convergence
      (fun u => ‖deriv cut u‖ * max C (‖M‖+1))
    · exact Eventually.of_forall fun R => (hcd.mul (hg.continuous.comp
        (continuous_const.mul continuous_id))).aestronglyMeasurable
    · filter_upwards [eventually_ge_atTop (0:ℝ)] with R hR
      refine Eventually.of_forall fun u hu => ?_
      rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 2)] at hu
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_left (hb _ (mul_nonneg hR hu.1.le)) (norm_nonneg _)
    · exact (hcd.norm.mul continuous_const).intervalIntegrable _ _
    · refine Eventually.of_forall fun u hu => ?_
      rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 2)] at hu
      exact (hend.comp (tendsto_id.atTop_mul_const hu.1)).const_mul _
  rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun u _ => hd u) (hcd.intervalIntegrable _ _), hcut, h0] at ht
  have := ht.neg
  simp only [zero_sub, neg_mul, one_mul, neg_neg] at this
  exact this.congr' (Eventually.of_forall fun R => (heq R).symm)

/-- A regular signed mass jet, a two-channel static response and an emerging
material tensor. Only finite-radius balances are assumed, not their limits. -/
theorem cutoff_mass (G M : ℝ) (hG : 0 < G) (g : ℝ → ℝ)
    (hg : ContDiff ℝ 1 g) (hc : g 0 = 0) (hend : Tendsto g atTop (𝓝 M))
    (X Y A B : Space → ℝ) (hx : MemLp X 2) (hy : MemLp Y 2)
    (ha : MemLp A 2) (hb : MemLp B 2)
    (μ : Measure Space) [IsLocallyFiniteMeasure μ]
    (T : Space → Fin 4 → Fin 4 → ℝ) (ht : LocallyIntegrable (fun x => T x 0 0) μ)
    (eqn : ∀ᶠ R in atTop, flux g R =
      G * (energy μ (fun x => T x 0 0) R + vacuum X Y A B R)) :
    Tendsto (flux g) atTop (𝓝 M) ∧ Tendsto (vacuum X Y A B) atTop (𝓝 0) ∧
    Tendsto (energy μ (fun x => T x 0 0)) atTop (𝓝 (M / G)) ∧
    ((∀ᵐ x ∂μ, dominant (T x)) → 0 ≤ M ∧ (M = 0 → ∀ᵐ x ∂μ, T x = 0)) := by
  have hf := fluxLimit hg hc hend
  have hv := vacuumLimit hx hy ha hb
  have he : Tendsto (energy μ (fun x => T x 0 0)) atTop (𝓝 (M / G)) := by
    have h := (hf.div_const G).sub hv
    rw [sub_zero] at h
    apply h.congr'
    filter_upwards [eqn] with R hr
    rw [hr, mul_div_cancel_left₀ _ hG.ne', add_sub_cancel_right]
  refine ⟨hf, hv, he, ?_⟩
  intro hd
  have hp : ∀ᵐ x ∂μ, 0 ≤ T x 0 0 := by
    filter_upwards [hd] with x h
    linarith [(h 0 0).1]
  let e : ℝ → Space → ℝ := fun R x => cut (‖x‖ / R) * T x 0 0
  have ep (R : ℝ) : 0 ≤ᵐ[μ] e R := by
    filter_upwards [hp] with x hx using mul_nonneg (Real.smoothTransition.nonneg _) hx
  have ei (R : ℝ) (hR : 0 < R) : Integrable (e R) μ := by
    have hs : HasCompactSupport (fun x : Space => cut (‖x‖ / R)) := by
      apply HasCompactSupport.intro (isCompact_closedBall 0 (2 * R))
      intro x hx
      rw [Metric.mem_closedBall, dist_zero_right, not_le] at hx
      exact Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr ((le_div_iff₀ hR).mpr hx.le))
    exact ht.integrable_smul_left_of_hasCompactSupport
      (cutC.continuous.comp (continuous_norm.div_const R)) hs
  have hnon : 0 ≤ M / G := ge_of_tendsto he (Eventually.of_forall fun R => integral_nonneg_of_ae (ep R))
  refine ⟨by simpa using (le_div_iff₀ hG).mp hnon, ?_⟩
  intro hm
  rw [hm, zero_div] at he
  have hz : ∀ᵐ x ∂μ, ∀ n : ℕ, e (n+1) x = 0 := by
    rw [ae_all_iff]
    intro n
    have hn : 0 < (n:ℝ) + 1 := by positivity
    have hle : (∫ x, e (n+1) x ∂μ) ≤ 0 := by
      apply ge_of_tendsto he
      filter_upwards [eventually_ge_atTop ((n:ℝ)+1)] with R hR
      refine integral_mono_ae (ei _ hn) (ei R (hn.trans_le hR)) ?_
      filter_upwards [hp] with x hx
      exact mul_le_mul_of_nonneg_right (Real.smoothTransition.monotone
        (sub_le_sub_left (div_le_div_of_nonneg_left (norm_nonneg x) hn hR) _)) hx
    exact (integral_eq_zero_iff_of_nonneg_ae (ep _) (ei _ hn)).mp
      (le_antisymm hle (integral_nonneg_of_ae (ep _)))
  filter_upwards [hd, hz] with x hx hx0
  obtain ⟨n, hn⟩ := exists_nat_gt ‖x‖
  have hc1 : cut (‖x‖ / ((n:ℝ)+1)) = 1 := by
    apply Real.smoothTransition.one_of_one_le
    have hb : ‖x‖ / ((n:ℝ)+1) ≤ 1 := (div_le_one (by positivity)).mpr (by linarith)
    linarith
  have hx1 : T x 0 0 = 0 := by simpa [e, hc1] using hx0 n
  ext i j
  change T x i j = 0
  obtain ⟨hpp,hpm,hmp,hmm⟩ := hx i j
  linarith

end ADM28
