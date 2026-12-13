import Mathlib

noncomputable section
open Set Filter MeasureTheory
open scoped Topology ContDiff
namespace Switch

abbrev E := Fin 4 → ℝ

def metric (u : E → ℝ) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 + u p * v 0) * (w 1 + u p * w 0) + v 2 * w 2 + v 3 * w 3

def Future (u : E → ℝ) (p v : E) : Prop :=
  0 ≤ v 0 ∧ metric u p v v ≤ 0

structure Causal (u : E → ℝ) (I : Set ℝ) (γ : ℝ → E) : Prop where
  nonempty : I.Nonempty
  isOpen : IsOpen I
  convex : Convex ℝ I
  lip : LocallyLipschitzOn I γ
  future : ∀ᵐ s ∂volume.restrict I, ∃ v : E, HasDerivAt γ v s ∧ Future u (γ s) v

def Endless (I : Set ℝ) (γ : ℝ → E) : Prop :=
  (¬ ∃ p, Tendsto (fun s : I => γ s) atBot (𝓝 p)) ∧
  (¬ ∃ p, Tendsto (fun s : I => γ s) atTop (𝓝 p))

def CauchySlices (u : E → ℝ) : Prop :=
  ∀ (I : Set ℝ) (γ : ℝ → E), Causal u I γ → Endless I γ →
    ∀ t : ℝ, ∃! p : E, p ∈ γ '' I ∧ p 0 = t

def SpacelikeSlices (u : E → ℝ) : Prop :=
  ∀ p v : E, v 0 = 0 → v ≠ 0 → 0 < metric u p v v

abbrev X := Fin 3 → ℝ

def space (p : E) : X := ![p 1, p 2, p 3]
def event (t : ℝ) (x : X) : E := ![t, x 0, x 1, x 2]
def radiusSq (x : X) := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2

def speed (t : ℝ) := 2 * Real.smoothTransition t
def wall (x : X) := Real.smoothTransition ((radiusSq x - 1) / 3)

def Vs (t : ℝ) : X := ![speed t, 0, 0]

def gradT (f : E → ℝ) (p : E) : E := ![-1, f p, 0, 0]

def coordTime : E := ![1, 0, 0, 0]

end Switch
open Switch

namespace Switch

def Estimate (I : Set ℝ) (γ : ℝ → E) (B : ℝ) : Prop :=
  ∀ a ∈ I, ∀ b ∈ I, a ≤ b → 0 ≤ γ b 0 - γ a 0 ∧
    ∀ i : Fin 4, |γ b i - γ a i| ≤ (1 + B) * (γ b 0 - γ a 0)

def spatial (v : E) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 (fun i : Fin 3 => v i.succ)

theorem Future.speed {u : E → ℝ} {p v : E} {B : ℝ} (hv : Future u p v)
    (hu : |u p| ≤ B) : ‖spatial v‖ ≤ (1 + B) * v 0 := by
  let d : EuclideanSpace ℝ (Fin 3) := PiLp.single 2 0 (u p * v 0)
  have hc : ‖spatial v + d‖ ≤ v 0 := by
    apply (sq_le_sq₀ (norm_nonneg _) hv.1).mp
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]
    simp [spatial, d, Real.norm_eq_abs, sq_abs]
    change (v 1 + u p * v 0) ^ 2 + v 2 ^ 2 + v 3 ^ 2 ≤ v 0 ^ 2
    have hm := hv.2
    unfold metric at hm
    linarith
  have hd : ‖d‖ ≤ B * v 0 := by
    unfold d
    rw [PiLp.norm_single, Real.norm_eq_abs, abs_mul, abs_of_nonneg hv.1]
    exact mul_le_mul_of_nonneg_right hu hv.1
  have ht := norm_le_norm_add_norm_sub (spatial v + d) (spatial v)
  rw [add_sub_cancel_left] at ht
  linarith

