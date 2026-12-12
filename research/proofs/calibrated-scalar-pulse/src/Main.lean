import Mathlib

namespace CalibratedScalarPulse
open scoped ContDiff Topology
open Filter
noncomputable section

abbrev Dir := Fin 3
abbrev Frame := Option Dir
abbrev Covector := Frame → ℝ
abbrev Tensor := Frame → Frame → ℝ
abbrev Space := EuclideanSpace ℝ Dir
abbrev Data := Space → Dir → ℝ

/- In an orthonormal Lorentz frame, none denotes time, some i denotes space. -/
def eta (a b : Frame) : ℝ := if a = b then (if a = none then -1 else 1) else 0

def scalar (d : Covector) : Tensor := fun a b =>
  d a * d b - eta a b * (-(d none)^2 + ∑ i : Dir, d (some i)^2) / 2

def ray (T : Tensor) (i : Dir) (s : ℝ) : ℝ :=
  T none none + s * T none (some i) + s * T (some i) none + s^2 * T (some i) (some i)

def total (n : ℕ) (T : Tensor) (a : Fin n → ℝ) (d : Fin n → Covector) : Tensor :=
  fun i j => T i j + ∑ k, a k * scalar (d k) i j

/- Initial spatial derivatives vanish. Clock entries are normalized by the
   positive square root of the material kinetic coefficient. -/
def normal (v : ℝ) : Covector := fun i => if i = none then v else 0

def loaded (B f : Space → ℝ) (e : ℝ) (bit : Bool) : Data := fun x =>
  ![Real.sqrt ((B x)^2 - (e * f x)^2), if bit then e * f x else 0,
    if bit then 0 else e * f x]

def kinetic (v : Dir → ℝ) : Tensor := fun i j => ∑ k, scalar (normal (v k)) i j

def Aperture (U : Set Space) (x : Space) (f : Space → ℝ) : Prop :=
  ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ tsupport f ⊆ U ∧ f x ≠ 0

def Balanced (B f : Space → ℝ) (e : ℝ) : Prop :=
  (∀ x, |e * f x| < B x) ∧
  (∀ bit k, ContDiff ℝ ∞ (fun x => loaded B f e bit x k)) ∧
  (∀ x, f x = 0 → ∀ bit, loaded B f e bit x = ![B x, 0, 0]) ∧
  (∀ x, f x ≠ 0 → loaded B f e true x ≠ loaded B f e false x) ∧
  (∀ x bit, kinetic (loaded B f e bit x) = scalar (normal (B x)))

/- The receiver map, if used, acts on the whole initial profile. Its nonzero
   first variation is a conditional hypothesis, not a propagation theorem. -/
def contrast (R : Data → ℝ) (B f : Space → ℝ) (e : ℝ) : ℝ :=
  R (loaded B f e true) - R (loaded B f e false)

private lemma ray_total (n : ℕ) (T : Tensor) (a : Fin n → ℝ) (d : Fin n → Covector)
    (i : Dir) (s : ℝ) (hs : s^2 = 1) :
    ray (total n T a d) i s =
      ray T i s + ∑ k, a k * (d k none + s * d k (some i))^2 := by
  have single (p : Covector) : ray (scalar p) i s = (p none + s * p (some i))^2 := by
    simp [ray, scalar, eta]
    linear_combination (-( -(p none)^2 + ∑ j : Dir, p (some j)^2) / 2) * hs
  simp_rw [← single]
  simp only [ray, total, mul_add, Finset.mul_sum, Finset.sum_add_distrib]
  simp_rw [← mul_assoc, mul_comm s (a _), mul_comm (s^2) (a _)]
  ring

