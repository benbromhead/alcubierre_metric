import Mathlib

open Real MeasureTheory Filter Topology

noncomputable section
namespace ClosedU

/-! ### Closed FRW universes in conformal time (definitions verbatim from `anec-m2-gh-2`)
`g = a(η)² (−dη² + dΩ₃²)` on `ℝ × S³`, `S³ = {y ∈ ℝ⁴ : |y| = 1}`; causal character is tested
against `−dη² + |dy|²` (conformal invariance). -/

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

/-- Spatial track of the null geodesic through the pole `N = (0, 0, 0, 1)`. -/
def gamS3 (θ : ℝ) : Fin 4 → ℝ := ![-Real.sin θ, 0, 0, Real.cos θ]

/-- The region `U = {(η, y) : |η| + dist(y, N) < π}` of a closed universe `|η| < π/2`, written
algebraically: for `|η| < π/2`, `|η| + arccos (y 3) < π ↔ y 3 + cos η > 0`. -/
def InU (e : ℝ) (p : Fin 4 → ℝ) : Prop := 0 < p 3 + Real.cos e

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


/-! ### New lemmas (GH5) -/

lemma hfun_anti {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) : Antitone (hfun r) :=
  antitone_of_deriv_nonpos (fun v => (hfun_deriv hr hr1 v).differentiableAt)
    (fun v => by rw [(hfun_deriv hr hr1 v).deriv]; linarith [gfun_pos hr hr1 v])

