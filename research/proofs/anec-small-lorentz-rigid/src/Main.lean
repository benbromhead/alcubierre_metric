import Mathlib

open Real Filter Topology Set

noncomputable section
namespace LorentzRigid

lemma le_Ici {H H' : ℝ → ℝ} (s : ℝ) (hH : ∀ t, HasDerivAt H (H' t) t)
    (hle : ∀ t, s ≤ t → H' t ≤ 0) : ∀ t, s ≤ t → H t ≤ H s := by
  have hanti : AntitoneOn H (Set.Ici s) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici s)
    · exact fun t _ => (hH t).continuousAt.continuousWithinAt
    · intro t _; exact (hH t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Ici] at ht
      rw [(hH t).deriv]; exact hle t (le_of_lt ht)
  intro t ht
  exact hanti (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr ht) ht

lemma le_Iic {H H' : ℝ → ℝ} (s : ℝ) (hH : ∀ t, HasDerivAt H (H' t) t)
    (hge : ∀ t, t ≤ s → 0 ≤ H' t) : ∀ t, t ≤ s → H t ≤ H s := by
  have hmono : MonotoneOn H (Set.Iic s) := by
    apply monotoneOn_of_deriv_nonneg (convex_Iic s)
    · exact fun t _ => (hH t).continuousAt.continuousWithinAt
    · intro t _; exact (hH t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Iic] at ht
      rw [(hH t).deriv]; exact hge t (le_of_lt ht)
  intro t ht
  exact hmono (Set.mem_Iic.mpr ht) (Set.mem_Iic.mpr le_rfl) ht

/-- `e1` from the flux formula. -/
lemma e1_eq (F F1 g e1 Φ : ℝ) (hF : 0 < F) (hdef : Φ = F ^ 3 * ((2 + g) * F1 - F * e1)) :
    e1 = 2 * (F1 / F) + g * F1 / F - Φ / F ^ 4 := by
  rw [hdef]; field_simp; ring

/-- `g F1 / F ≤ G B / F²`. -/
lemma cross_le (F F1 g G B : ℝ) (hF : 0 < F) (hg : |g| ≤ G) (hB : |F * F1| ≤ B) :
    g * F1 / F ≤ G * B / F ^ 2 ∧ -(G * B / F ^ 2) ≤ g * F1 / F := by
  have hF2 : 0 < F ^ 2 := by positivity
  have e : g * F1 / F = g * (F * F1) / F ^ 2 := by field_simp
  rw [e]
  have h1 : |g * (F * F1)| ≤ G * B := by
    rw [abs_mul]; exact mul_le_mul hg hB (abs_nonneg _) (le_trans (abs_nonneg _) hg)
  obtain ⟨l, r⟩ := abs_le.mp h1
  constructor
  · exact div_le_div_of_nonneg_right r hF2.le
  · rw [← neg_div]; exact div_le_div_of_nonneg_right l hF2.le

/-- Young: `|g F1 / F| ≤ G² F² F1² / (2L) + L / (2F⁴)`. -/
lemma cross_young (F F1 g G L : ℝ) (hF : 0 < F) (hg : |g| ≤ G) (hL : 0 < L) :
    |g * F1 / F| ≤ G ^ 2 * F ^ 2 * F1 ^ 2 / (2 * L) + L / (2 * F ^ 4) := by
  have hF2 : 0 < F ^ 2 := by positivity
  have hG : 0 ≤ G := le_trans (abs_nonneg _) hg
  set x := G * |F * F1| with hx
  set y := 1 / F ^ 2 with hy
  have e1 : |g * F1 / F| ≤ x * y := by
    rw [hx, hy, abs_div, abs_mul, abs_of_pos hF]
    have : |g| * |F1| / F = |g| * |F * F1| * (1 / F ^ 2) := by
      rw [abs_mul, abs_of_pos hF]; field_simp
    rw [this]
    have := abs_nonneg (F * F1)
    have : 0 ≤ 1 / F ^ 2 := by positivity
    gcongr
  have e2 : x * y ≤ x ^ 2 / (2 * L) + L * y ^ 2 / 2 := by
    have := sq_nonneg (x - L * y)
    have h : x ^ 2 / (2 * L) + L * y ^ 2 / 2 - x * y = (x - L * y) ^ 2 / (2 * L) := by
      field_simp; ring
    have : 0 ≤ (x - L * y) ^ 2 / (2 * L) := by positivity
    linarith
  have e3 : x ^ 2 = G ^ 2 * F ^ 2 * F1 ^ 2 := by rw [hx, mul_pow, sq_abs]; ring
  have e4 : L * y ^ 2 / 2 = L / (2 * F ^ 4) := by rw [hy]; field_simp
  rw [e3, e4] at e2
  linarith

/-- One-dimensional monotone-flux rigidity (the decisive step for Lorentz-invariant members
`psi = F(eta(x - x0, x - x0))`). On the whole line: `F > 0`, `F ≤ M`, `|e| ≤ E`, `|g| ≤ G`,
`|F F'| ≤ B`, the flux `Φ = F^3((2 + g)F' - F e')` satisfies `Φ' ≥ κ F^2 F'^2` with `κ > 0`, and
`∫ F⁻²` diverges at both ends. Then `F' ≡ 0`. -/
theorem lorentz_rigid :
    ∀ (κ G E M B : ℝ) (F F1 e e1 g Φ Φ1 : ℝ → ℝ),
      0 < κ → 0 < M → 0 ≤ G →
      (∀ σ, HasDerivAt F (F1 σ) σ) → (∀ σ, HasDerivAt e (e1 σ) σ) →
      (∀ σ, HasDerivAt Φ (Φ1 σ) σ) →
      (∀ σ, 0 < F σ) → (∀ σ, F σ ≤ M) → (∀ σ, |e σ| ≤ E) → (∀ σ, |g σ| ≤ G) →
      (∀ σ, |F σ * F1 σ| ≤ B) →
      (∀ σ, Φ σ = F σ ^ 3 * ((2 + g σ) * F1 σ - F σ * e1 σ)) →
      (∀ σ, κ * F σ ^ 2 * F1 σ ^ 2 ≤ Φ1 σ) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / F u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / F u ^ 2) atBot atTop →
      ∀ σ, F1 σ = 0 := by
  intro κ G E M B F F1 e e1 g Φ Φ1 hκ hM hG hF he hΦ hpos hFM heb hgb hB hdef hmono hc1 hc2
  -- basic objects
  have hFc : Continuous F := continuous_iff_continuousAt.mpr fun u => (hF u).continuousAt
  have hac : Continuous (fun u => 1 / F u ^ 2) :=
    continuous_const.div (hFc.pow 2) (fun u => by have := hpos u; positivity)
  set A : ℝ → ℝ := fun t => ∫ u in (0:ℝ)..t, 1 / F u ^ 2 with hA
  have hAd : ∀ t, HasDerivAt A (1 / F t ^ 2) t :=
    fun t => (hac.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hAbot : Tendsto A atBot atBot := by
    have : A = fun t => -(∫ u in t..(0:ℝ), 1 / F u ^ 2) := by
      funext t; rw [hA]; simp only; rw [intervalIntegral.integral_symm]
    rw [this]; exact tendsto_neg_atTop_atBot.comp hc2
  have hlog : ∀ t, HasDerivAt (fun t => Real.log (F t)) (F1 t / F t) t :=
    fun t => (hF t).log (hpos t).ne'
  have hΦm : Monotone Φ := monotone_of_deriv_nonneg (fun t => (hΦ t).differentiableAt)
    (fun t => by
      rw [(hΦ t).deriv]
      have := hmono t
      have : 0 ≤ κ * F t ^ 2 * F1 t ^ 2 := by positivity
      linarith)
  have hlogM : ∀ t, Real.log (F t) ≤ Real.log M := fun t => Real.log_le_log (hpos t) (hFM t)
  have he1 : ∀ t, e1 t = 2 * (F1 t / F t) + g t * F1 t / F t - Φ t / F t ^ 4 :=
    fun t => e1_eq (F t) (F1 t) (g t) (e1 t) (Φ t) (hpos t) (hdef t)
  have hEb : ∀ t, -E ≤ e t := fun t => (abs_le.mp (heb t)).1
  have hB0 : 0 ≤ B := le_trans (abs_nonneg _) (hB 0)
  have hinvF4 : ∀ t, 1 / (M ^ 2 * F t ^ 2) ≤ 1 / F t ^ 4 := by
    intro t
    have h1 := hpos t; have h2 := hFM t
    have : F t ^ 4 ≤ M ^ 2 * F t ^ 2 := by
      have : F t ^ 2 ≤ M ^ 2 := by nlinarith
      nlinarith [sq_nonneg (F t)]
    exact one_div_le_one_div_of_le (by positivity) this
  set C0 := G * B * M ^ 2 with hC0
  -- step (i): Φ ≤ C0
  have step1 : ∀ s, Φ s ≤ C0 := by
    intro s
    by_contra hcon
    push Not at hcon
    set η := Φ s / M ^ 2 - G * B with hη
    have hηpos : 0 < η := by
      rw [hη]; have : G * B * M ^ 2 < Φ s := hcon
      have hM2 : 0 < M ^ 2 := by positivity
      rw [sub_pos, lt_div_iff₀ hM2]; linarith
    have hΦs : 0 < Φ s := lt_of_le_of_lt (by positivity) hcon
    have hHd : ∀ t, HasDerivAt (fun t => e t - 2 * Real.log (F t) + η * A t)
        (e1 t - 2 * (F1 t / F t) + η * (1 / F t ^ 2)) t :=
      fun t => ((he t).sub ((hlog t).const_mul 2)).add ((hAd t).const_mul η)
    have hle := le_Ici s hHd (fun t hst => by
      have hFt := hpos t
      have hΦt : Φ s ≤ Φ t := hΦm hst
      obtain ⟨c1, _⟩ := cross_le (F t) (F1 t) (g t) G B hFt (hgb t) (hB t)
      have k1 : Φ s / F t ^ 4 ≤ Φ t / F t ^ 4 := div_le_div_of_nonneg_right hΦt (by positivity)
      have k2 : Φ s * (1 / (M ^ 2 * F t ^ 2)) ≤ Φ s * (1 / F t ^ 4) :=
        mul_le_mul_of_nonneg_left (hinvF4 t) hΦs.le
      have k3 : Φ s * (1 / (M ^ 2 * F t ^ 2)) = (Φ s / M ^ 2) * (1 / F t ^ 2) := by
        field_simp
      have k4 : Φ s * (1 / F t ^ 4) = Φ s / F t ^ 4 := by ring
      have k5 : G * B / F t ^ 2 = G * B * (1 / F t ^ 2) := by ring
      rw [he1 t, hη]
      nlinarith)
    obtain ⟨t, ht1, ht2⟩ := ((hc1.eventually_ge_atTop
      ((e s - 2 * Real.log (F s) + η * A s + 2 * Real.log M + E + 1) / η)).and
      (eventually_ge_atTop s)).exists
    have h := hle t ht2
    have := hlogM t; have := hEb t
    have hA' : (e s - 2 * Real.log (F s) + η * A s + 2 * Real.log M + E + 1) ≤ η * A t := by
      rw [div_le_iff₀ hηpos] at ht1; linarith
    linarith
  -- step (ii): Φ ≤ 0
  have step2 : ∀ s, Φ s ≤ 0 := by
    intro s
    by_contra hcon
    push Not at hcon
    set L := Φ s with hL
    set a1 := G ^ 2 / (2 * L * κ) with ha1
    set a2 := L / (2 * M ^ 2) with ha2
    have ha1n : 0 ≤ a1 := by positivity
    have ha2p : 0 < a2 := by positivity
    have hHd : ∀ t, HasDerivAt (fun t => e t - 2 * Real.log (F t) - a1 * Φ t + a2 * A t)
        (e1 t - 2 * (F1 t / F t) - a1 * Φ1 t + a2 * (1 / F t ^ 2)) t :=
      fun t => (((he t).sub ((hlog t).const_mul 2)).sub ((hΦ t).const_mul a1)).add
        ((hAd t).const_mul a2)
    have hle := le_Ici s hHd (fun t hst => by
      have hFt := hpos t
      have hΦt : L ≤ Φ t := hΦm hst
      have hy := cross_young (F t) (F1 t) (g t) G L hFt (hgb t) hcon
      have hy' := (abs_le.mp hy).2
      have k1 : L / F t ^ 4 ≤ Φ t / F t ^ 4 := div_le_div_of_nonneg_right hΦt (by positivity)
      have k2 : G ^ 2 * F t ^ 2 * F1 t ^ 2 / (2 * L) ≤ a1 * Φ1 t := by
        rw [ha1]
        have hm := hmono t
        have : G ^ 2 * F t ^ 2 * F1 t ^ 2 / (2 * L) = G ^ 2 / (2 * L * κ) * (κ * F t ^ 2 * F1 t ^ 2) := by
          field_simp
        rw [this]
        exact mul_le_mul_of_nonneg_left hm (by positivity)
      have k3 : a2 * (1 / F t ^ 2) ≤ L / (2 * F t ^ 4) := by
        rw [ha2]
        have := mul_le_mul_of_nonneg_left (hinvF4 t) (by positivity : (0:ℝ) ≤ L / 2)
        have e1' : L / (2 * M ^ 2) * (1 / F t ^ 2) = L / 2 * (1 / (M ^ 2 * F t ^ 2)) := by field_simp
        have e2' : L / (2 * F t ^ 4) = L / 2 * (1 / F t ^ 4) := by field_simp
        rw [e1', e2']; exact this
      have k4 : L / (2 * F t ^ 4) = L / F t ^ 4 / 2 := by ring
      rw [he1 t]
      linarith)
    obtain ⟨t, ht1, ht2⟩ := ((hc1.eventually_ge_atTop
      ((e s - 2 * Real.log (F s) - a1 * Φ s + a2 * A s + 2 * Real.log M + a1 * C0 + E + 1) / a2)).and
      (eventually_ge_atTop s)).exists
    have h := hle t ht2
    have := hlogM t; have := hEb t
    have hΦC := step1 t
    have hA' : (e s - 2 * Real.log (F s) - a1 * Φ s + a2 * A s + 2 * Real.log M + a1 * C0 + E + 1)
        ≤ a2 * A t := by
      rw [div_le_iff₀ ha2p] at ht1; linarith
    have : a1 * Φ t ≤ a1 * C0 := mul_le_mul_of_nonneg_left hΦC ha1n
    linarith
  -- step (iii): Φ ≥ -C0
  have step3 : ∀ s, -C0 ≤ Φ s := by
    intro s
    by_contra hcon
    push Not at hcon
    set η := -Φ s / M ^ 2 - G * B with hη
    have hηpos : 0 < η := by
      rw [hη]; have : Φ s < -(G * B * M ^ 2) := hcon
      have hM2 : 0 < M ^ 2 := by positivity
      rw [sub_pos, lt_div_iff₀ hM2]; linarith
    have hΦs : 0 < -Φ s := by have : 0 ≤ C0 := by positivity
                              linarith
    have hHd : ∀ t, HasDerivAt (fun t => e t - 2 * Real.log (F t) - η * A t)
        (e1 t - 2 * (F1 t / F t) - η * (1 / F t ^ 2)) t :=
      fun t => ((he t).sub ((hlog t).const_mul 2)).sub ((hAd t).const_mul η)
    have hle := le_Iic s hHd (fun t hts => by
      have hFt := hpos t
      have hΦt : Φ t ≤ Φ s := hΦm hts
      obtain ⟨_, c2⟩ := cross_le (F t) (F1 t) (g t) G B hFt (hgb t) (hB t)
      have k1 : -Φ s / F t ^ 4 ≤ -Φ t / F t ^ 4 :=
        div_le_div_of_nonneg_right (by linarith) (by positivity)
      have k2 : -Φ s * (1 / (M ^ 2 * F t ^ 2)) ≤ -Φ s * (1 / F t ^ 4) :=
        mul_le_mul_of_nonneg_left (hinvF4 t) hΦs.le
      have k3 : -Φ s * (1 / (M ^ 2 * F t ^ 2)) = (-Φ s / M ^ 2) * (1 / F t ^ 2) := by
        field_simp
      have k4 : -Φ s * (1 / F t ^ 4) = -Φ s / F t ^ 4 := by ring
      have k5 : G * B / F t ^ 2 = G * B * (1 / F t ^ 2) := by ring
      have k6 : -Φ t / F t ^ 4 = -(Φ t / F t ^ 4) := by ring
      rw [he1 t, hη]
      nlinarith)
    obtain ⟨t, ht1, ht2⟩ := ((hAbot.eventually_le_atBot
      (-(e s - 2 * Real.log (F s) - η * A s + 2 * Real.log M + E + 1) / η)).and
      (eventually_le_atBot s)).exists
    have h := hle t ht2
    have := hlogM t; have := hEb t
    have hA' : η * A t ≤ -(e s - 2 * Real.log (F s) - η * A s + 2 * Real.log M + E + 1) := by
      rw [le_div_iff₀ hηpos] at ht1; linarith
    linarith
  -- step (iv): Φ ≥ 0
  have step4 : ∀ s, 0 ≤ Φ s := by
    intro s
    by_contra hcon
    push Not at hcon
    set L := -Φ s with hL
    have hLp : 0 < L := by rw [hL]; linarith
    set a1 := G ^ 2 / (2 * L * κ) with ha1
    set a2 := L / (2 * M ^ 2) with ha2
    have ha1n : 0 ≤ a1 := by positivity
    have ha2p : 0 < a2 := by positivity
    have hHd : ∀ t, HasDerivAt (fun t => e t - 2 * Real.log (F t) + a1 * Φ t - a2 * A t)
        (e1 t - 2 * (F1 t / F t) + a1 * Φ1 t - a2 * (1 / F t ^ 2)) t :=
      fun t => (((he t).sub ((hlog t).const_mul 2)).add ((hΦ t).const_mul a1)).sub
        ((hAd t).const_mul a2)
    have hle := le_Iic s hHd (fun t hts => by
      have hFt := hpos t
      have hΦt : Φ t ≤ -L := by rw [hL, neg_neg]; exact hΦm hts
      have hy := cross_young (F t) (F1 t) (g t) G L hFt (hgb t) hLp
      have hy' := (abs_le.mp hy).1
      have k1 : L / F t ^ 4 ≤ -Φ t / F t ^ 4 :=
        div_le_div_of_nonneg_right (by linarith) (by positivity)
      have k2 : G ^ 2 * F t ^ 2 * F1 t ^ 2 / (2 * L) ≤ a1 * Φ1 t := by
        rw [ha1]
        have hm := hmono t
        have : G ^ 2 * F t ^ 2 * F1 t ^ 2 / (2 * L) = G ^ 2 / (2 * L * κ) * (κ * F t ^ 2 * F1 t ^ 2) := by
          field_simp
        rw [this]
        exact mul_le_mul_of_nonneg_left hm (by positivity)
      have k3 : a2 * (1 / F t ^ 2) ≤ L / (2 * F t ^ 4) := by
        rw [ha2]
        have := mul_le_mul_of_nonneg_left (hinvF4 t) (by positivity : (0:ℝ) ≤ L / 2)
        have e1' : L / (2 * M ^ 2) * (1 / F t ^ 2) = L / 2 * (1 / (M ^ 2 * F t ^ 2)) := by field_simp
        have e2' : L / (2 * F t ^ 4) = L / 2 * (1 / F t ^ 4) := by field_simp
        rw [e1', e2']; exact this
      have k4 : L / (2 * F t ^ 4) = L / F t ^ 4 / 2 := by ring
      have k6 : -Φ t / F t ^ 4 = -(Φ t / F t ^ 4) := by ring
      rw [he1 t]
      linarith)
    obtain ⟨t, ht1, ht2⟩ := ((hAbot.eventually_le_atBot
      (-(e s - 2 * Real.log (F s) + a1 * Φ s - a2 * A s + 2 * Real.log M + a1 * C0 + E + 1) / a2)).and
      (eventually_le_atBot s)).exists
    have h := hle t ht2
    have := hlogM t; have := hEb t
    have hΦC := step3 t
    have hA' : a2 * A t ≤ -(e s - 2 * Real.log (F s) + a1 * Φ s - a2 * A s + 2 * Real.log M + a1 * C0 + E + 1) := by
      rw [le_div_iff₀ ha2p] at ht1; linarith
    have : -(a1 * C0) ≤ a1 * Φ t := by nlinarith
    linarith
  -- conclusion
  have hΦ0 : Φ = fun _ => (0:ℝ) := funext fun s => le_antisymm (step2 s) (step4 s)
  intro σ
  have h1 := hΦ σ
  rw [hΦ0] at h1
  have hz : Φ1 σ = 0 := h1.unique (hasDerivAt_const σ 0)
  have hm := hmono σ
  rw [hz] at hm
  have hFs := hpos σ
  have hF2 : 0 < F σ ^ 2 := by positivity
  have h0 : F1 σ ^ 2 ≤ 0 := by
    by_contra hcon; push Not at hcon
    have := mul_pos (mul_pos hκ hF2) hcon; linarith
  exact pow_eq_zero_iff two_ne_zero |>.mp (le_antisymm h0 (sq_nonneg _))

end LorentzRigid
