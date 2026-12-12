import Mathlib

open MeasureTheory

namespace RiccatiFocusing

/-- A monotone function with `F T ≤ F (-T)` for all large `T` is constant. -/
theorem const_of_monotone_of_symm_le {F : ℝ → ℝ} (hF : Monotone F) {T₁ : ℝ}
    (h : ∀ T, T₁ ≤ T → F T ≤ F (-T)) : ∀ x, F x = F 0 := by
  have key : ∀ x T, T₁ ≤ T → |x| ≤ T → F x = F T := fun x T hT hx =>
    le_antisymm (hF (le_trans (le_abs_self x) hx))
      (le_trans (h T hT) (hF (by linarith [neg_abs_le x])))
  intro x
  rw [key x _ (le_max_left T₁ |x|) (le_max_right T₁ |x|), key 0 _ (le_max_left T₁ |x|) (by simp)]

/-- Equality case: if the symmetric partial integrals of `q` are eventually nonnegative, then
`θ ≡ 0` and `q ≡ 0`. -/
theorem riccati_rigidity (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t)
    (hQ : ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → 0 ≤ ∫ t in (-T)..T, q t) :
    (∀ t, θ t = 0) ∧ (∀ t, q t = 0) := by
  obtain ⟨T₀, hT₀⟩ := hQ
  have hfc : Continuous (fun t => (θ t) ^ 2 / n) := (hθ.continuous.pow 2).div_const n
  have hf0 : ∀ t, 0 ≤ (θ t) ^ 2 / n := fun t => div_nonneg (sq_nonneg _) hn.le
  -- primitives `P = ∫₀ˣ θ²/n` and `Rq = ∫₀ˣ q`
  have hP : ∀ x, HasDerivAt (fun x => ∫ t in (0:ℝ)..x, (θ t) ^ 2 / n) ((θ x) ^ 2 / n) x :=
    fun x => (hfc.integral_hasStrictDerivAt 0 x).hasDerivAt
  have hR : ∀ x, HasDerivAt (fun x => ∫ t in (0:ℝ)..x, q t) (q x) x :=
    fun x => (hq.integral_hasStrictDerivAt 0 x).hasDerivAt
  have hPmono : Monotone (fun x => ∫ t in (0:ℝ)..x, (θ t) ^ 2 / n) :=
    monotone_of_deriv_nonneg (fun x => (hP x).differentiableAt)
      (fun x => by rw [(hP x).deriv]; exact hf0 x)
  -- `φ = θ + P + Rq` is antitone: this replaces integrating `θ'`
  have hφ : ∀ t, HasDerivAt
      (fun t => θ t + (∫ s in (0:ℝ)..t, (θ s) ^ 2 / n) + ∫ s in (0:ℝ)..t, q s)
      (deriv θ t + (θ t) ^ 2 / n + q t) t :=
    fun t => ((hθ t).hasDerivAt.add (hP t)).add (hR t)
  have hφanti : Antitone
      (fun t => θ t + (∫ s in (0:ℝ)..t, (θ s) ^ 2 / n) + ∫ s in (0:ℝ)..t, q s) :=
    antitone_of_deriv_nonpos (fun t => (hφ t).differentiableAt) (fun t => by
      rw [(hφ t).deriv]
      have h1 := hric t
      have h2 : -(θ t) ^ 2 / n = -((θ t) ^ 2 / n) := by ring
      linarith)
  have hQeq : ∀ T, ∫ t in (-T)..T, q t
      = (∫ t in (0:ℝ)..T, q t) - ∫ t in (0:ℝ)..(-T), q t := fun T => by
    rw [intervalIntegral.integral_interval_sub_left (hq.intervalIntegrable _ _)
      (hq.intervalIntegrable _ _)]
  -- `g T = P T - P (-T) = ∫_{-T}^{T} θ²/n`
  have hg : ∀ T, HasDerivAt
      (fun T => (∫ t in (0:ℝ)..T, (θ t) ^ 2 / n) - ∫ t in (0:ℝ)..(-T), (θ t) ^ 2 / n)
      ((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) T := fun T => by
    have h2 : HasDerivAt (fun T => ∫ t in (0:ℝ)..(-T), (θ t) ^ 2 / n)
        ((θ (-T)) ^ 2 / n * (-1)) T := HasDerivAt.comp T (hP (-T)) (hasDerivAt_neg T)
    convert (hP T).sub h2 using 1
    ring
  have hgmono : Monotone
      (fun T => (∫ t in (0:ℝ)..T, (θ t) ^ 2 / n) - ∫ t in (0:ℝ)..(-T), (θ t) ^ 2 / n) :=
    monotone_of_deriv_nonneg (fun T => (hg T).differentiableAt)
      (fun T => by rw [(hg T).deriv]; linarith [hf0 T, hf0 (-T)])
  set P : ℝ → ℝ := fun x => ∫ t in (0:ℝ)..x, (θ t) ^ 2 / n with hP_def
  set Rq : ℝ → ℝ := fun x => ∫ t in (0:ℝ)..x, q t with hR_def
  set g : ℝ → ℝ := fun T => P T - P (-T) with hg_def
  have hg0 : g 0 = 0 := by simp [hg_def]
  -- key inequality: for `T ≥ max T₀ 0`, `g T ≤ θ (-T) - θ T`
  have hD : ∀ T, T₀ ≤ T → 0 ≤ T → g T ≤ θ (-T) - θ T := by
    intro T hT hT0
    have h1 := hφanti (show -T ≤ T by linarith)
    have h2 := hT₀ T hT
    rw [hQeq] at h2
    simp only [hg_def] at *
    linarith
  -- differential inequality `g' ≥ g²/(2n)`
  have hg' : ∀ T, T₀ ≤ T → 0 ≤ T →
      (g T) ^ 2 / (2 * n) ≤ (θ T) ^ 2 / n + (θ (-T)) ^ 2 / n := by
    intro T hT hT0
    have hgT : 0 ≤ g T := by rw [← hg0]; exact hgmono hT0
    have hDT := hD T hT hT0
    have h3 : (g T) ^ 2 ≤ (θ (-T) - θ T) ^ 2 := by nlinarith
    have h4 : (θ (-T) - θ T) ^ 2 ≤ 2 * (θ T) ^ 2 + 2 * (θ (-T)) ^ 2 := by
      nlinarith [sq_nonneg (θ (-T) + θ T)]
    rw [← add_div, div_le_div_iff₀ (by positivity) hn]
    nlinarith
  -- hence `g` vanishes for large `T` (otherwise `1/g + T/(2n)` is antitone and `1/g` turns negative)
  have hgzero : ∀ T, max T₀ 0 ≤ T → g T ≤ 0 := by
    intro T₂ hT₂
    by_contra hpos
    have hpos := not_le.mp hpos
    have hgpos : ∀ T, T₂ ≤ T → 0 < g T := fun T hT => lt_of_lt_of_le hpos (hgmono hT)
    have hk : ∀ T, T₂ ≤ T → HasDerivAt (fun T => (g T)⁻¹ + T / (2 * n))
        (-((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2 + 1 / (2 * n)) T := fun T hT =>
      ((hg T).inv (hgpos T hT).ne').add ((hasDerivAt_id T).div_const (2 * n))
    have hkanti : AntitoneOn (fun T => (g T)⁻¹ + T / (2 * n)) (Set.Ici T₂) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici T₂)
      · exact fun T hT => (hk T hT).continuousAt.continuousWithinAt
      · intro T hT
        rw [interior_Ici] at hT
        exact (hk T hT.le).differentiableAt.differentiableWithinAt
      · intro T hT
        rw [interior_Ici] at hT
        rw [(hk T hT.le).deriv]
        have hT' : max T₀ 0 ≤ T := le_trans hT₂ hT.le
        have h5 := hg' T (le_trans (le_max_left _ _) hT') (le_trans (le_max_right _ _) hT')
        have hgp := hgpos T hT.le
        have h6 : (1:ℝ) / (2 * n) ≤ ((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2 := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          have := (div_le_iff₀ (by positivity : (0:ℝ) < 2 * n)).mp h5
          linarith
        have e : -((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2
            = -(((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2) := by ring
        rw [e]
        linarith
    have hinv : 0 < (g T₂)⁻¹ := inv_pos.mpr (hgpos T₂ le_rfl)
    have hT₃ : T₂ ≤ T₂ + 2 * n * (g T₂)⁻¹ + 2 * n := by nlinarith
    have h6 := hkanti (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hT₃) hT₃
    have h7 : 0 < (g (T₂ + 2 * n * (g T₂)⁻¹ + 2 * n))⁻¹ := inv_pos.mpr (hgpos _ hT₃)
    have e2 : (T₂ + 2 * n * (g T₂)⁻¹ + 2 * n) / (2 * n) = T₂ / (2 * n) + (g T₂)⁻¹ + 1 := by
      field_simp
    simp only [e2] at h6
    linarith
  -- `P` is constant, so `θ ≡ 0`
  have hPconst : ∀ x, P x = P 0 := const_of_monotone_of_symm_le hPmono (T₁ := max T₀ 0)
    (fun T hT => by have := hgzero T hT; simp only [hg_def] at this; linarith)
  have hθz : ∀ t, θ t = 0 := by
    intro t
    have h2 : HasDerivAt P 0 t := by
      rw [show P = fun _ => P 0 from funext hPconst]
      exact hasDerivAt_const t _
    rcases div_eq_zero_iff.mp ((hP t).unique h2) with h | h
    · exact pow_eq_zero_iff (two_ne_zero) |>.mp h
    · exact absurd h hn.ne'
  refine ⟨hθz, ?_⟩
  -- then `q ≤ 0`, `Rq` is antitone with `Rq T ≥ Rq (-T)`, hence constant, so `q ≡ 0`
  have hqle : ∀ t, q t ≤ 0 := by
    intro t
    have h1 := hric t
    rw [show θ = fun _ => 0 from funext hθz] at h1
    simp at h1
    exact h1
  have hRanti : Antitone Rq := antitone_of_deriv_nonpos (fun x => (hR x).differentiableAt)
    (fun x => by rw [(hR x).deriv]; exact hqle x)
  have hRconst : ∀ x, -Rq x = -Rq 0 :=
    const_of_monotone_of_symm_le (F := fun x => -Rq x) hRanti.neg (T₁ := T₀) (fun T hT => by
      have h2 := hT₀ T hT
      rw [hQeq] at h2
      simp only [hR_def] at *
      linarith)
  intro t
  have h2 : HasDerivAt Rq 0 t := by
    rw [show Rq = fun _ => Rq 0 from funext (fun x => by have := hRconst x; linarith)]
    exact hasDerivAt_const t _
  exact (hR t).unique h2

/-- Frequently form (`liminf ≤ 0`): for every `c > 0` the symmetric partial integrals of `q`
drop below `c` for arbitrarily large `T`. -/
theorem riccati_frequently_lt (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) (c : ℝ) (hc : 0 < c) :
    ∃ᶠ T in Filter.atTop, (∫ t in (-T)..T, q t) < c := by
  intro hev
  obtain ⟨T₀, hT₀⟩ := Filter.eventually_atTop.mp hev
  obtain ⟨-, hq0⟩ := riccati_rigidity n hn q θ hq hθ hric
    ⟨T₀, fun T hT => le_trans hc.le (not_lt.mp (hT₀ T hT))⟩
  have h1 := not_lt.mp (hT₀ T₀ le_rfl)
  simp [hq0] at h1
  linarith

end RiccatiFocusing

/-- Round-1 focusing kernel (project `riccati-focusing`), restated for local use. -/
theorem riccati_focusing_aux (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → c ≤ ∫ t in (-T)..T, q t := by
  rintro ⟨c, hc, T₀, h⟩
  obtain ⟨-, hq0⟩ := RiccatiFocusing.riccati_rigidity n hn q θ hq hθ hric
    ⟨T₀, fun T hT => le_trans hc.le (h T hT)⟩
  have h1 := h T₀ le_rfl
  simp [hq0] at h1
  linarith

/-- Second-order (saturated) focusing criterion, scalar/trace form.
`θ` is the expansion (`n = d - 2`) or the logarithmic derivative of a Jacobi field (`n = 1`) along a
complete null geodesic with affine parameter `t`; the focusing source is `q = ε k1 + ε² k2`.
`B` is a primitive of `-k1` (the first-order expansion), `BB` a bounded primitive of `B`.
If the inclusive second-order quantity `∫ (k2 + B²/n)` is positive, then for all small `ε > 0`
no globally defined `θ` with `θ' ≤ -θ²/n - q` exists. -/
theorem second_order_conjugate_criterion (n : ℝ) (hn : 0 < n)
    (k1 k2 B BB : ℝ → ℝ) (M : ℝ)
    (hk2 : Continuous k2)
    (hB : ∀ t, HasDerivAt B (-(k1 t)) t)
    (hBB : ∀ t, HasDerivAt BB (B t) t)
    (hM : ∀ t, |BB t| ≤ M)
    (hint : Integrable (fun t => k2 t + (B t) ^ 2 / n))
    (hpos : 0 < ∫ t, (k2 t + (B t) ^ 2 / n)) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ →
      ¬ ∃ θ : ℝ → ℝ, Differentiable ℝ θ ∧
        ∀ t, deriv θ t ≤ -(θ t) ^ 2 / n - (ε * k1 t + ε ^ 2 * k2 t) := by
  set f : ℝ → ℝ := fun t => k2 t + (B t) ^ 2 / n with hf
  have hBc : Continuous B := continuous_iff_continuousAt.mpr fun t => (hB t).continuousAt
  have hBBc : Continuous BB := continuous_iff_continuousAt.mpr fun t => (hBB t).continuousAt
  have hfc : Continuous f := hk2.add ((hBc.pow 2).div_const n)
  set I := ∫ t, f t with hI
  set A := ∫ t, |f t| with hA
  have hIA : I ≤ A := integral_mono hint hint.abs (fun t => le_abs_self _)
  have hApos : 0 < A := lt_of_lt_of_le hpos hIA
  have hM0 : 0 ≤ M := le_trans (abs_nonneg _) (hM 0)
  have hlogpos : 0 < Real.log (1 + I / (4 * A)) :=
    Real.log_pos (by have : 0 < I / (4 * A) := by positivity
                     linarith)
  refine ⟨n * Real.log (1 + I / (4 * A)) / (2 * (M + 1)), by positivity, ?_⟩
  intro ε hε hεlt
  rintro ⟨θ, hθ, hric⟩
  -- size of the integrating factor
  set a := 2 * ε / n * M with ha
  have ha_lt : a < Real.log (1 + I / (4 * A)) := by
    have h1 : ε * (2 * (M + 1)) < n * Real.log (1 + I / (4 * A)) :=
      (lt_div_iff₀ (by positivity)).mp hεlt
    have h2 : a = ε * (2 * M) / n := by rw [ha]; ring
    rw [h2, div_lt_iff₀ hn]
    nlinarith
  have ha0 : 0 ≤ a := by rw [ha]; positivity
  set p := Real.exp a with hp
  have hp1 : 1 ≤ p := Real.one_le_exp ha0
  have hp_lt : p < 1 + I / (4 * A) := by
    have := Real.exp_lt_exp.mpr ha_lt
    rwa [Real.exp_log (by have : 0 < I / (4 * A) := by positivity
                          linarith)] at this
  set P : ℝ → ℝ := fun t => Real.exp (2 * ε / n * BB t) with hP
  have hPpos : ∀ t, 0 < P t := fun t => Real.exp_pos _
  have hPc : Continuous P := Real.continuous_exp.comp (continuous_const.mul hBBc)
  have hexp_arg : ∀ t, |2 * ε / n * BB t| ≤ a := by
    intro t
    rw [abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ 2 * ε / n), ha]
    exact mul_le_mul_of_nonneg_left (hM t) (by positivity)
  have hPle : ∀ t, P t ≤ p := fun t => Real.exp_le_exp.mpr (le_trans (le_abs_self _) (hexp_arg t))
  have hPge : ∀ t, 2 - p ≤ P t := by
    intro t
    have h1 : Real.exp (-a) ≤ P t :=
      Real.exp_le_exp.mpr (by have := neg_abs_le (2 * ε / n * BB t); linarith [hexp_arg t])
    have h2 : 2 ≤ Real.exp a + Real.exp (-a) := by
      have h3 := Real.add_one_le_exp a
      have h4 := Real.add_one_le_exp (-a)
      have h5 : Real.exp a * Real.exp (-a) = 1 := by rw [← Real.exp_add]; simp
      nlinarith [Real.exp_pos a, Real.exp_pos (-a), sq_nonneg (Real.exp a - Real.exp (-a))]
    linarith
  -- the transformed expansion
  set z : ℝ → ℝ := fun t => (θ t - ε * B t) * P t with hz
  have hzd : ∀ t, HasDerivAt z
      ((deriv θ t - ε * (-(k1 t))) * P t + (θ t - ε * B t) * (P t * (2 * ε / n * B t))) t := by
    intro t
    exact ((hθ t).hasDerivAt.sub ((hB t).const_mul ε)).mul (((hBB t).const_mul (2 * ε / n)).exp)
  have hzdiff : Differentiable ℝ z := fun t => (hzd t).differentiableAt
  set q : ℝ → ℝ := fun t => ε ^ 2 * (f t * P t) with hq
  have hqc : Continuous q := continuous_const.mul (hfc.mul hPc)
  have hnp : 0 < n * p := by positivity
  have hricz : ∀ t, deriv z t ≤ -(z t) ^ 2 / (n * p) - q t := by
    intro t
    rw [(hzd t).deriv]
    set w := θ t - ε * B t with hw
    have hθw : θ t = w + ε * B t := by rw [hw]; ring
    have h1 := hric t
    rw [hθw] at h1
    have e1 : -(w + ε * B t) ^ 2 / n = -w ^ 2 / n - 2 * ε * B t * w / n - ε ^ 2 * (B t) ^ 2 / n := by
      ring
    have e2 : w * (2 * ε / n * B t) = 2 * ε * B t * w / n := by ring
    have keyA : (deriv θ t - ε * (-(k1 t))) + w * (2 * ε / n * B t)
        ≤ -w ^ 2 / n - ε ^ 2 * f t := by
      have e3 : ε ^ 2 * f t = ε ^ 2 * k2 t + ε ^ 2 * (B t) ^ 2 / n := by simp only [hf]; ring
      rw [e2, e3]; rw [e1] at h1; linarith
    have keyB := mul_le_mul_of_nonneg_right keyA (hPpos t).le
    have keyC : (z t) ^ 2 / (n * p) ≤ w ^ 2 * P t / n := by
      rw [div_le_div_iff₀ hnp hn]
      have e4 : (z t) ^ 2 * n = (w ^ 2 * P t * n) * P t := by simp only [hz]; ring
      have e5 : w ^ 2 * P t * (n * p) = (w ^ 2 * P t * n) * p := by ring
      rw [e4, e5]
      exact mul_le_mul_of_nonneg_left (hPle t)
        (mul_nonneg (mul_nonneg (sq_nonneg w) (hPpos t).le) hn.le)
    have e6 : (deriv θ t - ε * (-(k1 t))) * P t + w * (P t * (2 * ε / n * B t))
        = ((deriv θ t - ε * (-(k1 t))) + w * (2 * ε / n * B t)) * P t := by ring
    have e7 : (-w ^ 2 / n - ε ^ 2 * f t) * P t = -(w ^ 2 * P t / n) - q t := by
      simp only [hq]; ring
    have e8 : -(z t) ^ 2 / (n * p) = -((z t) ^ 2 / (n * p)) := by ring
    rw [e6, e8]
    rw [e7] at keyB
    linarith
  -- positivity of the symmetric partial integrals of `q`
  apply riccati_focusing_aux (n * p) hnp q z hqc hzdiff hricz
  have htend : Filter.Tendsto (fun T : ℝ => ∫ t in (-T)..T, f t) Filter.atTop (nhds I) :=
    intervalIntegral_tendsto_integral hint Filter.tendsto_neg_atTop_atBot Filter.tendsto_id
  have hev : ∀ᶠ T : ℝ in Filter.atTop, 3 * I / 4 < ∫ t in (-T)..T, f t :=
    htend.eventually (lt_mem_nhds (by linarith))
  obtain ⟨T₁, hT₁⟩ := Filter.eventually_atTop.mp hev
  refine ⟨ε ^ 2 * (I / 2), by positivity, max T₁ 0, ?_⟩
  intro T hT
  have hT0 : 0 ≤ T := le_trans (le_max_right _ _) hT
  have hTT : -T ≤ T := by linarith
  have h1 := hT₁ T (le_trans (le_max_left _ _) hT)
  have hlow : ∀ t, f t - (p - 1) * |f t| ≤ f t * P t := by
    intro t
    have h2 : |f t * (P t - 1)| ≤ |f t| * (p - 1) := by
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨by linarith [hPge t], by linarith [hPle t]⟩)
        (abs_nonneg _)
    have h3 := (abs_le.mp h2).1
    nlinarith
  have hmono : ∫ t in (-T)..T, (f t - (p - 1) * |f t|) ≤ ∫ t in (-T)..T, f t * P t :=
    intervalIntegral.integral_mono_on hTT
      ((hint.sub (hint.abs.const_mul _)).intervalIntegrable)
      ((hfc.mul hPc).intervalIntegrable _ _) (fun t _ => hlow t)
  have hsplit : ∫ t in (-T)..T, (f t - (p - 1) * |f t|)
      = (∫ t in (-T)..T, f t) - (p - 1) * ∫ t in (-T)..T, |f t| := by
    rw [intervalIntegral.integral_sub hint.intervalIntegrable
      ((hint.abs.const_mul _).intervalIntegrable), intervalIntegral.integral_const_mul]
  have habs : ∫ t in (-T)..T, |f t| ≤ A := by
    rw [intervalIntegral.integral_of_le hTT]
    exact setIntegral_le_integral hint.abs (Filter.Eventually.of_forall fun t => abs_nonneg _)
  have habs0 : 0 ≤ ∫ t in (-T)..T, |f t| :=
    intervalIntegral.integral_nonneg hTT (fun t _ => abs_nonneg _)
  have hpA : (p - 1) * A < I / 4 := by
    have h4 : p - 1 < I / (4 * A) := by linarith
    have h5 := (lt_div_iff₀ (by positivity : (0:ℝ) < 4 * A)).mp h4
    linarith
  have hqi : ∫ t in (-T)..T, q t = ε ^ 2 * ∫ t in (-T)..T, f t * P t := by
    simp only [hq]; rw [intervalIntegral.integral_const_mul]
  rw [hqi]
  have hfinal : I / 2 ≤ ∫ t in (-T)..T, f t * P t := by
    have h6 : (p - 1) * ∫ t in (-T)..T, |f t| ≤ (p - 1) * A :=
      mul_le_mul_of_nonneg_left habs (by linarith)
    linarith
  exact mul_le_mul_of_nonneg_left hfinal (by positivity)
