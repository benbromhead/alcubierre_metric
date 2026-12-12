import Mathlib

open MeasureTheory Set

noncomputable section
namespace LocalPreparation

/-- The radial profile is χ(R)(2401/R + b R³) for R>0, zero at the origin.
This is the profile multiplied by R, as it occurs after angular integration. -/
def radial (χ : ℝ → ℝ) (b R : ℝ) : ℝ := χ R * (2401 + b * R^4)

def Cutoff (χ : ℝ → ℝ) : Prop :=
  (∀ r, 0 ≤ χ r) ∧ (∀ r, r ≤ 1 ∨ 7 ≤ r → χ r = 0) ∧
    ∀ r ∈ Icc (2 : ℝ) 6, χ r = 1

/-- Radius times spherical mean at squared radius u, center offset d. -/
def shell (χ : ℝ → ℝ) (b d u : ℝ) : ℝ :=
  if d = 0 then radial χ b (Real.sqrt u)
  else (∫ r in Real.sqrt u - d..Real.sqrt u + d, radial χ b r) / (2 * d)

/-- The normalized light-cone residue for the minimal energy density. -/
def residue (w : ℝ → ℝ) (u : ℝ) : ℝ :=
  deriv (deriv w) u / 2 - deriv (deriv (deriv (fun v => v * w v))) u / 3

/-- Observer time, spatial offset, and switch time. A normalized sampling
measure may include point masses, or a smooth weight times the switch. -/
abbrev Sample := ℝ × ℝ × ℝ

def Tube (z : Sample) : Prop :=
  z.1 ∈ Ioo (4 : ℝ) 5 ∧ z.2.1 ∈ Ico (0 : ℝ) 1 ∧ z.2.2 ∈ Icc (0 : ℝ) 1

def first (χ : ℝ → ℝ) (b : ℝ) (ν : Measure Sample) : ℝ :=
  ∫ z, residue (shell χ b z.2.1) ((z.1 - z.2.2)^2) ∂ν

/-- Normalized free out-state sample: 2π² times the vacuum-subtracted reading.
The coefficients a n are of order n+2 and need not have either sign. -/
def reading (χ : ℝ → ℝ) (b : ℝ) (ν : Measure Sample) (a : ℕ → ℝ) (x : ℝ) : ℝ :=
  first χ b ν * x + ∑' n : ℕ, a n * x^(n+2)


open Filter Topology

private lemma shell_eq (χ : ℝ → ℝ) (hc : Cutoff χ) (b d u : ℝ)
    (hd : d ∈ Ico (0 : ℝ) 1) (hu : u ∈ Ioo (9 : ℝ) 25) :
    shell χ b d u = 2401 + b * (u^2 + 2*u*d^2 + d^4/5) := by
  have hu0 : 0 ≤ u := by linarith [hu.1]
  have hlo : 3 < Real.sqrt u := (Real.lt_sqrt (by norm_num)).2 (by linarith [hu.1])
  have hhi : Real.sqrt u < 5 := (Real.sqrt_lt hu0 (by norm_num)).2 (by linarith [hu.2])
  unfold shell
  split
  · rename_i e
    subst d
    rw [radial, hc.2.2 _ ⟨by linarith, by linarith⟩, show Real.sqrt u ^ 4 = u^2 by
      rw [show 4 = 2*2 by rfl, pow_mul, Real.sq_sqrt hu0]]
    ring
  · rename_i e
    have h : EqOn (radial χ b) (fun r => 2401 + b * r^4)
        (uIcc (Real.sqrt u - d) (Real.sqrt u + d)) := by
      rw [uIcc_of_le (by linarith [hd.1])]
      intro r hr
      rw [radial, hc.2.2 r ⟨by linarith [hr.1, hd.2], by linarith [hr.2, hd.2]⟩, one_mul]
    rw [intervalIntegral.integral_congr h, intervalIntegral.integral_add
      (continuous_const.intervalIntegrable _ _) ((by fun_prop : Continuous (fun r : ℝ => b*r^4)).intervalIntegrable _ _),
      intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_pow,
      smul_eq_mul, div_eq_iff (by positivity : (2:ℝ) * d ≠ 0)]
    rw [← Real.sq_sqrt hu0]
    simp only [Real.sqrt_sq (Real.sqrt_nonneg u)]
    push_cast
    ring

