import Mathlib

/-!
# Locked plane-fronted fronts (round 2, task #544, `anec-locked-front`)

Kernels of Theorem LF in `boost.md` §8 (members `g = ψ⁻² η`, `ψ = ψ(u, x⊥)`, exact scalaron locking
`e = F_μ(ψ)`). Physics enters only through the hand bridge recorded in `boost.md`; here everything is
real analysis or real algebra.
(1) Riccati blow-up: a positive `Ω` with `Ω' = V ≥ m Ω²` on a half-line `[x0, ∞)` cannot exist.
(2) One-dimensional Liouville: a positive function on `ℝ` with antitone derivative is constant.
(3)–(6) Critical-point algebra. At a transverse critical point of a locked slice, the transverse Hessian
eigenvalues `μ1, μ2` satisfy `μ1 + μ2 = -F/(2 a ψ)`, `ℓ = 3 (κ - 1/6) F / a`, and NEC forces
`μ_i (ℓ + ψ μ_i) ≥ 0` (b > 0) or `≤ 0` (b < 0). At a maximum (`F > 0`, `μ_i ≤ 0`) or a minimum
(`F < 0`, `μ_i ≥ 0`) this is impossible for `κ > 1/3` (b > 0), for `κ < 1/4` (b < 0, d = 2), and for
`κ < 1/3` (b < 0, d = 1, `μ2 = 0`).
-/

namespace LockedFront


lemma blowup (Ω V : ℝ → ℝ) (m x0 : ℝ) (hm : 0 < m) (hΩ : ∀ x, HasDerivAt Ω (V x) x)
    (hpos : ∀ x, 0 < Ω x) (hV : ∀ x, x0 ≤ x → m * Ω x ^ 2 ≤ V x) : False := by
  set g : ℝ → ℝ := fun x => -(Ω x)⁻¹ - m * x with hg
  have hgd : ∀ x, HasDerivAt g (V x / Ω x ^ 2 - m) x := by
    intro x
    have h1 := (hΩ x).inv (hpos x).ne'
    have h2 := h1.neg.sub ((hasDerivAt_id x).const_mul m)
    convert h2 using 1
    all_goals first | (funext y; simp [hg]) | ring
  have hmono : MonotoneOn g (Set.Ici x0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici x0)
    · exact fun x _ => (hgd x).continuousAt.continuousWithinAt
    · exact fun x _ => (hgd x).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Ici] at hx
      rw [(hgd x).deriv]
      have hx' : x0 ≤ x := le_of_lt hx
      have := hV x hx'
      have hp := hpos x
      rw [sub_nonneg, le_div_iff₀ (by positivity)]
      linarith
  set x1 := x0 + 1 / (m * Ω x0) with hx1
  have hle : x0 ≤ x1 := by
    have : 0 < 1 / (m * Ω x0) := by have := hpos x0; positivity
    linarith
  have := hmono (Set.mem_Ici.mpr le_rfl) (show x1 ∈ Set.Ici x0 from hle) hle
  simp only [hg] at this
  have h0 := hpos x0
  have hx1pos := hpos x1
  have e1 : m * x1 = m * x0 + (Ω x0)⁻¹ := by
    rw [hx1]; field_simp
  have : -(Ω x1)⁻¹ ≥ 0 := by linarith
  have : 0 < (Ω x1)⁻¹ := inv_pos.mpr hx1pos
  linarith

