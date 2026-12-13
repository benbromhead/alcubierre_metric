import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Tactic

open Filter MeasureTheory Set Topology

namespace SignedShell

/-- At zero amplitude, x = δm/r, j = δm'/r, q = δP,
    z = r δ(u-U+z_radial-T)/3. -/
structure Jet (a R : ℝ) (x j q z : ℝ → ℝ) : Prop where
  left : x a = 0
  lapse : q R = 0
  massDer : ∀ r ∈ Ioo a R, HasDerivAt x (j r - x r / r) r
  lapseDer : ∀ r ∈ Ioo a R, HasDerivAt q (j r + x r / r) r
  weyl : ∀ r ∈ Ioo a R, z r = j r - 3 * x r / r

/-- The profiles are scaled by amplitude; joint continuity may use extensions
    off the physical rectangle. M is the exterior mass and rho the half-time. -/
structure Matched (a R c : ℝ) (x j q z : ℝ → ℝ → ℝ) (M rho : ℝ → ℝ) : Prop where
  cx : Continuous (Function.uncurry x)
  cj : Continuous (Function.uncurry j)
  cq : Continuous (Function.uncurry q)
  cz : Continuous (Function.uncurry z)
  cp : ∀ e r, 0 < 1 + e * q e r
  cf : ∀ e r, 0 < 1 - 2 * e * x e r
  jet : Jet a R (x 0) (j 0) (q 0) (z 0)
  exactData : ∀ᶠ e in 𝓝[>] (0 : ℝ),
    x e a = 0 ∧ q e R = 0 ∧ M e = e * R * x e R ∧
    (∀ r ∈ Ioo a R, HasDerivAt (x e) (j e r - x e r / r) r) ∧
    M e / e^2 = -8 * c * (x e R)^2 / R +
      (∫ r in a..R, -2 * q e r * r * j e r - 6 * c * (1 + e * q e r) * (z e r)^2) ∧
    (rho e - R) / e = -a * q e a / (1 + e * q e a) +
      (∫ r in a..R, (2 * (1 + e * q e r) * x e r - q e r) /
        ((1 + e * q e r) * (1 - 2 * e * x e r)))

