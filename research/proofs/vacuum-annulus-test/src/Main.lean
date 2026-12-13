import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Tactic
open Filter MeasureTheory Set Topology
 
namespace SignedResponse

noncomputable def kernel (r s : ℝ) : ℝ :=
  (3 * r^2 + s^2) / (3 * r * (r^2 - s^2)^3)

noncomputable def density (a R b : ℝ) (j : ℝ → ℝ) (r : ℝ) : ℝ :=
  -(48 * b * ∫ s in a..R, j s * kernel r s)

noncomputable def smear (a R L U b : ℝ) (j φ : ℝ → ℝ) : ℝ :=
  ∫ r in L..U, φ r * density a R b j r

structure Hump (a R : ℝ) (g j : ℝ → ℝ) : Prop where
  cg : Continuous g
  cj : Continuous j
  deriv : ∀ s ∈ Ioo a R, HasDerivAt g (j s) s
  left : g a = 0
  right : g R = 0
  nonpos : ∀ s ∈ Icc a R, g s ≤ 0
  strict : ∃ s ∈ Ioo a R, g s < 0

noncomputable def slope (r s : ℝ) : ℝ :=
  4 * s * (5 * r^2 + s^2) / (3 * r * (r^2 - s^2)^4)

theorem kernel_deriv {r s : ℝ} (hs : 0 < s) (h : s < r) :
    HasDerivAt (kernel r) (slope r s) s := by
  have hr := hs.trans h
  have hd : 0 < r^2 - s^2 := sub_pos.mpr ((sq_lt_sq₀ hs.le hr.le).mpr h)
  have hx := (hasDerivAt_id' s).pow 2
  unfold kernel slope
  convert (hx.const_add (3 * r^2)).div (((hx.const_sub (r^2)).pow 3).const_mul (3 * r))
    (by dsimp; positivity) using 1
  simp only [Pi.pow_apply]
  field_simp
  ring

theorem density_neg {a R b r : ℝ} (ha : 0 < a) (haR : a < R) (hb : 0 < b)
    {g j : ℝ → ℝ} (hg : Hump a R g j) (hr : R < r) :
    density a R b j r < 0 := by
  have hp := (ha.trans haR).trans hr
  have hd (s : ℝ) (hs : s ∈ Icc a R) : 0 < r^2 - s^2 :=
    sub_pos.mpr ((sq_lt_sq₀ (ha.le.trans hs.1) hp.le).mpr (hs.2.trans_lt hr))
  have dk (s : ℝ) (hs : s ∈ Icc a R) :=
    kernel_deriv (ha.trans_le hs.1) (hs.2.trans_lt hr)
  have ck : ContinuousOn (kernel r) (Icc a R) := fun s hs =>
    (dk s hs).continuousAt.continuousWithinAt
  have ds : ContinuousOn (slope r) (Icc a R) := by
    unfold slope
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro s hs
    have := hd s hs
    positivity
  have pos (s : ℝ) (hs : s ∈ Icc a R) : 0 < slope r s := by
    have := hd s hs
    have := ha.trans_le hs.1
    unfold slope
    positivity
  have ibp := intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
    (a := a) (b := R) (u := g) (v := kernel r) (u' := j) (v' := slope r)
    hg.cg.continuousOn (by rwa [uIcc_of_le haR.le])
    (by rw [min_eq_left haR.le, max_eq_right haR.le]; exact hg.deriv)
    (by rw [min_eq_left haR.le, max_eq_right haR.le]; exact fun s hs => dk s (Ioo_subset_Icc_self hs))
    (hg.cj.intervalIntegrable _ _) (by apply ContinuousOn.intervalIntegrable; rwa [uIcc_of_le haR.le])
  rw [hg.left, hg.right, zero_mul, zero_mul, sub_zero, zero_sub] at ibp
  have strict : 0 < ∫ s in a..R, -(g s * slope r s) := by
    apply intervalIntegral.integral_pos haR (hg.cg.continuousOn.mul ds).neg
    · intro s hs
      have h := Ioc_subset_Icc_self hs
      exact neg_nonneg.mpr (mul_nonpos_of_nonpos_of_nonneg (hg.nonpos s h) (pos s h).le)
    · obtain ⟨s, hs, hn⟩ := hg.strict
      have h := Ioo_subset_Icc_self hs
      exact ⟨s, h, neg_pos.mpr (mul_neg_of_neg_of_pos hn (pos s h))⟩
  rw [intervalIntegral.integral_neg, ibp, neg_neg] at strict
  exact neg_neg_of_pos (mul_pos (by positivity : 0 < 48 * b) strict)

theorem density_cont {a R L U b : ℝ} (ha : 0 < a) (haR : a < R) (hL : R < L)
    {j : ℝ → ℝ} (hj : Continuous j) : ContinuousOn (density a R b j) (Icc L U) := by
  let v (r s : ℝ) := j s * kernel (max r L) (min (max s a) R)
  have cv : Continuous (Function.uncurry v) := by
    unfold Function.uncurry v kernel
    refine (hj.comp continuous_snd).mul (Continuous.div (by fun_prop) (by fun_prop) ?_)
    intro x
    have hs : 0 < min (max x.2 a) R := lt_min (lt_max_of_lt_right ha) (ha.trans haR)
    have hl : min (max x.2 a) R < max x.1 L :=
      lt_of_le_of_lt (min_le_right _ _) (hL.trans_le (le_max_right _ _))
    have hr := hs.trans hl
    have hd := sub_pos.mpr ((sq_lt_sq₀ hs.le hr.le).mpr hl)
    positivity
  have ci := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (μ := volume) cv a R
  have cm : Continuous (fun _ : ℝ => 48 * b) := continuous_const
  apply (cm.mul ci).neg.continuousOn.congr
  intro r hr
  unfold density
  dsimp
  congr 2
  apply intervalIntegral.integral_congr
  rw [uIcc_of_le haR.le]
  intro s hs
  simp only [v, max_eq_left hr.1, max_eq_left hs.1, min_eq_left hs.2]

/-- `j` is the derivative of the unscaled first mass variation `g`. The test
    weight `φ` may include the angular area factor. `D` is the exact smeared
    observable; its one-sided response law is an input, not a QFT theorem. -/
theorem exteriorObstruction (a R L U b : ℝ) (ha : 0 < a) (haR : a < R)
    (hL : R < L) (hU : L < U) (hb : 0 < b)
    (g j φ : ℝ → ℝ) (hg : Hump a R g j)
    (hφ : ContinuousOn φ (Icc L U)) (hφ₀ : ∀ r ∈ Icc L U, 0 ≤ φ r)
    (hφ₁ : ∃ r ∈ Ioo L U, 0 < φ r) :
    (∀ r, R < r → density a R b j r < 0) ∧ smear a R L U b j φ < 0 ∧
    ∀ D : ℝ → ℝ, Tendsto (fun e => D e / e) (𝓝[>] 0) (𝓝 (smear a R L U b j φ)) →
      (∀ᶠ e in 𝓝[>] (0 : ℝ), D e < 0) ∧
      ¬ ∃ e : ℕ → ℝ, Tendsto e atTop (𝓝[>] 0) ∧ ∀ n, D (e n) = 0 := by
  have hn (r : ℝ) (hr : R < r) := density_neg ha haR hb hg hr
  have hneg : smear a R L U b j φ < 0 := by
    have hc : ContinuousOn (density a R b j) (Icc L U) := density_cont ha haR hL hg.cj
    have hi : 0 < ∫ r in L..U, -(φ r * density a R b j r) := by
      apply intervalIntegral.integral_pos hU (hφ.mul hc).neg
      · intro r hr
        exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos (hφ₀ r (Ioc_subset_Icc_self hr))
          (hn r (hL.trans hr.1)).le)
      · obtain ⟨r, hr, hp⟩ := hφ₁
        exact ⟨r, Ioo_subset_Icc_self hr, neg_pos.mpr (mul_neg_of_pos_of_neg hp (hn r (hL.trans hr.1)))⟩
    rw [intervalIntegral.integral_neg, neg_pos] at hi
    exact hi
  refine ⟨hn, hneg, ?_⟩
  intro D hd
  have he : ∀ᶠ e in 𝓝[>] (0 : ℝ), D e < 0 := by
    filter_upwards [hd.eventually_lt_const hneg, self_mem_nhdsWithin] with e ht hp
    exact (div_neg_iff.mp ht).resolve_left (fun h => not_lt_of_ge (le_of_lt hp) h.2) |>.1
  refine ⟨he, ?_⟩
  rintro ⟨e, ht, hz⟩
  obtain ⟨n, hn⟩ := (ht.eventually he).exists
  exact hn.ne (hz n)

end SignedResponse
