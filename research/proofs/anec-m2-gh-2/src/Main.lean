import Mathlib

open Real MeasureTheory Filter Topology

noncomputable section
namespace ClosedGH

/-! ### Closed FRW universes in conformal time
`g = a(η)² (−dη² + dΩ₃²)` on `ℝ × S³` (any smooth `a > 0`), with `S³ = {y ∈ ℝ⁴ : |y| = 1}` carrying
the round metric induced from `ℝ⁴`. The causal character of a curve does not depend on the
conformal factor `a(η)² > 0`, so curves are tested against `−dη² + |dy|²`. -/

/-- `p` lies on the unit sphere `S³ ⊂ ℝ⁴`. -/
def OnS3 (p : Fin 4 → ℝ) : Prop := ∑ k, p k ^ 2 = 1

/-- `s ↦ (η s, y s)` restricted to `[s₁, s₂]` is an absolutely continuous curve in `ℝ × S³` that is
almost everywhere future-directed (`dη/ds > 0`) and causal (`|dy/ds|² ≤ (dη/ds)²`). -/
def IsCausalS3 (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ) : Prop :=
  AbsolutelyContinuousOnInterval η s₁ s₂ ∧
  (∀ k : Fin 4, AbsolutelyContinuousOnInterval (fun s => y s k) s₁ s₂) ∧
  (∀ s, OnS3 (y s)) ∧
  ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
    0 < deriv η s ∧ ∑ k, deriv (fun s => y s k) s ^ 2 ≤ deriv η s ^ 2

/-- Same as `IsCausalS3`, timelike: `|dy/ds|² < (dη/ds)²` almost everywhere. -/
def IsTimelikeS3 (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ) : Prop :=
  AbsolutelyContinuousOnInterval η s₁ s₂ ∧
  (∀ k : Fin 4, AbsolutelyContinuousOnInterval (fun s => y s k) s₁ s₂) ∧
  (∀ s, OnS3 (y s)) ∧
  ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
    0 < deriv η s ∧ ∑ k, deriv (fun s => y s k) s ^ 2 < deriv η s ^ 2

/-- Spatial track of the null geodesic through the pole `(0, 0, 0, 1)`: the unit-speed great
circle in the `(y⁰, y³)` plane; the geodesic is `θ ↦ (η, y) = (θ, gamS3 θ)`. -/
def gamS3 (θ : ℝ) : Fin 4 → ℝ := ![-Real.sin θ, 0, 0, Real.cos θ]

/-- In the closed universe `(−L/2, L/2) × S³` of conformal height `L`, the null geodesic
`θ ↦ (θ, gamS3 θ)`, `|θ| < L/2`, is achronal: no future-directed timelike curve inside the universe
joins two of its points. -/
def AchronalS3 (L : ℝ) : Prop :=
  ∀ (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ), s₁ < s₂ → IsTimelikeS3 η y s₁ s₂ →
    (∀ s ∈ Set.Icc s₁ s₂, |η s| < L / 2) →
    ¬ ((∃ θ₁ : ℝ, |θ₁| < L / 2 ∧ η s₁ = θ₁ ∧ y s₁ = gamS3 θ₁) ∧
      (∃ θ₂ : ℝ, |θ₂| < L / 2 ∧ η s₂ = θ₂ ∧ y s₂ = gamS3 θ₂))

/-! ### Analytic lemmas -/

lemma ac_le {F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → deriv F s ≤ 0) : F b ≤ F a := by
  have hint : (∫ s in Set.Ioc a b, deriv F s) = F b - F a := by
    rw [← intervalIntegral.integral_of_le hab]
    exact hF.integral_deriv_eq_sub
  have hneg' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), deriv F s ≤ 0 := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hneg] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have h0 : (∫ s in Set.Ioc a b, deriv F s) ≤ 0 := integral_nonpos_of_ae hneg'
  linarith

