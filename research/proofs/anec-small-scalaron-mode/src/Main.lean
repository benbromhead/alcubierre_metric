import Mathlib

open Real Filter Topology Set

noncomputable section
namespace NoScalaronMode

lemma mono_from {f f' : ℝ → ℝ} {a : ℝ} (hf : ∀ x, HasDerivAt f (f' x) x)
    (h : ∀ x, a ≤ x → 0 ≤ f' x) : ∀ x y, a ≤ x → x ≤ y → f x ≤ f y := by
  have hm : MonotoneOn f (Ici a) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici a)
    · exact fun x _ => (hf x).continuousAt.continuousWithinAt
    · exact fun x _ => (hf x).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Ici] at hx
      rw [(hf x).deriv]
      exact h x (le_of_lt hx)
  intro x y hx hxy
  exact hm hx (le_trans hx hxy) hxy

lemma forward (κ K : ℝ) (ψ P z z1 z2 : ℝ → ℝ) (hκ : 0 < κ)
    (hz : ∀ x, HasDerivAt z (z1 x) x) (hz1 : ∀ x, HasDerivAt z1 (z2 x) x)
    (hψ : ∀ x, 0 < ψ x) (hode : ∀ x, z2 x = P x * z x) (hP : ∀ x, κ ≤ P x * ψ x ^ 2)
    (hb : ∀ x, |z x| * ψ x ≤ K) (x₀ : ℝ) (h0 : z x₀ ≠ 0) (hw0 : 0 ≤ z x₀ * z1 x₀) : False := by
  -- y = z^2, w = y' = 2 z z1, w' = 2 z1^2 + 2 P z^2
  set y : ℝ → ℝ := fun x => z x ^ 2 with hydef
  set w : ℝ → ℝ := fun x => 2 * z x * z1 x with hwdef
  set w' : ℝ → ℝ := fun x => 2 * z1 x ^ 2 + 2 * P x * z x ^ 2 with hw'def
  have hy : ∀ x, HasDerivAt y (w x) x := by
    intro x
    have := (hz x).mul (hz x)
    convert this using 1
    · ext t; simp [hydef]; ring
    · simp [hwdef]; ring
  have hw : ∀ x, HasDerivAt w (w' x) x := by
    intro x
    have := ((hz x).mul (hz1 x)).const_mul 2
    convert this using 1
    · ext t; simp [hwdef]; ring
    · simp [hw'def, hode x]; ring
  have hPpos : ∀ x, 0 < P x := by
    intro x
    have h1 := hP x
    have h2 : 0 < ψ x ^ 2 := by have := hψ x; positivity
    by_contra hc
    push Not at hc
    have : P x * ψ x ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc (le_of_lt h2)
    linarith
  have hw'nn : ∀ x, 0 ≤ w' x := by
    intro x; have := hPpos x; simp only [hw'def]; positivity
  have hwmono : ∀ x, x₀ ≤ x → w x₀ ≤ w x := fun x hx =>
    mono_from hw (fun t _ => hw'nn t) x₀ x le_rfl hx
  have hwnn : ∀ x, x₀ ≤ x → 0 ≤ w x := by
    intro x hx
    have := hwmono x hx
    have : 0 ≤ w x₀ := by simp only [hwdef]; nlinarith
    linarith
  set y₀ := y x₀ with hy₀def
  have hy₀ : 0 < y₀ := by simp only [hy₀def, hydef]; positivity
  have hymono : ∀ x, x₀ ≤ x → y x₀ ≤ y x := fun x hx =>
    mono_from hy (fun t ht => hwnn t ht) x₀ x le_rfl hx
  have hKpos : 0 < K := by
    have h1 := hb x₀
    have : 0 < |z x₀| * ψ x₀ := mul_pos (abs_pos.mpr h0) (hψ x₀)
    linarith
  set k : ℝ := 2 * κ / K ^ 2 with hkdef
  have hk : 0 < k := by positivity
  -- key: w' ≥ k y^2
  have hkey : ∀ x, k * y x ^ 2 ≤ w' x := by
    intro x
    have hb2 : y x * ψ x ^ 2 ≤ K ^ 2 := by
      have h1 := hb x
      have h2 : 0 ≤ |z x| * ψ x := mul_nonneg (abs_nonneg _) (le_of_lt (hψ x))
      have : (|z x| * ψ x) ^ 2 ≤ K ^ 2 := by nlinarith
      have e : (|z x| * ψ x) ^ 2 = y x * ψ x ^ 2 := by
        simp only [hydef]; rw [mul_pow, sq_abs]
      linarith
    have hyn : 0 ≤ y x := by simp only [hydef]; positivity
    -- P K^2 ≥ P y ψ^2 ≥ κ y
    have h3 : κ * y x ≤ P x * K ^ 2 := by
      have := hP x
      have hp := hPpos x
      nlinarith [mul_le_mul_of_nonneg_left hb2 (le_of_lt hp), mul_le_mul_of_nonneg_right this hyn]
    have h4 : k * y x ^ 2 ≤ 2 * P x * y x := by
      rw [hkdef]
      rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_left h3 hyn]
    have : 2 * P x * y x ≤ w' x := by
      simp only [hw'def, hydef]; nlinarith [sq_nonneg (z1 x)]
    linarith
  set a : ℝ := k * y₀ ^ 2 with hadef
  have ha : 0 < a := by positivity
  have hw'a : ∀ x, x₀ ≤ x → a ≤ w' x := by
    intro x hx
    have h1 := hkey x
    have h2 := hymono x hx
    have : y₀ ^ 2 ≤ y x ^ 2 := by
      have := le_of_lt hy₀; nlinarith
    nlinarith
  -- w x ≥ w x₀ + a (x - x₀)
  have hwlin : ∀ x, x₀ ≤ x → w x₀ + a * (x - x₀) ≤ w x := by
    intro x hx
    have hd : ∀ t, HasDerivAt (fun t => w t - a * t) (w' t - a) t := by
      intro t
      have h2 : HasDerivAt (fun t => a * t) a t := by simpa using (hasDerivAt_id t).const_mul a
      exact (hw t).sub h2
    have := mono_from hd (fun t ht => by linarith [hw'a t ht]) x₀ x le_rfl hx
    nlinarith
  set x₁ := x₀ + 1 with hx₁
  have hwa : ∀ x, x₁ ≤ x → a ≤ w x := by
    intro x hx
    have := hwlin x (by linarith)
    have : 0 ≤ w x₀ := hwnn x₀ le_rfl
    nlinarith
  have hylin : ∀ x, x₁ ≤ x → y x₁ + a * (x - x₁) ≤ y x := by
    intro x hx
    have hd : ∀ t, HasDerivAt (fun t => y t - a * t) (w t - a) t := by
      intro t
      have h2 : HasDerivAt (fun t => a * t) a t := by simpa using (hasDerivAt_id t).const_mul a
      exact (hy t).sub h2
    have := mono_from hd (fun t ht => by linarith [hwa t ht]) x₁ x le_rfl hx
    nlinarith
  -- energy E = w^2 - (2k/3) y^3 is nondecreasing on [x₀, ∞)
  set E : ℝ → ℝ := fun x => w x ^ 2 - 2 * k / 3 * y x ^ 3 with hEdef
  have hE : ∀ x, HasDerivAt E (2 * w x * (w' x - k * y x ^ 2)) x := by
    intro x
    have h1 := (hw x).pow 2
    have h2 := ((hy x).pow 3).const_mul (2 * k / 3)
    convert h1.sub h2 using 1
    simp; ring
  have hEmono : ∀ x, x₀ ≤ x → E x₀ ≤ E x := fun x hx =>
    mono_from hE (fun t ht => mul_nonneg (mul_nonneg (by norm_num) (hwnn t ht))
      (by linarith [hkey t])) x₀ x le_rfl hx
  set Y : ℝ := 1 + 3 * |E x₀| / k with hYdef
  have hY1 : 1 ≤ Y := by
    have : 0 ≤ 3 * |E x₀| / k := by positivity
    linarith
  set X : ℝ := x₁ + Y / a with hXdef
  have hX₁ : x₁ ≤ X := by
    have : 0 ≤ Y / a := by positivity
    linarith
  have hyX : ∀ x, X ≤ x → Y ≤ y x := by
    intro x hx
    have h1 := hylin x (le_trans hX₁ hx)
    have h2 : 0 ≤ y x₁ := by simp only [hydef]; positivity
    have h3 : Y ≤ a * (x - x₁) := by
      have : Y / a ≤ x - x₁ := by linarith
      rwa [div_le_iff₀ ha, mul_comm] at this
    linarith
  set m : ℝ := k / 3 with hmdef
  have hm : 0 < m := by positivity
  have hwbig : ∀ x, X ≤ x → m * y x ^ 3 ≤ w x ^ 2 := by
    intro x hx
    have hyx := hyX x hx
    have hy1 : 1 ≤ y x := le_trans hY1 hyx
    have hE1 := hEmono x (by linarith [hX₁, hx])
    have h3 : y x ≤ y x ^ 3 := by
      nlinarith [mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ y x) (by linarith : (0:ℝ) ≤ y x - 1))
        (by linarith : (0:ℝ) ≤ y x + 1)]
    have h4 : 3 * |E x₀| / k ≤ y x := by linarith [hYdef]
    have h4' : 3 * |E x₀| ≤ k * y x := by
      have := (div_le_iff₀ hk).mp h4; linarith
    have h5 : |E x₀| ≤ m * y x ^ 3 := by
      rw [hmdef]
      have : k * y x ≤ k * y x ^ 3 := mul_le_mul_of_nonneg_left h3 (le_of_lt hk)
      have e : k / 3 * y x ^ 3 = (k * y x ^ 3) / 3 := by ring
      rw [e]; linarith
    have h6 : -|E x₀| ≤ E x₀ := neg_abs_le _
    have hEx : E x = w x ^ 2 - 2 * k / 3 * y x ^ 3 := rfl
    have em : m * y x ^ 3 = k / 3 * y x ^ 3 := by rw [hmdef]
    have e2 : 2 * k / 3 * y x ^ 3 = 2 * (k / 3 * y x ^ 3) := by ring
    linarith
  -- Q = 1/y, S = sqrt Q decreases at rate ≥ sqrt m / 2 on [X, ∞)
  have hypos : ∀ x, X ≤ x → 0 < y x := fun x hx => by linarith [hyX x hx]
  set S : ℝ → ℝ := fun x => Real.sqrt (1 / y x) with hSdef
  have hS : ∀ x, X ≤ x →
      HasDerivAt S ((-(w x) / y x ^ 2) / (2 * Real.sqrt (1 / y x))) x := by
    intro x hx
    have hyx := hypos x hx
    have hQ : HasDerivAt (fun t => 1 / y t) (-(w x) / y x ^ 2) x := by
      have := (hy x).inv (ne_of_gt hyx)
      convert this using 1
      ext t; simp [one_div]
    exact hQ.sqrt (by positivity)
  have hSder : ∀ x, X ≤ x →
      (-(w x) / y x ^ 2) / (2 * Real.sqrt (1 / y x)) ≤ -(Real.sqrt m / 2) := by
    intro x hx
    have hyx := hypos x hx
    have hwx : 0 ≤ w x := hwnn x (by linarith [hX₁, hx])
    have hsq : 0 < Real.sqrt (1 / y x) := Real.sqrt_pos.mpr (by positivity)
    rw [div_le_iff₀ (by positivity)]
    -- need: -(w/y^2) ≤ -(sqrt m/2) * (2 sqrt(1/y)) i.e. sqrt m * sqrt(1/y) ≤ w / y^2
    have key : Real.sqrt m * Real.sqrt (1 / y x) ≤ w x / y x ^ 2 := by
      rw [← Real.sqrt_mul (le_of_lt hm)]
      have hq : 0 ≤ w x / y x ^ 2 := by positivity
      rw [show w x / y x ^ 2 = Real.sqrt ((w x / y x ^ 2) ^ 2) from (Real.sqrt_sq hq).symm]
      apply Real.sqrt_le_sqrt
      have := hwbig x hx
      rw [div_pow, le_div_iff₀ (by positivity)]
      have e : m * (1 / y x) * (y x ^ 2) ^ 2 = m * y x ^ 3 := by
        field_simp
      rw [e]; exact this
    rw [neg_div]
    have e3 : -(Real.sqrt m / 2) * (2 * Real.sqrt (1 / y x)) = -(Real.sqrt m * Real.sqrt (1 / y x)) := by ring
    rw [e3]; linarith
  have hSanti : ∀ x, X ≤ x → S x + Real.sqrt m / 2 * x ≤ S X + Real.sqrt m / 2 * X := by
    intro x hx
    -- extend derivative information to all t via a piecewise-free argument: use mono_from on the negation
    have hd : ∀ t, X ≤ t → HasDerivAt (fun t => -(S t + Real.sqrt m / 2 * t))
        (-(((-(w t) / y t ^ 2) / (2 * Real.sqrt (1 / y t))) + Real.sqrt m / 2)) t := by
      intro t ht
      have h2 : HasDerivAt (fun t => Real.sqrt m / 2 * t) (Real.sqrt m / 2) t := by
        simpa using (hasDerivAt_id t).const_mul (Real.sqrt m / 2)
      exact ((hS t ht).add h2).neg
    have hm' : MonotoneOn (fun t => -(S t + Real.sqrt m / 2 * t)) (Ici X) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici X)
      · exact fun t ht => (hd t ht).continuousAt.continuousWithinAt
      · intro t ht; rw [interior_Ici] at ht
        exact (hd t (le_of_lt ht)).differentiableAt.differentiableWithinAt
      · intro t ht; rw [interior_Ici] at ht
        rw [(hd t (le_of_lt ht)).deriv]
        linarith [hSder t (le_of_lt ht)]
    have := hm' (show X ∈ Ici X from le_refl X) (show x ∈ Ici X from hx) hx
    simp only at this
    linarith
  have hsm : 0 < Real.sqrt m := Real.sqrt_pos.mpr hm
  set xe : ℝ := X + 2 * S X / Real.sqrt m + 1 with hxe
  have hSX : 0 ≤ S X := Real.sqrt_nonneg _
  have hxeX : X ≤ xe := by
    have : 0 ≤ 2 * S X / Real.sqrt m := by positivity
    linarith
  have h1 := hSanti xe hxeX
  have h2 : 0 ≤ S xe := Real.sqrt_nonneg _
  have h3 : Real.sqrt m / 2 * (xe - X) = S X + Real.sqrt m / 2 := by
    rw [hxe]; field_simp; ring
  nlinarith

theorem no_bounded_scalaron_mode :
    (∀ (κ K : ℝ) (ψ P z z1 z2 : ℝ → ℝ), 0 < κ →
      (∀ x, HasDerivAt z (z1 x) x) → (∀ x, HasDerivAt z1 (z2 x) x) →
      (∀ x, 0 < ψ x) → (∀ x, z2 x = P x * z x) → (∀ x, κ ≤ P x * ψ x ^ 2) →
      (∀ x, |z x| * ψ x ≤ K) → ∀ x, z x = 0) ∧
    (∀ (α β L ψ ψ1 : ℝ), α ≠ 0 → β < 0 → 0 < ψ →
      2 * |β| * ψ1 ^ 2 ≤ L * (3 / 2 + β / α) →
      ∀ v w : ℝ, 2 * β * ψ * w ^ 2 + 4 * β * ψ1 * v * w - L * v ^ 2 / ψ * (3 / 2 + β / α) ≤ 0) := by
  constructor
  · intro κ K ψ P z z1 z2 hκ hz hz1 hψ hode hP hb x₀
    by_contra h0
    rcases le_or_gt 0 (z x₀ * z1 x₀) with hw0 | hw0
    · exact forward κ K ψ P z z1 z2 hκ hz hz1 hψ hode hP hb x₀ h0 hw0
    · -- reflect x ↦ -x
      have hz' : ∀ x, HasDerivAt (fun t => z (-t)) (-(z1 (-x))) x := by
        intro x
        have := (hz (-x)).comp x (hasDerivAt_neg x)
        convert this using 1 <;> first | rfl | ring
      have hz1' : ∀ x, HasDerivAt (fun t => -(z1 (-t))) (z2 (-x)) x := by
        intro x
        have := ((hz1 (-x)).comp x (hasDerivAt_neg x)).neg
        convert this using 1 <;> first | rfl | ring
      refine forward κ K (fun t => ψ (-t)) (fun t => P (-t)) (fun t => z (-t))
        (fun t => -(z1 (-t))) (fun t => z2 (-t)) hκ hz' hz1' (fun x => hψ (-x))
        (fun x => hode (-x)) (fun x => hP (-x)) (fun x => hb (-x)) (-x₀) (by simpa using h0) ?_
      simp only [neg_neg]
      nlinarith
  · intro α β L ψ ψ1 hα hβ hψ hA v w
    have hb : |β| = -β := abs_of_neg hβ
    set A := L * (3 / 2 + β / α) with hAdef
    have e : L * v ^ 2 / ψ * (3 / 2 + β / α) = A * v ^ 2 / ψ := by rw [hAdef]; ring
    rw [e]
    have hA' : -2 * β * ψ1 ^ 2 ≤ A := by rw [hb] at hA; linarith
    have key : 0 ≤ (-2 * β) * (ψ * w + ψ1 * v) ^ 2 + (A + 2 * β * ψ1 ^ 2) * v ^ 2 := by
      have h1 : 0 ≤ A + 2 * β * ψ1 ^ 2 := by linarith
      have h2 : 0 ≤ -2 * β := by linarith
      exact add_nonneg (mul_nonneg h2 (sq_nonneg _)) (mul_nonneg h1 (sq_nonneg _))
    have : 2 * β * ψ * w ^ 2 + 4 * β * ψ1 * v * w - A * v ^ 2 / ψ
        = -((-2 * β) * (ψ * w + ψ1 * v) ^ 2 + (A + 2 * β * ψ1 ^ 2) * v ^ 2) / ψ := by
      field_simp; ring
    rw [this]
    apply div_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hψ)

end NoScalaronMode