private lemma rotate (p q : Covector) (c s : ℝ) (h : c^2 + s^2 = 1) :
    scalar (c • p - s • q) + scalar (s • p + c • q) = scalar p + scalar q := by
  let u := c • p - s • q
  let v := s • p + c • q
  have prod (i j : Frame) : u i * u j + v i * v j = p i * p j + q i * q j := by
    simp only [u, v, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    linear_combination (p i * p j + q i * q j) * h
  have squares (i : Frame) : u i ^ 2 + v i ^ 2 = p i ^ 2 + q i ^ 2 := by
    simpa only [sq] using prod i i
  have spatial : (∑ i : Dir, u (some i)^2) + (∑ i : Dir, v (some i)^2) =
      (∑ i : Dir, p (some i)^2) + (∑ i : Dir, q (some i)^2) := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => squares (some i)
  change scalar u + scalar v = _
  funext i j
  simp only [Pi.add_apply, scalar]
  linear_combination prod i j + eta i j / 2 * (squares none - spatial)

private lemma normal_scale (v : ℝ) (i j : Frame) :
    scalar (normal v) i j = v^2 * scalar (normal 1) i j := by
  by_cases hi : i = none <;> by_cases hj : j = none <;>
    simp [scalar, normal, hi, hj] <;> ring

private lemma balance (B f : Space → ℝ) (hB : ContDiff ℝ ∞ B) (hp : ∀ y, 0 < B y)
    (hf : ContDiff ℝ ∞ f) (hc : HasCompactSupport f) :
    ∀ᶠ e in 𝓝[>] (0 : ℝ), Balanced B f e := by
  have hs : HasCompactSupport (f / B) := by
    rw [div_eq_mul_inv]
    exact hc.mul_right
  obtain ⟨C, hC⟩ := hs.exists_bound_of_continuous
    (hf.continuous.div hB.continuous (fun y => (hp y).ne'))
  have hpos : 0 < C + 1 := by linarith [norm_nonneg ((f / B) 0), hC 0]
  filter_upwards [self_mem_nhdsWithin,
    (eventually_lt_nhds (one_div_pos.mpr hpos)).filter_mono nhdsWithin_le_nhds] with e he he'
  change 0 < e at he
  have bound (y : Space) : |e * f y| < B y := by
    have h : e * ‖(f / B) y‖ < 1 :=
      lt_of_le_of_lt (mul_le_mul_of_nonneg_left ((hC y).trans (by linarith : C ≤ C + 1)) he.le)
        ((lt_div_iff₀ hpos).mp he')
    rw [Pi.div_apply, Real.norm_eq_abs, abs_div, abs_of_pos (hp y), ← mul_div_assoc,
      div_lt_iff₀ (hp y), one_mul] at h
    rwa [abs_mul, abs_of_pos he]
  have rad (y : Space) : 0 < (B y)^2 - (e * f y)^2 := by
    rw [sub_pos, sq_lt_sq, abs_of_pos (hp y)]
    exact bound y
  refine ⟨bound, ?_, ?_, ?_, ?_⟩
  · have hsignal : ContDiff ℝ ∞ (fun y => e * f y) := contDiff_const.mul hf
    have hclock := ((hB.pow 2).sub (hsignal.pow 2)).sqrt (fun y => (rad y).ne')
    intro bit k
    cases bit <;> fin_cases k <;> simp [loaded] <;>
      first | exact hclock | exact hsignal | exact contDiff_const
  · intro y hy bit
    simp [loaded, hy, Real.sqrt_sq (hp y).le]
  · intro y hy h
    have h1 := congrFun h 1
    exact mul_ne_zero he.ne' hy (by simpa [loaded] using h1)
  · intro y bit
    funext i j
    cases bit <;> simp [kinetic, loaded, Fin.sum_univ_three] <;>
      rw [normal_scale, normal_scale (B y), normal_scale (e * f y), normal_scale 0,
        Real.sq_sqrt (rad y).le] <;> ring

theorem vacuum_or_compensated_pulse :
    (∀ (n : ℕ) (T : Tensor) (a : Fin n → ℝ) (d : Fin n → Covector),
      (∀ k, 0 < a k) → (∀ i s, s^2 = 1 → 0 ≤ ray T i s) →
      (∀ i s, s^2 = 1 → ray (total n T a d) i s = 0) →
      (∀ k, d k = 0) ∧ ∀ i s, s^2 = 1 → ray T i s = 0) ∧
    (∀ (p q : Covector) (c s : ℝ), c^2 + s^2 = 1 →
      scalar (c • p - s • q) + scalar (s • p + c • q) = scalar p + scalar q) ∧
    (∀ (U : Set Space) (x : Space), IsOpen U → x ∈ U → ∃ f, Aperture U x f) ∧
    (∀ (U : Set Space) (x : Space) (B f : Space → ℝ),
      ContDiff ℝ ∞ B → (∀ y, 0 < B y) → Aperture U x f →
      (∀ y bit, HasDerivAt (fun e => loaded B f e bit y 0) 0 0) ∧
      (∀ᶠ e in 𝓝[>] (0 : ℝ), Balanced B f e) ∧
      ∀ (R : Data → ℝ) (k : ℝ), HasDerivAt (contrast R B f) k 0 → k ≠ 0 →
        ∀ᶠ e in 𝓝[>] (0 : ℝ), Balanced B f e ∧
          |k| * e / 2 < |R (loaded B f e true) - R (loaded B f e false)|) := by
  refine ⟨?_, rotate, ?_, ?_⟩
  · intro n T a d ha hT htotal
    have vanish (i : Dir) (s : ℝ) (hs : s^2 = 1) :
        ray T i s = 0 ∧ ∀ k, d k none + s * d k (some i) = 0 := by
      have h := htotal i s hs
      rw [ray_total n T a d i s hs] at h
      have hn (k : Fin n) (_ : k ∈ Finset.univ) :
          0 ≤ a k * (d k none + s * d k (some i))^2 := mul_nonneg (ha k).le (sq_nonneg _)
      obtain ⟨ht, hsum⟩ := (add_eq_zero_iff_of_nonneg (hT i s hs) (Finset.sum_nonneg hn)).mp h
      refine ⟨ht, fun k => ?_⟩
      have hz := (Finset.sum_eq_zero_iff_of_nonneg hn).mp hsum k (Finset.mem_univ k)
      exact sq_eq_zero_iff.mp ((mul_eq_zero.mp hz).resolve_left (ha k).ne')
    refine ⟨?_, fun i s hs => (vanish i s hs).1⟩
    intro k
    have both (i : Dir) : d k none = 0 ∧ d k (some i) = 0 := by
      have a₁ := (vanish i 1 (by norm_num)).2 k
      have a₂ := (vanish i (-1) (by norm_num)).2 k
      constructor <;> linarith
    funext j
    cases j with
    | none => exact (both 0).1
    | some i => exact (both i).2
  · intro U x hU hx
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
    let b : ContDiffBump x := ⟨r / 4, r / 2, by positivity, by linarith⟩
    refine ⟨b, b.contDiff, b.hasCompactSupport, ?_, ?_⟩
    · rw [b.tsupport_eq]
      exact (Metric.closedBall_subset_ball (show b.rOut < r by dsimp [b]; linarith)).trans hsub
    · rw [b.one_of_mem_closedBall (Metric.mem_closedBall_self b.rIn_pos.le)]
      exact one_ne_zero
  · intro U x B f hB hp hf
    have hb := balance B f hB hp hf.1 hf.2.1
    refine ⟨?_, hb, ?_⟩
    · intro y bit
      have h := (((hasDerivAt_id' (0 : ℝ)).mul_const (f y)).pow 2).const_sub ((B y)^2)
      have h' := h.sqrt (by simp [Pi.pow_apply, (hp y).ne'])
      simpa [loaded, Pi.pow_apply] using h'
    · intro R k hk hne
      have hzero : contrast R B f 0 = 0 := by
        have h : loaded B f 0 true = loaded B f 0 false := by funext y; simp [loaded]
        simp [contrast, h]
      have low := hk.tendsto_slope_zero_right.abs.eventually_const_lt
        (half_lt_self (abs_pos.mpr hne))
      filter_upwards [hb, low, self_mem_nhdsWithin] with e he hlo hepos
      change 0 < e at hepos
      refine ⟨he, ?_⟩
      rw [zero_add, hzero, sub_zero, smul_eq_mul, ← div_eq_inv_mul, abs_div,
        abs_of_pos hepos, lt_div_iff₀ hepos] at hlo
      rw [mul_div_right_comm]
      exact hlo

end
end CalibratedScalarPulse