lemma ac_lt {F : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → deriv F s < 0) : F b < F a := by
  have hGi : Integrable (deriv F) (volume.restrict (Set.Ioc a b)) := by
    have := hF.intervalIntegrable_deriv
    rwa [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le] at this
  have hint : (∫ s in Set.Ioc a b, deriv F s) = F b - F a := by
    rw [← intervalIntegral.integral_of_le hab.le]
    exact hF.integral_deriv_eq_sub
  have hneg' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), deriv F s < 0 := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hneg] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have hpos : 0 < ∫ s in Set.Ioc a b, (-(deriv F)) s := by
    rw [integral_pos_iff_support_of_nonneg_ae
      (hneg'.mono fun s hs => by simpa using hs.le) hGi.neg]
    by_contra h0
    have h1 : (volume.restrict (Set.Ioc a b)) (Function.support (-(deriv F))) = 0 :=
      le_antisymm (not_lt.mp h0) bot_le
    have h2 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), s ∉ Function.support (-(deriv F)) :=
      measure_eq_zero_iff_ae_notMem.mp h1
    have h3 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), False := by
      filter_upwards [h2, hneg'] with s hs1 hs2
      exact hs1 (by simpa [Function.mem_support] using hs2.ne)
    rw [Filter.eventually_false_iff_eq_bot, ae_eq_bot, Measure.restrict_eq_zero,
      Real.volume_Ioc, ENNReal.ofReal_eq_zero] at h3
    linarith
  have e : (∫ s in Set.Ioc a b, (-(deriv F)) s) = -(∫ s in Set.Ioc a b, deriv F s) := by
    simp only [Pi.neg_apply]
    exact integral_neg _
  linarith

/-- `|F'| ≤ G'` a.e. on `[a, b]` gives `|F b − F a| ≤ G b − G a`. -/
lemma lip_ae {F G : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hG : AbsolutelyContinuousOnInterval G a b)
    (hae : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → |deriv F s| ≤ deriv G s) :
    |F b - F a| ≤ G b - G a := by
  have hup : AbsolutelyContinuousOnInterval (fun s => F s - G s) a b := hF.sub hG
  have hdn : AbsolutelyContinuousOnInterval (fun s => -F s - G s) a b := hF.neg.sub hG
  have key : ∀ᵐ s : ℝ, s ∈ Set.Icc a b →
      deriv (fun s => F s - G s) s ≤ 0 ∧ deriv (fun s => -F s - G s) s ≤ 0 := by
    filter_upwards [hae, hF.ae_differentiableAt, hG.ae_differentiableAt] with s hs dF dG hsI
    have hsU : s ∈ Set.uIcc a b := by rw [Set.uIcc_of_le hab]; exact hsI
    have DF := (dF hsU).hasDerivAt
    have DG := (dG hsU).hasDerivAt
    have h1 : HasDerivAt (fun s => F s - G s) (deriv F s - deriv G s) s := DF.sub DG
    have h2 : HasDerivAt (fun s => -F s - G s) (-deriv F s - deriv G s) s := DF.neg.sub DG
    rw [h1.deriv, h2.deriv]
    have hb := abs_le.mp (hs hsI)
    constructor <;> linarith [hb.1, hb.2]
  have e1 := ac_le hab hup (key.mono fun s hs hsI => (hs hsI).1)
  have e2 := ac_le hab hdn (key.mono fun s hs hsI => (hs hsI).2)
  rw [abs_le]
  constructor <;> linarith

lemma tendsto_of_clock {x τ : ℝ → ℝ} {C s₀ : ℝ} (hC : 0 ≤ C)
    (hmono : ∀ s₁ s₂, s₀ ≤ s₁ → s₁ ≤ s₂ → τ s₁ ≤ τ s₂) (hbdd : BddAbove (Set.range τ))
    (hlip : ∀ s₁ s₂, s₀ ≤ s₁ → s₁ ≤ s₂ → |x s₂ - x s₁| ≤ C * (τ s₂ - τ s₁)) :
    ∃ p : ℝ, Tendsto x atTop (𝓝 p) := by
  obtain ⟨B, hB⟩ := hbdd
  have hB' : ∀ s, τ s ≤ B := fun s => hB ⟨s, rfl⟩
  have hτm : Monotone (fun s => τ (max s s₀)) := fun a b hab =>
    hmono _ _ (le_max_right _ _) (max_le_max_right s₀ hab)
  have hτb : BddAbove (Set.range fun s => τ (max s s₀)) :=
    ⟨B, by rintro _ ⟨s, rfl⟩; exact hB' _⟩
  have hτt := tendsto_atTop_ciSup hτm hτb
  have hGm : Antitone (fun s => x (max s s₀) - C * τ (max s s₀)) := fun a b hab => by
    have h := (abs_le.mp (hlip _ _ (le_max_right a s₀) (max_le_max_right s₀ hab))).2
    show x (max b s₀) - C * τ (max b s₀) ≤ x (max a s₀) - C * τ (max a s₀)
    linarith
  have hGb : BddBelow (Set.range fun s => x (max s s₀) - C * τ (max s s₀)) := by
    refine ⟨x s₀ + C * τ s₀ - 2 * C * B, ?_⟩
    rintro _ ⟨s, rfl⟩
    have h := (abs_le.mp (hlip s₀ (max s s₀) le_rfl (le_max_right _ _))).1
    have h2 : C * τ (max s s₀) ≤ C * B := mul_le_mul_of_nonneg_left (hB' _) hC
    show x s₀ + C * τ s₀ - 2 * C * B ≤ x (max s s₀) - C * τ (max s s₀)
    linarith
  have hGt := tendsto_atTop_ciInf hGm hGb
  refine ⟨_, ((hGt.add (hτt.const_mul C)).congr' ?_)⟩
  filter_upwards [eventually_ge_atTop s₀] with s hs
  show x (max s s₀) - C * τ (max s s₀) + C * τ (max s s₀) = x s
  rw [max_eq_left hs]
  ring

lemma tendsto_of_clock_bot {x τ : ℝ → ℝ} {C s₀ : ℝ} (hC : 0 ≤ C)
    (hmono : ∀ s₁ s₂, s₁ ≤ s₂ → s₂ ≤ s₀ → τ s₁ ≤ τ s₂) (hbdd : BddBelow (Set.range τ))
    (hlip : ∀ s₁ s₂, s₁ ≤ s₂ → s₂ ≤ s₀ → |x s₂ - x s₁| ≤ C * (τ s₂ - τ s₁)) :
    ∃ p : ℝ, Tendsto x atBot (𝓝 p) := by
  obtain ⟨B, hB⟩ := hbdd
  obtain ⟨p, hp⟩ := tendsto_of_clock (x := fun s => x (-s)) (τ := fun s => -τ (-s)) (C := C)
    (s₀ := -s₀) hC
    (fun s₁ s₂ h1 h2 => by
      have := hmono (-s₂) (-s₁) (by linarith) (by linarith)
      show -τ (-s₁) ≤ -τ (-s₂)
      linarith)
    ⟨-B, by
      rintro _ ⟨s, rfl⟩
      have := hB ⟨-s, rfl⟩
      show -τ (-s) ≤ -B
      linarith⟩
    (fun s₁ s₂ h1 h2 => by
      have := hlip (-s₂) (-s₁) (by linarith) (by linarith)
      rw [abs_sub_comm] at this
      show |x (-s₂) - x (-s₁)| ≤ C * (-τ (-s₂) - -τ (-s₁))
      linarith)
  refine ⟨p, ?_⟩
  have := hp.comp tendsto_neg_atBot_atTop
  simpa [Function.comp_def] using this

/-! ### Sphere algebra -/

lemma sum4 (f : Fin 4 → ℝ) : ∑ k, f k = f 0 + f 1 + f 2 + f 3 := Fin.sum_univ_four f

/-- Tangency on the sphere: `y · y' = 0` wherever all components are differentiable. -/
lemma sphere_orth {y : ℝ → Fin 4 → ℝ} (hy : ∀ s, OnS3 (y s)) {s : ℝ}
    (hd : ∀ k, DifferentiableAt ℝ (fun s => y s k) s) :
    ∑ k, y s k * deriv (fun s => y s k) s = 0 := by
  have hD : HasDerivAt (fun s => ∑ k, y s k ^ 2)
      (∑ k, 2 * y s k * deriv (fun s => y s k) s) s := by
    have := HasDerivAt.sum (u := Finset.univ) (fun k _ => ((hd k).hasDerivAt).pow 2)
    convert this using 1
    · funext t; simp
    · simp only [Nat.cast_ofNat, pow_one]
      refine Finset.sum_congr rfl fun k _ => by ring
  have hc : (fun s => ∑ k, y s k ^ 2) = fun _ => (1 : ℝ) := funext fun t => hy t
  rw [hc] at hD
  have h0 := hD.unique (hasDerivAt_const s (1 : ℝ))
  have : ∑ k, 2 * y s k * deriv (fun s => y s k) s = 2 * ∑ k, y s k * deriv (fun s => y s k) s := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
  linarith

/-- On the sphere, `(y⁰')² ≤ (1 − (y⁰)²) |y'|²`. -/
lemma comp0_bound (a b c d a' b' c' d' : ℝ) (h1 : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = 1)
    (h2 : a * a' + b * b' + c * c' + d * d' = 0) :
    a' ^ 2 ≤ (1 - a ^ 2) * (a' ^ 2 + b' ^ 2 + c' ^ 2 + d' ^ 2) := by
  have hA : a * a' = -(b * b' + c * c' + d * d') := by linarith
  have hL : (a * a') ^ 2 ≤ (b ^ 2 + c ^ 2 + d ^ 2) * (b' ^ 2 + c' ^ 2 + d' ^ 2) := by
    rw [hA]
    nlinarith [sq_nonneg (b * c' - c * b'), sq_nonneg (b * d' - d * b'),
      sq_nonneg (c * d' - d * c')]
  have hB : b ^ 2 + c ^ 2 + d ^ 2 = 1 - a ^ 2 := by linarith
  rw [hB] at hL
  nlinarith [hL]

/-! ### The comparison function `h` (distance from `(1,0,0,0)`, flattened outside `[-r, r]`) -/

def clampR (r v : ℝ) : ℝ := max (-r) (min v r)

def gfun (r v : ℝ) : ℝ := 1 / Real.sqrt (1 - clampR r v ^ 2)

def hfun (r v : ℝ) : ℝ := -∫ w in (0:ℝ)..v, gfun r w

lemma clamp_sq_le (r v : ℝ) (hr : 0 ≤ r) : clampR r v ^ 2 ≤ r ^ 2 ∧ clampR r v ^ 2 ≤ v ^ 2 := by
  unfold clampR
  constructor
  · have h1 : -r ≤ max (-r) (min v r) := le_max_left _ _
    have h2 : max (-r) (min v r) ≤ r := max_le (by linarith) (min_le_right _ _)
    nlinarith
  · rcases le_total v r with h | h <;> rcases le_total (-r) v with h' | h'
    · rw [min_eq_left h, max_eq_right h']
    · rw [min_eq_left h, max_eq_left (by linarith)]; nlinarith
    · rw [min_eq_right h, max_eq_right (by linarith)]; nlinarith
    · rw [min_eq_right h, max_eq_left (by linarith)]; nlinarith

lemma clamp_cont (r : ℝ) : Continuous (clampR r) :=
  continuous_const.max (continuous_id.min continuous_const)

lemma one_sub_clamp_pos {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) (v : ℝ) :
    0 < 1 - clampR r v ^ 2 := by
  have := (clamp_sq_le r v hr).1
  nlinarith

lemma gfun_cont {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) : Continuous (gfun r) := by
  unfold gfun
  refine continuous_const.div ?_ (fun v => (Real.sqrt_pos.mpr (one_sub_clamp_pos hr hr1 v)).ne')
  exact (continuous_const.sub ((clamp_cont r).pow 2)).sqrt

lemma gfun_pos {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) (v : ℝ) : 0 < gfun r v := by
  unfold gfun
  have := Real.sqrt_pos.mpr (one_sub_clamp_pos hr hr1 v)
  positivity

lemma gfun_le {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) (v : ℝ) :
    gfun r v ≤ 1 / Real.sqrt (1 - r ^ 2) := by
  unfold gfun
  have hp : 0 < 1 - r ^ 2 := by nlinarith
  apply one_div_le_one_div_of_le (Real.sqrt_pos.mpr hp)
  apply Real.sqrt_le_sqrt
  linarith [(clamp_sq_le r v hr).1]

lemma gfun_sq {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) (v : ℝ) :
    gfun r v ^ 2 * (1 - clampR r v ^ 2) = 1 := by
  unfold gfun
  have hp := one_sub_clamp_pos hr hr1 v
  rw [div_pow, Real.sq_sqrt hp.le]
  field_simp

lemma hfun_deriv {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) (v : ℝ) :
    HasDerivAt (hfun r) (-gfun r v) v := by
  unfold hfun
  exact ((gfun_cont hr hr1).integral_hasStrictDerivAt 0 v).hasDerivAt.neg

lemma hfun_lip {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) :
    LipschitzWith (Real.toNNReal (1 / Real.sqrt (1 - r ^ 2))) (hfun r) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun v => (hfun_deriv hr hr1 v).differentiableAt)
    (fun v => ?_)
  rw [(hfun_deriv hr hr1 v).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
    abs_neg, abs_of_pos (gfun_pos hr hr1 v),
    Real.coe_toNNReal _ (by have := Real.sqrt_nonneg (1 - r ^ 2); positivity)]
  exact gfun_le hr hr1 v

/-- Along the great circle, `h(−sin θ) − θ` is constant on `[−m, m]`, `m < π/2`. -/
lemma hfun_gam {m : ℝ} (hm0 : 0 ≤ m) (hm : m < π / 2) {θ : ℝ} (hθ : |θ| ≤ m) :
    hfun (Real.sin m) (-Real.sin θ) - θ = hfun (Real.sin m) (-Real.sin (-m)) - -m := by
  have hr : 0 ≤ Real.sin m := Real.sin_nonneg_of_nonneg_of_le_pi hm0 (by linarith [Real.pi_pos])
  have hr1 : Real.sin m < 1 := by
    rw [← Real.sin_pi_div_two]
    exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) le_rfl hm
  set f : ℝ → ℝ := fun t => hfun (Real.sin m) (-Real.sin t) - t with hf
  have hderiv : ∀ t, HasDerivAt f
      (-gfun (Real.sin m) (-Real.sin t) * (-Real.cos t) - 1) t := fun t => by
    have h1 : HasDerivAt (fun t => -Real.sin t) (-Real.cos t) t := (Real.hasDerivAt_sin t).neg
    have h2 := (hfun_deriv hr hr1 (-Real.sin t)).comp t h1
    exact h2.sub (hasDerivAt_id t)
  have hzero : ∀ t ∈ Set.Icc (-m) m, -gfun (Real.sin m) (-Real.sin t) * (-Real.cos t) - 1 = 0 := by
    intro t ht
    have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith [ht.1], by linarith [ht.2]⟩
    have hs1 : Real.sin t ≤ Real.sin m :=
      Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [ht.1]) hm.le ht.2
    have hs2 : -Real.sin t ≤ Real.sin m := by
      rw [← Real.sin_neg]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [ht.2]) hm.le (by linarith [ht.1])
    have hcl : clampR (Real.sin m) (-Real.sin t) = -Real.sin t := by
      unfold clampR
      rw [min_eq_left hs2, max_eq_right (by linarith)]
    have hg : gfun (Real.sin m) (-Real.sin t) = 1 / Real.cos t := by
      unfold gfun
      rw [hcl, neg_sq, ← Real.cos_sq', Real.sqrt_sq hc.le]
    rw [hg]
    field_simp
    ring
  have hcont : ContinuousOn f (Set.Icc (-m) m) := fun t _ => (hderiv t).continuousAt.continuousWithinAt
  have key := constant_of_has_deriv_right_zero hcont (fun t ht => by
    have := (hderiv t).hasDerivWithinAt (s := Set.Ici t)
    rwa [hzero t (Set.Ico_subset_Icc_self ht)] at this)
  have := key θ ⟨by linarith [neg_abs_le θ], by linarith [le_abs_self θ]⟩
  simpa [hf] using this

/-! ### (K0) the great circle -/

lemma gam_k0 (θ : ℝ) : OnS3 (gamS3 θ) ∧ ∑ k, deriv (fun t => gamS3 t k) θ ^ 2 = 1 ∧
    ∀ k : Fin 4, deriv (fun t => deriv (fun t => gamS3 t k) t) θ = -gamS3 θ k := by
  have d0 : deriv (fun t => gamS3 t 0) = fun t => -Real.cos t := by
    funext t; simp [gamS3]
  have d1 : deriv (fun t => gamS3 t 1) = fun _ => 0 := by funext t; simp [gamS3]
  have d2 : deriv (fun t => gamS3 t 2) = fun _ => 0 := by funext t; simp [gamS3]
  have d3 : deriv (fun t => gamS3 t 3) = fun t => -Real.sin t := by
    funext t; simp [gamS3]
  refine ⟨?_, ?_, ?_⟩
  ·     simp [OnS3, gamS3, Fin.sum_univ_four]
  · rw [Fin.sum_univ_four, d0, d1, d2, d3]
    simp
  · intro k
    fin_cases k
    · show deriv (deriv (fun t => gamS3 t 0)) θ = _
      rw [d0]; simp [gamS3]
    · show deriv (deriv (fun t => gamS3 t 1)) θ = _
      rw [d1]; simp [gamS3]
    · show deriv (deriv (fun t => gamS3 t 2)) θ = _
      rw [d2]; simp [gamS3]
    · show deriv (deriv (fun t => gamS3 t 3)) θ = _
      rw [d3]; simp [gamS3]

/-! ### (K1) Cauchy property -/

lemma causal_eta_mono {η : ℝ → ℝ} {y : ℝ → Fin 4 → ℝ}
    (hc : ∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalS3 η y s₁ s₂) : StrictMono η := by
  intro s₁ s₂ h
  obtain ⟨hac, -, -, hae⟩ := hc s₁ s₂ h
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => -η s) s < 0 := by
    filter_upwards [hae] with s hs hsI
    have e : deriv (fun s => -η s) s = -deriv η s := deriv.neg
    rw [e]
    linarith [(hs hsI).1]
  have h' : -η s₂ < -η s₁ := ac_lt (F := fun s => -η s) h hac.neg hneg
  linarith

