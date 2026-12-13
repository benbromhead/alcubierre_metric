import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
namespace Shadow

abbrev E := Fin 4 → ℝ

def shape (σ R r : ℝ) :=
  (Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R))

def shift (V X : ℝ → ℝ) (σ R : ℝ) (p : E) :=
  V (p 0) * shape σ R (Real.sqrt ((p 1 - X (p 0))^2 + (p 2)^2 + (p 3)^2))

-- Future cone for −dt² + (dx − b dt)² + dy² + dz², including pauses.
def Link (b : E → ℝ) (p q : E) : Prop :=
  ∃ (c : ℝ → E) (a d : ℝ), a ≤ d ∧ c a = p ∧ c d = q ∧
    AbsolutelyContinuousOnInterval c a d ∧
    ∀ᵐ w ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v w ∧ 0 ≤ v 0 ∧
      (v 1 - b (c w) * v 0)^2 + (v 2)^2 + (v 3)^2 ≤ (v 0)^2

private theorem shadow_ratio {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (r : ℝ) :
    shape σ R r = Real.cosh (σ * R)^2 / (Real.sinh (σ * r)^2 + Real.cosh (σ * R)^2) := by
  let a := σ * r
  let b := σ * R
  have h₁ : Real.sinh (a + b) * Real.cosh (a - b) - Real.cosh (a + b) * Real.sinh (a - b) =
      2 * Real.sinh b * Real.cosh b := by
    rw [Real.sinh_add, Real.sinh_sub, Real.cosh_add, Real.cosh_sub]
    linear_combination 2 * Real.sinh b * Real.cosh b * Real.cosh_sq_sub_sinh_sq a
  have h₂ : Real.cosh (a + b) * Real.cosh (a - b) = Real.sinh a ^ 2 + Real.cosh b ^ 2 := by
    rw [Real.cosh_add, Real.cosh_sub]
    linear_combination Real.cosh b ^ 2 * Real.cosh_sq_sub_sinh_sq a +
      Real.sinh a ^ 2 * Real.cosh_sq_sub_sinh_sq b
  have hs : 0 < Real.sinh b := Real.sinh_pos_iff.mpr (mul_pos hσ hR)
  have hc := Real.cosh_pos b
  rw [shape, mul_add, mul_sub, Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh,
    Real.tanh_eq_sinh_div_cosh, div_sub_div _ _ (Real.cosh_pos (a + b)).ne'
      (Real.cosh_pos (a - b)).ne', h₁, h₂]
  change (2 * Real.sinh b * Real.cosh b / (Real.sinh a ^ 2 + Real.cosh b ^ 2)) /
    (2 * (Real.sinh b / Real.cosh b)) = Real.cosh b ^ 2 / (Real.sinh a ^ 2 + Real.cosh b ^ 2)
  field_simp

theorem shadow_bound {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (r : ℝ) :
    |shape σ R r| ≤ 1 := by
  rw [shadow_ratio hσ hR]
  have hc := Real.cosh_pos (σ * R)
  rw [abs_of_nonneg (by positivity), div_le_one (by positivity)]
  exact le_add_of_nonneg_left (sq_nonneg _)

private theorem shadow_exponential {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (r : ℝ) :
    let q := Real.exp (-(2 * σ * r))
    shape σ R r = q * (4 * Real.cosh (σ * R)^2 /
      ((1 - q)^2 + 4 * Real.cosh (σ * R)^2 * q)) := by
  intro q
  have hs : (1 - q)^2 = 4 * q * Real.sinh (σ * r)^2 := by
    dsimp [q]
    rw [show 2 * σ * r = σ * r + σ * r by ring, Real.exp_neg, Real.exp_add,
      Real.sinh_eq, Real.exp_neg]
    have hp := Real.exp_pos (σ * r)
    field_simp
    ring
  rw [shadow_ratio hσ hR, hs, show 4 * q * Real.sinh (σ * r)^2 + 4 * Real.cosh (σ * R)^2 * q =
    4 * q * (Real.sinh (σ * r)^2 + Real.cosh (σ * R)^2) by ring]
  have hq : 0 < q := Real.exp_pos _
  have hc := Real.cosh_pos (σ * R)
  field_simp

theorem shadow_tail {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (B : ℝ) {ε : ℝ} (he : 0 < ε) :
    ∀ᶠ L : ℝ in atTop, ∀ u v : ℝ, 0 ≤ u → v ≤ B → 0 ≤ v →
      |Real.exp (2 * σ * L) * shape σ R (Real.sqrt ((L + u)^2 + v)) -
        4 * Real.cosh (σ * R)^2 * Real.exp (-2 * σ * u)| ≤ ε := by
  let K := 4 * Real.cosh (σ * R)^2
  let F : ℝ × ℝ → ℝ := fun p => Real.exp (-2 * σ * p.1) *
    (K / ((1 - p.2)^2 + K * p.2))
  have hc : ContinuousAt F (0, 0) := by
    unfold F
    fun_prop (disch := norm_num)
  have hzero : F (0, 0) = K := by simp [F]
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.mp hc ε he
  filter_upwards [eventually_gt_atTop (0 : ℝ), eventually_gt_atTop (B / δ),
    eventually_gt_atTop (-Real.log δ / (2 * σ))] with L hL hB hl
  intro u v hu hv hv₀
  let r := Real.sqrt ((L + u)^2 + v)
  have hr : L + u ≤ r := Real.le_sqrt_of_sq_le (le_add_of_nonneg_right hv₀)
  have hd₁ : r - (L + u) < δ := by
    rw [sub_lt_iff_lt_add, show r = Real.sqrt ((L + u)^2 + v) by rfl,
      Real.sqrt_lt (by positivity) (by positivity)]
    nlinarith [(div_lt_iff₀ hδ).mp hB, mul_pos hL hδ, mul_nonneg hu hδ.le]
  let q := Real.exp (-(2 * σ * r))
  have hq : q < δ := by
    calc
      q < Real.exp (Real.log δ) := by
        apply Real.exp_lt_exp.mpr
        nlinarith [(div_lt_iff₀ (show 0 < 2 * σ by positivity)).mp hl,
          mul_le_mul_of_nonneg_left (show L ≤ r by linarith) hσ.le]
      _ = δ := Real.exp_log hδ
  have hdist : dist (r - (L + u), q) ((0, 0) : ℝ × ℝ) < δ := by
    simp only [Prod.dist_eq, Real.dist_eq, sub_zero, max_lt_iff]
    rw [abs_of_nonneg (sub_nonneg.mpr hr), abs_of_pos (show 0 < q from Real.exp_pos _)]
    exact ⟨hd₁, hq⟩
  have hsmall := hd hdist
  rw [Real.dist_eq, hzero] at hsmall
  have hexp : Real.exp (2 * σ * L) * q =
      Real.exp (-2 * σ * (r - (L + u))) * Real.exp (-2 * σ * u) := by
    dsimp [q]
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  have hscale : Real.exp (2 * σ * L) * shape σ R r =
      F (r - (L + u), q) * Real.exp (-2 * σ * u) := by
    rw [shadow_exponential hσ hR r]
    change Real.exp (2 * σ * L) * (q * (K / ((1 - q)^2 + K * q))) =
      (Real.exp (-2 * σ * (r - (L + u))) * (K / ((1 - q)^2 + K * q))) * Real.exp (-2 * σ * u)
    rw [← mul_assoc, hexp]
    ring
  rw [hscale, ← sub_mul, abs_mul, abs_of_pos (Real.exp_pos _)]
  exact (mul_le_of_le_one_right (abs_nonneg _) (Real.exp_le_one_iff.mpr
    (by nlinarith [mul_nonneg hσ.le hu]))).trans hsmall.le

private theorem vanishing_moments {a b σ : ℝ} {V : ℝ → ℝ}
    (hab : a < b) (hσ : 0 < σ) (hV : ContinuousOn V (Icc a b))
    (hz : ∀ s ∈ Ioo (0 : ℝ) 1, (∫ t in a..b, V t * Real.exp (-2 * σ * s * t)) = 0) :
    ∀ n : ℕ, (∫ t in a..b, V t * Real.exp (-σ * t) * t ^ n) = 0 := by
  let F (n : ℕ) (r t : ℝ) := V t * Real.exp (r * t) * t ^ n
  have hc (n : ℕ) (r : ℝ) : ContinuousOn (F n r) (Icc a b) := by
    unfold F
    exact (hV.mul (by fun_prop)).mul (by fun_prop)
  have hi (n : ℕ) (r : ℝ) : Integrable (F n r) (volume.restrict (Icc a b)) :=
    (hc n r).integrableOn_Icc
  have hm (n : ℕ) : ∀ r ∈ Ioo (-2 * σ) 0, (∫ t in Icc a b, F n r t) = 0 := by
    induction n with
    | zero =>
      intro r hr
      have hr' : r / (-2 * σ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨div_pos_of_neg_of_neg hr.2 (by linarith),
         (div_lt_iff_of_neg (by linarith : -2 * σ < 0)).mpr (by simpa using hr.1)⟩
      have h := hz _ hr'
      rw [intervalIntegral.integral_of_le hab.le, ← integral_Icc_eq_integral_Ioc] at h
      simpa only [F, pow_zero, mul_one, mul_div_cancel₀ _ (show -2 * σ ≠ 0 by linarith)] using h
    | succ n ih =>
      intro r hr
      have hd : HasDerivAt (fun x => ∫ t in Icc a b, F n x t)
          (∫ t in Icc a b, F (n+1) r t) r := by
        refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
          (F := F n) (F' := F (n+1)) (bound := fun t => |V t| *
            Real.exp (2 * σ * |t|) * |t ^ (n+1)|)
          (Ioo_mem_nhds hr.1 hr.2) (Eventually.of_forall fun x => (hi n x).aestronglyMeasurable)
          (hi n r) (hi (n+1) r).aestronglyMeasurable ?_ ?_ ?_).2
        · filter_upwards with t x hx
          simp only [F, Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
          refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
            (Real.exp_le_exp.mpr ?_) (abs_nonneg _)) (abs_nonneg _)
          calc
            x * t ≤ |x * t| := le_abs_self _
            _ ≤ 2 * σ * |t| := by
              rw [abs_mul, abs_of_neg hx.2]
              exact mul_le_mul_of_nonneg_right (by linarith [hx.1]) (abs_nonneg _)
        · exact ContinuousOn.integrableOn_Icc
            ((hV.abs.mul (by fun_prop)).mul (by fun_prop))
        · filter_upwards with t x _
          unfold F
          convert ((((hasDerivAt_id' x).mul_const t).exp.const_mul (V t)).mul_const (t^n)) using 1
          ring
      exact hd.unique ((hasDerivAt_const r (0 : ℝ)).congr_of_eventuallyEq
        (by filter_upwards [Ioo_mem_nhds hr.1 hr.2] with x hx using ih x hx))
  intro n
  rw [intervalIntegral.integral_of_le hab.le, ← integral_Icc_eq_integral_Ioc]
  exact hm n (-σ) ⟨by linarith, by linarith⟩

private theorem nonzero_moment {a b : ℝ} {W : ℝ → ℝ} (hab : a < b)
    (hW : ContinuousOn W (Icc a b)) (hne : ∃ t ∈ Icc a b, W t ≠ 0)
    (hm : ∀ n : ℕ, (∫ t in a..b, W t * t ^ n) = 0) : False := by
  have hi (p : Polynomial ℝ) : IntervalIntegrable (fun t => W t * p.eval t) volume a b :=
    (hW.mul p.continuous.continuousOn).intervalIntegrable_of_Icc hab.le
  have hp (p : Polynomial ℝ) : (∫ t in a..b, W t * p.eval t) = 0 := by
    induction p using Polynomial.induction_on' with
    | add p q ihp ihq =>
      simp only [Polynomial.eval_add, mul_add, intervalIntegral.integral_add (hi p) (hi q),
        ihp, ihq, add_zero]
    | monomial n c =>
      simp only [Polynomial.eval_monomial, mul_left_comm (W _) c,
        intervalIntegral.integral_const_mul, hm n, mul_zero]
  obtain ⟨x, hx, hn⟩ := hne
  have hpos : 0 < ∫ t in a..b, W t * W t :=
    intervalIntegral.integral_pos hab (hW.mul hW) (fun t _ => mul_self_nonneg _)
      ⟨x, hx, mul_self_pos.mpr hn⟩
  obtain ⟨ε, hε, hsmall⟩ := exists_pos_mul_lt hpos (∫ t in a..b, |W t|)
  obtain ⟨p, happrox⟩ := exists_polynomial_near_of_continuousOn a b W hW ε hε
  have hii : IntervalIntegrable (fun t => W t * W t) volume a b :=
    (hW.mul hW).intervalIntegrable_of_Icc hab.le
  have hle : (∫ t in a..b, W t * W t - W t * p.eval t) ≤ ∫ t in a..b, |W t| * ε := by
    refine intervalIntegral.integral_mono_on hab.le (hii.sub (hi p))
      ((hW.abs.mul continuousOn_const).intervalIntegrable_of_Icc hab.le) ?_
    intro t ht
    rw [← mul_sub]
    apply (le_abs_self _).trans
    rw [abs_mul, abs_sub_comm]
    exact mul_le_mul_of_nonneg_left (happrox t ht).le (abs_nonneg _)
  rw [intervalIntegral.integral_sub hii (hi p), hp p, sub_zero,
    intervalIntegral.integral_mul_const] at hle
  exact hsmall.not_ge hle

theorem shadow_transform_interval {a b σ : ℝ} {V : ℝ → ℝ} (hab : a < b) (hσ : 0 < σ)
    (hV : ContinuousOn V (Icc a b)) (hne : ∃ t ∈ Icc a b, V t ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, (∫ t in a..b, V t * Real.exp (-2 * σ * s * t)) ≠ 0 := by
  by_contra! hz
  refine nonzero_moment hab (W := fun t => V t * Real.exp (-σ * t))
    (hV.mul (by fun_prop)) ?_ (vanishing_moments hab hσ hV hz)
  obtain ⟨x, hx, hn⟩ := hne
  exact ⟨x, hx, mul_ne_zero hn (Real.exp_pos _).ne'⟩

theorem shadow_transform {T σ : ℝ} {V : ℝ → ℝ} (hT : 0 < T) (hσ : 0 < σ)
    (hV : ContinuousOn V (Icc 0 T)) (hne : ∃ t ∈ Icc 0 T, V t ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, (∫ t in (0 : ℝ)..T, V t * Real.exp (-2 * σ * s * t)) ≠ 0 :=
  shadow_transform_interval hT hσ hV hne

private theorem ac_mono {a d : ℝ} {f : ℝ → ℝ}
    (hf : AbsolutelyContinuousOnInterval f a d)
    (hp : ∀ᵐ w, w ∈ Icc a d → ∃ v : ℝ, HasDerivAt f v w ∧ 0 ≤ v) :
    MonotoneOn f (Icc a d) := by
  intro x hx y hy hxy
  have hsub : Icc x y ⊆ Icc a d := Icc_subset_Icc hx.1 hy.2
  have hac : AbsolutelyContinuousOnInterval f x y := hf.mono (by
    rw [uIcc_of_le hxy, uIcc_of_le (hx.1.trans hx.2)]
    exact hsub)
  rw [← sub_nonneg, ← hac.integral_deriv_eq_sub, intervalIntegral.integral_of_le hxy]
  apply integral_nonneg_of_ae
  apply (ae_restrict_iff' measurableSet_Ioc).2
  filter_upwards [hp] with w hw hxy'
  obtain ⟨v, hv, hv0⟩ := hw (hsub ⟨hxy'.1.le, hxy'.2⟩)
  exact hv.deriv.symm ▸ hv0

private theorem ac_estimate {a d M : ℝ} {f t : ℝ → ℝ}
    (hf : AbsolutelyContinuousOnInterval f a d)
    (ht : AbsolutelyContinuousOnInterval t a d)
    (hp : ∀ᵐ w, w ∈ Icc a d → ∃ u v : ℝ, HasDerivAt f u w ∧ HasDerivAt t v w ∧ |u| ≤ M*v) :
    ∀ w ∈ Icc a d, |f w - f a| ≤ M * (t w - t a) := by
  have l : MonotoneOn (fun w => M * t w - f w) (Icc a d) := by
    apply ac_mono ((ht.const_mul M).sub hf)
    filter_upwards [hp] with w hw h
    obtain ⟨u, v, hu, hv, huv⟩ := hw h
    exact ⟨_, (hv.const_mul M).sub hu, sub_nonneg.mpr (abs_le.mp huv).2⟩
  have r : MonotoneOn (fun w => M * t w + f w) (Icc a d) := by
    apply ac_mono ((ht.const_mul M).add hf)
    filter_upwards [hp] with w hw h
    obtain ⟨u, v, hu, hv, huv⟩ := hw h
    exact ⟨_, (hv.const_mul M).add hu, by linarith [(abs_le.mp huv).1]⟩
  intro w hw
  have ha := left_mem_Icc.mpr (hw.1.trans hw.2)
  rw [abs_le]
  constructor <;> linarith [l ha hw hw.1, r ha hw hw.1]

private theorem cone_rigidity {s z t x y w : ℝ} (hn : s^2 + z^2 = 1) (ht : 0 ≤ t)
    (hg : x^2 + y^2 + w^2 ≤ t^2) :
    0 ≤ t - s*y - z*w ∧ (t - s*y - z*w = 0 → x = 0 ∧ y = s*t ∧ w = z*t) := by
  have h : x^2 + (y - s*t)^2 + (w - z*t)^2 ≤ 2*t*(t - s*y - z*w) := by
    linear_combination hg + t^2 * hn
  constructor
  · rcases ht.eq_or_lt with rfl | ht
    · have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg w]
      have hw : w = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
      simp [hy, hw]
    · apply nonneg_of_mul_nonneg_right _ (by positivity : 0 < 2*t)
      exact le_trans (by positivity) h
  · intro he
    rw [he, mul_zero] at h
    have hy := sq_nonneg (y - s*t)
    have hw := sq_nonneg (w - z*t)
    have hx := sq_nonneg x
    refine ⟨?_, ?_, ?_⟩ <;> nlinarith

private theorem flat_link {s z T : ℝ} (hT : 0 ≤ T) (hn : s^2 + z^2 = 1) (L : ℝ) :
    Link 0 ![0, 0, L, 0] ![T, 0, L + s*T, z*T] := by
  refine ⟨fun u => ![u, 0, L + s*u, z*u], 0, T, hT, by simp, rfl, ?_, ?_⟩
  · apply ContDiffOn.absolutelyContinuousOnInterval
    apply ContDiff.contDiffOn
    apply contDiff_pi.mpr
    intro i
    fin_cases i <;> simp <;> fun_prop
  · filter_upwards with w
    refine ⟨![1, 0, s, z], ?_, by simp, by simpa using hn.le⟩
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · exact hasDerivAt_id' w
    · exact hasDerivAt_const w (0 : ℝ)
    · simpa using ((hasDerivAt_id' w).const_mul s).const_add L
    · simpa using (hasDerivAt_id' w).const_mul z

private theorem force {b : E → ℝ} {L T s z : ℝ} (hn : s^2 + z^2 = 1)
    (hl : Link b ![0, 0, L, 0] ![T, 0, L+s*T, z*T]) :
    ∃ (t x : ℝ → ℝ) (a d : ℝ), a ≤ d ∧ t a = 0 ∧ t d = T ∧ x a = 0 ∧ x d = 0 ∧
      AbsolutelyContinuousOnInterval t a d ∧ AbsolutelyContinuousOnInterval x a d ∧
      MapsTo t (Icc a d) (Icc 0 T) ∧
      ∀ᵐ w, w ∈ Icc a d → ∃ u : ℝ, 0 ≤ u ∧ HasDerivAt t u w ∧
        HasDerivAt x (b ![t w, x w, L + s*t w, z*t w] * u) w := by
  obtain ⟨c, a, d, had, ha, hd, hac, hc⟩ := hl
  let f (i : Fin 4) (w : ℝ) := c w i
  have ac (i : Fin 4) : AbsolutelyContinuousOnInterval (f i) a d :=
    (ContinuousLinearMap.proj i : E →L[ℝ] ℝ).lipschitzWith.comp_absolutelyContinuousOnInterval hac
  have hcone : ∀ᵐ w, w ∈ Icc a d → w ∈ Ioo a d ∧ ∃ v : E, HasDerivAt c v w ∧ 0 ≤ v 0 ∧
      0 ≤ v 0 - s*v 2 - z*v 3 ∧
      (v 0 - s*v 2 - z*v 3 = 0 → v 1 - b (c w) * v 0 = 0 ∧ v 2 = s*v 0 ∧ v 3 = z*v 0) := by
    filter_upwards [(ae_restrict_iff' measurableSet_Ioc).mp hc,
      (Ioo_ae_eq_Icc (a := a) (b := d) (μ := volume))] with w hw hmem h
    have hw' : w ∈ Ioo a d := hmem.mpr h
    obtain ⟨v, hv, hv0, hg⟩ := hw ⟨hw'.1, hw'.2.le⟩
    exact ⟨hw', v, hv, hv0, cone_rigidity hn hv0 hg⟩
  have mt : MonotoneOn (f 0) (Icc a d) := by
    apply ac_mono (ac 0)
    filter_upwards [hcone] with w hw h
    obtain ⟨_, v, hv, hv0, _⟩ := hw h
    exact ⟨_, hasDerivAt_pi.mp hv 0, hv0⟩
  have ha' := left_mem_Icc.mpr had
  have hd' := right_mem_Icc.mpr had
  refine ⟨f 0, f 1, a, d, had, by simp [f, ha], by simp [f, hd], by simp [f, ha],
    by simp [f, hd], ac 0, ac 1, ?_, ?_⟩
  · intro w hw
    simpa [f, ha, hd] using And.intro (mt ha' hw hw.1) (mt hw hd' hw.2)
  let D (w : ℝ) := f 0 w - s*f 2 w - z*f 3 w
  have hD (w : ℝ) (v : E) (hv : HasDerivAt c v w) :
      HasDerivAt D (v 0 - s*v 2 - z*v 3) w :=
    ((hasDerivAt_pi.mp hv 0).sub ((hasDerivAt_pi.mp hv 2).const_mul s)).sub
      ((hasDerivAt_pi.mp hv 3).const_mul z)
  have md : MonotoneOn D (Icc a d) := by
    apply ac_mono (((ac 0).sub ((ac 2).const_mul s)).sub ((ac 3).const_mul z))
    filter_upwards [hcone] with w hw h
    obtain ⟨_, v, hv, _, hp, _⟩ := hw h
    exact ⟨_, hD w v hv, hp⟩
  have he : D d = D a := by
    simp [D, f, ha, hd]
    linear_combination -T * hn
  have constD (w : ℝ) (hw : w ∈ Icc a d) : D w = D a :=
    le_antisymm ((md hw hd' hw.2).trans_eq he) (md ha' hw hw.1)
  have heq : ∀ᵐ w, w ∈ Icc a d → ∃ v : E, HasDerivAt c v w ∧ 0 ≤ v 0 ∧
      v 1 = b (c w) * v 0 ∧ v 2 = s*v 0 ∧ v 3 = z*v 0 := by
    filter_upwards [hcone] with w hw h
    obtain ⟨ho, v, hv, hv0, _, hforce⟩ := hw h
    have hd0 : HasDerivAt D 0 w := (hasDerivAt_const w (D a)).congr_of_eventuallyEq (by
      filter_upwards [Ioo_mem_nhds ho.1 ho.2] with q hq
      exact constD q ⟨hq.1.le, hq.2.le⟩)
    obtain ⟨hx, hy, hz⟩ := hforce ((hD w v hv).unique hd0)
    exact ⟨v, hv, hv0, sub_eq_zero.mp hx, hy, hz⟩
  have affine (i : Fin 4) (m : ℝ)
      (hi : ∀ v : E, v 2 = s*v 0 → v 3 = z*v 0 → v i = m*v 0) :
      ∀ w ∈ Icc a d, c w i = c a i + m*c w 0 := by
    obtain ⟨C, hC⟩ := ((ac i).sub ((ac 0).const_mul m)).const_of_ae_hasDerivAt_zero (by
      rw [uIcc_of_le had]
      filter_upwards [heq] with w hw h
      obtain ⟨v, hv, _, _, hy, hz⟩ := hw h
      simpa only [hi v hy hz, sub_self] using
        (hasDerivAt_pi.mp hv i).sub ((hasDerivAt_pi.mp hv 0).const_mul m))
    rw [uIcc_of_le had] at hC
    intro w hw
    have h := (hC w hw).trans (hC a ha').symm
    simp [f, ha] at h ⊢
    linarith
  filter_upwards [heq] with w hw h
  obtain ⟨v, hv, hv0, hx, _, _⟩ := hw h
  have hcw : c w = ![f 0 w, f 1 w, L + s*f 0 w, z*f 0 w] := by
    have hy := affine 2 s (fun _ y _ => y) w h
    have hz := affine 3 z (fun _ _ z => z) w h
    ext i
    fin_cases i
    · rfl
    · rfl
    · simpa [ha, f] using hy
    · simpa [ha, f] using hz
  refine ⟨v 0, hv0, hasDerivAt_pi.mp hv 0, ?_⟩
  rw [← hcw, ← hx]
  exact hasDerivAt_pi.mp hv 1

private theorem pullback {T a d : ℝ} {t W : ℝ → ℝ} (hT : 0 < T) (had : a ≤ d)
    (ht : AbsolutelyContinuousOnInterval t a d) (hta : t a = 0) (htd : t d = T)
    (hmap : MapsTo t (Icc a d) (Icc 0 T)) (hW : ContinuousOn W (Icc 0 T)) :
    ∃ F : ℝ → ℝ, AbsolutelyContinuousOnInterval F a d ∧ F a = 0 ∧
      F d = (∫ u in (0 : ℝ)..T, W u) ∧
      ∀ w ∈ Icc a d, ∀ v : ℝ, HasDerivAt t v w → HasDerivAt F (W (t w) * v) w := by
  let U (u : ℝ) := W (projIcc 0 T hT.le u)
  have hu : Continuous U := hW.comp_continuous
    (continuous_subtype_val.comp continuous_projIcc) (fun u => (projIcc 0 T hT.le u).property)
  have he (u : ℝ) (h : u ∈ Icc 0 T) : U u = W u := by simp [U, projIcc_of_mem hT.le h]
  let P (x : ℝ) := ∫ u in (0 : ℝ)..x, U u
  have hp (x : ℝ) : HasDerivAt P (U x) x :=
    intervalIntegral.integral_hasDerivAt_right (hu.intervalIntegrable _ _)
      (hu.stronglyMeasurableAtFilter _ _) hu.continuousAt
  refine ⟨P ∘ t, ?_, by simp [hta, P], ?_, ?_⟩
  · obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hW
    have hl : LipschitzOnWith (Real.toNNReal M) P (Icc 0 T) := by
      apply (convex_Icc _ _).lipschitzOnWith_of_nnnorm_hasDerivWithin_le
        (fun x _ => (hp x).hasDerivWithinAt)
      intro x hx
      rw [he x hx]
      exact_mod_cast (hM x hx).trans (Real.le_coe_toNNReal M)
    exact hl.comp_absolutelyContinuousOnInterval (by rwa [uIcc_of_le had]) ht
  · simp only [Function.comp_apply, htd, P]
    exact intervalIntegral.integral_congr (by rw [uIcc_of_le hT.le]; exact fun u h => he u h)
  · intro w hw v hv
    rw [← he _ (hmap hw)]
    exact (hp _).comp w hv

theorem remote_shadow {V X : ℝ → ℝ} {T σ R : ℝ}
    (hT : 0 < T) (hσ : 0 < σ) (hR : 0 < R)
    (hV : ContinuousOn V (Icc 0 T)) (hX : ContinuousOn X (Icc 0 T))
    (hne : ∃ t ∈ Icc 0 T, V t ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, ∃ z : ℝ, 0 < z ∧ s^2 + z^2 = 1 ∧
      ∀ᶠ L : ℝ in atTop,
        let p : E := ![0, 0, L, 0]
        let q : E := ![T, 0, L + s*T, z*T]
        Link 0 p q ∧ ¬ Link (shift V X σ R) p q := by
  obtain ⟨s, hs, hI⟩ := shadow_transform hT hσ hV hne
  let z := Real.sqrt (1 - s^2)
  have hz2 : 0 < 1 - s^2 := by nlinarith [hs.1, hs.2]
  have hz : 0 < z := Real.sqrt_pos.mpr hz2
  have hn : s^2 + z^2 = 1 := by rw [show z^2 = _ from Real.sq_sqrt hz2.le]; ring
  refine ⟨s, hs, z, hz, hn, ?_⟩
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hV
  obtain ⟨N, hN⟩ := isCompact_Icc.exists_bound_of_continuousOn hX
  simp only [Real.norm_eq_abs] at hM hN
  have hM0 := (abs_nonneg _).trans (hM 0 (left_mem_Icc.mpr hT.le))
  let W (u : ℝ) := V u * Real.exp (-2 * σ * s * u)
  let K := 4 * Real.cosh (σ * R)^2
  have hK : 0 < K := by have := Real.cosh_pos (σ * R); unfold K; positivity
  have hpos : 0 < |K * (∫ u in (0:ℝ)..T, W u)| := abs_pos.mpr (mul_ne_zero hK.ne' hI)
  obtain ⟨ε, he, hε⟩ := exists_pos_mul_lt hpos (M * T)
  filter_upwards [shadow_tail hσ hR ((M*T + N)^2 + (z*T)^2) he] with L hL
  refine ⟨flat_link hT.le hn L, ?_⟩
  intro hl
  obtain ⟨t, x, a, d, had, ta, td, xa, xd, ht, hx, hmap, hv⟩ := force hn hl
  have bound (w : ℝ) (hw : w ∈ Icc a d) : |x w| ≤ M*T := by
    have est : |x w - x a| ≤ M * (t w - t a) := by
      apply ac_estimate hx ht _ w hw
      filter_upwards [hv] with r hr h
      obtain ⟨v, hv0, htv, hxv⟩ := hr h
      refine ⟨_, _, hxv, htv, ?_⟩
      simp only [shift, Matrix.cons_val_zero, abs_mul, abs_of_nonneg hv0]
      exact mul_le_mul_of_nonneg_right ((mul_le_of_le_one_right (abs_nonneg _)
        (shadow_bound hσ hR _)).trans (hM _ (hmap h))) hv0
    rw [xa, ta, sub_zero, sub_zero] at est
    exact est.trans (mul_le_mul_of_nonneg_left (hmap hw).2 hM0)
  obtain ⟨F, hF, Fa, Fd, hF'⟩ := pullback hT had ht ta td hmap
    (show ContinuousOn W (Icc 0 T) from hV.mul (by fun_prop))
  let A := Real.exp (2 * σ * L)
  have err : |(A * x d - K * F d) - (A * x a - K * F a)| ≤ (M*ε)*(t d - t a) := by
    apply ac_estimate ((hx.const_mul A).sub (hF.const_mul K)) ht _ d (right_mem_Icc.mpr had)
    filter_upwards [hv] with w hw h
    obtain ⟨v, hv0, htv, hxv⟩ := hw h
    refine ⟨_, _, (hxv.const_mul A).sub ((hF' w h v htv).const_mul K), htv, ?_⟩
    have htw := hmap h
    let D := (x w - X (t w))^2 + (z * t w)^2
    have hD : D ≤ (M*T + N)^2 + (z*T)^2 := by
      apply add_le_add
      · apply sq_le_sq.mpr
        exact (abs_sub _ _).trans ((add_le_add (bound w h) (hN _ htw)).trans (le_abs_self _))
      · exact pow_le_pow_left₀ (mul_nonneg hz.le htw.1)
          (mul_le_mul_of_nonneg_left htw.2 hz.le) _
    have htail := hL (s*t w) D (mul_nonneg hs.1.le htw.1) hD (by unfold D; positivity)
    let f := shape σ R (Real.sqrt ((L+s*t w)^2 + D))
    have hshift : shift V X σ R ![t w, x w, L + s*t w, z*t w] = V (t w) * f := by
      change V (t w) * shape σ R (Real.sqrt ((x w - X (t w))^2 +
        (L+s*t w)^2 + (z*t w)^2)) = _
      rw [show (x w - X (t w))^2 + (L + s*t w)^2 + (z*t w)^2 =
        (L + s*t w)^2 + ((x w - X (t w))^2 + (z*t w)^2) by ring]
    rw [hshift]
    have factor : A * (V (t w) * f * v) - K * (W (t w) * v) =
        V (t w) * (A * f - K * Real.exp (-2 * σ * (s * t w))) * v := by
      unfold W
      rw [← mul_assoc (-2 * σ) s (t w)]
      ring
    rw [factor, abs_mul, abs_mul, abs_of_nonneg hv0]
    exact mul_le_mul_of_nonneg_right (mul_le_mul (hM _ htw) htail (abs_nonneg _) hM0) hv0
  simp only [xa, xd, ta, td, Fa, Fd, mul_zero, zero_sub, sub_zero, abs_neg] at err
  exact hε.not_ge (err.trans_eq (by ring))

#print axioms remote_shadow

end Shadow
end