lemma hfun_arcsin {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) {v : ℝ} (hv : |v| ≤ r) :
    hfun r v = -Real.arcsin v := by
  set k : ℝ → ℝ := fun w => hfun r w + Real.arcsin w with hk
  have hd : ∀ w ∈ Set.Icc (-r) r, HasDerivAt k 0 w := by
    intro w hw
    have hw1 : w ≠ -1 := by intro h; linarith [hw.1]
    have hw2 : w ≠ 1 := by intro h; linarith [hw.2]
    have hcl : clampR r w = w := by
      unfold clampR; rw [min_eq_left hw.2, max_eq_right hw.1]
    have hg : gfun r w = 1 / Real.sqrt (1 - w ^ 2) := by unfold gfun; rw [hcl]
    have h := (hfun_deriv hr hr1 w).add (Real.hasDerivAt_arcsin hw1 hw2)
    rw [hg] at h
    have h2 : HasDerivAt k (-(1 / Real.sqrt (1 - w ^ 2)) + 1 / Real.sqrt (1 - w ^ 2)) w := h
    rwa [neg_add_cancel] at h2
  have hcont : ContinuousOn k (Set.Icc (-r) r) := fun w hw =>
    (hd w hw).continuousAt.continuousWithinAt
  have key := constant_of_has_deriv_right_zero hcont (fun w hw =>
    (hd w (Set.Ico_subset_Icc_self hw)).hasDerivWithinAt)
  have h0 := key 0 ⟨by linarith, hr⟩
  have hv' := key v ⟨(abs_le.mp hv).1, (abs_le.mp hv).2⟩
  have k0 : k 0 = 0 := by simp [hk, hfun]
  have : k v = 0 := by rw [hv', ← h0, k0]
  simp only [hk] at this
  linarith

/-- `|h(y³(b)) − h(y³(a))| ≤ η(b) − η(a)` along a causal curve. -/
lemma lip_h3 {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) {η : ℝ → ℝ} {y : ℝ → Fin 4 → ℝ} {a b : ℝ}
    (hab : a ≤ b) (hac : AbsolutelyContinuousOnInterval η a b)
    (hack : ∀ k : Fin 4, AbsolutelyContinuousOnInterval (fun s => y s k) a b)
    (hon : ∀ s, OnS3 (y s))
    (hae : ∀ᵐ s : ℝ, s ∈ Set.Icc a b →
      0 < deriv η s ∧ ∑ k, deriv (fun s => y s k) s ^ 2 ≤ deriv η s ^ 2) :
    |hfun r (y b 3) - hfun r (y a 3)| ≤ η b - η a := by
  refine lip_ae (F := fun s => hfun r (y s 3)) hab
    ((hfun_lip hr hr1).comp_absolutelyContinuousOnInterval (hack 3)) hac ?_
  filter_upwards [hae, (hack 0).ae_differentiableAt, (hack 1).ae_differentiableAt,
    (hack 2).ae_differentiableAt, (hack 3).ae_differentiableAt] with s hs d0 d1 d2 d3 hsI
  have hsU : s ∈ Set.uIcc a b := by rw [Set.uIcc_of_le hab]; exact hsI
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
  have hb := comp0_bound (y s 3) (y s 0) (y s 1) (y s 2) (deriv (fun s => y s 3) s)
    (deriv (fun s => y s 0) s) (deriv (fun s => y s 1) s) (deriv (fun s => y s 2) s)
    (by linarith) (by linarith)
  have D : HasDerivAt (fun s => hfun r (y s 3)) (-gfun r (y s 3) * deriv (fun s => y s 3) s) s :=
    HasDerivAt.comp (h₂ := hfun r) (h := fun s => y s 3) s (hfun_deriv hr hr1 (y s 3))
      (d3 hsU).hasDerivAt
  rw [D.deriv]
  set A := gfun r (y s 3) * deriv (fun s => y s 3) s with hA
  have hgs := gfun_sq hr hr1 (y s 3)
  have hcl := (clamp_sq_le r (y s 3) hr).2
  have hD := one_sub_clamp_pos hr hr1 (y s 3)
  have hA2 : A ^ 2 * (1 - clampR r (y s 3) ^ 2) = deriv (fun s => y s 3) s ^ 2 := by
    rw [hA, mul_pow, mul_assoc, mul_comm (deriv _ _ ^ 2), ← mul_assoc, hgs, one_mul]
  set S := deriv (fun s => y s 0) s ^ 2 + deriv (fun s => y s 1) s ^ 2
    + deriv (fun s => y s 2) s ^ 2 + deriv (fun s => y s 3) s ^ 2 with hS
  have hS0 : 0 ≤ S := by positivity
  have hAS : A ^ 2 ≤ S := by
    have : A ^ 2 * (1 - clampR r (y s 3) ^ 2) ≤ S * (1 - clampR r (y s 3) ^ 2) := by
      rw [hA2]
      nlinarith [hb]
    exact le_of_mul_le_mul_right this hD
  have hle2 : A ^ 2 ≤ deriv η s ^ 2 := le_trans hAS hsq
  have e : -gfun r (y s 3) * deriv (fun s => y s 3) s = -A := by rw [hA]; ring
  rw [e, abs_neg]
  exact abs_le.mpr (abs_le_of_sq_le_sq' hle2 hv.le)

lemma y3_le {p : Fin 4 → ℝ} (hp : OnS3 p) : -1 ≤ p 3 ∧ p 3 ≤ 1 := by
  unfold OnS3 at hp
  rw [Fin.sum_univ_four] at hp
  have h3 : p 3 ^ 2 ≤ 1 := by nlinarith [sq_nonneg (p 0), sq_nonneg (p 1), sq_nonneg (p 2)]
  exact abs_le.mp ((sq_le_one_iff_abs_le_one (p 3)).mp h3)

lemma arcsin_sin_of {x : ℝ} (h1 : -(π / 2) ≤ x) (h2 : x ≤ π / 2) : Real.arcsin (Real.sin x) = x :=
  Real.arcsin_sin h1 h2

/-- The clamp parameter: `r < 1`, `r ≥ −v₀` and `arcsin r ≥ π/2 − d`. -/
lemma choose_r {v₀ d : ℝ} (hv : -1 < v₀) (hd0 : 0 < d) (hd1 : d ≤ 1) :
    ∃ r, 0 ≤ r ∧ r < 1 ∧ -v₀ ≤ r ∧ π / 2 - d ≤ Real.arcsin r := by
  have hpi := Real.pi_gt_three
  refine ⟨max (-v₀) (Real.sin (π / 2 - d)), ?_, ?_, le_max_left _ _, ?_⟩
  · have : 0 ≤ Real.sin (π / 2 - d) := by
      rw [Real.sin_pi_div_two_sub]; exact (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩).le
    exact le_trans this (le_max_right _ _)
  · refine max_lt (by linarith) ?_
    rw [Real.sin_pi_div_two_sub]
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (le_refl 0) (by linarith) hd0
    rwa [Real.cos_zero] at this
  · calc π / 2 - d = Real.arcsin (Real.sin (π / 2 - d)) :=
          (arcsin_sin_of (by linarith) (by linarith)).symm
      _ ≤ Real.arcsin _ := Real.arcsin_le_arcsin (le_max_right _ _)

/-- (U1) causal convexity of `U`. -/
lemma convex_U (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ) (hlt : s₁ < s₂)
    (hc : IsCausalS3 η y s₁ s₂) (hη : ∀ s ∈ Set.Icc s₁ s₂, |η s| < π / 2)
    (h1 : InU (η s₁) (y s₁)) (h2 : InU (η s₂) (y s₂)) :
    ∀ s ∈ Set.Icc s₁ s₂, InU (η s) (y s) := by
  intro s hs
  by_contra hns
  unfold InU at h1 h2 hns
  push_neg at hns
  obtain ⟨hac, hack, hon, hae⟩ := hc
  have hpi := Real.pi_gt_three
  -- restriction of the causal data to a sub-interval
  have sub : ∀ a b, s₁ ≤ a → a ≤ b → b ≤ s₂ → ∀ r, 0 ≤ r → r < 1 →
      |hfun r (y b 3) - hfun r (y a 3)| ≤ η b - η a := by
    intro a b ha hab hb r hr hr1
    have hsub : Set.uIcc a b ⊆ Set.uIcc s₁ s₂ := by
      rw [Set.uIcc_of_le hab, Set.uIcc_of_le hlt.le]; exact Set.Icc_subset_Icc ha hb
    refine lip_h3 hr hr1 hab (hac.mono hsub) (fun k => (hack k).mono hsub) hon ?_
    filter_upwards [hae] with t ht htI
    exact ht ⟨le_trans ha htI.1, le_trans htI.2 hb⟩
  set e := η s with he
  set v := y s 3 with hv
  have heb := abs_lt.mp (hη s hs)
  have hvb := y3_le (hon s)
  rcases le_or_gt 0 e with hepos | heneg
  · -- future end point
    set e₂ := η s₂ with he₂
    set v₂ := y s₂ 3 with hv₂
    have he2b := abs_lt.mp (hη s₂ ⟨hlt.le, le_rfl⟩)
    have hv2b := y3_le (hon s₂)
    have hmono : e ≤ e₂ := by
      have := sub s s₂ hs.1 hs.2 le_rfl 0 le_rfl one_pos
      linarith [abs_nonneg (hfun 0 (y s₂ 3) - hfun 0 (y s 3))]
    have hcos2 := Real.cos_le_one e₂
    have hv2m : -1 < v₂ := by linarith
    -- arcsin v ≤ e − π/2
    have hA : Real.arcsin v ≤ e - π / 2 := by
      have : v ≤ Real.sin (e - π / 2) := by rw [Real.sin_sub_pi_div_two]; linarith
      calc Real.arcsin v ≤ Real.arcsin (Real.sin (e - π / 2)) := Real.arcsin_le_arcsin this
        _ = e - π / 2 := arcsin_sin_of (by linarith) (by linarith)
    have hB : e₂ - π / 2 < Real.arcsin v₂ := by
      have hs2 : Real.sin (e₂ - π / 2) < v₂ := by rw [Real.sin_sub_pi_div_two]; linarith
      have hm1 : -1 ≤ Real.sin (e₂ - π / 2) := Real.neg_one_le_sin _
      calc e₂ - π / 2 = Real.arcsin (Real.sin (e₂ - π / 2)) :=
            (arcsin_sin_of (by linarith) (by linarith)).symm
        _ < Real.arcsin v₂ := Real.arcsin_lt_arcsin hm1 hs2 hv2b.2
    set δ := Real.arcsin v₂ - (e₂ - π / 2) with hδ
    have hδ0 : 0 < δ := by linarith
    set d := min (min δ (π / 2 - e₂)) 1 / 2 with hd
    have hd0 : 0 < d := by
      have : 0 < min (min δ (π / 2 - e₂)) 1 := lt_min (lt_min hδ0 (by linarith)) one_pos
      linarith
    have hdδ : d ≤ δ / 2 := by
      have := min_le_left (min δ (π / 2 - e₂)) 1
      have := min_le_left δ (π / 2 - e₂); linarith
    have hde : d ≤ (π / 2 - e₂) / 2 := by
      have := min_le_left (min δ (π / 2 - e₂)) 1
      have := min_le_right δ (π / 2 - e₂); linarith
    have hd1 : d ≤ 1 / 2 := by have := min_le_right (min δ (π / 2 - e₂)) 1; linarith
    obtain ⟨r, hr, hr1, hrv, hrs⟩ := choose_r hv2m hd0 (by linarith)
    have hL := (abs_le.mp (sub s s₂ hs.1 hs.2 le_rfl r hr hr1)).1
    -- lower bound for h(v), upper bound for h(v₂)
    have hlow : π / 2 - e ≤ hfun r v ∨ π / 2 - d ≤ hfun r v := by
      rcases le_or_gt (-r) v with hvr | hvr
      · left
        have hvr2 : v ≤ r := by
          have := Real.cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩ (x := e); linarith
        rw [hfun_arcsin hr hr1 (abs_le.mpr ⟨hvr, hvr2⟩)]; linarith
      · right
        have h' := hfun_anti hr hr1 hvr.le
        rw [hfun_arcsin hr hr1 (v := -r) (by rw [abs_neg, abs_of_nonneg hr]), Real.arcsin_neg] at h'
        linarith
    have hup : hfun r v₂ = π / 2 - e₂ - δ ∨ hfun r v₂ ≤ -(π / 2 - d) := by
      rcases le_or_gt v₂ r with hvr | hvr
      · left
        rw [hfun_arcsin hr hr1 (abs_le.mpr ⟨by linarith, hvr⟩)]; rw [hδ]; ring
      · right
        have h' := hfun_anti hr hr1 hvr.le
        rw [hfun_arcsin hr hr1 (v := r) (by rw [abs_of_nonneg hr])] at h'
        linarith
    rcases hlow with hl | hl <;> rcases hup with hu | hu <;> linarith
  · -- past end point
    set e₁ := η s₁ with he₁
    set v₁ := y s₁ 3 with hv₁
    have he1b := abs_lt.mp (hη s₁ ⟨le_rfl, hlt.le⟩)
    have hv1b := y3_le (hon s₁)
    have hmono : e₁ ≤ e := by
      have := sub s₁ s le_rfl hs.1 hs.2 0 le_rfl one_pos
      linarith [abs_nonneg (hfun 0 (y s 3) - hfun 0 (y s₁ 3))]
    have hcos1 := Real.cos_le_one e₁
    have hv1m : -1 < v₁ := by linarith
    have hA : Real.arcsin v ≤ -e - π / 2 := by
      have : v ≤ Real.sin (-e - π / 2) := by
        rw [Real.sin_sub_pi_div_two, Real.cos_neg]; linarith
      calc Real.arcsin v ≤ Real.arcsin (Real.sin (-e - π / 2)) := Real.arcsin_le_arcsin this
        _ = -e - π / 2 := arcsin_sin_of (by linarith) (by linarith)
    have hB : -e₁ - π / 2 < Real.arcsin v₁ := by
      have hs1 : Real.sin (-e₁ - π / 2) < v₁ := by
        rw [Real.sin_sub_pi_div_two, Real.cos_neg]; linarith
      have hm1 : -1 ≤ Real.sin (-e₁ - π / 2) := Real.neg_one_le_sin _
      calc -e₁ - π / 2 = Real.arcsin (Real.sin (-e₁ - π / 2)) :=
            (arcsin_sin_of (by linarith) (by linarith)).symm
        _ < Real.arcsin v₁ := Real.arcsin_lt_arcsin hm1 hs1 hv1b.2
    set δ := Real.arcsin v₁ - (-e₁ - π / 2) with hδ
    have hδ0 : 0 < δ := by linarith
    set d := min (min δ (π / 2 + e₁)) 1 / 2 with hd
    have hd0 : 0 < d := by
      have : 0 < min (min δ (π / 2 + e₁)) 1 := lt_min (lt_min hδ0 (by linarith)) one_pos
      linarith
    have hdδ : d ≤ δ / 2 := by
      have := min_le_left (min δ (π / 2 + e₁)) 1
      have := min_le_left δ (π / 2 + e₁); linarith
    have hd1 : d ≤ 1 / 2 := by have := min_le_right (min δ (π / 2 + e₁)) 1; linarith
    obtain ⟨r, hr, hr1, hrv, hrs⟩ := choose_r hv1m hd0 (by linarith)
    have hL := (abs_le.mp (sub s₁ s le_rfl hs.1 hs.2 r hr hr1)).2
    have hlow : π / 2 + e ≤ hfun r v ∨ π / 2 - d ≤ hfun r v := by
      rcases le_or_gt (-r) v with hvr | hvr
      · left
        have hvr2 : v ≤ r := by
          have := Real.cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩ (x := e); linarith
        rw [hfun_arcsin hr hr1 (abs_le.mpr ⟨hvr, hvr2⟩)]; linarith
      · right
        have h' := hfun_anti hr hr1 hvr.le
        rw [hfun_arcsin hr hr1 (v := -r) (by rw [abs_neg, abs_of_nonneg hr]), Real.arcsin_neg] at h'
        linarith
    have hup : hfun r v₁ = π / 2 + e₁ - δ ∨ hfun r v₁ ≤ -(π / 2 - d) := by
      rcases le_or_gt v₁ r with hvr | hvr
      · left
        rw [hfun_arcsin hr hr1 (abs_le.mpr ⟨by linarith, hvr⟩)]; rw [hδ]; ring
      · right
        have h' := hfun_anti hr hr1 hvr.le
        rw [hfun_arcsin hr hr1 (v := r) (by rw [abs_of_nonneg hr])] at h'
        linarith
    rcases hlow with hl | hl <;> rcases hup with hu | hu <;> linarith

/-- (U3) closed cosh bounce parameters on `β > 3|α|`. -/
lemma cosh_params (α β : ℝ) (hα : α < 0) (hb : 0 < β + 3 * α) :
    ∃ b0 c : ℝ, 0 < b0 ∧ 0 < c ∧ 1 < c ^ 2 * b0 ^ 2 ∧
      0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1) ∧
      0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1) := by
  set u := β + 3 * α with hu
  have hα0 : α ≠ 0 := hα.ne
  have hu0 : u ≠ 0 := hb.ne'
  have hw : 0 < -α := by linarith
  have hC : 0 < (β - α) / (-4 * α * u) := by
    apply div_pos (by linarith); nlinarith
  refine ⟨Real.sqrt u, Real.sqrt ((β - α) / (-4 * α * u)), Real.sqrt_pos.mpr hb,
    Real.sqrt_pos.mpr hC, ?_, ?_, ?_⟩ <;>
    rw [Real.sq_sqrt hb.le, Real.sq_sqrt hC.le]
  · rw [div_mul_eq_mul_div, lt_div_iff₀ (by nlinarith)]; nlinarith
  · have e0 : 2 * (1 / u) * (α + β) + 4 * α * ((β - α) / (-4 * α * u)) - 1 = 0 := by
      field_simp; rw [hu]; ring
    rw [e0, mul_zero]
  · have hK : 1 / u < (β - α) / (-4 * α * u) := by
      rw [div_lt_div_iff₀ hb (by nlinarith)]; nlinarith
    have hn : 0 ≤ 2 * ((β - α) / (-4 * α * u)) * (β - α) - 1 := by
      have e1 : 2 * ((β - α) / (-4 * α * u)) * (β - α) - 1
          = (β ^ 2 + 7 * α ^ 2) / (-2 * α * u) := by field_simp; rw [hu]; ring
      rw [e1]; apply div_nonneg (by positivity); nlinarith
    exact mul_nonneg (by linarith) hn