lemma causal_comp_lip {η : ℝ → ℝ} {y : ℝ → Fin 4 → ℝ}
    (hc : ∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalS3 η y s₁ s₂) (k : Fin 4) {s₁ s₂ : ℝ} (h12 : s₁ ≤ s₂) :
    |y s₂ k - y s₁ k| ≤ 1 * (η s₂ - η s₁) := by
  rcases eq_or_lt_of_le h12 with rfl | hlt
  · simp
  obtain ⟨hac, hack, -, hae⟩ := hc s₁ s₂ hlt
  rw [one_mul]
  refine lip_ae h12 (hack k) hac ?_
  filter_upwards [hae] with s hs hsI
  obtain ⟨hv, hsq⟩ := hs hsI
  have hk : deriv (fun s => y s k) s ^ 2 ≤ deriv η s ^ 2 := by
    refine le_trans ?_ hsq
    rw [Fin.sum_univ_four]
    fin_cases k <;> simp <;> nlinarith [sq_nonneg (deriv (fun s => y s 0) s),
      sq_nonneg (deriv (fun s => y s 1) s), sq_nonneg (deriv (fun s => y s 2) s),
      sq_nonneg (deriv (fun s => y s 3) s)]
  exact (sq_le_sq₀ (abs_nonneg (deriv (fun s => y s k) s)) hv.le).mp (by rw [sq_abs]; exact hk)