lemma liouville1 (Ω V : ℝ → ℝ) (hΩ : ∀ x, HasDerivAt Ω (V x) x) (hV : Antitone V)
    (hpos : ∀ x, 0 < Ω x) (x0 : ℝ) : V x0 = 0 := by
  have hcont : ∀ x, ContinuousAt Ω x := fun x => (hΩ x).continuousAt
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hposV
  · -- V x0 < 0 : go right
    set g : ℝ → ℝ := fun x => Ω x - V x0 * x with hg
    have hgd : ∀ x, HasDerivAt g (V x - V x0) x := by
      intro x
      have := (hΩ x).sub ((hasDerivAt_id x).const_mul (V x0))
      convert this using 1
      all_goals first | (funext y; simp [hg]) | ring
    have hanti : AntitoneOn g (Set.Ici x0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici x0)
      · exact fun x _ => (hgd x).continuousAt.continuousWithinAt
      · exact fun x _ => (hgd x).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Ici] at hx
        rw [(hgd x).deriv]
        have := hV (le_of_lt hx)
        linarith
    set x1 := x0 + (Ω x0 + 1) / (-V x0) with hx1
    have hq : 0 < (Ω x0 + 1) / (-V x0) := by have := hpos x0; apply div_pos <;> linarith
    have hle : x0 ≤ x1 := by linarith
    have := hanti (Set.mem_Ici.mpr le_rfl) (show x1 ∈ Set.Ici x0 from hle) hle
    simp only [hg] at this
    have e1 : V x0 * x1 = V x0 * x0 - (Ω x0 + 1) := by
      rw [hx1]; field_simp; ring
    have := hpos x1
    linarith
  · -- V x0 > 0 : go left
    set g : ℝ → ℝ := fun x => Ω x - V x0 * x with hg
    have hgd : ∀ x, HasDerivAt g (V x - V x0) x := by
      intro x
      have := (hΩ x).sub ((hasDerivAt_id x).const_mul (V x0))
      convert this using 1
      all_goals first | (funext y; simp [hg]) | ring
    have hmono : MonotoneOn g (Set.Iic x0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic x0)
      · exact fun x _ => (hgd x).continuousAt.continuousWithinAt
      · exact fun x _ => (hgd x).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Iic] at hx
        rw [(hgd x).deriv]
        have := hV (le_of_lt hx)
        linarith
    set x1 := x0 - (Ω x0 + 1) / V x0 with hx1
    have hq : 0 < (Ω x0 + 1) / V x0 := by have := hpos x0; apply div_pos <;> linarith
    have hle : x1 ≤ x0 := by linarith
    have := hmono (show x1 ∈ Set.Iic x0 from hle) (Set.mem_Iic.mpr le_rfl) hle
    simp only [hg] at this
    have e1 : V x0 * x1 = V x0 * x0 - (Ω x0 + 1) := by
      rw [hx1]; field_simp
    have := hpos x1
    linarith

lemma crit_core (L ψ S μ : ℝ) (hψ : 0 < ψ) (hμ : μ < 0) (h : 0 ≤ μ * (L + ψ * μ)) :
    L ≤ ψ * (-μ) := by
  have : L + ψ * μ ≤ 0 := by
    by_contra hc; push_neg at hc
    have := mul_neg_of_neg_of_pos hμ hc
    linarith
  linarith

