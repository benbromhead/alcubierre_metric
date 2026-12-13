import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Plane

abbrev E := Fin 4 → ℝ
abbrev P := Fin 2 → ℝ
abbrev Shift := E → P

def pt (t : ℝ) (u : P) (z : ℝ) : E := ![t, u 0, u 1, z]

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 - b p 0 * v 0) * (w 1 - b p 0 * w 0) +
  (v 2 - b p 1 * v 0) * (w 2 - b p 1 * w 0) + v 3 * w 3

def normal (b : Shift) (p : E) : E := pt 1 (b p) 0

def TimelikeAC (b : Shift) (c : ℝ → E) (a d : ℝ) : Prop :=
  a < d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ s ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v s ∧
    g b (c s) v v < 0 ∧ g b (c s) v (normal b (c s)) < 0

def alcShape (v σ R s : ℝ) := v *
  ((Real.tanh (σ * (Real.sqrt s + R)) - Real.tanh (σ * (Real.sqrt s - R))) /
   (2 * Real.tanh (σ * R)))

def flight (V X : ℝ → ℝ) (σ R : ℝ) : Shift := fun p =>
  ![V (p 0) * alcShape 1 σ R ((p 1 - X (p 0))^2 + p 2^2 + p 3^2), 0]

-- The closed future cone includes pauses. No choice of time parameter is required.
def CausalAC (b : Shift) (c : ℝ → E) (a d : ℝ) : Prop :=
  a ≤ d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ w ∂volume.restrict (Ioc a d), ∃ z : E, HasDerivAt c z w ∧
    g b (c w) z z ≤ 0 ∧ g b (c w) z (normal b (c w)) ≤ 0

def ground (x Y t : ℝ) : E := ![t,x,Y,0]
def cabin (X : ℝ → ℝ) (t : ℝ) : E := ![t,X t,0,0]

def Link (b : Shift) (p q : E) : Prop :=
  ∃ (c : ℝ → E) (a d : ℝ), CausalAC b c a d ∧ c a = p ∧ c d = q

def FrontBarrier (V X : ℝ → ℝ) (σ R v s u : ℝ) : Prop :=
  let b := flight V X σ R
  ∃ ρ : ℝ, 0 < ρ ∧ v * (1 - alcShape 1 σ R (ρ ^ 2)) = 1 ∧
    (∀ r : ℝ, 0 < r → v * (1 - alcShape 1 σ R (r ^ 2)) = 1 → r = ρ) ∧
    (let γ := fun t => pt t ![X t + ρ, 0] 0
     let z := pt 1 ![v, 0] 0
     ∀ t ∈ Icc s u, HasDerivAt γ z t ∧ g b (γ t) z z = 0 ∧
       g b (γ t) z (normal b (γ t)) < 0 ∧ z 1 - b (γ t) 0 * z 0 = z 0) ∧
    (∀ t ∈ Icc s u, ∀ p : E, p 0 ∈ Icc t u → ρ ≤ p 1 - X (p 0) → ¬ Link b (cabin X t) p) ∧
    ∀ (c : ℝ → E) (a d : ℝ), CausalAC b c a d → s ≤ c a 0 → c d 0 ≤ u →
      c a 1 - X (c a 0) < ρ → ∀ w ∈ Icc a d, c w 1 - X (c w 0) < ρ


def rate (b : Shift) (c : ℝ → E) (t : ℝ) :=
  Real.sqrt (-g b (c t) (deriv c t) (deriv c t))

def elapsed (b : Shift) (c : ℝ → E) (a d : ℝ) := ∫ t in a..d, rate b c t

def GroundClocks (b : Shift) (Y δ : ℝ) : Prop :=
  ∀ x : ℝ,
    (∀ t, |b (ground x Y t) 0| < min δ (1/2) ∧
      g b (ground x Y t) (deriv (ground x Y) t) (deriv (ground x Y) t) < 0 ∧
      g b (ground x Y t) (deriv (ground x Y) t) (normal b (ground x Y t)) < 0) ∧
    ∀ a d : ℝ, a < d → TimelikeAC b (ground x Y) a d ∧
      (d - a) * (1 - min δ (1/2)) ≤ elapsed b (ground x Y) a d ∧
      elapsed b (ground x Y) a d ≤ d - a


def ExteriorLink (b : Shift) (Y : ℝ) (p q : E) : Prop :=
  ∃ (c : ℝ → E) (a d : ℝ), CausalAC b c a d ∧ c a = p ∧ c d = q ∧
    ∀ w ∈ Icc a d, Y^2 ≤ c w 2 ^ 2 + c w 3 ^ 2

def GroundComparison (b : Shift) (d Y δ : ℝ) : Prop :=
  let η := min δ (1/2)
  ∀ T U W : ℝ, ExteriorLink b Y (ground 0 Y T) (ground d Y U) →
    ExteriorLink b Y (ground d Y U) (ground 0 Y W) →
    2*d*(1-η)/(1+η) ≤ elapsed b (ground 0 Y) T W

-- The exterior comparison class is nonempty for every departure time.
def ExteriorTrips (b : Shift) (d Y : ℝ) : Prop :=
  ∀ T : ℝ, ExteriorLink b Y (ground 0 Y T) (ground d Y (T+2*d)) ∧
    ExteriorLink b Y (ground d Y (T+2*d)) (ground 0 Y (T+4*d))

def LightLeg (b : Shift) (c : ℝ → E) (a d : ℝ) (p q : E) : Prop :=
  c a = p ∧ c d = q ∧ a < d ∧ CausalAC b c a d ∧
  ∀ t ∈ Icc a d, HasDerivAt c (deriv c t) t ∧
    g b (c t) (deriv c t) (deriv c t) = 0 ∧ g b (c t) (deriv c t) (normal b (c t)) < 0

-- A sharp calibration in the actual initial flat region, using the same worldlines.
def InitialRadar (b : Shift) (d Y : ℝ) : Prop :=
  ∀ T : ℝ, T ≤ 0 →
    LightLeg b (fun t => ground (t - (T-2*d)) Y t) (T-2*d) (T-d)
      (ground 0 Y (T-2*d)) (ground d Y (T-d)) ∧
    LightLeg b (fun t => ground (T - t) Y t) (T-d) T (ground d Y (T-d)) (ground 0 Y T) ∧
    elapsed b (ground 0 Y) (T-2*d) T = 2*d ∧
    ∀ U W : ℝ, Link b (ground 0 Y (T-2*d)) (ground d Y U) →
      Link b (ground d Y U) (ground 0 Y W) → T ≤ W

-- Coincidence includes the same coordinate-time tangent, not just the same event.
def Meets (c e : ℝ → E) (t : ℝ) : Prop := c t = e t ∧ deriv c t = deriv e t

def Voyage (b : Shift) (X : ℝ → ℝ) (d Y a f : ℝ) : Prop :=
  (∀ t, HasDerivAt (cabin X) (normal b (cabin X t)) t ∧
    g b (cabin X t) (deriv (cabin X) t) (deriv (cabin X) t) = -1) ∧
  ∃ y : ℝ → ℝ, ContDiff ℝ ∞ y ∧
    let c := fun t => ground (X t) (y t) t
    ContDiff ℝ ∞ c ∧
    (∀ t, y t ∈ Icc 0 Y ∧ |deriv y t| ≤ 2/3 ∧
      HasDerivAt c ![1,deriv X t,deriv y t,0] t ∧
      g b (c t) (deriv c t) (deriv c t) = -1 + (deriv y t)^2 ∧
      g b (c t) (deriv c t) (deriv c t) < 0 ∧
      g b (c t) (deriv c t) (normal b (c t)) < 0) ∧
    (∀ l r : ℝ, l < r → TimelikeAC b c l r) ∧
    (∀ t ≤ -2*Y, Meets c (ground 0 Y) t) ∧
    (∀ t : ℝ, t ∈ Icc 0 a ∨ t ∈ Icc (a+4*Y) f → Meets c (cabin X) t) ∧
    Meets c (ground d Y) (a+2*Y) ∧
    (∀ t ≥ f+2*Y, Meets c (ground 0 Y) t)

def pulse (H t : ℝ) := Real.smoothTransition t - Real.smoothTransition (t-H)

def Planned (V X : ℝ → ℝ) (d Y a f v s u : ℝ) : Prop :=
  s = 1 ∧ a = u+1 ∧ d = v*u ∧ f = (a+4*Y)+a ∧
  (∀ t, V t = v * (pulse u t - pulse u (t-(a+4*Y)))) ∧
  (∀ t ∈ Icc s u, V ((a+4*Y)+t) = -v) ∧
  MonotoneOn X (Iic a) ∧ AntitoneOn X (Ici (a+4*Y))