lemma onS3_closed {f : ℝ → Fin 4 → ℝ} {l : Filter ℝ} [l.NeBot] {p : Fin 4 → ℝ}
    (hf : Tendsto f l (𝓝 p)) (hon : ∀ s, OnS3 (f s)) : OnS3 p := by
  have hc : Continuous (fun q : Fin 4 → ℝ => ∑ k, q k ^ 2) :=
    continuous_finset_sum _ fun k _ => (continuous_apply k).pow 2
  have h1 := (hc.tendsto p).comp hf
  have h2 : (fun q : Fin 4 → ℝ => ∑ k, q k ^ 2) ∘ f = fun _ => (1 : ℝ) := funext fun s => hon s
  rw [h2] at h1
  exact tendsto_nhds_unique h1 tendsto_const_nhds

lemma cauchy_k1 (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ)
    (hc : ∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalS3 η y s₁ s₂) :
    (BddAbove (Set.range η) → ∃ (e : ℝ) (p : Fin 4 → ℝ),
        Tendsto η atTop (𝓝 e) ∧ Tendsto y atTop (𝓝 p) ∧ OnS3 p) ∧
      (BddBelow (Set.range η) → ∃ (e : ℝ) (p : Fin 4 → ℝ),
        Tendsto η atBot (𝓝 e) ∧ Tendsto y atBot (𝓝 p) ∧ OnS3 p) := by
  have hmono := (causal_eta_mono hc).monotone
  have hon : ∀ s, OnS3 (y s) := (hc 0 1 one_pos).2.2.1
  constructor
  · intro hb
    have hall : ∀ k : Fin 4, ∃ p : ℝ, Tendsto (fun s => y s k) atTop (𝓝 p) := fun k =>
      tendsto_of_clock (s₀ := 0) zero_le_one (fun s₁ s₂ _ h => hmono h) hb
        (fun s₁ s₂ _ h => causal_comp_lip hc k h)
    choose p hp using hall
    have hy : Tendsto y atTop (𝓝 p) := tendsto_pi_nhds.mpr hp
    exact ⟨_, p, tendsto_atTop_ciSup hmono hb, hy, onS3_closed hy hon⟩
  · intro hb
    have hall : ∀ k : Fin 4, ∃ p : ℝ, Tendsto (fun s => y s k) atBot (𝓝 p) := fun k =>
      tendsto_of_clock_bot (s₀ := 0) zero_le_one (fun s₁ s₂ h _ => hmono h) hb
        (fun s₁ s₂ h _ => causal_comp_lip hc k h)
    choose p hp using hall
    have hy : Tendsto y atBot (𝓝 p) := tendsto_pi_nhds.mpr hp
    exact ⟨_, p, tendsto_atBot_ciInf hmono hb, hy, onS3_closed hy hon⟩

