import Mathlib
noncomputable section
open Filter Topology intervalIntegral
open scoped ContDiff
namespace EscapeConstraint

structure Vec where
  n : ℝ
  x : ℝ
  y : ℝ
  z : ℝ

def N : Vec := ⟨1,0,0,0⟩
def X : Vec := ⟨0,1,0,0⟩
def Y : Vec := ⟨0,0,1,0⟩
def Z : Vec := ⟨0,0,0,1⟩

def eta (u v : Vec) := -u.n*v.n + u.x*v.x + u.y*v.y + u.z*v.z

def pull (a p d y B V s t : ℝ) (u v : Vec) :=
  (3*a^2 - B^2 - V^2)*(p*u.n)*(p*v.n) +
  a^2*(d^2*u.x*v.x + y^2*(u.y*v.y + u.z*v.z)) +
  (s*p*B*u.n)*(s*p*B*v.n) + (t*p*V*u.n)*(t*p*V*v.n)

def stress (P : Vec → Vec → ℝ) (u v : Vec) :=
  P u v - eta u v * (-P N N + P X X + P Y Y + P Z Z)/2

def density (a p d y : ℝ) := a^2*(3*p^2 + d^2 + 2*y^2)/2

structure Profile (ρ : ℝ → ℝ) (a R L C : ℝ) : Prop where
  ha : 0 < a
  hR : 0 < R
  gap : R < L
  cont : Continuous ρ
  core : ∀ r : ℝ, 0 ≤ r → r ≤ R → ρ r = 3*a^2
  bounds : ∀ r : ℝ, 0 ≤ r → 0 ≤ ρ r ∧ ρ r ≤ C*a^2
  vac : ∀ r : ℝ, L ≤ r → ρ r = 0

def mass (ρ : ℝ → ℝ) (r : ℝ) := (∫ s in (0:ℝ)..r, ρ s*s^2)/2

def k (ρ : ℝ → ℝ) (r : ℝ) := √(2*mass ρ r/r^3)
def ell (ρ : ℝ → ℝ) (r : ℝ) := k ρ r + r*deriv (k ρ) r
def flux (M r : ℝ) := r*((1-2*M/r)⁻¹-1)/2
variable {a R L C : ℝ}

variable {ρ : ℝ → ℝ}

private theorem compensated (a p d y B V s t : ℝ) (hs : s^2 = 1) (ht : t^2 = 1) :
    stress (pull a p d y B V s t) = stress (pull a p d y 0 0 0 0) ∧
    stress (pull a p d y B V s t) N N = density a p d y ∧
    ∀ u : Vec, u.n = 0 → stress (pull a p d y B V s t) N u = 0 := by
  have h : pull a p d y B V s t = pull a p d y 0 0 0 0 := by
    funext u v
    unfold pull
    linear_combination (p^2*B^2*u.n*v.n)*hs + (p^2*V^2*u.n*v.n)*ht
  rw [h]
  refine ⟨rfl, ?_, ?_⟩
  · simp [stress, pull, eta, N, X, Y, Z, density]; ring
  · intro u hu
    simp [stress, pull, eta, N, hu]

private theorem core_mass (H : Profile ρ a R L C) {r : ℝ} (hr : 0 ≤ r) (hrR : r ≤ R) :
    mass ρ r = a^2*r^3/2 := by
  have e : Set.EqOn (fun s => ρ s*s^2) (fun s => 3*a^2*s^2) (Set.uIcc 0 r) := by
    rw [Set.uIcc_of_le hr]
    intro s hs
    simp [H.core s hs.1 (hs.2.trans hrR)]
  unfold mass
  rw [intervalIntegral.integral_congr e, intervalIntegral.integral_const_mul, integral_pow]
  norm_num; ring

private theorem core_k (H : Profile ρ a R L C) {r : ℝ} (hr : 0 < r) (hrR : r ≤ R) :
    k ρ r = a := by
  unfold k
  rw [core_mass H hr.le hrR, show 2*(a^2*r^3/2)/r^3 = a^2 by field_simp, Real.sqrt_sq H.ha.le]