/-- **GH5 kernel: the region `U` is causally convex; it contains the hemisphere chart and the pole
geodesic; closed cosh bounces exist on `β > 3|α|`.**
(U1) In a closed universe with `|η| < π/2`, every future-directed causal curve whose end points lie
in `U` stays in `U`.
(U2) `U` contains every point `(η, y)` with `|η| < π/2` and `y 3 ≥ 0` (the hemisphere chart of
`anec-m2-iff`, image `{y 3 > 0}`), in particular the pole geodesic `θ ↦ (θ, gamS3 θ)`, `|θ| < π/2`.
(U3) For `α < 0 < β + 3α` there are `b0, c > 0` with `c b0 > 1` such that the two coefficients of
`hemi_family_nec` (project `anec-m2-iff`) are non-negative: the closed cosh bounce
`a = b0 cosh(c t)` is an NEC-law witness with conformal height `< π`. -/
theorem closed_u :
    (∀ (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ), s₁ < s₂ → IsCausalS3 η y s₁ s₂ →
      (∀ s ∈ Set.Icc s₁ s₂, |η s| < π / 2) →
      InU (η s₁) (y s₁) → InU (η s₂) (y s₂) → ∀ s ∈ Set.Icc s₁ s₂, InU (η s) (y s)) ∧
    (∀ (e : ℝ) (p : Fin 4 → ℝ), |e| < π / 2 → 0 ≤ p 3 → InU e p) ∧
    (∀ θ : ℝ, |θ| < π / 2 → InU θ (gamS3 θ)) ∧
    (∀ α β : ℝ, α < 0 → 0 < β + 3 * α → ∃ b0 c : ℝ, 0 < b0 ∧ 0 < c ∧ 1 < c ^ 2 * b0 ^ 2 ∧
      0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1) ∧
      0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1)) := by
  refine ⟨convex_U, fun e p he hp => ?_, fun θ hθ => ?_, cosh_params⟩
  · have := Real.cos_pos_of_mem_Ioo ⟨(abs_lt.mp he).1, (abs_lt.mp he).2⟩
    unfold InU; linarith
  · have := Real.cos_pos_of_mem_Ioo ⟨(abs_lt.mp hθ).1, (abs_lt.mp hθ).2⟩
    unfold InU; simp [gamS3]; linarith

end ClosedU