/-! ### (K2) achronality iff `L ≤ π` -/

lemma achronal_of_le {L : ℝ} (hL : L ≤ π) : AchronalS3 L := by
  rintro η y s₁ s₂ hlt ⟨hac, hack, hon, htl⟩ - ⟨⟨θ₁, h1, e1, f1⟩, ⟨θ₂, h2, e2, f2⟩⟩
  set m := max |θ₁| |θ₂| with hmdef
  have hm0 : 0 ≤ m := le_trans (abs_nonneg _) (le_max_left _ _)
  have hm : m < π / 2 := max_lt (by linarith) (by linarith)
  have hr : 0 ≤ Real.sin m := Real.sin_nonneg_of_nonneg_of_le_pi hm0 (by linarith [Real.pi_pos])
  have hr1 : Real.sin m < 1 := by
    rw [← Real.sin_pi_div_two]
    exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) le_rfl hm
  set r := Real.sin m with hrdef
  have hFac : AbsolutelyContinuousOnInterval (fun s => hfun r (y s 0) - η s) s₁ s₂ :=
    ((hfun_lip hr hr1).comp_absolutelyContinuousOnInterval (hack 0)).sub hac
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => hfun r (y s 0) - η s) s < 0 := by
    filter_upwards [htl, hac.ae_differentiableAt, (hack 0).ae_differentiableAt,
      (hack 1).ae_differentiableAt, (hack 2).ae_differentiableAt, (hack 3).ae_differentiableAt]
      with s hs dη d0 d1 d2 d3 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv, hsq⟩ := hs hsI
    have hd : ∀ k, DifferentiableAt ℝ (fun s => y s k) s := by
      intro k; fin_cases k
      · exact d0 hsU
      · exact d1 hsU
      · exact d2 hsU
      · exact d3 hsU
    have horth := sphere_orth hon hd
    have hsph := hon s
    unfold OnS3 at hsph
    rw [Fin.sum_univ_four] at horth hsph hsq
    have hb := comp0_bound _ _ _ _ _ _ _ _ hsph horth
    have D : HasDerivAt (fun s => hfun r (y s 0) - η s)
        (-gfun r (y s 0) * deriv (fun s => y s 0) s - deriv η s) s :=
      (HasDerivAt.comp (h₂ := hfun r) (h := fun s => y s 0) s (hfun_deriv hr hr1 (y s 0))
        (d0 hsU).hasDerivAt).sub (dη hsU).hasDerivAt
    rw [D.deriv]
    set A := gfun r (y s 0) * deriv (fun s => y s 0) s with hA
    have hgs := gfun_sq hr hr1 (y s 0)
    have hcl := (clamp_sq_le r (y s 0) hr).2
    have hD := one_sub_clamp_pos hr hr1 (y s 0)
    have hA2 : A ^ 2 * (1 - clampR r (y s 0) ^ 2) = deriv (fun s => y s 0) s ^ 2 := by
      rw [hA, mul_pow, mul_assoc, mul_comm (deriv _ _ ^ 2), ← mul_assoc, hgs, one_mul]
    set S := deriv (fun s => y s 0) s ^ 2 + deriv (fun s => y s 1) s ^ 2
      + deriv (fun s => y s 2) s ^ 2 + deriv (fun s => y s 3) s ^ 2 with hS
    have hS0 : 0 ≤ S := by positivity
    have hAS : A ^ 2 ≤ S := by
      have : A ^ 2 * (1 - clampR r (y s 0) ^ 2) ≤ S * (1 - clampR r (y s 0) ^ 2) := by
        rw [hA2]
        nlinarith [hb]
      exact le_of_mul_le_mul_right this hD
    have hlt2 : A ^ 2 < deriv η s ^ 2 := lt_of_le_of_lt hAS hsq
    have habs := abs_lt_of_sq_lt_sq hlt2 hv.le
    have : -A < deriv η s := lt_of_le_of_lt (neg_le_abs A) habs
    have e : -gfun r (y s 0) * deriv (fun s => y s 0) s = -A := by rw [hA]; ring
    rw [e]
    linarith
  have hF : hfun r (y s₂ 0) - η s₂ < hfun r (y s₁ 0) - η s₁ := ac_lt hlt hFac hneg
  have hθ1 : |θ₁| ≤ m := le_max_left _ _
  have hθ2 : |θ₂| ≤ m := le_max_right _ _
  have g1 := hfun_gam hm0 hm hθ1
  have g2 := hfun_gam hm0 hm hθ2
  have y1 : y s₁ 0 = -Real.sin θ₁ := by rw [f1]; simp [gamS3]
  have y2 : y s₂ 0 = -Real.sin θ₂ := by rw [f2]; simp [gamS3]
  rw [y1, y2, e1, e2] at hF
  linarith