def OperationalMission : Prop :=
  ∀ σ R ε δ : ℝ, 0 < σ → 0 < R → 0 < ε → 0 < δ → ∀ L : ℝ,
    ∃ (V X : ℝ → ℝ) (d Y a f v s u : ℝ),
      ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧ ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧
      (∀ t, HasDerivAt X (V t) t) ∧ 0 < d ∧ L < d ∧ 0 < Y ∧ 0 < a ∧ a+4*Y < f ∧
      f+4*Y < ε*(2*d) ∧ (∀ t ≤ 0, X t = 0 ∧ V t = 0) ∧
      (∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0) ∧ (∀ t ≥ f, X t = 0 ∧ V t = 0) ∧
      1 < v ∧ 0 < s ∧ s < u ∧ L < u-s ∧ u < a ∧ (∀ t ∈ Icc s u, V t = v) ∧
      Planned V X d Y a f v s u ∧
      let b := flight V X σ R
      ContDiff ℝ ∞ b ∧
      (∀ p : E, p 0 ≤ 0 ∨ p 0 ∈ Icc a (a+4*Y) ∨ f ≤ p 0 → b p = 0) ∧
      GroundClocks b Y δ ∧ GroundComparison b d Y δ ∧ ExteriorTrips b d Y ∧
      InitialRadar b d Y ∧ Voyage b X d Y a f ∧
      0 < elapsed b (ground 0 Y) (-2*Y) (f+2*Y) ∧
      elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ε * elapsed b (ground 0 Y) (-2*Y-2*d) (-2*Y) ∧
      elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ε * (2*d*(1-min δ (1/2))/(1+min δ (1/2))) ∧
      FrontBarrier V X σ R v s u

open Real in
private theorem alcRatio (a b : ℝ) (hb : 0 < b) :
    (tanh (a + b) - tanh (a - b)) / (2 * tanh b) =
      cosh b ^ 2 / (sinh a ^ 2 + cosh b ^ 2) := by
  have hc := cosh_pos b
  have hs := sinh_pos_iff.mpr hb
  have hp := cosh_pos (a + b)
  have hm := cosh_pos (a - b)
  have hprod : cosh (a + b) * cosh (a - b) = sinh a ^ 2 + cosh b ^ 2 := by
    rw [cosh_add, cosh_sub, ← sq_sub_sq, mul_pow, mul_pow, cosh_sq a, cosh_sq b]
    ring
  rw [tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh,
    div_sub_div _ _ hp.ne' hm.ne', ← sinh_sub,
    show a + b - (a - b) = 2*b by ring, sinh_two_mul, ← hprod]
  field_simp

open Real in
theorem alcShape_eq {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (v : ℝ) :
    alcShape v σ R = fun s => (v * cosh (σ * R) ^ 2) /
        (sinh (σ * √s) ^ 2 + cosh (σ * R) ^ 2) := by
  funext s
  rw [alcShape, mul_add, mul_sub, alcRatio _ _ (mul_pos hσ hR), mul_div_assoc]

open Real FormalMultilinearSeries in
private theorem alcEvenCosh :
    ∃ f : ℝ → ℝ, ContDiff ℝ ∞ f ∧ (∀ x : ℝ, f (x^2) = cosh x) ∧ ∀ s, -1 ≤ f s := by
  let p := ofScalars ℝ (fun n => (1 : ℝ) / (Nat.factorial (2 * n) : ℝ))
  have hrad : p.radius = ⊤ := by
    apply p.radius_eq_top_of_summable_norm
    intro r
    refine ((hasSum_cosh (√(r : ℝ))).congr_fun ?_).summable
    intro n
    rw [pow_mul, sq_sqrt r.coe_nonneg]
    simp only [p, ofScalars_norm, Real.norm_eq_abs, abs_of_pos (by positivity :
      (0:ℝ) < 1 / (Nat.factorial (2 * n) : ℝ))]
    ring
  have hsq : ∀ x : ℝ, p.sum (x^2) = cosh x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cosh x).congr_fun ?_).tsum_eq
    intro n
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul]
    ring
  have hnegsq : ∀ x : ℝ, p.sum (-(x^2)) = cos x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cos x).congr_fun ?_).tsum_eq
    intro n
    rw [← neg_one_mul (x^2)]
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul, mul_pow]
    ring
  refine ⟨p.sum, contDiff_iff_contDiffAt.mpr ?_, hsq, ?_⟩
  · intro s
    apply ((p.hasFPowerSeriesOnBall (by rw [hrad]; exact ENNReal.zero_lt_top)).analyticAt_of_mem
      ?_).contDiffAt
    rw [Metric.mem_eball, hrad]
    exact (edist_ne_top _ _).lt_top
  · intro s
    rcases le_total 0 s with h | h
    · rw [← sq_sqrt h, hsq]
      exact le_trans (by norm_num : (-1:ℝ) ≤ 0) (cosh_pos _).le
    · rw [show s = -((√(-s))^2) by rw [sq_sqrt (neg_nonneg.mpr h), neg_neg], hnegsq]
      exact neg_one_le_cos _

