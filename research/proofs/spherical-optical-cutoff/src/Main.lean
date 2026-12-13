import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

noncomputable section
open Set
namespace PositiveTrace

/-- t = proper radius / a, r = area radius / a, n = log lapse, s = h S / 2.
    The independent coefficient q is fixed by a² q = h and 6 q = ε. -/
structure Profile (L a q h c M : ℝ) where
  r : ℝ → ℝ
  u : ℝ → ℝ
  n : ℝ → ℝ
  v : ℝ → ℝ
  s : ℝ → ℝ
  du : ℝ → ℝ
  dv : ℝ → ℝ
  ds : ℝ → ℝ
  A : ℝ → ℝ
  d : ℝ → ℝ
  J : ℝ → ℝ
  cn : Continuous n
  center : r 0 = 0
  regular : J 0 = 0
  vacuum : s L = 0
  endSlope : 0 ≤ v L
  exterior : 2 * M = a * r L * (1 - Real.exp (2 * n L))
  radius : ∀ t ∈ Ioc 0 L, 0 < r t
  speed : ∀ t ∈ Icc 0 L, 0 < u t ∧ u t ≤ 1
  dr : ∀ t ∈ Icc 0 L, HasDerivAt r (u t) t
  dn : ∀ t ∈ Icc 0 L, HasDerivAt n (v t) t
  ddu : ∀ t ∈ Icc 0 L, HasDerivAt u (du t) t
  ddv : ∀ t ∈ Icc 0 L, HasDerivAt v (dv t) t
  dds : ∀ t ∈ Icc 0 L, HasDerivAt s (ds t) t
  density : ∀ t ∈ Icc 0 L, 0 ≤ A t
  ceiling : ∀ t ∈ Icc 0 L, s t ≤ 3 * q ∧ 4 * c * s t ≤ 3 * h
  scalar : ∀ t ∈ Icc 0 L, r t ^ 2 * s t = q *
    (1 - 2 * r t * du t - r t ^ 2 * dv t - (r t * v t + u t) ^ 2)
  flux : ∀ t ∈ Icc 0 L, J t = Real.exp (n t) * r t ^ 2 * (v t - ds t)
  traceLaw : ∀ t ∈ Icc 0 L, HasDerivAt J (a ^ 2 * Real.exp (n t) * r t ^ 2 *
    (A t * (1 - 4 * c * s t / (3 * h)) + 4 * c * A t ^ 2 / 3 + 2 * c * d t ^ 2 / 3)) t

variable {L a q h c M : ℝ}

def optical (g : Profile L a q h c M) (t : ℝ) : ℝ :=
  ∫ x in (0 : ℝ)..t, Real.exp (-g.n x)

private theorem on_segment {f : ℝ → ℝ} {x y : ℝ}
    (df : ∀ t ∈ Icc x y, ∃ z : ℝ, HasDerivAt f z t)
    (pos : ∀ t ∈ Ioo x y, 0 ≤ deriv f t) : MonotoneOn f (Icc x y) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc x y)
  · exact continuousOn_of_forall_continuousAt fun t ht => (df t ht).choose_spec.continuousAt
  · exact fun t ht => (df t (interior_subset ht)).choose_spec.differentiableAt.differentiableWithinAt
  · rwa [interior_Icc]

private theorem optical_deriv (g : Profile L a q h c M) (t : ℝ) :
    HasDerivAt (optical g) (Real.exp (-g.n t)) t := by
  have cn : Continuous (fun x => Real.exp (-g.n x)) := Real.continuous_exp.comp g.cn.neg
  exact intervalIntegral.integral_hasDerivAt_right (cn.intervalIntegrable 0 t)
    (cn.stronglyMeasurableAtFilter _ _) cn.continuousAt