lemma not_achronal_of_gt {L : ℝ} (hL : π < L) : ¬ AchronalS3 L := by
  intro hach
  set θ₀ := (π + L) / 4 with hθ₀
  have hθp : π / 2 < θ₀ := by rw [hθ₀]; linarith
  have hθL : θ₀ < L / 2 := by rw [hθ₀]; linarith
  have hθ0 : 0 < θ₀ := by linarith [Real.pi_pos]
  set η : ℝ → ℝ := fun s => -θ₀ + 2 * θ₀ * s with hη
  set φ : ℝ → ℝ := fun s => -θ₀ + (2 * θ₀ - 2 * π) * s with hφ
  set y : ℝ → Fin 4 → ℝ := fun s => gamS3 (φ s) with hy
  have hηd : ∀ s, HasDerivAt η (2 * θ₀) s := fun s => by
    rw [hη]
    exact (((hasDerivAt_id s).const_mul (2 * θ₀)).const_add (-θ₀)).congr_deriv (by ring)
  have hφd : ∀ s, HasDerivAt φ (2 * θ₀ - 2 * π) s := fun s => by
    rw [hφ]
    exact (((hasDerivAt_id s).const_mul (2 * θ₀ - 2 * π)).const_add (-θ₀)).congr_deriv
      (by ring)
  have e0 : (fun s => y s 0) = fun s => -Real.sin (φ s) := by funext s; simp [hy, gamS3]
  have e1 : (fun s => y s 1) = fun _ => 0 := by funext s; simp [hy, gamS3]
  have e2 : (fun s => y s 2) = fun _ => 0 := by funext s; simp [hy, gamS3]
  have e3 : (fun s => y s 3) = fun s => Real.cos (φ s) := by funext s; simp [hy, gamS3]
  have hy0 : ∀ s, HasDerivAt (fun s => y s 0) (Real.cos (φ s) * (2 * θ₀ - 2 * π) * -1) s := by
    intro s
    rw [e0]
    have h := ((Real.hasDerivAt_sin (φ s)).comp s (hφd s)).neg
    exact h.congr_deriv (by ring)
  have hy1 : ∀ s, HasDerivAt (fun s => y s 1) 0 s := fun s => by
    rw [e1]; exact hasDerivAt_const s (0 : ℝ)
  have hy2 : ∀ s, HasDerivAt (fun s => y s 2) 0 s := fun s => by
    rw [e2]; exact hasDerivAt_const s (0 : ℝ)
  have hy3 : ∀ s, HasDerivAt (fun s => y s 3) (-Real.sin (φ s) * (2 * θ₀ - 2 * π)) s := by
    intro s
    rw [e3]
    exact (Real.hasDerivAt_cos (φ s)).comp s (hφd s)
  have hyd : ∀ k s, HasDerivAt (fun s => y s k) (deriv (fun s => y s k) s) s := by
    intro k s; fin_cases k
    · exact (hy0 s).differentiableAt.hasDerivAt
    · exact (hy1 s).differentiableAt.hasDerivAt
    · exact (hy2 s).differentiableAt.hasDerivAt
    · exact (hy3 s).differentiableAt.hasDerivAt
  have hlipf : ∀ (f : ℝ → ℝ) (C : ℝ), (∀ s, HasDerivAt f (deriv f s) s) → (∀ s, |deriv f s| ≤ C) →
      AbsolutelyContinuousOnInterval f 0 1 := by
    intro f C hf hC
    have hL : LipschitzWith (Real.toNNReal C) f := by
      refine lipschitzWith_of_nnnorm_deriv_le (fun s => (hf s).differentiableAt) (fun s => ?_)
      rw [← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
        Real.coe_toNNReal _ (le_trans (abs_nonneg _) (hC s))]
      exact hC s
    exact hL.lipschitzOnWith.absolutelyContinuousOnInterval
  have hC1 : ∀ s, |Real.cos (φ s) * (2 * θ₀ - 2 * π) * -1| ≤ |2 * θ₀ - 2 * π| := by
    intro s
    rw [abs_mul, abs_mul, abs_neg, abs_one, mul_one]
    exact mul_le_of_le_one_left (abs_nonneg _) (Real.abs_cos_le_one _)
  have hC3 : ∀ s, |-Real.sin (φ s) * (2 * θ₀ - 2 * π)| ≤ |2 * θ₀ - 2 * π| := by
    intro s
    rw [abs_mul, abs_neg]
    exact mul_le_of_le_one_left (abs_nonneg _) (Real.abs_sin_le_one _)
  have htl : IsTimelikeS3 η y 0 1 := by
    refine ⟨hlipf η (2 * θ₀) (fun s => (hηd s).differentiableAt.hasDerivAt)
        (fun s => by rw [(hηd s).deriv, abs_of_pos (by linarith)]), ?_, ?_, ?_⟩
    · intro k; fin_cases k
      · exact hlipf (fun s => y s 0) _ (hyd 0) (fun s => by rw [(hy0 s).deriv]; exact hC1 s)
      · exact hlipf (fun s => y s 1) 0 (hyd 1) (fun s => by rw [(hy1 s).deriv]; simp)
      · exact hlipf (fun s => y s 2) 0 (hyd 2) (fun s => by rw [(hy2 s).deriv]; simp)
      · exact hlipf (fun s => y s 3) _ (hyd 3) (fun s => by rw [(hy3 s).deriv]; exact hC3 s)
    · intro s; exact (gam_k0 (φ s)).1
    · refine Filter.Eventually.of_forall fun s _ => ⟨by rw [(hηd s).deriv]; linarith, ?_⟩
      rw [Fin.sum_univ_four, (hy0 s).deriv, (hy1 s).deriv, (hy2 s).deriv, (hy3 s).deriv,
        (hηd s).deriv]
      have hsc := Real.sin_sq_add_cos_sq (φ s)
      have : (2 * θ₀ - 2 * π) ^ 2 < (2 * θ₀) ^ 2 := by nlinarith [Real.pi_pos]
      nlinarith
  refine hach η y 0 1 one_pos htl ?_ ⟨⟨-θ₀, ?_, ?_, ?_⟩, ⟨θ₀, ?_, ?_, ?_⟩⟩
  · intro s hs
    rw [abs_lt]
    simp only [hη]
    constructor <;> nlinarith [hs.1, hs.2]
  · rw [abs_neg, abs_of_pos hθ0]; exact hθL
  · simp [hη]
  · simp [hy, hφ]
  · rw [abs_of_pos hθ0]; exact hθL
  · simp [hη]; ring
  · simp only [hy, hφ]
    have : -θ₀ + (2 * θ₀ - 2 * π) * 1 = θ₀ - 2 * π := by ring
    rw [this]
    simp [gamS3, Real.sin_sub_two_pi, Real.cos_sub_two_pi]