/-- **Kernels of Theorem LF.** -/
theorem locked_front_kernel :
    -- (1) Riccati blow-up on a half-line
    (∀ (Ω V : ℝ → ℝ) (m x0 : ℝ), 0 < m → (∀ x, HasDerivAt Ω (V x) x) → (∀ x, 0 < Ω x) →
        (∀ x, x0 ≤ x → m * Ω x ^ 2 ≤ V x) → False) ∧
    -- (2) positive function on ℝ with antitone derivative is constant
    (∀ (Ω V : ℝ → ℝ), (∀ x, HasDerivAt Ω (V x) x) → Antitone V → (∀ x, 0 < Ω x) →
        ∀ x y, Ω x = Ω y) ∧
    -- (3) b > 0: no maximum with ψ > 1 and no minimum with ψ < 1 when κ > 1/3
    (∀ a ψ F κ μ1 μ2 : ℝ, 0 < a → 0 < ψ → F ≠ 0 → 1 / 3 < κ →
        ((0 < F ∧ μ1 ≤ 0 ∧ μ2 ≤ 0) ∨ (F < 0 ∧ 0 ≤ μ1 ∧ 0 ≤ μ2)) →
        μ1 + μ2 = -F / (2 * a * ψ) →
        0 ≤ μ1 * (3 * (κ - 1 / 6) * F / a + ψ * μ1) →
        0 ≤ μ2 * (3 * (κ - 1 / 6) * F / a + ψ * μ2) → False) ∧
    -- (4) b < 0, d = 2: same when κ < 1/4
    (∀ a ψ F κ μ1 μ2 : ℝ, 0 < a → 0 < ψ → F ≠ 0 → κ < 1 / 4 →
        ((0 < F ∧ μ1 ≤ 0 ∧ μ2 ≤ 0) ∨ (F < 0 ∧ 0 ≤ μ1 ∧ 0 ≤ μ2)) →
        μ1 + μ2 = -F / (2 * a * ψ) →
        μ1 * (3 * (κ - 1 / 6) * F / a + ψ * μ1) ≤ 0 →
        μ2 * (3 * (κ - 1 / 6) * F / a + ψ * μ2) ≤ 0 → False) ∧
    -- (5) b < 0, d = 1 (one transverse eigenvalue): same when κ < 1/3
    (∀ a ψ F κ μ1 : ℝ, 0 < a → 0 < ψ → F ≠ 0 → κ < 1 / 3 →
        ((0 < F ∧ μ1 ≤ 0) ∨ (F < 0 ∧ 0 ≤ μ1)) →
        μ1 = -F / (2 * a * ψ) →
        μ1 * (3 * (κ - 1 / 6) * F / a + ψ * μ1) ≤ 0 → False) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro Ω V m x0 hm hΩ hpos hV
    exact blowup Ω V m x0 hm hΩ hpos hV
  · intro Ω V hΩ hV hpos x y
    have hz : ∀ t, V t = 0 := fun t => liouville1 Ω V hΩ hV hpos t
    have hconst := is_const_of_deriv_eq_zero
      (fun t => (hΩ t).differentiableAt) (fun t => by rw [(hΩ t).deriv, hz t])
    exact hconst x y
  · intro a ψ F κ μ1 μ2 ha hψ hF hκ hcase hsum h1 h2
    have hs : ψ * (μ1 + μ2) = -F / (2 * a) := by rw [hsum]; field_simp
    set L := 3 * (κ - 1 / 6) * F / a with hL
    rcases hcase with ⟨hFp, hm1, hm2⟩ | ⟨hFn, hm1, hm2⟩
    · have hLF : F / (2 * a) < L := by
        rw [hL, div_lt_div_iff₀ (by positivity) ha]; nlinarith [mul_pos hFp ha]
      rcases lt_or_eq_of_le hm1 with hl1 | he1
      · have := crit_core L ψ 0 μ1 hψ hl1 h1
        have : ψ * μ2 ≤ 0 := by nlinarith
        have : -F / (2 * a) = -(F / (2 * a)) := by ring
        linarith
      · rcases lt_or_eq_of_le hm2 with hl2 | he2
        · have := crit_core L ψ 0 μ2 hψ hl2 h2
          rw [he1] at hs
          have : -F / (2 * a) = -(F / (2 * a)) := by ring
          linarith
        · rw [he1, he2] at hs
          have : 0 < F / (2 * a) := by positivity
          have : -F / (2 * a) = -(F / (2 * a)) := by ring
          linarith
    · -- minimum: F < 0, mu_i >= 0 ; use mu' = -mu, F' = -F
      have hLF : L < F / (2 * a) := by
        have hFa : F * a < 0 := mul_neg_of_neg_of_pos hFn ha
        rw [hL, div_lt_div_iff₀ ha (by positivity)]; nlinarith
      have core : ∀ μ, 0 < μ → 0 ≤ μ * (L + ψ * μ) → -L ≤ ψ * μ := by
        intro μ hμ h
        have : 0 ≤ L + ψ * μ := by
          by_contra hc; push_neg at hc
          have := mul_neg_of_pos_of_neg hμ hc
          linarith
        linarith
      rcases lt_or_eq_of_le hm1 with hl1 | he1
      · have := core μ1 hl1 h1
        have : 0 ≤ ψ * μ2 := by nlinarith
        have : -F / (2 * a) = -(F / (2 * a)) := by ring
        linarith
      · rcases lt_or_eq_of_le hm2 with hl2 | he2
        · have := core μ2 hl2 h2
          rw [← he1] at hs
          have : -F / (2 * a) = -(F / (2 * a)) := by ring
          linarith
        · rw [← he1, ← he2] at hs
          have : F / (2 * a) < 0 := div_neg_of_neg_of_pos hFn (by positivity)
          have : -F / (2 * a) = -(F / (2 * a)) := by ring
          linarith
  · intro a ψ F κ μ1 μ2 ha hψ hF hκ hcase hsum h1 h2
    have hs : ψ * (μ1 + μ2) = -F / (2 * a) := by rw [hsum]; field_simp
    set L := 3 * (κ - 1 / 6) * F / a with hL
    rcases hcase with ⟨hFp, hm1, hm2⟩ | ⟨hFn, hm1, hm2⟩
    · have hLF : L < F / (4 * a) := by
        rw [hL, div_lt_div_iff₀ ha (by positivity)]; nlinarith [mul_pos hFp ha]
      have core : ∀ μ, μ ≤ 0 → μ * (L + ψ * μ) ≤ 0 → ψ * (-μ) < F / (4 * a) := by
        intro μ hμ h
        rcases lt_or_eq_of_le hμ with hl | he
        · have : 0 ≤ L + ψ * μ := by
            by_contra hc; push_neg at hc
            have := mul_pos_of_neg_of_neg hl hc
            linarith
          linarith
        · rw [he]; simp; positivity
      have c1 := core μ1 hm1 h1
      have c2 := core μ2 hm2 h2
      have : F / (4 * a) + F / (4 * a) = F / (2 * a) := by field_simp; ring
      have : -F / (2 * a) = -(F / (2 * a)) := by ring
      nlinarith
    · have hLF : -F / (4 * a) < -L ∨ True := Or.inr trivial
      have hLF2 : -L < -F / (4 * a) := by
        rw [hL]
        have : -(3 * (κ - 1 / 6) * F / a) = 3 * (κ - 1 / 6) * (-F) / a := by ring
        have hFa : 0 < -F * a := mul_pos (by linarith) ha
        rw [this, div_lt_div_iff₀ ha (by positivity)]; nlinarith
      have core : ∀ μ, 0 ≤ μ → μ * (L + ψ * μ) ≤ 0 → ψ * μ < -F / (4 * a) := by
        intro μ hμ h
        rcases lt_or_eq_of_le hμ with hl | he
        · have : L + ψ * μ ≤ 0 := by
            by_contra hc; push_neg at hc
            have := mul_pos hl hc
            linarith
          linarith
        · rw [← he]; simp
          have : 0 < -F := by linarith
          positivity
      have c1 := core μ1 hm1 h1
      have c2 := core μ2 hm2 h2
      have : -F / (4 * a) + -F / (4 * a) = -F / (2 * a) := by field_simp; ring
      nlinarith
  · intro a ψ F κ μ1 ha hψ hF hκ hcase hsum h1
    have hs : ψ * μ1 = -F / (2 * a) := by rw [hsum]; field_simp
    set L := 3 * (κ - 1 / 6) * F / a with hL
    rcases hcase with ⟨hFp, hm1⟩ | ⟨hFn, hm1⟩
    · have hLF : L < F / (2 * a) := by
        rw [hL, div_lt_div_iff₀ ha (by positivity)]; nlinarith [mul_pos hFp ha]
      have hpos : 0 < F / (2 * a) := by positivity
      have hl : μ1 < 0 := by
        rcases lt_or_eq_of_le hm1 with h | h
        · exact h
        · rw [h] at hs; have : -F / (2 * a) = -(F / (2 * a)) := by ring
          linarith
      have : 0 ≤ L + ψ * μ1 := by
        by_contra hc; push_neg at hc
        have := mul_pos_of_neg_of_neg hl hc
        linarith
      have : -F / (2 * a) = -(F / (2 * a)) := by ring
      linarith
    · have hLF : -L < -F / (2 * a) := by
        rw [hL]
        have : -(3 * (κ - 1 / 6) * F / a) = 3 * (κ - 1 / 6) * (-F) / a := by ring
        have hFa : 0 < -F * a := mul_pos (by linarith) ha
        rw [this, div_lt_div_iff₀ ha (by positivity)]; nlinarith
      have hpos : 0 < -F / (2 * a) := by
        have : 0 < -F := by linarith
        positivity
      have hl : 0 < μ1 := by
        rcases lt_or_eq_of_le hm1 with h | h
        · exact h
        · rw [← h] at hs; linarith
      have : L + ψ * μ1 ≤ 0 := by
        by_contra hc; push_neg at hc
        have := mul_pos hl hc
        linarith
      linarith


end LockedFront