private theorem lapse (g : Profile L a q h c M) (hL : 0 < L) (hc : 0 ≤ c) (hh : 0 < h) :
    ∀ t ∈ Icc 0 L, g.n t ≤ g.n L + g.s t := by
  have jm : MonotoneOn g.J (Icc 0 L) := by
    refine on_segment (fun t ht => ⟨_, g.traceLaw t ht⟩) ?_
    intro t ht
    have ht' : t ∈ Icc 0 L := Ioo_subset_Icc_self ht
    rw [(g.traceLaw t ht').deriv]
    have hs := sub_nonneg.mpr ((div_le_one (by positivity : 0 < 3 * h)).mpr (g.ceiling t ht').2)
    have hA := g.density t ht'
    positivity
  have ym : MonotoneOn (fun t => g.n t - g.s t) (Icc 0 L) := by
    refine on_segment (fun t ht => ⟨_, (g.dn t ht).fun_sub (g.dds t ht)⟩) ?_
    intro t ht
    have ht' : t ∈ Icc 0 L := Ioo_subset_Icc_self ht
    rw [((g.dn t ht').fun_sub (g.dds t ht')).deriv]
    have j := jm (left_mem_Icc.mpr hL.le) ht' ht.1.le
    rw [g.regular, g.flux t ht'] at j
    have hr := g.radius t ⟨ht.1,ht.2.le⟩
    exact nonneg_of_mul_nonneg_right j (by positivity)
  intro t ht
  have y := ym ht (right_mem_Icc.mpr hL.le) ht.2
  dsimp at y
  rw [g.vacuum] at y
  linarith

private theorem inner_sign (q r u v s du dv E N : ℝ)
    (hq : 0 < q) (cap : q ≤ 1/4) (hr : r ≤ 1) (hr0 : 0 ≤ r)
    (hu : 0 < u) (hu1 : u ≤ 1) (hs : s ≤ 3*q) (he : 1 - s ≤ E + N)
    (sc : r^2*s = q*(1 - 2*r*du - r^2*dv - (r*v+u)^2)) :
    0 ≤ E-u + N - q*(2*u*u + 2*r*du + (2*r*u*v + r^2*dv)) + q*(5*u-3*r^2*u) := by
  have h1 : 0 ≤ (1-r^2)*(3*q-s) := mul_nonneg (by nlinarith) (by linarith)
  have h2 : 0 ≤ (1-u)*(1-3*q*(1-r^2)-q*(1-u)) := by
    apply mul_nonneg (by linarith)
    linarith [mul_nonneg hq.le (sq_nonneg r), mul_nonneg hq.le hu.le]
  linarith only [he, sc, h1, h2, mul_nonneg hq.le (sq_nonneg (r*v))]

private theorem outer_sign (q r u v s du dv E N : ℝ)
    (hq : 0 < q) (cap : q ≤ 1/4) (hr : 1 ≤ r) (hu1 : u ≤ 1)
    (he : 1 - s ≤ E + N) (sc : r^2*s = q*(1 - 2*r*du - r^2*dv - (r*v+u)^2)) :
    0 ≤ E-u + N - q*((2*du*r - 2*u*u)/r^2 + dv) := by
  have hr2 : 0 < r^2 := by nlinarith
  have h1 := mul_nonneg (show 0 ≤ r^2-2*q by nlinarith) (sub_nonneg.mpr hu1)
  have h2 := mul_nonneg hq.le (show 0 ≤ 2*(1-u)-(1-2*u^2) by nlinarith [sq_nonneg (1-u)])
  have h3 := mul_le_mul_of_nonneg_left he hr2.le
  apply nonneg_of_mul_nonneg_right _ hr2
  have hx := div_mul_cancel₀ (2*du*r-2*u*u) hr2.ne'
  linarith only [h1, h2, h3, sc, mul_nonneg hq.le (sq_nonneg (r*v+u)), congrArg (fun z => q*z) hx]

private def inside (g : Profile L a q h c M) (t : ℝ) : ℝ :=
  optical g t - g.r t + g.n L*t - q*(2*g.r t*g.u t + g.r t^2*g.v t) + q*(5*g.r t-g.r t^3)

private def outside (g : Profile L a q h c M) (t : ℝ) : ℝ :=
  optical g t - g.r t + g.n L*t - q*(2*g.u t/g.r t + g.v t) + 4*q

private theorem core (g : Profile L a q h c M) (hq : 0 < q) (cap : q ≤ 1/4)
    (energy : ∀ t ∈ Icc 0 L, 1 - g.s t ≤ Real.exp (-g.n t) + g.n L)
    {b : ℝ} (hb : b ∈ Icc 0 L) (small : ∀ t ∈ Icc 0 b, g.r t ≤ 1) : 0 ≤ inside g b := by
  have sub : Icc 0 b ⊆ Icc 0 L := Icc_subset_Icc_right hb.2
  have d (t : ℝ) (ht : t ∈ Icc 0 L) :=
    have r := g.dr t ht
    ((((optical_deriv g t).fun_sub r).fun_add ((hasDerivAt_id t).const_mul (g.n L))).fun_sub
      ((((r.const_mul 2).fun_mul (g.ddu t ht)).fun_add ((r.fun_pow 2).fun_mul (g.ddv t ht))).const_mul q)).fun_add
        (((r.const_mul 5).fun_sub (r.fun_pow 3)).const_mul q)
  have mono : MonotoneOn (inside g) (Icc 0 b) := by
    refine on_segment (fun t ht => ⟨_, d t (sub ht)⟩) ?_
    intro t ht
    have h := sub (Ioo_subset_Icc_self ht)
    unfold inside
    erw [(d t h).deriv]
    norm_num
    exact inner_sign _ _ _ _ _ _ _ _ _ hq cap (small t (Ioo_subset_Icc_self ht))
      (g.radius t ⟨ht.1,h.2⟩).le (g.speed t h).1 (g.speed t h).2 (g.ceiling t h).1 (energy t h) (g.scalar t h)
  have start : inside g 0 = 0 := by simp [inside, optical, g.center]
  exact start ▸ mono (left_mem_Icc.mpr hb.1) (right_mem_Icc.mpr hb.1) hb.1

private theorem shell (g : Profile L a q h c M) (hq : 0 < q) (cap : q ≤ 1/4)
    (energy : ∀ t ∈ Icc 0 L, 1 - g.s t ≤ Real.exp (-g.n t) + g.n L)
    {b : ℝ} (hb : b ∈ Icc 0 L) (large : ∀ t ∈ Icc b L, 1 ≤ g.r t) : outside g b ≤ outside g L := by
  have sub : Icc b L ⊆ Icc 0 L := Icc_subset_Icc_left hb.1
  have d (t : ℝ) (ht : t ∈ Icc b L) :=
    have r := g.dr t (sub ht)
    have hr : g.r t ≠ 0 := by linarith [large t ht]
    ((((optical_deriv g t).fun_sub r).fun_add ((hasDerivAt_id t).const_mul (g.n L))).fun_sub
      (((((g.ddu t (sub ht)).const_mul 2).fun_div r hr).fun_add (g.ddv t (sub ht))).const_mul q)).add_const (4*q)
  have mono : MonotoneOn (outside g) (Icc b L) := by
    refine on_segment (fun t ht => ⟨_, d t ht⟩) ?_
    intro t ht
    have h := Ioo_subset_Icc_self ht
    unfold outside
    erw [(d t h).deriv]
    norm_num
    apply sub_nonneg.mp
    exact outer_sign _ _ _ _ _ _ _ _ _ hq cap (large t h) (g.speed t (sub h)).2 (energy t (sub h)) (g.scalar t (sub h))
  exact mono (left_mem_Icc.mpr hb.2) (right_mem_Icc.mpr hb.2) hb.2

theorem optical_cutoff (ε : ℝ) (g : Profile L a q h c M)
    (hL : 0 < L) (ha : 0 < a) (hq : 0 < q) (hc : 0 ≤ c) (hM : 0 ≤ M)
    (scale : a ^ 2 * q = h) (cut : 6 * q = ε) (cap : ε ≤ 3 / 2) :
    (∀ t ∈ Icc 0 L, g.n t ≤ g.n L + g.s t) ∧
    a * g.r L + M ≤ a * optical g L + 4 * a * q ∧
    (optical g L < g.r L → M ^ 2 < 8 * h * ε / 3) := by
  have hh : 0 < h := scale ▸ (by positivity : 0 < a ^ 2 * q)
  have bound := lapse g hL hc hh
  have energy (t : ℝ) (ht : t ∈ Icc 0 L) : 1 - g.s t ≤ Real.exp (-g.n t) + g.n L := by
    linarith [bound t ht, Real.add_one_le_exp (-g.n t)]
  have cap' : q ≤ 1/4 := by linarith
  have edge := right_mem_Icc.mpr hL.le
  have rad := g.radius L ⟨hL, le_rfl⟩
  have u := (g.speed L edge).1
  have v := g.endSlope
  have rm : MonotoneOn g.r (Icc 0 L) := by
    refine on_segment (fun t ht => ⟨_, g.dr t ht⟩) ?_
    intro t ht
    have t' := Ioo_subset_Icc_self ht
    rw [(g.dr t t').deriv]
    exact (g.speed t t').1.le
  have total : 0 ≤ optical g L - g.r L + g.n L * L + 4*q := by
    rcases le_total (g.r L) 1 with hs | hs
    · have z := core g hq cap' energy edge (fun t ht => (rm ht edge ht.2).trans hs)
      unfold inside at z
      have h1 : 5*g.r L - g.r L^3 ≤ 4 := by
        linarith [mul_nonneg (sub_nonneg.mpr hs)
          (show 0 ≤ 4-g.r L-g.r L^2 by nlinarith)]
      have h2 : 0 ≤ q*(2*g.r L*g.u L + g.r L^2*g.v L) := by positivity
      linarith only [z,h2,mul_le_mul_of_nonneg_left h1 hq.le]
    · have cont : ContinuousOn g.r (Icc 0 L) :=
        continuousOn_of_forall_continuousAt fun t ht => (g.dr t ht).continuousAt
      obtain ⟨b,hb,r1⟩ := intermediate_value_Icc hL.le cont (show (1:ℝ) ∈ Icc (g.r 0) (g.r L) from
        ⟨by simp [g.center], hs⟩)
      have z := core g hq cap' energy hb (fun t ht =>
        (rm (Icc_subset_Icc_right hb.2 ht) hb ht.2).trans r1.le)
      have w := shell g hq cap' energy hb (fun t ht =>
        r1.ge.trans (rm hb (Icc_subset_Icc_left hb.1 ht) ht.1))
      have eq : inside g b = outside g b := by simp [inside,outside,r1]; ring
      rw [eq] at z
      have zw := z.trans w
      unfold outside at zw
      linarith only [zw, (show 0 ≤ q * (2*g.u L/g.r L + g.v L) by positivity)]
  have radius_le : g.r L ≤ L := by
    have m : MonotoneOn (fun t => t - g.r t) (Icc 0 L) := by
      refine on_segment (fun t ht => ⟨_, (hasDerivAt_id t).fun_sub (g.dr t ht)⟩) ?_
      intro t ht
      have t' := Ioo_subset_Icc_self ht
      erw [((hasDerivAt_id t).fun_sub (g.dr t t')).deriv]
      exact sub_nonneg.mpr (g.speed t t').2
    simpa [g.center] using m (left_mem_Icc.mpr hL.le) edge hL.le
  have mass : M ≤ a * g.r L * (-g.n L) := by
    linarith only [g.exterior, mul_le_mul_of_nonneg_left
      (Real.add_one_le_exp (2*g.n L)) (show 0 ≤ a * g.r L by positivity)]
  have red := nonneg_of_mul_nonneg_right (hM.trans mass) (by positivity)
  have budget : a * g.r L + M ≤ a * optical g L + 4 * a * q := by
    linarith only [mass, mul_nonneg ha.le total,
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left radius_le ha.le) red]
  refine ⟨bound, budget, fun fast => ?_⟩
  have lt : M < 4 * a * q := by linarith [mul_lt_mul_of_pos_left fast ha]
  rw [← scale, ← cut]
  nlinarith only [mul_pos (sub_pos.mpr lt) (show 0 < 4*a*q+M by positivity)]

end PositiveTrace
