import Mathlib

open Real Set

noncomputable section
namespace CornerW

/-! ### Corner cell `alpha = 0`, `beta = -b < 0` of rung M2: real-analysis kernels.

Notation of m2gh.md sec. 19: `Q = P + g/(4b)` (Schouten tensor shifted), `q1 q2 q3` the eigenvalues of
`Q` restricted to the orthogonal complement of a unit timelike vector `t`, energy density of the classical
part `rho_t = -3/(4b) + 4b * e2`, `e2 = q1 q2 + q1 q3 + q2 q3`, and `q1 + q2 + q3 = G(t,t)/2 + 3/(4b)`
with `G` the Einstein tensor. -/

/-- Auxiliary: a twice differentiable bounded function whose second derivative has the sign of
`e + phi' * h` (with `e ≥ delta > 0`, `|h| ≤ D`) cannot have a positive derivative anywhere. -/
theorem core_pos (φ h e : ℝ → ℝ) (M D δ : ℝ) (hδ : 0 < δ) (hD : 0 < D)
    (hφ : ∀ p, DifferentiableAt ℝ φ p) (hφ' : ∀ p, DifferentiableAt ℝ (deriv φ) p)
    (hM : ∀ p, |φ p| ≤ M) (hh : ∀ p, |h p| ≤ D) (he : ∀ p, δ ≤ e p)
    (hN : ∀ p, 0 ≤ deriv (deriv φ) p * (e p + deriv φ p * h p)) :
    ∀ p, ¬ 0 < deriv φ p := by
  intro p0 hp0
  set g := deriv φ with hg
  set m0 := min (g p0) (δ / (2 * D)) with hm0
  have hm0pos : 0 < m0 := lt_min hp0 (by positivity)
  have hm0le1 : m0 ≤ g p0 := min_le_left _ _
  have hm0le2 : m0 ≤ δ / (2 * D) := min_le_right _ _
  -- where `0 < g x ≤ m0`, `g' x ≥ 0`
  have key : ∀ x, 0 < g x → g x ≤ m0 → 0 ≤ deriv g x := by
    intro x hx1 hx2
    have h1 : |g x * h x| ≤ δ / 2 := by
      rw [abs_mul]
      have : |g x| * |h x| ≤ (δ / (2 * D)) * D := by
        apply mul_le_mul _ (hh x) (abs_nonneg _) (by positivity)
        rw [abs_of_pos hx1]; linarith
      have e1 : (δ / (2 * D)) * D = δ / 2 := by field_simp
      linarith
    have h2 : 0 < e x + g x * h x := by
      have := (abs_le.mp h1).1
      linarith [he x]
    have h3 := hN x
    by_contra hneg
    push Not at hneg
    have : deriv g x * (e x + g x * h x) < 0 := mul_neg_of_neg_of_pos hneg h2
    linarith
  have gcont : Continuous g := continuous_iff_continuousAt.mpr (fun x => (hφ' x).continuousAt)
  -- `g ≥ m0/2` on `[p0, b]` for every `b > p0`
  have lower : ∀ b, p0 < b → ∀ x ∈ Icc p0 b, m0 / 2 ≤ g x := by
    intro b hb x hx
    set ε := m0 / (2 * (b - p0)) with hε
    have hbp : 0 < b - p0 := by linarith
    have hεpos : 0 < ε := by positivity
    have hεb : ε * (b - p0) = m0 / 2 := by rw [hε]; field_simp
    have main := image_le_of_deriv_right_lt_deriv_boundary' (f := fun y => - g y)
      (f' := fun y => - deriv g y) (a := p0) (b := b)
      (B := fun y => - m0 + ε * (y - p0)) (B' := fun _ => ε)
      (gcont.neg.continuousOn)
      (fun y _ => ((hφ' y).hasDerivAt.neg).hasDerivWithinAt)
      (by show -g p0 ≤ -m0 + ε * (p0 - p0); rw [sub_self, mul_zero, add_zero]; linarith)
      (by fun_prop)
      (fun y _ => by
        have : HasDerivAt (fun y => - m0 + ε * (y - p0)) ε y := by
          have h1 := ((hasDerivAt_id y).sub_const p0).const_mul ε
          have h2 := h1.const_add (-m0)
          simp only [mul_one] at h2
          exact h2
        exact this.hasDerivWithinAt)
      (fun y hy hyB => by
        have hy1 : p0 ≤ y := hy.1
        have hy2 : y < b := hy.2
        have hyB' : -g y = -m0 + ε * (y - p0) := hyB
        have hgy : g y = m0 - ε * (y - p0) := by linarith
        have hle : ε * (y - p0) < m0 / 2 := by
          have : ε * (y - p0) < ε * (b - p0) := by
            apply mul_lt_mul_of_pos_left _ hεpos; linarith
          linarith
        have hge : 0 ≤ ε * (y - p0) := by
          apply mul_nonneg hεpos.le; linarith
        have h0 : 0 ≤ deriv g y := key y (by linarith) (by linarith)
        simp; linarith)
    have hx' := main hx
    simp at hx'
    have : ε * (x - p0) ≤ ε * (b - p0) := by
      apply mul_le_mul_of_nonneg_left _ hεpos.le; linarith [hx.2]
    linarith
  -- mean value: phi grows linearly
  set b := p0 + (2 * M + 1) / (m0 / 2) + 1 with hb
  have hMnn : 0 ≤ M := le_trans (abs_nonneg _) (hM p0)
  have hbgt : p0 < b := by
    have : 0 ≤ (2 * M + 1) / (m0 / 2) := by positivity
    linarith
  have mv := (convex_Icc p0 b).mul_sub_le_image_sub_of_le_deriv (f := φ) (C := m0 / 2)
    (fun x _ => (hφ x).continuousAt.continuousWithinAt)
    (fun x _ => (hφ x).differentiableWithinAt)
    (fun x hx => by
      rw [interior_Icc] at hx
      exact lower b hbgt x ⟨hx.1.le, hx.2.le⟩)
    p0 (left_mem_Icc.mpr hbgt.le) b (right_mem_Icc.mpr hbgt.le) hbgt.le
  have h1 : (m0 / 2) * (b - p0) ≥ 2 * M + 1 := by
    have : b - p0 = (2 * M + 1) / (m0 / 2) + 1 := by rw [hb]; ring
    rw [this]
    have hm : (0:ℝ) < m0 / 2 := by positivity
    have e1 : (m0 / 2) * ((2 * M + 1) / (m0 / 2)) = 2 * M + 1 := by field_simp
    nlinarith
  have h2 := (abs_le.mp (hM b)).2
  have h3 := (abs_le.mp (hM p0)).1
  linarith

/-- **Kernels for the corner cell.** -/
theorem corner_w :
    -- (1) type dichotomy: `e2 ≥ 3/(16 b^2)` forces `|q1+q2+q3| ≥ 3/(4b)`
    (∀ b q1 q2 q3 : ℝ, 0 < b → 3 / (16 * b ^ 2) ≤ q1 * q2 + q1 * q3 + q2 * q3 →
        (3 / (4 * b) ≤ q1 + q2 + q3 ∨ q1 + q2 + q3 ≤ -(3 / (4 * b)))) ∧
    -- (2) Einstein-tensor form: `G(t,t) ≥ 0` or `G(t,t) ≤ -3/b`
    (∀ b G q1 q2 q3 : ℝ, 0 < b → 3 / (16 * b ^ 2) ≤ q1 * q2 + q1 * q3 + q2 * q3 →
        q1 + q2 + q3 = G / 2 + 3 / (4 * b) → (0 ≤ G ∨ G ≤ -(3 / b))) ∧
    -- (3) boost limit: a bound in all boosted frames gives the sign of the null component
    (∀ a c d : ℝ, (∀ θ : ℝ, 0 ≤ a * exp (2 * θ) + c * exp (-(2 * θ)) + d) → 0 ≤ a) ∧
    (∀ a c d : ℝ, (∀ θ : ℝ, a * exp (2 * θ) + c * exp (-(2 * θ)) + d ≤ 0) → a ≤ 0) ∧
    -- (4) a positive concave function on the whole line is constant
    (∀ u : ℝ → ℝ, ConcaveOn ℝ Set.univ u → (∀ s, 0 < u s) → ∀ s t, u s = u t) ∧
    -- (5) one-dimensional lemma (plane symmetry / weak transverse curvature)
    (∀ (φ h e : ℝ → ℝ) (M D δ : ℝ), 0 < δ → 0 < D →
        (∀ p, DifferentiableAt ℝ φ p) → (∀ p, DifferentiableAt ℝ (deriv φ) p) →
        (∀ p, |φ p| ≤ M) → (∀ p, |h p| ≤ D) → (∀ p, δ ≤ e p) →
        (∀ p, 0 ≤ deriv (deriv φ) p * (e p + deriv φ p * h p)) →
        ∀ p, deriv φ p = 0) ∧
    -- (6) Yamabe substitution `u = z^2`, `z = 1/zeta` (jets: `L` = Laplacian, `G` = |grad|^2 of `zeta`)
    (∀ z L G : ℝ, z ^ 2 * (-2 * z ^ 3 * L + 6 * z ^ 4 * G) - 3 / 2 * (4 * z ^ 6 * G) = -2 * z ^ 5 * L) ∧
    -- (7) Keller-Osserman barrier in dimension 3: `f = (R^2 - r^2)^(-1/2)` has `f'' + (2/r) f' = 3 R^2 f^5`
    (∀ R r f : ℝ, f ^ 2 * (R ^ 2 - r ^ 2) = 1 →
        (f ^ 3 + 3 * r ^ 2 * f ^ 5) + 2 * f ^ 3 = 3 * R ^ 2 * f ^ 5) := by
  have c1 : ∀ b q1 q2 q3 : ℝ, 0 < b → 3 / (16 * b ^ 2) ≤ q1 * q2 + q1 * q3 + q2 * q3 →
        (3 / (4 * b) ≤ q1 + q2 + q3 ∨ q1 + q2 + q3 ≤ -(3 / (4 * b))) := by
    intro b q1 q2 q3 hb h
    have h3 : 3 * (q1 * q2 + q1 * q3 + q2 * q3) ≤ (q1 + q2 + q3) ^ 2 := by
      nlinarith [sq_nonneg (q1 - q2), sq_nonneg (q1 - q3), sq_nonneg (q2 - q3)]
    have e1 : 3 * (3 / (16 * b ^ 2)) = (3 / (4 * b)) ^ 2 := by field_simp; ring
    have hpos : 0 < 3 / (4 * b) := by positivity
    by_contra hcon
    push Not at hcon
    have : (q1 + q2 + q3) ^ 2 < (3 / (4 * b)) ^ 2 := by
      apply sq_lt_sq' <;> linarith [hcon.1, hcon.2]
    nlinarith
  have c3 : ∀ a c d : ℝ, (∀ θ : ℝ, 0 ≤ a * exp (2 * θ) + c * exp (-(2 * θ)) + d) → 0 ≤ a := by
    intro a c d h
    by_contra ha
    push Not at ha
    set θ := (|c| + |d| + 1) / (2 * (-a)) with hθ
    have hθ0 : 0 ≤ θ := by
      apply div_nonneg <;> [positivity; linarith]
    have h1 : 1 + 2 * θ ≤ exp (2 * θ) := by linarith [add_one_le_exp (2 * θ)]
    have h2 : exp (-(2 * θ)) ≤ 1 := by
      apply exp_le_one_iff.mpr; linarith
    have h3 : a * exp (2 * θ) ≤ a * (1 + 2 * θ) := by
      apply mul_le_mul_of_nonpos_left h1 ha.le
    have h4 : a * (2 * θ) = -(|c| + |d| + 1) := by
      rw [hθ]; field_simp [ha.ne]
    have h5 : c * exp (-(2 * θ)) ≤ |c| := by
      calc c * exp (-(2 * θ)) ≤ |c| * exp (-(2 * θ)) :=
            mul_le_mul_of_nonneg_right (le_abs_self c) (exp_pos _).le
        _ ≤ |c| * 1 := mul_le_mul_of_nonneg_left h2 (abs_nonneg c)
        _ = |c| := mul_one _
    have h6 := h θ
    have h7 : d ≤ |d| := le_abs_self d
    nlinarith
  refine ⟨c1, ?_, c3, ?_, ?_, ?_, ?_, ?_⟩
  · intro b G q1 q2 q3 hb h hG
    rcases c1 b q1 q2 q3 hb h with h1 | h1
    · left; rw [hG] at h1; linarith
    · right
      rw [hG] at h1
      have e2 : 3 / b = 2 * (3 / (4 * b)) + 2 * (3 / (4 * b)) := by field_simp; ring
      linarith
  · intro a c d h
    have := c3 (-a) (-c) (-d) (fun θ => by have := h θ; linarith)
    linarith
  · intro u hu hpos s t
    have aux : ∀ s t : ℝ, ¬ u s < u t := by
      intro s t hlt
      set dd := u t - u s with hdd
      have hd : 0 < dd := by linarith
      have hut : 0 < u t := hpos t
      set lam := dd / (u t + dd) with hlam
      have hden : 0 < u t + dd := by linarith
      have hl0 : 0 < lam := by positivity
      have hl1 : lam < 1 := by
        rw [hlam, div_lt_one hden]; linarith
      set x := t - (t - s) / lam with hx
      have hcomb : lam • x + (1 - lam) • t = s := by
        simp only [smul_eq_mul, hx]; field_simp; ring
      have hc := hu.2 (mem_univ x) (mem_univ t) hl0.le (sub_nonneg.mpr hl1.le) (by ring : lam + (1 - lam) = 1)
      rw [hcomb] at hc
      simp only [smul_eq_mul] at hc
      have hux : 0 < u x := hpos x
      have e1 : lam * (u t + dd) = dd := by rw [hlam]; field_simp
      nlinarith
    exact le_antisymm (not_lt.mp (aux t s)) (not_lt.mp (aux s t))
  · intro φ h e M D δ hδ hD hφ hφ' hM hh he hN p
    have hpos := core_pos φ h e M D δ hδ hD hφ hφ' hM hh he hN
    -- reflected data
    have dφ : deriv (fun x => φ (-x)) = fun x => - deriv φ (-x) := by
      funext x; exact deriv_comp_neg φ x
    have ddφ : deriv (deriv (fun x => φ (-x))) = fun x => deriv (deriv φ) (-x) := by
      rw [dφ]; funext x
      have : deriv (fun x => - deriv φ (-x)) x = - deriv (fun x => deriv φ (-x)) x := by
        simp
      rw [this, deriv_comp_neg (deriv φ) x]; ring
    have hneg := core_pos (fun x => φ (-x)) (fun x => - h (-x)) (fun x => e (-x)) M D δ hδ hD
      (fun q => by
        have := (hφ (-q)).hasDerivAt.comp q (hasDerivAt_neg q)
        exact this.differentiableAt)
      (fun q => by
        rw [dφ]
        have := ((hφ' (-q)).hasDerivAt.comp q (hasDerivAt_neg q)).neg
        exact this.differentiableAt)
      (fun q => hM (-q)) (fun q => by rw [abs_neg]; exact hh (-q)) (fun q => he (-q))
      (fun q => by
        rw [ddφ, dφ]
        have := hN (-q)
        simp only
        have e1 : -deriv φ (-q) * -h (-q) = deriv φ (-q) * h (-q) := by ring
        rw [e1]; exact this)
    have h1 := hpos p
    have h2 := hneg (-p)
    rw [dφ] at h2
    simp only [neg_neg] at h2
    push Not at h1 h2
    linarith
  · intro z L G; ring
  · intro R r f hf
    linear_combination (-3 * f ^ 3) * hf

end CornerW