open Real in
theorem alcSmoothExtension {v σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    ∃ F : ℝ → ℝ, ContDiff ℝ ∞ F ∧ ∀ s, 0 ≤ s → F s = alcShape v σ R s := by
  obtain ⟨f, hf, hsq, hlo⟩ := alcEvenCosh
  refine ⟨fun s => v * cosh (σ * R)^2 /
    ((f ((2 * σ)^2 * s) - 1) / 2 + cosh (σ * R)^2), ?_, ?_⟩
  · have h := sinh_pos_iff.mpr (mul_pos hσ hR)
    refine contDiff_const.div
      ((((hf.comp (contDiff_const.mul contDiff_id)).sub contDiff_const).div_const 2).add
        contDiff_const) ?_
    intro s
    rw [cosh_sq]
    exact ne_of_gt (by linarith [hlo ((2 * σ)^2 * s), sq_pos_of_pos h])
  · intro s hs
    rw [alcShape_eq hσ hR]
    dsimp only
    rw [show (2 * σ)^2 * s = (2 * (σ * √s))^2 by
      rw [← mul_assoc, mul_pow (2*σ), sq_sqrt hs], hsq, cosh_two_mul, cosh_sq (σ * √s)]
    ring

private theorem flight_smooth {V X : ℝ → ℝ} {σ R : ℝ} (hV : ContDiff ℝ ∞ V)
    (hX : ContDiff ℝ ∞ X) (hσ : 0 < σ) (hR : 0 < R) : ContDiff ℝ ∞ (flight V X σ R) := by
  obtain ⟨F, hF, he⟩ := alcSmoothExtension (v := 1) hσ hR
  let rad := fun p : E => (p 1 - X (p 0))^2 + p 2^2 + p 3^2
  have hx : ContDiff ℝ ∞ (fun p => flight V X σ R p 0) := by
    have heq : (fun p => flight V X σ R p 0) = fun p => V (p 0) * F (rad p) := by
      funext p
      rw [he _ (by unfold rad; positivity)]
      rfl
    rw [heq]
    unfold rad
    fun_prop
  apply contDiff_pi.mpr
  · intro i
    fin_cases i
    · exact hx
    · exact contDiff_const (c := (0 : ℝ))

open Real in
private theorem station_height {σ R M δ : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hM : 0 < M)
    (hδ : 0 < δ) : ∃ Y : ℝ, 0 < Y ∧ ∀ w r : ℝ, |w| ≤ M → Y^2 ≤ r →
      |w * alcShape 1 σ R r| < δ := by
  let C := cosh (σ * R)^2
  have hC : 0 < C := pow_pos (cosh_pos _) _
  obtain ⟨Y, hy⟩ := exists_gt (max 0 (arsinh (√(M*C/δ)) / σ))
  obtain ⟨hY, h⟩ := max_lt_iff.mp hy
  refine ⟨Y, hY, fun w r hw hr => ?_⟩
  have hs : √(M*C/δ) < sinh (σ * √r) := by
    apply (sinh_arsinh _).symm.trans_lt
    rw [sinh_lt_sinh]
    apply ((div_lt_iff₀ hσ).mp h).trans_le
    rw [mul_comm Y]
    exact mul_le_mul_of_nonneg_left ((le_sqrt hY.le (by nlinarith)).mpr hr) hσ.le
  have ht : M*C/δ < sinh (σ * √r)^2 + C := by
    nlinarith [sq_sqrt (show 0 ≤ M*C/δ by positivity), sqrt_nonneg (M*C/δ)]
  rw [alcShape_eq hσ hR, one_mul, ← mul_div_assoc]
  change |w * C / (sinh (σ * √r)^2 + C)| < δ
  rw [abs_div, abs_mul, abs_of_pos hC, abs_of_pos (by positivity : 0 < sinh (σ * √r)^2 + C),
    div_lt_iff₀ (by positivity), mul_comm δ]
  exact (mul_le_mul_of_nonneg_right hw hC.le).trans_lt ((div_lt_iff₀ hδ).mp ht)

open Real in
private theorem station_pulse {H : ℝ} (hH : 1 < H) :
    ∃ P W : ℝ → ℝ, ContDiff ℝ ∞ W ∧ (∀ t, HasDerivAt P (W t) t) ∧
      (∀ t, |W t| ≤ 1) ∧ (∀ t ≤ 0, P t = 0 ∧ W t = 0) ∧
      (∀ t ≥ H+1, P t = H ∧ W t = 0) ∧ (∀ t ∈ Icc 1 H, W t = 1) ∧ W = pulse H := by
  let W := fun t => smoothTransition t - smoothTransition (t-H)
  let F := fun t : ℝ => ∫ x in (0 : ℝ)..t, smoothTransition x
  let P := fun t => F t - F (t-H)
  have hw : ContDiff ℝ ∞ smoothTransition := smoothTransition.contDiff
  have hi := fun a b => hw.continuous.intervalIntegrable a b (μ := volume)
  have dF (t : ℝ) : HasDerivAt F (smoothTransition t) t :=
    intervalIntegral.integral_hasDerivAt_right (hi 0 t)
      (hw.continuous.stronglyMeasurableAtFilter _ _) hw.continuous.continuousAt
  have eq (t : ℝ) : P t = ∫ x in t-H..t, smoothTransition x := by
    exact sub_eq_iff_eq_add'.mpr (intervalIntegral.integral_add_adjacent_intervals
      (hi 0 (t-H)) (hi (t-H) t)).symm
  refine ⟨P, W, hw.sub (hw.comp (contDiff_id.sub contDiff_const)), ?_, ?_, ?_, ?_, ?_, rfl⟩
  · intro t
    have h := (dF (t-H)).comp t ((hasDerivAt_id' t).sub_const H)
    rw [mul_one] at h
    exact (dF t).sub h
  · intro t
    unfold W
    exact abs_le.mpr (by constructor <;> linarith [smoothTransition.le_one t,
      smoothTransition.nonneg t, smoothTransition.le_one (t-H), smoothTransition.nonneg (t-H)])
  · intro t ht
    have hz : EqOn smoothTransition (fun _ => 0) (uIcc (t-H) t) := by
      rw [uIcc_of_le (by linarith : t-H ≤ t)]
      exact fun x hx => smoothTransition.zero_of_nonpos (hx.2.trans ht)
    rw [eq, intervalIntegral.integral_congr hz]
    simp [W, smoothTransition.zero_of_nonpos ht,
      smoothTransition.zero_of_nonpos (by linarith : t-H ≤ 0)]
  · intro t ht
    have hz : EqOn smoothTransition (fun _ => 1) (uIcc (t-H) t) := by
      rw [uIcc_of_le (by linarith : t-H ≤ t)]
      exact fun x hx => smoothTransition.one_of_one_le (le_trans (by linarith : 1 ≤ t-H) hx.1)
    rw [eq, intervalIntegral.integral_congr hz, intervalIntegral.integral_const]
    simp [W, smoothTransition.one_of_one_le (by linarith : 1 ≤ t),
      smoothTransition.one_of_one_le (by linarith : 1 ≤ t-H)]
  · intro t ht
    simp [W, smoothTransition.one_of_one_le ht.1, smoothTransition.zero_of_nonpos (sub_nonpos.mpr ht.2)]

theorem station_program {σ R ε δ : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hε : 0 < ε) (hδ : 0 < δ) (L : ℝ) :
    ∃ (V X : ℝ → ℝ) (d Y a b v s u : ℝ),
      ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧ ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧
      (∀ t, HasDerivAt X (V t) t) ∧ 0 < d ∧ L < d ∧ 0 < Y ∧ 0 < a ∧ a+4*Y < b ∧
      b+4*Y < ε*(2*d) ∧ (∀ t ≤ 0, X t = 0 ∧ V t = 0) ∧
      (∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0) ∧ (∀ t ≥ b, X t = 0 ∧ V t = 0) ∧
      1 < v ∧ 0 < s ∧ s < u ∧ L < u-s ∧ u < a ∧ (∀ t ∈ Icc s u, V t = v) ∧
      Planned V X d Y a b v s u ∧
      ∀ x t : ℝ, |flight V X σ R ![t,x,Y,0] 0| < min δ (1/2) := by
  obtain ⟨v, hv⟩ := exists_gt (max 1 (3/ε))
  obtain ⟨hv1, hvε⟩ := max_lt_iff.mp hv
  have hv0 : 0 < v := by linarith
  obtain ⟨Y, hY, hbound⟩ := station_height hσ hR (show 0 < 2*v by positivity)
    (lt_min hδ (by norm_num : (0:ℝ) < 1/2))
  obtain ⟨H, h⟩ := exists_gt (max (L+1) (1+4*Y))
  obtain ⟨hL, hy⟩ := max_lt_iff.mp h
  have hH : 1 < H := by linarith
  obtain ⟨P, W, hw, dp, wlim, hstart, hend, hflat, hW⟩ := station_pulse hH
  let a := H+1
  let c := a+4*Y
  let b := c+a
  have ha : 0 < a := by unfold a; linarith
  have hc : H < c := by unfold c a; linarith
  let V := fun t => v * (W t - W (t-c))
  let X := fun t => v * (P t - P (t-c))
  have dv : ContDiff ℝ ∞ V := contDiff_const.mul (hw.sub (hw.comp (contDiff_id.sub contDiff_const)))
  have dx (t : ℝ) : HasDerivAt X (V t) t := by
    have d := (dp (t-c)).comp t ((hasDerivAt_id' t).sub_const c)
    rw [mul_one] at d
    exact ((dp t).sub d).const_mul v
  have sx : ContDiff ℝ ∞ X := by
    rw [contDiff_infty_iff_deriv]
    exact ⟨fun t => (dx t).differentiableAt, (show deriv X = V from funext fun t => (dx t).deriv) ▸ dv⟩
  have hinit (t : ℝ) (ht : t ≤ 0) : X t = 0 ∧ V t = 0 := by
    obtain ⟨h₁,h₂⟩ := hstart t ht
    obtain ⟨h₃,h₄⟩ := hstart (t-c) (by linarith)
    simp [X,V,h₁,h₂,h₃,h₄]
  have hfin (t : ℝ) (ht : b ≤ t) : X t = 0 ∧ V t = 0 := by
    unfold b a at ht
    obtain ⟨h₁,h₂⟩ := hend t (by linarith)
    obtain ⟨h₃,h₄⟩ := hend (t-c) (by linarith)
    simp [X,V,h₁,h₂,h₃,h₄]
  have hout (t : ℝ) (ht : t ∉ Icc 0 b) : X t = 0 ∧ V t = 0 := by
    by_cases h : t ≤ 0
    · exact hinit t h
    · exact hfin t (le_of_not_ge fun hh => ht ⟨le_of_not_ge h,hh⟩)
  have hp (t : ℝ) (ht : t ∈ Icc 1 H) : V t = v := by
    simp [V, hflat t ht, (hstart (t-c) (sub_nonpos.mpr (ht.2.trans hc.le))).2]
  refine ⟨V, X, v*H, Y, a, b, v, 1, H, dv, HasCompactSupport.intro isCompact_Icc
    (fun t ht => (hout t ht).2), ?_, sx, HasCompactSupport.intro isCompact_Icc
    (fun t ht => (hout t ht).1), dx, mul_pos hv0 (by linarith), ?_, hY, ha, ?_, ?_,
    hinit, ?_, hfin, hv1, one_pos, hH, by linarith, by unfold a; linarith, hp, ?_, ?_⟩
  · intro heq
    exact hv0.ne' ((hp 1 ⟨le_rfl, hH.le⟩).symm.trans (congrFun heq 1))
  · nlinarith
  · change c < c+a
    linarith
  · have he := mul_lt_mul_of_pos_right ((div_lt_iff₀ hε).mp hvε) (show 0 < H by linarith)
    unfold b c a
    linarith
  · intro t ht
    obtain ⟨h₁,h₂⟩ := hend t ht.1
    obtain ⟨h₃,h₄⟩ := hstart (t-c) (sub_nonpos.mpr ht.2)
    simp [X,V,h₁,h₂,h₃,h₄]
  · have hw0 (t : ℝ) : 0 ≤ W t := by
      rw [hW, pulse]
      exact sub_nonneg.mpr (Real.smoothTransition.monotone (by linarith))
    have hxd : Differentiable ℝ X := fun t => (dx t).differentiableAt
    refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
    · intro t
      unfold V
      rw [hW]
    · intro t ht
      change v * (W (c+t) - W (c+t-c)) = -v
      rw [(hend (c+t) (by linarith [ht.1])).2, add_sub_cancel_left, hflat t ht]
      ring
    · apply monotoneOn_of_deriv_nonneg (convex_Iic a) hxd.continuous.continuousOn hxd.differentiableOn
      intro t ht
      have ht' : t ≤ a := mem_Iic.mp (interior_subset ht)
      rw [(dx t).deriv]
      unfold V
      rw [(hstart (t-c) (by unfold c; linarith)).2, sub_zero]
      exact mul_nonneg hv0.le (hw0 t)
    · apply antitoneOn_of_deriv_nonpos (convex_Ici c) hxd.continuous.continuousOn hxd.differentiableOn
      intro t ht
      have ht' : c ≤ t := mem_Ici.mp (interior_subset ht)
      rw [(dx t).deriv]
      unfold V
      rw [(hend t (by unfold c a at ht'; linarith)).2]
      exact mul_nonpos_of_nonneg_of_nonpos hv0.le (sub_nonpos.mpr (hw0 _))
  · intro x t
    change |V t * alcShape 1 σ R ((x - X t)^2 + Y^2 + (0:ℝ)^2)| < _
    apply hbound
    · unfold V
      rw [abs_mul, abs_of_pos hv0]
      calc
        _ ≤ v * (|W t| + |W (t-c)|) := mul_le_mul_of_nonneg_left (abs_sub _ _) hv0.le
        _ ≤ 2*v := by nlinarith [wlim t, wlim (t-c)]
    · nlinarith [sq_nonneg (x - X t)]

theorem station_offset {Y : ℝ} (hY : 0 < Y) :
    ∃ F : ℝ → ℝ, ContDiff ℝ ∞ F ∧ (∀ t ≤ 0, F t = 0 ∧ deriv F t = 0) ∧
      (∀ t ≥ 2*Y, F t = Y ∧ deriv F t = 0) ∧
      ∀ t, 0 ≤ F t ∧ F t ≤ Y ∧ 0 ≤ deriv F t ∧ deriv F t ≤ 2/3 := by
  obtain ⟨P, W, hw, dp, wlim, hstart, hend, _, hW⟩ := station_pulse (by norm_num : (1:ℝ) < 3)
  let F := fun t => Y/3 * P (2/Y * t)
  have d (t : ℝ) : HasDerivAt F (2/3 * W (2/Y * t)) t := by
    have h := ((dp (2/Y * t)).comp t ((hasDerivAt_id' t).const_mul (2/Y))).const_mul (Y/3)
    rw [show Y/3 * (W (2/Y * t) * (2/Y * 1)) = 2/3 * W (2/Y * t) by field_simp] at h
    exact h
  have ds : Differentiable ℝ F := fun t => (d t).differentiableAt
  have dv (t : ℝ) : 0 ≤ deriv F t ∧ deriv F t ≤ 2/3 := by
    rw [(d t).deriv]
    have h₁ : 0 ≤ W (2/Y * t) := by
      rw [hW, pulse]
      exact sub_nonneg.mpr (Real.smoothTransition.monotone (by linarith))
    have h₂ := (abs_le.mp (wlim (2/Y * t))).2
    constructor <;> linarith
  have hm := monotone_of_deriv_nonneg ds (fun t => (dv t).1)
  have h₀ (t : ℝ) (ht : t ≤ 0) : F t = 0 ∧ deriv F t = 0 := by
    obtain ⟨h₁,h₂⟩ := hstart (2/Y * t) (mul_nonpos_of_nonneg_of_nonpos (by positivity) ht)
    rw [(d t).deriv]
    simp [F, h₁, h₂]
  have h₁ (t : ℝ) (ht : 2*Y ≤ t) : F t = Y ∧ deriv F t = 0 := by
    have he : 3+1 ≤ 2/Y * t := by rw [div_mul_eq_mul_div, le_div_iff₀ hY]; linarith
    obtain ⟨h₂,h₃⟩ := hend (2/Y * t) he
    rw [(d t).deriv]
    simp [F, h₂, h₃]
  refine ⟨F, contDiff_infty_iff_deriv.mpr ⟨ds, ?_⟩, h₀, h₁, fun t => ⟨?_, ?_, dv t⟩⟩
  · rw [show deriv F = fun t => 2/3 * W (2/Y * t) from funext fun t => (d t).deriv]
    exact contDiff_const.mul (hw.comp (contDiff_const.mul contDiff_id))
  · rcases le_total t 0 with h|h
    · exact (h₀ t h).1.symm.le
    · exact (h₀ 0 le_rfl).1.symm.le.trans (hm h)
  · rcases le_total t (2*Y) with h|h
    · exact (hm h).trans (h₁ (2*Y) le_rfl).1.le
    · exact (h₁ t h).1.le



open Real in
private theorem front_root {σ R v : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) :
    ∃ ρ : ℝ, 0 < ρ ∧ v * (1 - alcShape 1 σ R (ρ ^ 2)) = 1 ∧
      ∀ r : ℝ, 0 < r → v * (1 - alcShape 1 σ R (r ^ 2)) = 1 → r = ρ := by
  have hv' : 0 < v - 1 := sub_pos.mpr hv
  have hC := cosh_pos (σ * R)
  let y := cosh (σ * R) / √(v - 1)
  have hy : 0 < y := div_pos hC (sqrt_pos_of_pos hv')
  have hroot (r : ℝ) (hr : 0 < r) :
      v * (1 - alcShape 1 σ R (r ^ 2)) = 1 ↔ sinh (σ * r) = y := by
    simp only [alcShape_eq hσ hR, sqrt_sq hr.le, one_mul]
    rw [← sq_eq_sq₀ (sinh_pos_iff.mpr (mul_pos hσ hr)).le hy.le]
    unfold y
    rw [div_pow, sq_sqrt hv'.le, eq_div_iff hv'.ne']
    have hden : 0 < sinh (σ * r) ^ 2 + cosh (σ * R) ^ 2 := by positivity
    rw [one_sub_div hden.ne', ← mul_div_assoc, div_eq_iff hden.ne']
    constructor <;> intro he <;> linarith
  let ρ := arsinh y / σ
  have hρ : 0 < ρ := div_pos (arsinh_pos_iff.mpr hy) hσ
  have hs : sinh (σ * ρ) = y := by rw [show σ * ρ = arsinh y from mul_div_cancel₀ _ hσ.ne', sinh_arsinh]
  refine ⟨ρ, hρ, (hroot ρ hρ).mpr hs, ?_⟩
  intro r hr he
  exact mul_left_cancel₀ hσ.ne' (sinh_strictMono.injective (((hroot r hr).mp he).trans hs.symm))

open Real in
private theorem front_profile {σ R v : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hv : 0 < v) :
    ContDiff ℝ 1 (fun q : ℝ => v * alcShape 1 σ R (q ^ 2)) ∧
    ∀ q y z : ℝ, v * alcShape 1 σ R (q ^ 2 + y ^ 2 + z ^ 2) ≤ v * alcShape 1 σ R (q ^ 2) := by
  have hC := cosh_pos (σ * R)
  rw [alcShape_eq hσ hR]
  have hsq (q : ℝ) : sinh (σ * √(q ^ 2)) ^ 2 = sinh (σ * q) ^ 2 := by
    rw [sqrt_sq_eq_abs, ← sq_abs (sinh (σ * q)), abs_sinh, abs_mul, abs_of_pos hσ]
  constructor
  · simp_rw [hsq]
    exact contDiff_const.mul (contDiff_const.div
      ((((contDiff_const.mul contDiff_id).sinh).pow 2).add contDiff_const) (by intro q; dsimp; positivity))
  · intro q y z
    apply mul_le_mul_of_nonneg_left _ hv.le
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    apply add_le_add_left
    apply (sq_le_sq₀ (by positivity) (by positivity)).mpr
    apply sinh_le_sinh.mpr
    apply mul_le_mul_of_nonneg_left _ hσ.le
    exact sqrt_le_sqrt (by nlinarith [sq_nonneg y, sq_nonneg z])

private theorem front_monotone {f : ℝ → ℝ} {a d : ℝ} (had : a ≤ d)
    (hac : AbsolutelyContinuousOnInterval f a d)
    (h : ∀ᵐ w ∂volume.restrict (Ioc a d), 0 ≤ deriv f w) : MonotoneOn f (Icc a d) := by
  intro x hx y hy hxy
  have hac' := hac.mono (c := x) (d := y) (by
    rw [uIcc_of_le hxy, uIcc_of_le had]
    exact Icc_subset_Icc hx.1 hy.2)
  rw [← sub_nonneg, ← hac'.integral_deriv_eq_sub, intervalIntegral.integral_of_le hxy]
  exact integral_nonneg_of_ae (ae_restrict_of_ae_restrict_of_subset (Ioc_subset_Ioc hx.1 hy.2) h)

-- An AC integrating factor avoids dividing by the clock rate, even when it vanishes.
open Real in
private theorem front_comparison {T q F : ℝ → ℝ} {a d ρ : ℝ} (had : a ≤ d)
    (hT : AbsolutelyContinuousOnInterval T a d) (hq : AbsolutelyContinuousOnInterval q a d)
    (hF : ContDiff ℝ 1 F) (hstart : q a < ρ)
    (hineq : ∀ᵐ w ∂volume.restrict (Ioc a d), ∃ τ ξ : ℝ, HasDerivAt T τ w ∧
      HasDerivAt q ξ w ∧ 0 ≤ τ ∧ ξ ≤ (F (q w) - F ρ) * τ) : ∀ w ∈ Icc a d, q w < ρ := by
  have hqc : ContinuousOn q (Icc a d) := hq.continuousOn.mono Icc_subset_uIcc
  obtain ⟨K, hK⟩ := hF.locallyLipschitz.locallyLipschitzOn.exists_lipschitzOnWith_of_compact
    ((isCompact_Icc.image_of_continuousOn hqc).insert ρ)
  have hExp : ContDiff ℝ 1 (fun t : ℝ => exp (K * t)) := (contDiff_const.mul contDiff_id).exp
  obtain ⟨L, hL⟩ := hExp.locallyLipschitz.locallyLipschitzOn.exists_lipschitzOnWith_of_compact
    (isCompact_uIcc.image_of_continuousOn hT.continuousOn)
  let H := fun w => exp (K * T w) * (ρ - q w)
  have hH : AbsolutelyContinuousOnInterval H a d :=
    (hL.comp_absolutelyContinuousOnInterval (mapsTo_image T _) hT).mul
      (((LipschitzWith.const ρ).comp_absolutelyContinuousOnInterval hT).sub hq)
  intro w hw
  by_contra! hc
  have hhit : {x | x ∈ Icc a d ∧ ρ ≤ q x}.Nonempty := ⟨w, hw, hc⟩
  obtain ⟨m, ⟨hm, hmq⟩, hmin⟩ := (isCompact_Icc.of_isClosed_subset
    (isClosed_Icc.isClosed_le continuousOn_const hqc) (fun _ hx => hx.1)).exists_isLeast hhit
  have hbefore : ∀ x ∈ Icc a m, q x ≤ ρ := by
    intro x hx
    by_contra! hgt
    obtain ⟨y, hy, hyq⟩ := intermediate_value_Icc hx.1
      (hqc.mono (Icc_subset_Icc le_rfl (hx.2.trans hm.2))) (show ρ ∈ Icc (q a) (q x) from ⟨hstart.le, hgt.le⟩)
    have hmy : m ≤ y := hmin ⟨⟨hy.1, hy.2.trans (hx.2.trans hm.2)⟩, hyq.ge⟩
    exact hgt.ne (by rw [← le_antisymm hy.2 (hx.2.trans hmy), hyq])
  have hd : ∀ᵐ x ∂volume.restrict (Ioc a m), 0 ≤ deriv H x := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset (Ioc_subset_Ioc le_rfl hm.2) hineq,
      ae_restrict_mem measurableSet_Ioc] with x he hx
    obtain ⟨τ, ξ, hτ, hξ, hτ0, hbound⟩ := he
    have hk := hK.dist_le_mul (q x) (mem_insert_of_mem _ (mem_image_of_mem q
      (show x ∈ Icc a d from ⟨hx.1.le, hx.2.trans hm.2⟩))) ρ (mem_insert _ _)
    rw [Real.dist_eq, Real.dist_eq, abs_sub_comm (q x), abs_of_nonneg (sub_nonneg.mpr
      (hbefore x ⟨hx.1.le, hx.2⟩))] at hk
    have hgap := hbound.trans (mul_le_mul_of_nonneg_right ((le_abs_self _).trans hk) hτ0)
    have hder := ((hτ.const_mul (K : ℝ)).exp).mul (hξ.const_sub ρ)
    change 0 ≤ deriv ((fun x => exp (K * T x)) * (fun x => ρ - q x)) x
    rw [hder.deriv]
    nlinarith only [mul_nonneg (exp_pos (K * T x)).le (sub_nonneg.mpr hgap)]
  have hac := hH.mono (c := a) (d := m) (by
    rw [uIcc_of_le hm.1, uIcc_of_le had]
    exact Icc_subset_Icc le_rfl hm.2)
  have hmono := front_monotone hm.1 hac hd (left_mem_Icc.mpr hm.1) (right_mem_Icc.mpr hm.1) hm.1
  have ha : 0 < H a := mul_pos (exp_pos _) (sub_pos.mpr hstart)
  exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (exp_pos _).le (sub_nonpos.mpr hmq))) (ha.trans_le hmono)

private theorem front_cone {b : Shift} {p z : E} (hg : g b p z z ≤ 0)
    (hf : g b p z (normal b p) ≤ 0) : 0 ≤ z 0 ∧ z 1 - b p 0 * z 0 ≤ z 0 := by
  have ht : 0 ≤ z 0 := by simpa [g, normal, pt] using hf
  refine ⟨ht, le_of_sq_le_sq ?_ ht⟩
  unfold g at hg
  nlinarith only [hg, sq_nonneg (z 2 - b p 1 * z 0), sq_nonneg (z 3)]

theorem front_barrier {V X : ℝ → ℝ} {σ R v s u : ℝ} (hσ : 0 < σ) (hR : 0 < R)
    (hx : ∀ t, HasDerivAt X (V t) t) (hv : 1 < v) (_hsu : s < u)
    (hV : ∀ t ∈ Icc s u, V t = v) : FrontBarrier V X σ R v s u := by
  obtain ⟨ρ, hρ, he, hu⟩ := front_root hσ hR hv
  have hroot : v * alcShape 1 σ R (ρ ^ 2) = v - 1 := by linarith
  have exclude (c : ℝ → E) (a d : ℝ) (hc : CausalAC (flight V X σ R) c a d)
      (hs : s ≤ c a 0) (hu' : c d 0 ≤ u) (hstart : c a 1 - X (c a 0) < ρ) :
      ∀ w ∈ Icc a d, c w 1 - X (c w 0) < ρ := by
    obtain ⟨had, hac, hd⟩ := hc
    let T := fun x => c x 0
    let q := fun x => c x 1 - X (T x)
    have hcoord (i : Fin 4) : AbsolutelyContinuousOnInterval (fun x => c x i) a d :=
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).lipschitzWith.comp_absolutelyContinuousOnInterval hac
    have hT : AbsolutelyContinuousOnInterval T a d := hcoord 0
    have hmono : MonotoneOn T (Icc a d) := by
      apply front_monotone had hT
      filter_upwards [hd] with x he'
      obtain ⟨z, hz, hg, hf⟩ := he'
      exact (hasDerivAt_pi.mp hz 0).deriv.symm ▸ (front_cone hg hf).1
    have hmap : MapsTo T (Icc a d) (Icc s u) := by
      intro x hxx
      exact ⟨hs.trans (hmono (left_mem_Icc.mpr had) hxx hxx.1),
        (hmono hxx (right_mem_Icc.mpr had) hxx.2).trans hu'⟩
    have hLip : LipschitzOnWith ‖v‖₊ X (Icc s u) := by
      apply (convex_Icc s u).lipschitzOnWith_of_nnnorm_hasDerivWithin_le (f' := V)
      · exact fun t _ => (hx t).hasDerivWithinAt
      · intro t ht
        rw [hV t ht]
    have hq : AbsolutelyContinuousOnInterval q a d :=
      (hcoord 1).sub (hLip.comp_absolutelyContinuousOnInterval (by rwa [uIcc_of_le had]) hT)
    obtain ⟨hreg, hoff⟩ := front_profile hσ hR (zero_lt_one.trans hv)
    refine front_comparison had hT hq hreg hstart ?_
    filter_upwards [hd, ae_restrict_mem measurableSet_Ioc] with x he' hxx
    obtain ⟨z, hz, hg, hf⟩ := he'
    obtain ⟨ht, hb⟩ := front_cone hg hf
    have hplateau := hV (T x) (hmap (Ioc_subset_Icc_self hxx))
    have hxt := hx (T x)
    rw [hplateau] at hxt
    have htx : HasDerivAt T (z 0) x := hasDerivAt_pi.mp hz 0
    refine ⟨z 0, z 1 - v * z 0, htx, (hasDerivAt_pi.mp hz 1).sub (hxt.comp x htx), ht, ?_⟩
    change z 1 - V (T x) * alcShape 1 σ R (q x ^ 2 + c x 2 ^ 2 + c x 3 ^ 2) * z 0 ≤ z 0 at hb
    rw [hplateau] at hb
    rw [hroot]
    nlinarith only [hb, mul_le_mul_of_nonneg_right (hoff (q x) (c x 2) (c x 3)) ht]
  refine ⟨ρ, hρ, he, hu, ?_, ?_, exclude⟩
  · dsimp only
    intro t ht
    have htV := hV t ht
    refine ⟨hasDerivAt_pi.mpr ?_, ?_⟩
    · intro i
      fin_cases i
      · exact hasDerivAt_id' t
      · exact (htV ▸ hx t).add_const ρ
      · exact hasDerivAt_const t 0
      · exact hasDerivAt_const t 0
    · simp [flight, g, pt, normal, htV, hroot]
  · intro t ht p hp hfront hlink
    obtain ⟨c,a,d,hc,hstart,hend⟩ := hlink
    have hx0 := exclude c a d hc (by rw [hstart]; exact ht.1) (by rw [hend]; exact hp.2)
      (by rw [hstart]; simpa [cabin] using hρ) d (right_mem_Icc.mpr hc.1)
    rw [hend] at hx0
    exact hfront.not_gt hx0


private theorem exterior_speed {b : Shift} {Y η : ℝ} {p q : E}
    (hbound : ∀ x : E, Y^2 ≤ x 2 ^ 2 + x 3 ^ 2 → |b x 0| ≤ η)
    (hl : ExteriorLink b Y p q) : |q 1 - p 1| ≤ (1+η)*(q 0 - p 0) := by
  obtain ⟨c, a, d, ⟨had,hac,hv⟩, rfl,rfl,he⟩ := hl
  have hcoord (i : Fin 4) : AbsolutelyContinuousOnInterval (fun x => c x i) a d :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).lipschitzWith.comp_absolutelyContinuousOnInterval hac
  rw [← (hcoord 1).integral_deriv_eq_sub, ← (hcoord 0).integral_deriv_eq_sub,
    ← intervalIntegral.integral_const_mul]
  refine (intervalIntegral.abs_integral_le_integral_abs had).trans
    (intervalIntegral.integral_mono_ae_restrict had (hcoord 1).intervalIntegrable_deriv.abs
      ((hcoord 0).intervalIntegrable_deriv.const_mul (1+η)) ?_)
  rw [restrict_Ioc_eq_restrict_Icc] at hv
  filter_upwards [hv, ae_restrict_mem measurableSet_Icc] with t ht hmem
  obtain ⟨z,hz,hg,hf⟩ := ht
  rw [(hasDerivAt_pi.mp hz 1).deriv, (hasDerivAt_pi.mp hz 0).deriv]
  have hz0 := (front_cone hg hf).1
  have hcone : |z 1 - b (c t) 0 * z 0| ≤ z 0 := by
    apply abs_le_of_sq_le_sq _ hz0
    unfold g at hg
    nlinarith only [hg, sq_nonneg (z 2 - b (c t) 1 * z 0), sq_nonneg (z 3)]
  calc
    |z 1| ≤ |z 1 - b (c t) 0 * z 0| + |b (c t) 0 * z 0| := by
      simpa using abs_sub_le (z 1) (b (c t) 0 * z 0) 0
    _ ≤ z 0 + η * z 0 := by
      rw [abs_mul, abs_of_nonneg hz0]
      exact add_le_add hcone (mul_le_mul_of_nonneg_right (hbound _ (he t hmem)) hz0)
    _ = (1+η)*z 0 := by ring

open Real in
theorem ground_comparison {V X : ℝ → ℝ} {σ R d Y δ : ℝ} (hσ : 0 < σ) (hR : 0 < R)
    (hd : 0 < d) (hδ : 0 < δ) (hclock : GroundClocks (flight V X σ R) Y δ) :
    GroundComparison (flight V X σ R) d Y δ := by
  let η := min δ (1/2)
  have hbound (p : E) (hy : Y^2 ≤ p 2 ^ 2 + p 3 ^ 2) : |flight V X σ R p 0| ≤ η := by
    refine le_trans ?_ (((hclock (X (p 0))).1 (p 0)).1.le)
    have hC := cosh_pos (σ * R)
    change |V (p 0) * alcShape 1 σ R ((p 1 - X (p 0))^2 + p 2^2 + p 3^2)| ≤
      |V (p 0) * alcShape 1 σ R ((X (p 0) - X (p 0))^2 + Y^2 + 0^2)|
    simp only [sub_self, zero_pow (by decide : 2 ≠ 0), zero_add, add_zero, abs_mul, alcShape_eq hσ hR]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    rw [abs_of_nonneg (by positivity), abs_of_nonneg (by positivity)]
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    apply add_le_add_left
    apply (sq_le_sq₀ (by positivity) (by positivity)).mpr
    apply sinh_le_sinh.mpr
    apply mul_le_mul_of_nonneg_left _ hσ.le
    exact sqrt_le_sqrt (by linarith [sq_nonneg (p 1 - X (p 0))])
  dsimp only [GroundComparison]
  intro T U W hout hback
  have h1 : d ≤ (1+η)*(U-T) := by
    simpa [ground, abs_of_pos hd] using exterior_speed hbound hout
  have h2 : d ≤ (1+η)*(W-U) := by
    simpa [ground, abs_of_pos hd] using exterior_speed hbound hback
  have hη : 0 < 1+η := by unfold η; positivity
  have htotal : 2*d/(1+η) ≤ W-T := (div_le_iff₀ hη).mpr (by linarith)
  have hTW : T < W := sub_pos.mp (lt_of_lt_of_le (by positivity) htotal)
  refine le_trans ?_ (((hclock 0).2 T W hTW).2.1)
  rw [mul_div_right_comm]
  exact mul_le_mul_of_nonneg_right htotal (by linarith [min_le_right δ (1/2)])

private theorem graph_deriv {x y : ℝ → ℝ} {u v t : ℝ} (hx : HasDerivAt x u t)
    (hy : HasDerivAt y v t) :
    HasDerivAt (fun r => ground (x r) (y r) r) ![1,u,v,0] t := by
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · exact hasDerivAt_id' t
  · exact hx
  · exact hy
  · exact hasDerivAt_const t (0 : ℝ)

private theorem graph_smooth {x y : ℝ → ℝ} {n : ℕ∞ω} (hx : ContDiff ℝ n x) (hy : ContDiff ℝ n y) :
    ContDiff ℝ n (fun r => ground (x r) (y r) r) := by
  apply contDiff_pi.mpr
  intro i
  fin_cases i
  · exact contDiff_id
  · exact hx
  · exact hy
  · exact contDiff_const (c := (0 : ℝ))

private theorem static_deriv (x Y t : ℝ) : HasDerivAt (ground x Y) ![1,0,0,0] t :=
  graph_deriv (hasDerivAt_const t x) (hasDerivAt_const t Y)

private theorem future_pair (b : Shift) (p v : E) : g b p v (normal b p) = -v 0 := by
  simp [g, normal, pt]

private theorem fixed_clocks {b : Shift} {Y δ : ℝ} (hb : ContDiff ℝ ∞ b)
    (h1 : ∀ p, b p 1 = 0) (hbound : ∀ x t, |b (ground x Y t) 0| < min δ (1/2)) :
    GroundClocks b Y δ := by
  intro x
  have hs : ContDiff ℝ 1 (ground x Y) := graph_smooth (contDiff_const (c := x)) (contDiff_const (c := Y))
  let z := fun t => b (ground x Y t) 0
  have hg (t : ℝ) : g b (ground x Y t) (deriv (ground x Y) t) (deriv (ground x Y) t) =
      -1 + (z t)^2 := by
    rw [(static_deriv x Y t).deriv]
    simp [g, h1, z, sq]
  have hz (t : ℝ) : |z t| < 1/2 := (hbound x t).trans_le (min_le_right _ _)
  have hpoint (t : ℝ) : g b (ground x Y t) (deriv (ground x Y) t) (deriv (ground x Y) t) < 0 ∧
      g b (ground x Y t) (deriv (ground x Y) t) (normal b (ground x Y t)) < 0 := by
    rw [hg, future_pair, (static_deriv x Y t).deriv]
    refine ⟨?_, by norm_num⟩
    nlinarith [hz t, sq_abs (z t), abs_nonneg (z t)]
  refine ⟨fun t => ⟨hbound x t, hpoint t⟩, ?_⟩
  intro a d had
  refine ⟨⟨had, hs.contDiffOn.absolutelyContinuousOnInterval, ?_⟩, ?_⟩
  · exact Eventually.of_forall (fun t => ⟨_, (hs.differentiable one_ne_zero t).hasDerivAt, hpoint t⟩)
  have hr (t : ℝ) : rate b (ground x Y) t = Real.sqrt (1 - (z t)^2) := by
    rw [rate, hg, neg_add, neg_neg, sub_eq_add_neg]
  have hc : Continuous (rate b (ground x Y)) := by
    rw [show rate b (ground x Y) = _ from funext hr]
    have cz : Continuous z := (continuous_apply 0).comp (hb.continuous.comp hs.continuous)
    exact (continuous_const.sub (cz.pow 2)).sqrt
  have hlow (t : ℝ) : 1 - min δ (1/2) ≤ rate b (ground x Y) t := by
    rw [hr]
    refine (sub_le_sub_left (hbound x t).le 1).trans (Real.le_sqrt_of_sq_le ?_)
    change (1 - |z t|)^2 ≤ 1 - (z t)^2
    nlinarith [sq_abs (z t), mul_nonneg (abs_nonneg (z t)) (sub_nonneg.mpr (hz t).le)]
  have hhigh (t : ℝ) : rate b (ground x Y) t ≤ 1 := by
    rw [hr, Real.sqrt_le_iff]
    exact ⟨zero_le_one, by nlinarith [sq_nonneg (z t)]⟩
  have hi := hc.intervalIntegrable a d (μ := volume)
  have low := intervalIntegral.integral_mono_on had.le intervalIntegrable_const hi (fun t _ => hlow t)
  have high := intervalIntegral.integral_mono_on had.le hi intervalIntegrable_const (fun t _ => hhigh t)
  simp only [intervalIntegral.integral_const, smul_eq_mul, mul_one] at low high
  exact ⟨low, high⟩

private theorem exterior_trips {b : Shift} {d Y δ : ℝ} (hd : 0 < d) (hclock : GroundClocks b Y δ)
    (h1 : ∀ p, b p 1 = 0) : ExteriorTrips b d Y := by
  have leg {x : ℝ → ℝ} {a e v : ℝ} {p q : E} (hstart : ground (x a) Y a = p)
      (hstop : ground (x e) Y e = q) (hae : a < e) (hx : ContDiff ℝ 1 x)
      (hdx : ∀ t, HasDerivAt x v t) (hv : |v| ≤ 1/2) : ExteriorLink b Y p q := by
    let c := fun t => ground (x t) Y t
    have hc : ContDiff ℝ 1 c := graph_smooth hx (contDiff_const (c := Y))
    refine ⟨c,a,e,⟨hae.le,hc.contDiffOn.absolutelyContinuousOnInterval,?_⟩,hstart,hstop,?_⟩
    · apply Eventually.of_forall
      intro t
      have hbound : |b (c t) 0| ≤ 1/2 := (((hclock (x t)).1 t).1).le.trans (min_le_right _ _)
      have hz : |v - b (c t) 0| ≤ 1 := (abs_sub _ _).trans (by linarith)
      refine ⟨_, graph_deriv (hdx t) (hasDerivAt_const t Y), ?_, ?_⟩
      · simp [g, h1]
        nlinarith only [sq_abs (v - b (c t) 0), hz, abs_nonneg (v - b (c t) 0)]
      · rw [future_pair]
        norm_num
    · intro t _
      simp [c, ground]
  intro T
  constructor
  · refine leg (x := fun t => (t-T)/2) (a := T) (e := T+2*d) (v := 1/2) ?_ ?_ (by linarith)
      (by fun_prop) (fun t => ((hasDerivAt_id' t).sub_const T).div_const 2) (by norm_num)
    · simp
    · rw [show (T+2*d-T)/2 = d by ring]
  · refine leg (x := fun t => (T+4*d-t)/2) (a := T+2*d) (e := T+4*d) (v := -1/2) ?_ ?_ (by linarith)
      (by fun_prop) (fun t => ((hasDerivAt_id' t).const_sub (T+4*d)).div_const 2) (by norm_num)
    · rw [show (T+4*d-(T+2*d))/2 = d by ring]
    · simp

private theorem flat_link {b : Shift} {p q : E} (hflat : ∀ x : E, x 0 ≤ 0 → b x = 0)
    (hl : Link b p q) (hq : q 0 ≤ 0) : |q 1 - p 1| ≤ q 0 - p 0 := by
  obtain ⟨c, a, d, ⟨had,hac,hv⟩, rfl,rfl⟩ := hl
  have hcoord (i : Fin 4) : AbsolutelyContinuousOnInterval (fun x => c x i) a d :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).lipschitzWith.comp_absolutelyContinuousOnInterval hac
  have hmono : MonotoneOn (fun x => c x 0) (Icc a d) := by
    apply front_monotone had (hcoord 0)
    filter_upwards [hv] with t ht
    obtain ⟨z,hz,hg,hf⟩ := ht
    rw [(hasDerivAt_pi.mp hz 0).deriv]
    exact (front_cone hg hf).1
  have hspeed : ∀ᵐ t ∂volume.restrict (Ioc a d), ∃ z : E, HasDerivAt c z t ∧ |z 1| ≤ z 0 := by
    filter_upwards [hv, ae_restrict_mem measurableSet_Ioc] with t ht hmem
    obtain ⟨z,hz,hg,hf⟩ := ht
    refine ⟨z, hz, abs_le_of_sq_le_sq ?_ (front_cone hg hf).1⟩
    have h0 := hflat (c t) ((hmono (Ioc_subset_Icc_self hmem) (right_mem_Icc.mpr had) hmem.2).trans hq)
    simp only [g, h0, Pi.zero_apply, zero_mul, sub_zero] at hg
    nlinarith only [hg, sq_nonneg (z 2), sq_nonneg (z 3)]
  have hphase (f : ℝ → ℝ) (hf : AbsolutelyContinuousOnInterval f a d)
      (hd : ∀ᵐ t ∂volume.restrict (Ioc a d), 0 ≤ deriv f t) : f a ≤ f d :=
    front_monotone had hf hd (left_mem_Icc.mpr had) (right_mem_Icc.mpr had) had
  have hp := hphase _ ((hcoord 0).add (hcoord 1)) (by
    filter_upwards [hspeed] with t ht
    obtain ⟨z,hd,hz⟩ := ht
    rw [((hasDerivAt_pi.mp hd 0).add (hasDerivAt_pi.mp hd 1)).deriv]
    linarith [(abs_le.mp hz).1])
  have hm := hphase _ ((hcoord 0).sub (hcoord 1)) (by
    filter_upwards [hspeed] with t ht
    obtain ⟨z,hd,hz⟩ := ht
    rw [((hasDerivAt_pi.mp hd 0).sub (hasDerivAt_pi.mp hd 1)).deriv]
    linarith [(abs_le.mp hz).2])
  simp only [Pi.add_apply, Pi.sub_apply] at hp hm
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem flat_light {b : Shift} {x : ℝ → ℝ} {v Y a d : ℝ} {p q : E}
    (hflat : ∀ z : E, z 0 ≤ 0 → b z = 0) (hd : d ≤ 0)
    (ha : ground (x a) Y a = p) (hq : ground (x d) Y d = q) (had : a < d)
    (hx : ContDiff ℝ 1 x) (hdx : ∀ t, HasDerivAt x v t) (hv : v^2 = 1) :
    LightLeg b (fun t => ground (x t) Y t) a d p q := by
  let c := fun t => ground (x t) Y t
  have hc : ContDiff ℝ 1 c := graph_smooth hx (contDiff_const (c := Y))
  have h (t : ℝ) (ht : t ∈ Icc a d) : HasDerivAt c (deriv c t) t ∧
      g b (c t) (deriv c t) (deriv c t) = 0 ∧ g b (c t) (deriv c t) (normal b (c t)) < 0 := by
    have hd' : HasDerivAt c ![1,v,0,0] t := graph_deriv (hdx t) (hasDerivAt_const t Y)
    have h0 : b (c t) = 0 := hflat _ (ht.2.trans hd)
    rw [hd'.deriv, future_pair]
    refine ⟨hd', ?_, by norm_num⟩
    simp [g, h0, ← sq, hv]
  refine ⟨ha, hq, had, ⟨had.le, hc.contDiffOn.absolutelyContinuousOnInterval, ?_⟩, h⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
  obtain ⟨hder,hg,hf⟩ := h t (Ioc_subset_Icc_self ht)
  exact ⟨_,hder,hg.le,hf.le⟩

private theorem initial_radar {b : Shift} {d Y : ℝ} (hflat : ∀ z : E, z 0 ≤ 0 → b z = 0)
    (hd : 0 < d) : InitialRadar b d Y := by
  intro T hT
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine flat_light (v := 1) hflat (by linarith) ?_ ?_ (by linarith)
      (contDiff_id.sub contDiff_const) (fun t => (hasDerivAt_id' t).sub_const _) (by norm_num)
    · rw [sub_self]
    · rw [show T-d-(T-2*d) = d by ring]
  · refine flat_light (v := -1) hflat hT ?_ ?_ (by linarith)
      (contDiff_const.sub contDiff_id) (fun t => (hasDerivAt_id' t).const_sub _) (by norm_num)
    · rw [sub_sub_cancel]
    · rw [sub_self]
  · have heq : EqOn (rate b (ground 0 Y)) (fun _ => 1) (uIcc (T-2*d) T) := by
      rw [uIcc_of_le (by linarith : T-2*d ≤ T)]
      intro t ht
      have h0 : b (ground 0 Y t) = 0 := hflat _ (ht.2.trans hT)
      rw [rate, (static_deriv 0 Y t).deriv]
      simp [g, h0]
    rw [elapsed, intervalIntegral.integral_congr heq, intervalIntegral.integral_const, smul_eq_mul]
    ring
  · intro U W hout hback
    by_contra! h
    have h₂ := flat_link hflat hback (show W ≤ 0 by linarith)
    change |0 - d| ≤ W - U at h₂
    rw [zero_sub, abs_neg, abs_of_pos hd] at h₂
    have h₁ := flat_link hflat hout (show U ≤ 0 by linarith)
    change |d - 0| ≤ U - (T-2*d) at h₁
    rw [sub_zero, abs_of_pos hd] at h₁
    linarith

private theorem lateral_track {Y a f : ℝ} (hY : 0 < Y) (ha : 0 < a) (hf : a+4*Y < f) :
    ∃ y : ℝ → ℝ, ContDiff ℝ ∞ y ∧
      (∀ t, y t ∈ Icc 0 Y ∧ |deriv y t| ≤ 2/3) ∧
      (∀ t ≤ -2*Y, y t = Y ∧ deriv y t = 0) ∧
      (∀ t : ℝ, t ∈ Icc 0 a ∨ t ∈ Icc (a+4*Y) f → y t = 0 ∧ deriv y t = 0) ∧
      (y (a+2*Y) = Y ∧ deriv y (a+2*Y) = 0) ∧
      (∀ t ≥ f+2*Y, y t = Y ∧ deriv y t = 0) := by
  obtain ⟨F,hF,h0,h2,hb⟩ := station_offset hY
  let y := fun t => F (-t) + F (t-a) - F (t-(a+2*Y)) + F (t-f)
  have hy : ContDiff ℝ ∞ y := by unfold y; fun_prop
  have dF (t : ℝ) : HasDerivAt F (deriv F t) t := (hF.differentiable (by simp) t).hasDerivAt
  have hder (t : ℝ) : deriv y t =
      -deriv F (-t) + deriv F (t-a) - deriv F (t-(a+2*Y)) + deriv F (t-f) := by
    have sub (r : ℝ) : HasDerivAt (fun x => F (x-r)) (deriv F (t-r)) t := by
      simpa only [mul_one, Function.comp_def] using (dF (t-r)).comp t ((hasDerivAt_id' t).sub_const r)
    have neg : HasDerivAt (fun x => F (-x)) (-deriv F (-t)) t := by
      simpa only [mul_neg_one, Function.comp_def] using (dF (-t)).comp t (hasDerivAt_id' t).neg
    exact (((neg.add (sub a)).sub (sub (a+2*Y))).add (sub f)).deriv
  have first (t : ℝ) (ht : t ≤ a) : y t = F (-t) ∧ deriv y t = -deriv F (-t) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (t-a) (by linarith)
    obtain ⟨h3,d3⟩ := h0 (t-(a+2*Y)) (by linarith)
    obtain ⟨h4,d4⟩ := h0 (t-f) (by linarith)
    simp [y,h1,h3,h4,d1,d3,d4]
  have up (t : ℝ) (ht : a ≤ t) (ht' : t ≤ a+2*Y) :
      y t = F (t-a) ∧ deriv y t = deriv F (t-a) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (-t) (by linarith)
    obtain ⟨h3,d3⟩ := h0 (t-(a+2*Y)) (by linarith)
    obtain ⟨h4,d4⟩ := h0 (t-f) (by linarith)
    simp [y,h1,h3,h4,d1,d3,d4]
  have down (t : ℝ) (ht : a+2*Y ≤ t) (ht' : t ≤ a+4*Y) :
      y t = Y - F (t-(a+2*Y)) ∧ deriv y t = -deriv F (t-(a+2*Y)) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (-t) (by linarith)
    obtain ⟨h2',d2⟩ := h2 (t-a) (by linarith)
    obtain ⟨h4,d4⟩ := h0 (t-f) (by linarith)
    simp [y,h1,h2',h4,d1,d2,d4]
  have last (t : ℝ) (ht : a+4*Y ≤ t) : y t = F (t-f) ∧ deriv y t = deriv F (t-f) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (-t) (by linarith)
    obtain ⟨h2',d2⟩ := h2 (t-a) (by linarith)
    obtain ⟨h3,d3⟩ := h2 (t-(a+2*Y)) (by linarith)
    simp [y,h1,h2',h3,d1,d2,d3]
  refine ⟨y,hy,?_,?_,?_,?_,?_⟩
  · have hvel (t : ℝ) : F t ∈ Icc 0 Y ∧ |deriv F t| ≤ 2/3 := by
      obtain ⟨h1,h2',h3,h4⟩ := hb t
      exact ⟨⟨h1,h2'⟩, by rwa [abs_of_nonneg h3]⟩
    intro t
    rcases le_total t a with ht|ht
    · rw [(first t ht).1, (first t ht).2, abs_neg]
      exact hvel _
    rcases le_total t (a+2*Y) with ht'|ht'
    · rw [(up t ht ht').1, (up t ht ht').2]
      exact hvel _
    rcases le_total t (a+4*Y) with ht''|ht''
    · rw [(down t ht' ht'').1, (down t ht' ht'').2, abs_neg]
      obtain ⟨⟨h1,h2'⟩,h3⟩ := hvel (t-(a+2*Y))
      exact ⟨⟨sub_nonneg.mpr h2', sub_le_self _ h1⟩,h3⟩
    rw [(last t ht'').1, (last t ht'').2]
    exact hvel _
  · intro t ht
    obtain ⟨h1,d1⟩ := first t (by linarith)
    obtain ⟨h2',d2⟩ := h2 (-t) (by linarith)
    simp [h1,d1,h2',d2]
  · intro t ht
    rcases ht with ht|ht
    · obtain ⟨h1,d1⟩ := first t ht.2
      obtain ⟨h2',d2⟩ := h0 (-t) (neg_nonpos.mpr ht.1)
      simp [h1,d1,h2',d2]
    · rw [(last t ht.1).1, (last t ht.1).2]
      exact h0 _ (sub_nonpos.mpr ht.2)
  · obtain ⟨h1,d1⟩ := up (a+2*Y) (by linarith) le_rfl
    rw [h1,d1]
    exact h2 _ (by linarith)
  · intro t ht
    obtain ⟨h1,d1⟩ := last t (by linarith)
    rw [h1,d1]
    exact h2 _ (by linarith)

private theorem voyage {V X : ℝ → ℝ} {σ R d Y a f : ℝ}
    (hσ : 0 < σ) (hR : 0 < R) (hX : ContDiff ℝ ∞ X) (hx : ∀ t, HasDerivAt X (V t) t)
    (hY : 0 < Y) (ha : 0 < a) (hf : a+4*Y < f)
    (hinit : ∀ t ≤ 0, X t = 0 ∧ V t = 0)
    (hstop : ∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0)
    (hend : ∀ t ≥ f, X t = 0 ∧ V t = 0) :
    Voyage (flight V X σ R) X d Y a f := by
  let b := flight V X σ R
  have hz : alcShape 1 σ R 0 = 1 := by
    rw [alcShape_eq hσ hR]
    simp [ne_of_gt (Real.cosh_pos (σ*R))]
  have hship (t : ℝ) : HasDerivAt (cabin X) (normal b (cabin X t)) t := by
    have hv : normal b (cabin X t) = ![1,V t,0,0] := by
      simp [b, normal, flight, pt, cabin, hz]
    rw [hv]
    exact graph_deriv (hx t) (hasDerivAt_const t 0)
  obtain ⟨y,hy,hbound,hbefore,hmiddle,hvisit,hafter⟩ := lateral_track hY ha hf
  let c := fun t => ground (X t) (y t) t
  have hc : ContDiff ℝ ∞ c := graph_smooth hX hy
  have dc (t : ℝ) : HasDerivAt c ![1,V t,deriv y t,0] t :=
    graph_deriv (hx t) (hy.differentiable (by simp) t).hasDerivAt
  have hshift (t : ℝ) : b (c t) 0 = V t := by
    have halt : V t = 0 ∨ y t = 0 := by
      rcases le_total t 0 with ht|ht
      · exact Or.inl (hinit _ ht).2
      rcases le_total t a with ht'|ht'
      · exact Or.inr (hmiddle _ (Or.inl ⟨ht,ht'⟩)).1
      rcases le_total t (a+4*Y) with ht''|ht''
      · exact Or.inl (hstop _ ⟨ht',ht''⟩).2
      rcases le_total t f with ht'''|ht'''
      · exact Or.inr (hmiddle _ (Or.inr ⟨ht'',ht'''⟩)).1
      exact Or.inl (hend _ ht''').2
    rcases halt with h|h <;> simp [b,flight,c,ground,h,hz]
  have hmetric (t : ℝ) : g b (c t) (deriv c t) (deriv c t) = -1 + (deriv y t)^2 := by
    have h1 : b (c t) 1 = 0 := rfl
    rw [(dc t).deriv]
    simp [g,hshift,h1,sq]
  have htime (t : ℝ) : g b (c t) (deriv c t) (deriv c t) < 0 ∧
      g b (c t) (deriv c t) (normal b (c t)) < 0 := by
    rw [hmetric, future_pair, (dc t).deriv]
    refine ⟨?_, by norm_num⟩
    have h := (hbound t).2
    nlinarith [sq_abs (deriv y t), abs_nonneg (deriv y t)]
  have rest (t x : ℝ) (hxv : X t = x ∧ V t = 0) (hyv : y t = Y ∧ deriv y t = 0) :
      Meets c (ground x Y) t := by
    rw [Meets, (dc t).deriv, (static_deriv x Y t).deriv, hxv.2, hyv.2]
    simp [c, hxv.1, hyv.1]
  refine ⟨?_, y,hy,hc,?_,?_,?_,?_,?_,?_⟩
  · intro t
    refine ⟨hship t, ?_⟩
    rw [(hship t).deriv, future_pair]
    rfl
  · intro t
    refine ⟨(hbound t).1, (hbound t).2, ?_, hmetric t, htime t⟩
    rw [(hx t).deriv]
    exact dc t
  · intro l r hlr
    have hc1 : ContDiff ℝ 1 c := hc.of_le (by simp)
    refine ⟨hlr, hc1.contDiffOn.absolutelyContinuousOnInterval, ?_⟩
    exact Eventually.of_forall fun t => ⟨_, (hc1.differentiable one_ne_zero t).hasDerivAt, htime t⟩
  · exact fun t ht => rest t 0 (hinit t (by linarith)) (hbefore t ht)
  · intro t ht
    obtain ⟨hz',hd'⟩ := hmiddle t ht
    have hder : HasDerivAt (cabin X) ![1,V t,0,0] t := graph_deriv (hx t) (hasDerivAt_const t 0)
    rw [Meets, (dc t).deriv, hder.deriv, hd']
    simp [hz', cabin, ground]
  · exact rest _ d (hstop _ ⟨by linarith, by linarith⟩) hvisit
  · exact fun t ht => rest t 0 (hend t (by linarith)) (hafter t ht)

theorem operational_mission : OperationalMission := by
  intro σ R ε δ hσ hR hε hδ L
  obtain ⟨V,X,d,Y,a,f,v,s,u,hV,hVc,hVne,hX,hXc,hx,hd,hL,hY,ha,hf,hfast,
    hinit,hstop,hend,hv,hs,hsu,hdur,hu,hplateau,hplan,hbound⟩ := station_program hσ hR (show 0 < ε/3 by positivity) hδ L
  let b := flight V X σ R
  have hb : ContDiff ℝ ∞ b := flight_smooth hV hX hσ hR
  have hflat (p : E) (hp : p 0 ≤ 0 ∨ p 0 ∈ Icc a (a+4*Y) ∨ f ≤ p 0) : b p = 0 := by
    have hz : V (p 0) = 0 := by
      rcases hp with h | h | h
      · exact (hinit _ h).2
      · exact (hstop _ h).2
      · exact (hend _ h).2
    ext i
    fin_cases i <;> simp [b, flight, hz]
  have hclock : GroundClocks b Y δ := fixed_clocks hb (fun _ => rfl) hbound
  have hrad : InitialRadar b d Y := initial_radar (fun p hp => hflat p (Or.inl hp)) hd
  have htrip := voyage hσ hR hX hx hY ha hf hinit hstop hend
  have hsmall : f+4*Y < ε*(2*d) := by linarith [mul_pos hε hd]
  have htime := (hclock 0).2 (-2*Y) (f+2*Y) (by linarith)
  have hquick : elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ε/3*(2*d) :=
    htime.2.2.trans_lt (by linarith)
  refine ⟨V,X,d,Y,a,f,v,s,u,hV,hVc,hVne,hX,hXc,hx,hd,hL,hY,ha,hf,hsmall,hinit,hstop,hend,
    hv,hs,hsu,hdur,hu,hplateau,hplan,hb,hflat,hclock,ground_comparison hσ hR hd hδ hclock,
    exterior_trips hd hclock (fun _ => rfl), hrad,htrip, ?_, ?_, ?_, front_barrier hσ hR hx hv hsu hplateau⟩
  · exact (mul_pos (by linarith) (by linarith [min_le_right δ (1/2)])).trans_le htime.2.1
  · rw [(hrad (-2*Y) (by linarith)).2.2.1]
    exact htime.2.2.trans_lt (by linarith)
  · apply hquick.trans_le
    rw [show ε/3*(2*d) = ε*(2*d/3) by ring]
    apply mul_le_mul_of_nonneg_left _ hε.le
    rw [le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left (min_le_right δ (1/2)) hd.le]

end Plane
end