private lemma jet (w : ℝ → ℝ) (b c e u : ℝ)
    (h : w =ᶠ[𝓝 u] fun v => b*v^2 + e*v + c) : residue w u = -b := by
  have hq : (fun v => v * w v) =ᶠ[𝓝 u] fun v => b*v^3 + e*v^2 + c*v := by
    filter_upwards [h] with v hv
    rw [hv]
    ring
  have dp : deriv (fun v : ℝ => b*v^2 + e*v + c) = fun v => (b*2)*v + e := by
    funext v
    convert (((hasDerivAt_pow 2 v).const_mul b).add ((hasDerivAt_id' v).const_mul e)).add_const c |>.deriv using 1
    norm_num
    ring
  have dq : deriv (fun v : ℝ => b*v^3 + e*v^2 + c*v) = fun v => (b*3)*v^2 + (e*2)*v + c := by
    funext v
    convert ((((hasDerivAt_pow 3 v).const_mul b).add ((hasDerivAt_pow 2 v).const_mul e)).add
      ((hasDerivAt_id' v).const_mul c)).deriv using 1
    norm_num
    ring
  have ddq : deriv (fun v : ℝ => (b*3)*v^2 + (e*2)*v + c) = fun v => (b*6)*v + e*2 := by
    funext v
    convert ((((hasDerivAt_pow 2 v).const_mul (b*3)).add ((hasDerivAt_id' v).const_mul (e*2))).add_const c).deriv using 1
    norm_num
    ring
  unfold residue
  rw [h.deriv.deriv_eq, hq.deriv.deriv.deriv_eq, dp, dq, ddq,
    (((hasDerivAt_id' u).const_mul (b*2)).add_const e).deriv,
    (((hasDerivAt_id' u).const_mul (b*6)).add_const (e*2)).deriv]
  ring

private lemma powers (x y L : ℝ) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ L) (hL : L ≤ 1)
    (n : ℕ) : y^(n+2) - x^(n+2) ≤ (n+2 : ℝ) * (L * (y-x)) := by
  have hgap := sub_nonneg.mpr hxy

  induction n with
  | zero =>
    push_cast
    nlinarith [mul_le_mul_of_nonneg_right (hxy.trans hy) hgap, mul_le_mul_of_nonneg_right hy hgap]
  | succ n ih =>
    have hsub : 0 ≤ y^(n+2) - x^(n+2) := sub_nonneg.mpr (pow_le_pow_left₀ hx hxy _)
    have hxp := (pow_le_of_le_one hx (hxy.trans (hy.trans hL)) (by omega : n+2 ≠ 0)).trans (hxy.trans hy)
    rw [show n.succ+2 = (n+2)+1 by omega, pow_succ y (n+2), pow_succ x (n+2)]
    push_cast
    nlinarith [mul_le_mul_of_nonneg_right (hy.trans hL) hsub, mul_le_mul_of_nonneg_right hxp hgap]

private lemma terms (a : ℕ → ℝ) (n : ℕ) (x : ℝ) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    ‖a n * x^(n+2)‖ ≤ (n + 2 : ℝ) * |a n| := by
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (pow_nonneg hx _), mul_comm]
  exact mul_le_mul_of_nonneg_right ((pow_le_one₀ hx hx1).trans (by linarith [Nat.cast_nonneg (α := ℝ) n])) (abs_nonneg _)

private lemma tails (a : ℕ → ℝ) (C L : ℝ) (hs : HasSum (fun n : ℕ => (n + 2 : ℝ) * |a n|) C)
    (hL : L ≤ 1) (hC : 2 * L * C ≤ 1) (x y : ℝ) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ L)
    (sx : Summable (fun n : ℕ => a n * x^(n+2))) (sy : Summable (fun n : ℕ => a n * y^(n+2))) :
    |(∑' n, a n * y^(n+2)) - ∑' n, a n * x^(n+2)| ≤ (y-x)/2 := by
  have bound (n : ℕ) : |a n * y^(n+2) - a n * x^(n+2)| ≤ (n+2 : ℝ) * |a n| * (L * (y-x)) := by
    rw [← mul_sub, abs_mul, abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hx hxy _)),
      mul_comm (n+2 : ℝ), mul_assoc]
    exact mul_le_mul_of_nonneg_left (powers x y L hx hxy hy hL n) (abs_nonneg _)
  have st := sy.hasSum.sub sx.hasSum
  have hb := hs.mul_right (L * (y-x))
  have cap : C * (L * (y-x)) ≤ (y-x)/2 := by nlinarith [mul_le_mul_of_nonneg_right hC (sub_nonneg.mpr hxy)]
  apply le_trans _ cap
  exact abs_le.mpr ⟨hasSum_le (fun n => (abs_le.mp (bound n)).1) hb.neg st,
    hasSum_le (fun n => (abs_le.mp (bound n)).2) st hb⟩

private lemma invert (f : ℝ → ℝ) (b L : ℝ) (hb : b = 1 ∨ b = -1) (hL : 0 < L)
    (h0 : f 0 = 0) (hc : ContinuousOn f (Icc 0 L))
    (hs : ∀ x y : ℝ, 0 ≤ x → x ≤ y → y ≤ L → b * (f x - f y) ∈ Icc ((y-x)/2) (3*(y-x)/2))
    (q : ℝ) (hq : q ∈ Icc (0 : ℝ) (L/2)) :
    (∃! x, x ∈ Icc (0 : ℝ) L ∧ f x = -b * q) ∧
    ∀ x ∈ Icc (0 : ℝ) L, f x = -b * q → x ∈ Icc (2*q/3) (2*q) := by
  have hmono : StrictMonoOn (fun x => -b * f x) (Icc 0 L) := by
    intro x hx y hy hxy
    dsimp only
    linarith [(hs x y hx.1 hxy.le hy.2).1]
  have endpt := (hs 0 L le_rfl hL.le le_rfl).1
  rw [h0] at endpt
  have qm : q ∈ Icc (-b * f 0) (-b * f L) := by
    rw [h0, mul_zero]
    exact ⟨hq.1, by linarith [hq.2]⟩
  obtain ⟨x,hx,hfx⟩ := intermediate_value_Icc hL.le (continuousOn_const.mul hc) qm
  change -b * f x = q at hfx
  constructor
  · refine ⟨x, ⟨hx, ?_⟩, ?_⟩
    · rcases hb with rfl | rfl <;> linarith
    · rintro y ⟨hy, he⟩
      apply hmono.injOn hy hx
      change -b * f y = -b * f x
      rw [hfx, he]
      rcases hb with rfl | rfl <;> ring
  · intro y hy he
    have hsamp := hs 0 y le_rfl hy.1 hy.2
    rw [h0, he, mem_Icc] at hsamp
    rcases hb with rfl | rfl <;> constructor <;> linarith

/-- Radial light-cone response, both signs with nonnegative control, and
quantitative all-orders inversion. The wave-to-residue identity, existence of
unitary scattering, Taylor representation and coefficient convergence for a
physical field are external. No QFT or gravitational dynamics is asserted. -/
theorem tune (χ : ℝ → ℝ) (hc : Cutoff χ) (b : ℝ) (hb : b = 1 ∨ b = -1) :
    (∀ r : ℝ, 0 ≤ radial χ b r) ∧
    (∀ d ∈ Ico (0 : ℝ) 1, ∀ u ∈ Ioo (9 : ℝ) 25,
      shell χ b d u = 2401 + b * (u^2 + 2*u*d^2 + d^4/5) ∧
      residue (shell χ b d) u = -b) ∧
    ∀ (ν : Measure Sample) [IsProbabilityMeasure ν], (∀ᵐ z ∂ν, Tube z) →
      first χ b ν = -b ∧
      ∀ (a : ℕ → ℝ) (C L : ℝ), HasSum (fun n : ℕ => (n + 2 : ℝ) * |a n|) C →
        0 < L → L ≤ 1 → 2 * L * C ≤ 1 →
        (∀ x ∈ Icc (0 : ℝ) L, Summable (fun n : ℕ => a n * x^(n+2))) ∧
        (∀ x y : ℝ, 0 ≤ x → x ≤ y → y ≤ L →
          b * (reading χ b ν a x - reading χ b ν a y) ∈ Icc ((y-x)/2) (3*(y-x)/2)) ∧
        (∀ q ∈ Icc (0 : ℝ) (L/2),
          (∃! x, x ∈ Icc (0 : ℝ) L ∧ reading χ b ν a x = -b * q) ∧
          ∀ x ∈ Icc (0 : ℝ) L, reading χ b ν a x = -b * q → x ∈ Icc (2*q/3) (2*q)) := by
  have sh (d : ℝ) (hd : d ∈ Ico (0 : ℝ) 1) (u : ℝ) (hu : u ∈ Ioo (9 : ℝ) 25) :
      shell χ b d u = 2401 + b * (u^2 + 2*u*d^2 + d^4/5) ∧
      residue (shell χ b d) u = -b := by
    refine ⟨shell_eq χ hc b d u hd hu, jet _ b (2401+b*d^4/5) (2*b*d^2) _ ?_⟩
    filter_upwards [Ioo_mem_nhds hu.1 hu.2] with v hv
    rw [shell_eq χ hc b d v hd hv]
    ring
  refine ⟨?_, sh, ?_⟩
  · intro r
    unfold radial
    by_cases h : r ≤ 1 ∨ 7 ≤ r
    · rw [hc.2.1 r h, zero_mul]
    push Not at h
    apply mul_nonneg (hc.1 r)
    have hr := pow_le_pow_left₀ (by linarith [h.1] : 0 ≤ r) h.2.le 4
    rcases hb with rfl | rfl <;> nlinarith [sq_nonneg (r^2)]
  intro ν hν ht
  have hf : first χ b ν = -b := by
    unfold first
    calc
      _ = ∫ _ : Sample, -b ∂ν := by
        apply integral_congr_ae
        filter_upwards [ht] with z hz
        have hl : 3 < z.1 - z.2.2 := by linarith [hz.1.1, hz.2.2.2]
        have hr : z.1 - z.2.2 < 5 := by linarith [hz.1.2, hz.2.2.1]
        exact (sh _ hz.2.1 _ ⟨by nlinarith, by nlinarith⟩).2
      _ = -b := by simp
  refine ⟨hf, ?_⟩
  intro a C L hs hL hL1 hC
  have hbnd (n : ℕ) (x : ℝ) (hx : x ∈ Icc (0 : ℝ) L) := terms a n x hx.1 (hx.2.trans hL1)
  have sm (x : ℝ) (hx : x ∈ Icc (0 : ℝ) L) : Summable (fun n : ℕ => a n * x^(n+2)) :=
    .of_norm_bounded hs.summable (fun n => hbnd n x hx)
  have diff (x y : ℝ) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ L) :
      b * (reading χ b ν a x - reading χ b ν a y) ∈ Icc ((y-x)/2) (3*(y-x)/2) := by
    have ht := abs_le.mp (tails a C L hs hL1 hC x y hx hxy hy
      (sm x ⟨hx, hxy.trans hy⟩) (sm y ⟨hx.trans hxy, hy⟩))
    unfold reading
    rw [hf]
    rcases hb with rfl | rfl <;> constructor <;> linarith
  refine ⟨sm, diff, invert _ b L hb hL ?_ ?_ diff⟩
  · simp [reading]
  · unfold reading
    exact (continuousOn_const.mul continuousOn_id).add
      (continuousOn_tsum (f := fun n x => a n * x^(n+2)) (fun _ => by fun_prop) hs.summable hbnd)

end LocalPreparation