theorem estimate_euclidean {u : E → ℝ} {I : Set ℝ} {γ : ℝ → E} {B : ℝ}
    (hu : ∀ p, |u p| ≤ B) (h : Causal u I γ) {a b : ℝ}
    (ha : a ∈ I) (hb : b ∈ I) (hab : a ≤ b) :
    0 ≤ γ b 0 - γ a 0 ∧
    ‖spatial (γ b - γ a)‖ ≤ (1 + B) * (γ b 0 - γ a 0) := by
  have hsub : Icc a b ⊆ I := h.convex.ordConnected.out ha hb
  obtain ⟨K, hK⟩ := LocallyLipschitzOn.exists_lipschitzOnWith_of_compact
    (isCompact_uIcc (a := a) (b := b)) (h.lip.mono (by rwa [uIcc_of_le hab]))
  have hac (i : Fin 4) : AbsolutelyContinuousOnInterval (fun s => γ s i) a b := by
    let L : E →L[ℝ] ℝ := ContinuousLinearMap.proj i
    exact (L.lipschitzWith.comp_lipschitzOnWith hK).absolutelyContinuousOnInterval
  let D (s : ℝ) : E := fun i => deriv (fun t => γ t i) s
  have hvel : ∀ᵐ s ∂volume.restrict (Icc a b), Future u (γ s) (D s) := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hsub h.future] with s hs
    obtain ⟨v, hd, hv⟩ := hs
    have heq : D s = v := funext fun i => (hasDerivAt_pi.mp hd i).deriv
    exact heq.symm ▸ hv
  have ht : (∫ s in a..b, D s 0) = γ b 0 - γ a 0 := (hac 0).integral_deriv_eq_sub
  rw [← ht]
  constructor
  · apply intervalIntegral.integral_nonneg_of_ae_restrict hab
    exact hvel.mono fun _ hs => hs.1
  · have hint : IntervalIntegrable (fun s => spatial (D s)) volume a b := by
      rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab, IntegrableOn, integrable_piLp_iff]
      intro i
      exact (intervalIntegrable_iff_integrableOn_Ioc_of_le hab).mp
        (hac i.succ).intervalIntegrable_deriv
    have hx : (∫ s in a..b, spatial (D s)) = spatial (γ b - γ a) := by
      apply PiLp.ext
      intro i
      let L : EuclideanSpace ℝ (Fin 3) →L[ℝ] ℝ := PiLp.proj 2 (fun _ => ℝ) i
      change L (∫ s in a..b, spatial (D s)) = γ b i.succ - γ a i.succ
      rw [← L.intervalIntegral_comp_comm hint]
      exact (hac i.succ).integral_deriv_eq_sub
    rw [← hx, ← intervalIntegral.integral_const_mul]
    apply intervalIntegral.norm_integral_le_of_norm_le hab _
      ((hac 0).intervalIntegrable_deriv.const_mul (1 + B))
    filter_upwards [(ae_restrict_iff' measurableSet_Icc).mp hvel] with s hs
    intro hs'
    exact (hs (Ioc_subset_Icc_self hs')).speed (hu _)

theorem estimate {u : E → ℝ} {I : Set ℝ} {γ : ℝ → E} {B : ℝ}
    (hB : 0 ≤ B) (hu : ∀ p, |u p| ≤ B) (h : Causal u I γ) : Estimate I γ B := by
  intro a ha b hb hab
  obtain ⟨ht, hx⟩ := estimate_euclidean hu h ha hb hab
  refine ⟨ht, ?_⟩
  intro i
  cases i using Fin.cases with
  | zero =>
    rw [abs_of_nonneg ht, add_mul, one_mul]
    exact le_add_of_nonneg_right (mul_nonneg hB ht)
  | succ j =>
    rw [← Real.norm_eq_abs]
    exact (PiLp.norm_apply_le (spatial (γ b - γ a)) j).trans hx

theorem Causal.time_monotone {u : E → ℝ} {I : Set ℝ} {γ : ℝ → E} {B : ℝ}
    (h : Causal u I γ) (hu : ∀ p, |u p| ≤ B) : MonotoneOn (fun s => γ s 0) I :=
  fun _ ha _ hb hab => sub_nonneg.mp (estimate_euclidean hu h ha hb hab).1

theorem spacelike (f : E → ℝ) : SpacelikeSlices f := by
  intro p v ht hv
  simp only [metric, ht, mul_zero, neg_zero, add_zero, zero_add]
  by_contra! hn
  apply hv
  have h1 : v 1 = 0 := by nlinarith [sq_nonneg (v 2), sq_nonneg (v 3)]
  have h2 : v 2 = 0 := by nlinarith [sq_nonneg (v 1), sq_nonneg (v 3)]
  have h3 : v 3 = 0 := by nlinarith [sq_nonneg (v 1), sq_nonneg (v 2)]
  funext i
  fin_cases i <;> assumption

section Limits
variable {I : Set ℝ} {γ : ℝ → E} {B : ℝ}

theorem Estimate.distance (he : Estimate I γ B) (hB : 0 ≤ B) (a b : I) :
    dist (γ a) (γ b) ≤ (1 + B) * dist (γ a 0) (γ b 0) := by
  wlog h : b ≤ a generalizing a b
  · rw [dist_comm, dist_comm (γ a 0)]
    exact this b a (le_of_not_ge h)
  have hab := he b b.property a a.property h
  rw [Real.dist_eq, abs_of_nonneg hab.1]
  apply (dist_pi_le_iff (mul_nonneg (by linarith) hab.1)).2
  intro i
  rw [Real.dist_eq]
  exact hab.2 i

/-- Convergence of coordinate time at either end implies a spacetime endpoint. -/
theorem Estimate.endpoint (he : Estimate I γ B) (hB : 0 ≤ B) {l : Filter I} [l.NeBot]
    {t : ℝ} (ht : Tendsto (fun s : I => γ s 0) l (𝓝 t)) :
    ∃ p, Tendsto (fun s : I => γ s) l (𝓝 p) := by
  apply CompleteSpace.complete
  refine Metric.cauchy_iff.mpr ⟨inferInstance, ?_⟩
  intro ε hε
  have hK : 0 < 1 + B := by linarith
  obtain ⟨S, hS, hdist⟩ := (Metric.cauchy_iff.mp ht.cauchy_map).2
    (ε / (1 + B)) (div_pos hε hK)
  refine ⟨_, image_mem_map (mem_map.mp hS), ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  exact (he.distance hB a b).trans_lt
    ((lt_div_iff₀' hK).mp (hdist (γ a 0) ha (γ b 0) hb))

theorem Estimate.time_ends (he : Estimate I γ B) (hB : 0 ≤ B) (hI : I.Nonempty)
    (h : Endless I γ) :
    Tendsto (fun s : I => γ s 0) atBot atBot ∧ Tendsto (fun s : I => γ s 0) atTop atTop := by
  let : Nonempty I := nonempty_coe_sort.mpr hI
  have hm : Monotone (fun s : I => γ s 0) := fun a b hab =>
    sub_nonneg.mp (he a a.property b b.property hab).1
  constructor
  · apply hm.tendsto_atBot_atBot
    intro t
    by_contra! hlt
    apply h.1
    apply he.endpoint hB (tendsto_atBot_ciInf hm _)
    exact ⟨t, by rintro _ ⟨a, rfl⟩; exact (hlt a).le⟩
  · apply hm.tendsto_atTop_atTop
    intro t
    by_contra! hlt
    apply h.2
    apply he.endpoint hB (tendsto_atTop_ciSup hm _)
    exact ⟨t, by rintro _ ⟨a, rfl⟩; exact (hlt a).le⟩

theorem Estimate.unique_event (he : Estimate I γ B) (hB : 0 ≤ B)
    {f : E → ℝ} (hc : Causal f I γ) (h : Endless I γ) (t : ℝ) :
    ∃! p : E, p ∈ γ '' I ∧ p 0 = t := by
  let : Nonempty I := nonempty_coe_sort.mpr hc.nonempty
  obtain ⟨hlo, hhi⟩ := he.time_ends hB hc.nonempty h
  obtain ⟨a, ha⟩ := (tendsto_atBot.mp hlo t).exists
  obtain ⟨b, hb⟩ := (tendsto_atTop.mp hhi t).exists
  have hcont : ContinuousOn (fun s => γ s 0) I :=
    (continuous_apply 0).comp_continuousOn hc.lip.continuousOn
  obtain ⟨s, hs, ht⟩ := hc.convex.isPreconnected.intermediate_value
    a.property b.property hcont (show t ∈ Icc (γ a 0) (γ b 0) from ⟨ha, hb⟩)
  refine ⟨γ s, ⟨⟨s, hs, rfl⟩, ht⟩, ?_⟩
  rintro _ ⟨⟨r, hr, rfl⟩, hrt⟩
  apply dist_le_zero.mp
  change γ s 0 = t at ht
  simpa only [hrt, ht, dist_self, mul_zero] using he.distance hB ⟨r, hr⟩ ⟨s, hs⟩

end Limits

def u (p : E) := speed (p 0) * wall (space p)

theorem speed_smooth : ContDiff ℝ ∞ speed :=
  contDiff_const.mul Real.smoothTransition.contDiff

theorem wall_smooth : ContDiff ℝ ∞ wall := by
  unfold wall radiusSq
  exact Real.smoothTransition.contDiff.comp (f := fun x : X =>
    (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 - 1) / 3) (by fun_prop)

theorem space_smooth : ContDiff ℝ ∞ space := by
  apply contDiff_pi.mpr
  intro i
  fin_cases i <;> simp [space] <;> fun_prop

theorem u_smooth : ContDiff ℝ ∞ u := by
  exact (speed_smooth.comp (contDiff_apply ℝ (fun _ : Fin 4 => ℝ) 0)).mul
    (wall_smooth.comp space_smooth)

theorem speed_zero {t : ℝ} (h : t ≤ 0) : speed t = 0 := by
  simp [speed, Real.smoothTransition.zero_of_nonpos h]

theorem speed_final {t : ℝ} (h : 1 ≤ t) : speed t = 2 := by
  simp [speed, Real.smoothTransition.one_of_one_le h]

theorem u_bounds (p : E) : 0 ≤ u p ∧ u p ≤ speed (p 0) ∧ speed (p 0) ≤ 2 := by
  have hn : 0 ≤ speed (p 0) := mul_nonneg (by norm_num) (Real.smoothTransition.nonneg _)
  exact ⟨mul_nonneg hn (Real.smoothTransition.nonneg _),
    mul_le_of_le_one_right hn (Real.smoothTransition.le_one _),
    by unfold speed; linarith [Real.smoothTransition.le_one (p 0)]⟩

theorem u_bound (p : E) : |u p| ≤ 2 := by
  obtain ⟨h, h₁, h₂⟩ := u_bounds p
  rw [abs_of_nonneg h]
  exact h₁.trans h₂

theorem u_before {p : E} (h : p 0 ≤ 0) : u p = 0 := by simp [u, speed_zero h]

theorem u_inside {p : E} (h : radiusSq (space p) ≤ 1) : u p = 0 := by
  simp [u, wall, Real.smoothTransition.zero_of_nonpos
    (show (radiusSq (space p) - 1) / 3 ≤ 0 by linarith)]

theorem u_outside {p : E} (h : 4 ≤ radiusSq (space p)) : u p = speed (p 0) := by
  simp [u, wall, Real.smoothTransition.one_of_one_le
    (show 1 ≤ (radiusSq (space p) - 1) / 3 by linarith)]

theorem superluminal {t : ℝ} (ht : 1 ≤ t) : 1 < Real.sqrt (radiusSq (Vs t)) := by
  norm_num [Vs, radiusSq, speed_final ht, Real.lt_sqrt (by norm_num : (0:ℝ) ≤ 1)]

def shear (a : ℝ) : E ≃ₗ[ℝ] E where
  toFun v := ![v 0, v 1 + a * v 0, v 2, v 3]
  invFun v := ![v 0, v 1 - a * v 0, v 2, v 3]
  left_inv v := by ext i; fin_cases i <;> simp
  right_inv v := by ext i; fin_cases i <;> simp
  map_add' v w := by ext i; fin_cases i <;> simp; ring
  map_smul' c v := by ext i; fin_cases i <;> simp; ring

theorem lorentz (f : E → ℝ) (p : E) :
    ∃ A : E ≃ₗ[ℝ] E, ∀ v w, metric f p v w = metric 0 p (A v) (A w) := by
  refine ⟨shear (f p), ?_⟩
  intro v w
  simp [metric, shear]

theorem time_gradient (f : E → ℝ) (p : E) :
    (∀ v, metric f p (gradT f p) v = v 0) ∧ metric f p (gradT f p) (gradT f p) = -1 := by
  constructor <;> simp [metric, gradT]

theorem coordTime_sq (p : E) : metric u p coordTime coordTime = u p ^ 2 - 1 := by
  simp [metric, coordTime]; ring

theorem saturated_exterior {p : E} (ht : 1 ≤ p 0) (h : 4 ≤ radiusSq (space p)) :
    u p = 2 ∧ metric u p coordTime coordTime = 3 := by
  rw [coordTime_sq, u_outside h, speed_final ht]
  norm_num

@[simp] theorem space_event (t : ℝ) (x : X) : space (event t x) = x := by
  ext i; fin_cases i <;> simp [space, event]

@[simp] theorem event_time (t : ℝ) (x : X) : event t x 0 = t := rfl

theorem radiusSq_continuous : Continuous radiusSq := by unfold radiusSq; fun_prop

def sliceU (t : ℝ) (x : X) := u (event t x)

theorem slice_constant_near {x : X} (hx : 4 < radiusSq x) (t : ℝ) :
    sliceU t =ᶠ[𝓝 x] (fun _ => speed t) := by
  filter_upwards [radiusSq_continuous.continuousAt.eventually (lt_mem_nhds hx)] with y hy
  exact u_outside (p := event t y) (by simpa using (show 4 < radiusSq y from hy).le)

/-- A timelike curve witnessing non-vacuity; the intersection proof does not use it. -/
def axis (s : ℝ) : E := s • coordTime

theorem axis_time (s : ℝ) : axis s 0 = s := by simp [axis, coordTime]

theorem axis_timelike (s : ℝ) : metric u (axis s) coordTime coordTime = -1 := by
  rw [coordTime_sq, u_inside (by norm_num [radiusSq, space, axis, coordTime])]
  norm_num

theorem axis_causal : Causal u univ axis := by
  have h : ContDiff ℝ 1 axis := by unfold axis; fun_prop
  refine ⟨univ_nonempty, isOpen_univ, convex_univ, h.locallyLipschitz.locallyLipschitzOn, ?_⟩
  apply Eventually.of_forall
  intro s
  refine ⟨coordTime, ?_, by simp [coordTime], (axis_timelike s).le.trans (by norm_num)⟩
  simpa only [one_smul] using! (hasDerivAt_id' s).smul_const coordTime

theorem axis_endless : Endless univ axis := by
  constructor
  · rintro ⟨p, hp⟩
    let a : (univ : Set ℝ) := ⟨p 0 - 1, mem_univ _⟩
    obtain ⟨s, h₁, h₂⟩ := ((eventually_le_atBot a).and
      ((hp.apply_nhds 0).eventually_const_lt (show p 0 - 1 < p 0 by linarith))).exists
    rw [axis_time] at h₂
    exact not_lt_of_ge h₁ h₂
  · rintro ⟨p, hp⟩
    let a : (univ : Set ℝ) := ⟨p 0 + 1, mem_univ _⟩
    obtain ⟨s, h₁, h₂⟩ := ((eventually_ge_atTop a).and
      ((hp.apply_nhds 0).eventually_lt_const (show p 0 < p 0 + 1 by linarith))).exists
    rw [axis_time] at h₂
    exact not_lt_of_ge h₁ h₂

/-- No smallness condition on the shift is needed. -/
theorem bounded_slices {f : E → ℝ} {B : ℝ} (hB : 0 ≤ B) (hf : ∀ p, |f p| ≤ B) :
    SpacelikeSlices f ∧ CauchySlices f := by
  refine ⟨spacelike f, ?_⟩
  intro I γ hc h t
  exact (estimate hB hf hc).unique_event hB hc h t

theorem bounded_time_ends {f : E → ℝ} {B : ℝ} (hB : 0 ≤ B) (hf : ∀ p, |f p| ≤ B)
    {I : Set ℝ} {γ : ℝ → E} (hc : Causal f I γ) (h : Endless I γ) :
    Tendsto (fun s : I => γ s 0) atBot atBot ∧ Tendsto (fun s : I => γ s 0) atTop atTop :=
  (estimate hB hf hc).time_ends hB hc.nonempty h

theorem switched_slices : SpacelikeSlices u ∧ CauchySlices u :=
  bounded_slices (by norm_num : (0 : ℝ) ≤ 2) u_bound

end Switch

theorem switched_cauchy :
    (∀ (f : E → ℝ) (B : ℝ), Continuous f → 0 ≤ B → (∀ p, |f p| ≤ B) →
      SpacelikeSlices f ∧ CauchySlices f ∧
      ∀ (I : Set ℝ) (γ : ℝ → E), Causal f I γ → Endless I γ →
        Tendsto (fun s : I => γ s 0) atBot atBot ∧ Tendsto (fun s : I => γ s 0) atTop atTop) ∧
    (∃ f : E → ℝ,
      f = (fun p => speed (p 0) * wall (space p)) ∧
      ContDiff ℝ ∞ f ∧ (∀ p, |f p| ≤ 2) ∧
      (∀ p, ∃ A : E ≃ₗ[ℝ] E, ∀ v w, metric f p v w = metric 0 p (A v) (A w)) ∧
      (∀ p, (∀ v, metric f p (gradT f p) v = v 0) ∧
        metric f p (gradT f p) (gradT f p) = -1) ∧
      (∀ p, p 0 ≤ 0 → f p = 0) ∧
      (∀ p, radiusSq (space p) ≤ 1 → f p = 0) ∧
      (∀ p, 4 ≤ radiusSq (space p) → f p = speed (p 0)) ∧
      (∀ t ≤ 0, speed t = 0) ∧ (∀ t ≥ 1, speed t = 2 ∧ 1 < Real.sqrt (radiusSq (Vs t))) ∧
      (∀ p, 1 ≤ p 0 → 4 ≤ radiusSq (space p) → metric f p coordTime coordTime = 3) ∧
      (∀ (t : ℝ) (x : X), 4 < radiusSq x → ∀ n : ℕ,
        iteratedFDeriv ℝ (n + 1) (fun y => f (event t y)) x = 0) ∧
      (∃ γ, Causal f univ γ ∧ Endless univ γ) ∧
      SpacelikeSlices f ∧ CauchySlices f) := by
  constructor
  · intro f B _ hB hf
    obtain ⟨hs, hc⟩ := bounded_slices hB hf
    exact ⟨hs, hc, fun _ _ => bounded_time_ends hB hf⟩
  · refine ⟨u, rfl, u_smooth, u_bound, lorentz u, time_gradient u, fun _ => u_before,
      fun _ => u_inside, fun _ => u_outside, fun _ => speed_zero,
      fun _ ht => ⟨speed_final ht, superluminal ht⟩,
      fun _ ht hr => (saturated_exterior ht hr).2, ?_, ⟨axis, axis_causal, axis_endless⟩,
      switched_slices⟩
    intro t x hx n
    change iteratedFDeriv ℝ (n + 1) (sliceU t) x = 0
    rw [((slice_constant_near hx t).iteratedFDeriv ℝ (n + 1)).eq_of_nhds,
      iteratedFDeriv_const_of_ne (by omega)]
    rfl