private lemma Jet.massIntegral {a R : ℝ} {x j q z : ℝ → ℝ}
    (h : Jet a R x j q z) (ha : 0 < a) (hR : a < R) (c : ℝ)
    (cx : Continuous x) (cj : Continuous j) (cq : Continuous q) (cz : Continuous z)
    (hend : x R = 0) :
    (∫ r in a..R, -2 * q r * r * j r - 6 * c * (z r)^2) =
      3 * (∫ r in a..R, (x r)^2) - 6 * c * (∫ r in a..R, (j r)^2) := by
  let F := fun r => -2 * q r * r * x r + r * (x r)^2 + 18 * c * (x r)^2 / r
  let A := fun r => -2 * q r * r * j r - 6 * c * (z r)^2
  let B := fun r => 3 * (x r)^2
  let C := fun r => 6 * c * (j r)^2
  have hA : Continuous A := by unfold A; fun_prop
  have hB : Continuous B := by unfold B; fun_prop
  have hC : Continuous C := by unfold C; fun_prop
  have cF : ContinuousOn F (Icc a R) := by
    unfold F
    refine ContinuousOn.add (by fun_prop) (ContinuousOn.div (by fun_prop) (by fun_prop) ?_)
    exact fun r hr => (ha.trans_le hr.1).ne'
  have dF : ∀ r ∈ Ioo a R, HasDerivAt F (A r - (B r - C r)) r := by
    intro r hr
    have hp := ha.trans hr.1
    have dx := h.massDer r hr
    have dq := h.lapseDer r hr
    have dr := hasDerivAt_id' r
    unfold F A B C
    rw [h.weyl r hr]
    convert! ((((dq.const_mul (-2)).mul dr).mul dx).add (dr.mul (dx.pow 2))).add
      (((dx.pow 2).const_mul (18*c)).div dr hp.ne') using 1
    simp only [Pi.mul_apply, Pi.pow_apply]
    field_simp
    ring
  have ia := hA.intervalIntegrable (μ := volume) a R
  have ib := hB.intervalIntegrable (μ := volume) a R
  have ic := hC.intervalIntegrable (μ := volume) a R
  have eq := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hR.le cF dF
    (ia.sub (ib.sub ic))
  rw [intervalIntegral.integral_sub ia (ib.sub ic), intervalIntegral.integral_sub ib ic] at eq
  unfold A B C F at eq
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at eq
  simp only [h.left, hend, mul_zero, zero_pow (by decide : 2 ≠ 0), zero_div,
    add_zero, sub_zero] at eq
  exact sub_eq_zero.mp eq

private lemma Jet.timeIntegral {a R : ℝ} {x j q z : ℝ → ℝ}
    (h : Jet a R x j q z) (ha : 0 < a) (hR : a < R)
    (cx : Continuous x) (cq : Continuous q) (hend : x R = 0) :
    -a * q a + (∫ r in a..R, 2 * x r - q r) = 3 * ∫ r in a..R, x r := by
  let F := fun r => r * x r - r * q r
  have dF : ∀ r ∈ Ioo a R, HasDerivAt F (2 * x r - q r - 3 * x r) r := by
    intro r hr
    have hp := ha.trans hr.1
    have dr := hasDerivAt_id' r
    unfold F
    convert! (dr.mul (h.massDer r hr)).sub (dr.mul (h.lapseDer r hr)) using 1
    field_simp
    ring
  have ia : IntervalIntegrable (fun r => 2 * x r - q r) volume a R :=
    (show Continuous (fun r => 2 * x r - q r) by fun_prop).intervalIntegrable a R
  have ib : IntervalIntegrable (fun r => 3 * x r) volume a R :=
    (show Continuous (fun r => 3 * x r) by fun_prop).intervalIntegrable a R
  have eq := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hR.le
    (show ContinuousOn F (Icc a R) by unfold F; fun_prop) dF (ia.sub ib)
  rw [intervalIntegral.integral_sub ia ib, intervalIntegral.integral_const_mul] at eq
  unfold F at eq
  rw [hend, h.left, h.lapse] at eq
  linarith

/-- Limits do not require a shape sign. The strict branch compares the
    full diameter time against 2R - 2M in infinity-normalized coordinates. -/
theorem signedAdvance (a R c : ℝ) (ha : 0 < a) (hR : a < R) (hc : 0 < c)
    (x j q z : ℝ → ℝ → ℝ) (M rho : ℝ → ℝ) (h : Matched a R c x j q z M rho) :
    x 0 R = 0 ∧
    Tendsto (fun e => M e / e^2) (𝓝[>] 0)
      (𝓝 (3 * (∫ r in a..R, (x 0 r)^2) - 6 * c * (∫ r in a..R, (j 0 r)^2))) ∧
    Tendsto (fun e => (rho e - R) / e) (𝓝[>] 0) (𝓝 (3 * ∫ r in a..R, x 0 r)) ∧
    ((∀ r ∈ Icc a R, x 0 r ≤ 0) → (∃ r ∈ Ioo a R, x 0 r < 0) →
      2 * c * (∫ r in a..R, (j 0 r)^2) < (∫ r in a..R, (x 0 r)^2) →
      ∀ᶠ e in 𝓝[>] (0 : ℝ), 0 < M e ∧ 2 * rho e < 2 * R - 2 * M e) := by
  have cx := h.cx
  have cj := h.cj
  have cq := h.cq
  have cz := h.cz
  have x0 : Continuous (x 0) := cx.comp (continuous_const.prodMk continuous_id)
  have j0 : Continuous (j 0) := cj.comp (continuous_const.prodMk continuous_id)
  have q0 : Continuous (q 0) := cq.comp (continuous_const.prodMk continuous_id)
  have z0 : Continuous (z 0) := cz.comp (continuous_const.prodMk continuous_id)
  have xR : Continuous (fun e => x e R) := cx.comp (continuous_id.prodMk continuous_const)
  have qa : Continuous (fun e => q e a) := cq.comp (continuous_id.prodMk continuous_const)
  let B := fun e r => -2 * q e r * r * j e r - 6 * c * (1 + e * q e r) * (z e r)^2
  let T := fun e r => (2 * (1 + e * q e r) * x e r - q e r) /
    ((1 + e * q e r) * (1 - 2 * e * x e r))
  have cB : Continuous (Function.uncurry B) := by
    change Continuous (fun p : ℝ × ℝ => -2 * Function.uncurry q p * p.2 * Function.uncurry j p -
      6 * c * (1 + p.1 * Function.uncurry q p) * (Function.uncurry z p)^2)
    fun_prop
  have cT : Continuous (Function.uncurry T) := by
    change Continuous (fun p : ℝ × ℝ =>
      (2 * (1 + p.1 * Function.uncurry q p) * Function.uncurry x p - Function.uncurry q p) /
      ((1 + p.1 * Function.uncurry q p) * (1 - 2 * p.1 * Function.uncurry x p)))
    refine Continuous.div (by fun_prop) (by fun_prop) ?_
    exact fun p => (mul_pos (h.cp p.1 p.2) (h.cf p.1 p.2)).ne'
  let m := fun e => -8 * c * (x e R)^2 / R + (∫ r in a..R, B e r)
  let t := fun e => -a * q e a / (1 + e * q e a) + (∫ r in a..R, T e r)
  have cm : Continuous m := by
    unfold m
    exact Continuous.add (by fun_prop)
      (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' cB a R)
  have ct : Continuous t := by
    unfold t
    refine Continuous.add (Continuous.div (by fun_prop) (by fun_prop) ?_)
      (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' cT a R)
    exact fun e => (h.cp e a).ne'
  have hm : Tendsto (fun e => M e / e^2) (𝓝[>] 0) (𝓝 (m 0)) := by
    apply (cm.continuousWithinAt (x := 0) (s := Ioi 0)).tendsto.congr'
    filter_upwards [h.exactData] with e he using he.2.2.2.2.1.symm
  have ht : Tendsto (fun e => (rho e - R) / e) (𝓝[>] 0) (𝓝 (t 0)) := by
    apply (ct.continuousWithinAt (x := 0) (s := Ioi 0)).tendsto.congr'
    filter_upwards [h.exactData] with e he using he.2.2.2.2.2.symm
  have hsmall : Tendsto (fun e => M e / e) (𝓝[>] 0) (𝓝 0) := by
    have he : Tendsto (fun e : ℝ => e) (𝓝[>] 0) (𝓝 0) := nhdsWithin_le_nhds
    have hh := he.mul hm
    rw [zero_mul] at hh
    apply hh.congr'
    filter_upwards [self_mem_nhdsWithin] with e (he : 0 < e)
    field_simp
  have hend : x 0 R = 0 := by
    have hh : Tendsto (fun e => M e / e) (𝓝[>] 0) (𝓝 (R * x 0 R)) := by
      have hh := (continuous_const.mul xR : Continuous (fun e => R * x e R))
      apply (hh.continuousWithinAt (x := 0) (s := Ioi 0)).tendsto.congr'
      filter_upwards [self_mem_nhdsWithin, h.exactData] with e (he : 0 < e) hd
      rw [hd.2.2.1, eq_div_iff he.ne', Pi.mul_apply]
      ring
    exact (mul_eq_zero.mp (tendsto_nhds_unique hh hsmall)).resolve_left (ha.trans hR).ne'
  unfold m B at hm
  simp only [hend, zero_pow (by decide : 2 ≠ 0), mul_zero, zero_div, zero_mul, add_zero,
    zero_add, mul_one, h.jet.massIntegral ha hR c x0 j0 q0 z0 hend] at hm
  unfold t T at ht
  simp only [zero_mul, mul_zero, add_zero, sub_zero, mul_one, div_one,
    h.jet.timeIntegral ha hR x0 q0 hend] at ht
  refine ⟨hend, hm, ht, ?_⟩
  intro hnonpos hneg hw
  have hp : 0 < 3 * (∫ r in a..R, (x 0 r)^2) - 6 * c * (∫ r in a..R, (j 0 r)^2) := by
    linarith
  have hn : 0 < ∫ r in a..R, -x 0 r := by
    apply intervalIntegral.integral_pos hR x0.neg.continuousOn
    · exact fun r hr => neg_nonneg.mpr (hnonpos r ⟨hr.1.le, hr.2⟩)
    obtain ⟨r, hr, hv⟩ := hneg
    exact ⟨r, ⟨hr.1.le, hr.2.le⟩, neg_pos.mpr hv⟩
  rw [intervalIntegral.integral_neg] at hn
  have hs : 3 * (∫ r in a..R, x 0 r) + 0 < 0 := by linarith
  filter_upwards [self_mem_nhdsWithin, hm.eventually (lt_mem_nhds hp),
    (ht.add hsmall).eventually (gt_mem_nhds hs)] with e (he : 0 < e) hm' ht'
  change 0 < M e / e^2 at hm'
  change (rho e - R) / e + M e / e < 0 at ht'
  rw [← add_div] at ht'
  have ha' := (div_lt_iff₀ he).mp ht'
  have hm'' := (lt_div_iff₀ (pow_pos he 2)).mp hm'
  constructor <;> linarith

end SignedShell