/-- **Closed universes are globally hyperbolic; the pole geodesic is achronal iff `L ≤ π`.**
(K0) `gamS3` stays on `S³`, has unit speed and solves the great-circle equation `y'' = −y`
(so `θ ↦ (θ, gamS3 θ)` is a null curve of `a(η)²(−dη² + dΩ₃²)`).
(K1) Every causal curve defined on all of `ℝ` whose conformal time is bounded above (below)
converges, as `s → +∞` (`−∞`), to a point of `ℝ × S³`: an inextendible causal curve of the
universe `(η₋, η₊) × S³` has `η → η₊` (`η₋`), so every level set of `η` is a Cauchy surface.
(K2) For `L > 0`, the pole geodesic of the universe of conformal height `L` is achronal iff
`L ≤ π`. -/
theorem closed_gh :
    (∀ θ : ℝ, OnS3 (gamS3 θ) ∧ ∑ k, deriv (fun t => gamS3 t k) θ ^ 2 = 1 ∧
      ∀ k : Fin 4, deriv (fun t => deriv (fun t => gamS3 t k) t) θ = -gamS3 θ k) ∧
    (∀ (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ), (∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalS3 η y s₁ s₂) →
      (BddAbove (Set.range η) → ∃ (e : ℝ) (p : Fin 4 → ℝ),
        Tendsto η atTop (𝓝 e) ∧ Tendsto y atTop (𝓝 p) ∧ OnS3 p) ∧
      (BddBelow (Set.range η) → ∃ (e : ℝ) (p : Fin 4 → ℝ),
        Tendsto η atBot (𝓝 e) ∧ Tendsto y atBot (𝓝 p) ∧ OnS3 p)) ∧
    (∀ L : ℝ, 0 < L → (AchronalS3 L ↔ L ≤ π)) := by
  refine ⟨gam_k0, cauchy_k1, fun L _ => ⟨fun h => ?_, achronal_of_le⟩⟩
  by_contra hgt
  exact not_achronal_of_gt (not_le.mp hgt) h

end ClosedGH