private theorem mass_pos (H : Profile ρ a R L C) {r : ℝ} (hr : 0 < r) : 0 < mass ρ r := by
  have ha := H.ha
  rcases le_total r R with h|h
  · rw [core_mass H hr.le h]; positivity
  have c : Continuous (fun s => ρ s*s^2) := H.cont.mul (continuous_id.pow 2)
  have e := integral_add_adjacent_intervals (c.intervalIntegrable 0 R) (c.intervalIntegrable R r)
    (μ := MeasureTheory.volume)
  have h0 : 0 ≤ ∫ s in R..r, ρ s*s^2 := intervalIntegral.integral_nonneg h fun s hs =>
    mul_nonneg (H.bounds s (H.hR.le.trans hs.1)).1 (sq_nonneg _)
  have h1 := core_mass H H.hR.le le_rfl
  have hR := H.hR
  unfold mass at *
  linarith [show 0 < a^2*R^3 by positivity]

private theorem mass_cap (H : Profile ρ a R L C) {r : ℝ} (hr : L ≤ r) : mass ρ r = mass ρ L := by
  have c : Continuous (fun s => ρ s*s^2) := H.cont.mul (continuous_id.pow 2)
  have e : Set.EqOn (fun s => ρ s*s^2) (fun _ => (0:ℝ)) (Set.uIcc L r) := by
    rw [Set.uIcc_of_le hr]
    intro s hs
    simp [H.vac s hs.1]
  unfold mass
  rw [← integral_add_adjacent_intervals (c.intervalIntegrable 0 L) (c.intervalIntegrable L r),
    intervalIntegral.integral_congr e]
  simp

private theorem compactness (H : Profile ρ a R L C) {r : ℝ} (hr : 0 < r) :
    2*mass ρ r/r ≤ C*a^2*r^2/3 := by
  have c : Continuous (fun s => ρ s*s^2) := H.cont.mul (continuous_id.pow 2)
  have d : Continuous (fun s : ℝ => C*a^2*s^2) := by fun_prop
  have b := intervalIntegral.integral_mono_on hr.le (c.intervalIntegrable 0 r)
    (d.intervalIntegrable 0 r) (μ := MeasureTheory.volume) fun s hs =>
      mul_le_mul_of_nonneg_right (H.bounds s hs.1).2 (sq_nonneg s)
  rw [intervalIntegral.integral_const_mul, integral_pow] at b
  norm_num at b
  unfold mass
  rw [div_le_iff₀ hr]
  linarith

