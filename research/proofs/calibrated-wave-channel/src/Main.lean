import Mathlib

open scoped ContDiff

namespace Mission

/-- Cumulative monotone longitudinal translation and stationary spatial cutoff. -/
structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Set.Icc (0 : ℝ) 1
  core : ∀ r ∈ Set.Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

/-- Projected causal envelope including arbitrary concatenations of uniform and
cutoff segments. x is longitudinal position, y the norm of the two transverse
coordinates, and J the integrated longitudinal drift. Launch is in the closed
radius-R ball about (−100,0,0); reception is at (20,0,0). -/
structure Mixed (I : ℝ → ℝ) (m R t : ℝ) (x y J : ℝ → ℝ) : Prop where
  time : 0 ≤ t
  cx : ContinuousOn x (Set.Icc 0 t)
  cy : ContinuousOn y (Set.Icc 0 t)
  cJ : ContinuousOn J (Set.Icc 0 t)
  nonneg : ∀ u ∈ Set.Icc (0 : ℝ) t, 0 ≤ y u
  launch : (x 0 + 100)^2 + y 0 ^ 2 ≤ R^2
  start : J 0 = 0
  finish : x t = 20 ∧ y t = 0
  arc : ∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ t →
    0 ≤ J b - J a ∧ J b - J a ≤ m * (I b - I a) ∧
    (x b - x a - (J b - J a))^2 + (y b - y a)^2 ≤ (b - a)^2
  plateau : ∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ t →
    (∀ u ∈ Set.Icc a b, x u ^ 2 + y u ^ 2 ≤ 17^2) →
    J b - J a = m * (I b - I a)

/-- For the actual cutoff pulse the instantaneous drift, not merely its
upper bound, is prescribed. Radius zero specifies a point launch. -/
def arrivals (I f : ℝ → ℝ) (m R : ℝ) : Set ℝ :=
  {t | ∃ x y J : ℝ → ℝ, Mixed I m R t x y J ∧
    ∀ u ∈ Set.Ioo (0 : ℝ) t,
      HasDerivAt J (m * deriv I u * f (Real.sqrt (x u ^ 2 + y u ^ 2))) u}

/-- Radial Kirchhoff expression in three space dimensions for zero displacement
and initial velocity e*v, at translated separation r and time t. -/
noncomputable def sample (v : ℝ → ℝ) (e r t : ℝ) : ℝ :=
  e * (t / (2 * r * t)) * ∫ s in |r - t|..(r + t), s * v s

open Filter Topology