private theorem radial (H : Profile ρ a R L C) {r : ℝ} (hr : 0 < r) :
    HasDerivAt (mass ρ) (ρ r*r^2/2) r ∧ HasDerivAt (k ρ) (deriv (k ρ) r) r ∧
    2*ell ρ r*k ρ r + k ρ r^2 = ρ r ∧ 2*(deriv (k ρ) r - (ell ρ r-k ρ r)/r) = 0 := by
  have c : Continuous (fun s => ρ s*s^2) := H.cont.mul (continuous_id.pow 2)
  have dm : HasDerivAt (mass ρ) (ρ r*r^2/2) r :=
    (integral_hasDerivAt_right (c.intervalIntegrable 0 r) (c.stronglyMeasurableAtFilter _ _)
      c.continuousAt).div_const 2
  have hm := mass_pos H hr
  have dk : DifferentiableAt ℝ (k ρ) r :=
    (((dm.const_mul 2).div ((hasDerivAt_id' r).pow 3) (by dsimp; positivity)).sqrt
      (by simp only [Pi.div_apply]; dsimp; positivity)).differentiableAt
  have ident : (fun u => k ρ u ^ 2 * u ^ 3) =ᶠ[𝓝 r] (fun u => 2*mass ρ u) := by
    filter_upwards [lt_mem_nhds hr] with u hu
    have hmu := mass_pos H hu
    unfold k
    rw [Real.sq_sqrt (by positivity)]
    field_simp
  have e := ((dk.hasDerivAt.pow 2).mul ((hasDerivAt_id' r).pow 3)).unique
    ((dm.const_mul 2).congr_of_eventuallyEq ident)
  norm_num at e
  refine ⟨dm, dk.hasDerivAt, ?_, ?_⟩
  · unfold ell
    apply mul_right_cancel₀ (show r^2 ≠ 0 by positivity)
    linarith
  · unfold ell
    field_simp
    ring

private theorem static_limit (M : ℝ) : Tendsto (flux M) atTop (𝓝 M) := by
  have h : Tendsto (fun r : ℝ => 1-2*M/r) atTop (𝓝 (1:ℝ)) := by
    simpa [Pi.sub_def, Pi.div_def] using (tendsto_const_nhds (x := (1:ℝ))).sub
      ((tendsto_const_nhds (x := 2*M)).div_atTop (show Tendsto (fun r : ℝ => r) atTop atTop from tendsto_id))
  have h' : Tendsto (fun r : ℝ => M/(1-2*M/r)) atTop (𝓝 M) := by
    simpa [Pi.div_def] using (tendsto_const_nhds (x := M)).div h one_ne_zero
  apply h'.congr'
  filter_upwards [eventually_gt_atTop (2*M), eventually_gt_atTop (0:ℝ)] with r hM hr
  have hf : 0 < 1-2*M/r := sub_pos.mpr ((div_lt_one hr).mpr hM)
  unfold flux
  rw [div_eq_iff hf.ne']
  have hcancel := inv_mul_cancel₀ hf.ne'
  linear_combination -r/2*hcancel - M*(mul_inv_cancel₀ hr.ne')

theorem common_data (p d y : ℝ → ℝ)
    (H : Profile (fun r => density a (p r) (d r) (y r)) a R L C)
    (small : C*a^2*L^2/3 < 1) :
    let f := fun r => density a (p r) (d r) (y r)
    ∃ M : ℝ, 0 < M ∧ Tendsto (flux M) atTop (𝓝 M) ∧
      (∀ r ≥ L, mass f r = M) ∧
      (∀ r : ℝ, 0 < r → r ≤ R → k f r = a ∧ ell f r = a) ∧
      ∀ r : ℝ, 0 < r → 2*mass f r/r < 1 ∧
        ∀ B V s t : ℝ, s^2 = 1 → t^2 = 1 →
        let T := stress (pull a (p r) (d r) (y r) B V s t)
        T = stress (pull a (p r) (d r) (y r) 0 0 0 0) ∧
        2*ell f r*k f r + k f r^2 = T N N ∧
        2*(deriv (k f) r - (ell f r-k f r)/r) = T N X := by
  intro f
  have hL := H.hR.trans H.gap
  refine ⟨mass f L, mass_pos H hL, static_limit _, fun _ hr => mass_cap H hr, ?_, ?_⟩
  · intro r hr hrR
    have hk : k f r = a := core_k H hr hrR
    have e : 2*ell f r*k f r + k f r^2 = 3*a^2 :=
      (radial H hr).2.2.1.trans (H.core r hr.le hrR)
    rw [hk] at e
    refine ⟨hk, mul_right_cancel₀ H.ha.ne' ?_⟩
    linarith
  intro r hr
  constructor
  · rcases le_total r L with h|h
    · have hc := (H.bounds r hr.le).1.trans (H.bounds r hr.le).2
      exact (compactness H hr).trans_lt (lt_of_le_of_lt
        (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ hr.le h 2) hc) (by norm_num)) small)
    · change 2*mass (fun r => density a (p r) (d r) (y r)) r/r < 1
      rw [mass_cap H h]
      exact lt_of_le_of_lt (div_le_div_of_nonneg_left
        (mul_nonneg (by norm_num) (mass_pos H hL).le) hL h) ((compactness H hL).trans_lt small)
  · intro B V s t hs ht T
    obtain ⟨he,hn,hx⟩ := compensated a (p r) (d r) (y r) B V s t hs ht
    exact ⟨he, (radial H hr).2.2.1.trans hn.symm, (radial H hr).2.2.2.trans (hx X rfl).symm⟩

end EscapeConstraint