/-- The comparison of PDE solutions to these integrals via finite propagation,
and the realization of the pulse by a matter system, are external bridges. -/
theorem channel (I f v : ℝ → ℝ) (μ ρ ε : ℝ) (P : Pulse I f)
    (hμ : 0 < μ) (hmax : μ ≤ 1) (hρ : 0 < ρ) (hsmall : ρ < μ / 2)
    (hε : 0 < ε) (hv : Continuous v) (hn : ∀ s : ℝ, 0 ≤ v s)
    (hpos : 0 < v 0) (hsupp : ∀ s : ℝ, ρ ≤ |s| → v s = 0) :
    IsLeast (arrivals I f μ 0) (120 - μ) ∧
    IsLeast (arrivals I f 0 0) 120 ∧
    120 - μ < 120 - μ / 2 ∧ 120 - μ / 2 < 120 - ρ ∧
    (∀ t : ℝ, t ≤ 120 - μ / 2 → t ∉ arrivals I f 0 ρ) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 < 17^2) ∧
    0 < sample v ε (120 - μ) (120 - μ) ∧
    sample v (-ε) (120 - μ) (120 - μ) < 0 ∧
    (∀ (e t : ℝ), 0 ≤ t → t ≤ 120 - μ / 2 → sample v e 120 t = 0) := by
  have hI (u : ℝ) : 0 ≤ I u ∧ I u ≤ 1 := by
    constructor
    · by_cases h : u ≤ 100
      · rw [P.early u h]
      · exact (P.early 100 le_rfl) ▸ P.mono (le_of_not_ge h)
    · by_cases h : 101 ≤ u
      · rw [P.late u h]
      · exact (P.late 101 le_rfl) ▸ P.mono (le_of_not_ge h)
  have speed (a b X Y : ℝ) (hab : a ≤ b) (h : X^2 + Y^2 ≤ (b-a)^2) : X ≤ b-a := by
    have hs : X^2 ≤ (b-a)^2 := by linarith [sq_nonneg Y]
    exact (le_abs_self X).trans ((sq_le_sq.mp hs).trans_eq (abs_of_nonneg (sub_nonneg.mpr hab)))
  have lead {m R t : ℝ} {x y J : ℝ → ℝ} (hm : m ∈ Set.Icc (0 : ℝ) μ)
      (hr : 0 ≤ R) (H : Mixed I m R t x y J) (u : ℝ) (hu : u ∈ Set.Icc (0 : ℝ) t) :
      x u ≤ -100 + R + u + m := by
    have hs := speed 0 R (x 0 + 100) (y 0) hr (by simpa using H.launch)
    obtain ⟨_, hj, ha⟩ := H.arc 0 u le_rfl hu.1 hu.2
    rw [P.early 0 (by norm_num), sub_zero] at hj
    have hju := hj.trans (mul_le_of_le_one_right hm.1 (hI u).2)
    linarith [speed _ _ _ _ hu.1 ha]
  have bound : ∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t := by
    intro m hm R t x y J hr H
    have hp := lead hm hr H t ⟨H.time, le_rfl⟩
    rw [H.finish.1] at hp
    linarith
  have aperture : ∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 < 17^2 := by
    intro m hm t x y J H ht
    have hlate : 101 ≤ t := by linarith [bound m hm ρ t x y J hρ.le H, hm.2]
    refine ⟨hlate, ?_⟩
    rintro u ⟨hlo, hhi⟩
    have hut := hhi.trans hlate
    have hxu : x u ≤ 5/2 := by
      linarith [lead hm hρ.le H u ⟨by linarith, hut⟩, hm.2]
    obtain ⟨_, hj, ha⟩ := H.arc u t (by linarith) hut le_rfl
    have hj1 : J t - J u ≤ 1 := hj.trans ((mul_le_of_le_one_right hm.1
      (show I t - I u ≤ 1 by linarith [(hI t).2, (hI u).1])).trans (hm.2.trans hmax))
    rw [H.finish.1, H.finish.2, zero_sub, neg_sq] at ha
    have hxl : -1 ≤ x u := by linarith [speed _ _ _ _ hut ha]
    have hx : x u ^2 ≤ (5/2:ℝ)^2 := by nlinarith
    have hy : (33/2:ℝ)^2 ≤ (20 - x u - (J t - J u))^2 := by
      exact pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have hb : (t-u)^2 ≤ (20:ℝ)^2 := pow_le_pow_left₀ (sub_nonneg.mpr hut) (by linarith) 2
    linarith
  have least (m : ℝ) (hm : m ∈ Set.Icc (0 : ℝ) μ) : IsLeast (arrivals I f m 0) (120 - m) := by
    let x : ℝ → ℝ := fun u => -100 + u + m * I u
    have hc := P.smooth.continuous
    have h0 := P.early 0 (by norm_num)
    have hm1 := hm.2.trans hmax
    have H : Mixed I m 0 (120-m) x (fun _ => 0) (fun u => m * I u) := by
      refine ⟨by linarith, ?_, continuousOn_const, (continuous_const.mul hc).continuousOn,
        fun _ _ => le_rfl, ?_, ?_, ?_, ?_, ?_⟩
      · exact ((continuous_const.add continuous_id).add (continuous_const.mul hc)).continuousOn
      · simp only [x, h0]; linarith
      · rw [h0, mul_zero]
      · exact ⟨by unfold x; rw [P.late _ (by linarith)]; ring, rfl⟩
      · intro a b _ hab _
        refine ⟨sub_nonneg.mpr (mul_le_mul_of_nonneg_left (P.mono hab) hm.1),
          le_of_eq (mul_sub _ _ _).symm, le_of_eq ?_⟩
        unfold x; ring
      · intros; ring
    refine ⟨⟨x, fun _ => 0, fun u => m * I u, H, ?_⟩, ?_⟩
    · intro u _
      have hd := ((P.smooth.differentiable (by simp)) u).hasDerivAt.const_mul m
      suffices h : deriv I u = 0 ∨ f (Real.sqrt (x u ^ 2 + (0:ℝ)^2)) = 1 by
        rcases h with h|h
        · simpa [h] using hd
        · rw [h, mul_one]; exact hd
      by_cases he : u < 100
      · left
        have hl : I =ᶠ[𝓝 u] fun _ => 0 := (gt_mem_nhds he).mono fun v hv => P.early v hv.le
        exact hl.deriv_eq.trans (deriv_const u _)
      by_cases hl : 101 < u
      · left
        have hh : I =ᶠ[𝓝 u] fun _ => 1 := (lt_mem_nhds hl).mono fun v hv => P.late v hv.le
        exact hh.deriv_eq.trans (deriv_const u _)
      right
      apply P.core
      refine ⟨Real.sqrt_nonneg _, Real.sqrt_le_iff.mpr ⟨by norm_num, ?_⟩⟩
      have ha : 0 ≤ x u := by unfold x; linarith [mul_nonneg hm.1 (hI u).1]
      have hb : x u ≤ 2 := by unfold x; linarith [mul_le_of_le_one_right hm.1 (hI u).2]
      nlinarith
    · rintro t ⟨X, Y, J, HX, _⟩
      simpa using bound m hm 0 t X Y J le_rfl HX
  have hr : 0 < 120 - μ := by linarith
  have hp : 0 < ∫ s in |(120 - μ) - (120 - μ)|..((120 - μ) + (120 - μ)), s * v s := by
    rw [sub_self, abs_zero]
    have hb := add_pos hr hr
    apply intervalIntegral.integral_pos hb (continuous_id.mul hv).continuousOn
    · exact fun s hs => mul_nonneg hs.1.le (hn s)
    · have hev : ∀ᶠ s in 𝓝[>] (0:ℝ), 0 < v s :=
        (hv.continuousWithinAt.eventually (lt_mem_nhds hpos))
      obtain ⟨s, hs, hs'⟩ := ((show ∀ᶠ s in 𝓝[>] (0:ℝ), s ∈ Set.Ioo 0 _ from Ioo_mem_nhdsGT hb).and hev).exists
      exact ⟨s, ⟨hs.1.le,hs.2.le⟩, mul_pos hs.1 hs'⟩
  refine ⟨least μ ⟨hμ.le, le_rfl⟩, by simpa using least 0 ⟨le_rfl,hμ.le⟩,
    by linarith, by linarith, ?_, bound, aperture, ?_, ?_, ?_⟩
  · rintro t ht ⟨x,y,J,H,_⟩
    linarith [bound 0 ⟨le_rfl,hμ.le⟩ ρ t x y J hρ.le H]
  · exact mul_pos (mul_pos hε (by positivity)) hp
  · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε) (by positivity)) hp
  · intro e t ht hmaxT
    have hz : Set.EqOn (fun s : ℝ => s * v s) (fun _ => 0) (Set.uIcc |120 - t| (120 + t)) := by
      rw [abs_of_nonneg (by linarith : 0 ≤ 120 - t), Set.uIcc_of_le (by linarith)]
      intro s hs
      change s * v s = 0
      rw [hsupp s (by linarith [hs.1, le_abs_self s]), mul_zero]
    unfold sample
    rw [intervalIntegral.integral_congr hz]
    simp

end Mission
