import Mathlib

open Set

noncomputable section
namespace GradFlow

/-- The Minkowski metric `diag(-1, 1, 1, 1)` acting on column vectors. -/
def eta : Matrix (Fin 4) (Fin 4) ℝ := !![-1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

/-- **Gradient-flow kernel for the conformal-gradient bound** (decaying conformally flat members
`g = ψ⁻² η`, `n = N/ψ`, `dn = η((P - R/6)∇ψ)/ψ²`).

(A) Good-cone lemma: two covectors `α ≠ 0`, `β` with `β ≠ t α` for every `|t| ≥ L` admit a vector `X`
with `α X > 0` and `|β X| < L α X`.

(B) Linear-algebra bridge: if `G ≠ 0` and every real `μ` with `A G = μ G` has `|μ| ≤ Λ₁ < Λ`, then
there is `X` with `η(G, X) > 0` and `|η(A G, X)| < Λ η(G, X)` (`A = (P - R/6)/ψ²`, `G = ∇ψ`).

(C) One-dimensional drift: along a curve parametrised by `ψ` (`p' = 1`) with `|m'| ≤ Λ / p²`,
`|m(T) - m(0)| ≤ Λ (1/p(0) - 1/p(T))` (`m = n` along the curve). -/
lemma eta_eta (v : Fin 4 → ℝ) : eta.mulVec (eta.mulVec v) = v := by
  ext i; fin_cases i <;> simp [eta, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

lemma dot_self_pos {α : Fin 4 → ℝ} (h : α ≠ 0) : 0 < α ⬝ᵥ α := by
  have h0 : 0 ≤ α ⬝ᵥ α := by
    simp only [dotProduct]; exact Finset.sum_nonneg (fun i _ => mul_self_nonneg (α i))
  rcases h0.lt_or_eq with h1 | h1
  · exact h1
  · exact absurd (dotProduct_self_eq_zero.mp h1.symm) h

lemma cone (α β : Fin 4 → ℝ) (L : ℝ) (hL : 0 < L) (hα : α ≠ 0)
    (hβ : ∀ t : ℝ, β = t • α → |t| < L) :
    ∃ X : Fin 4 → ℝ, 0 < α ⬝ᵥ X ∧ |β ⬝ᵥ X| < L * (α ⬝ᵥ X) := by
  have hαα := dot_self_pos hα
  by_cases h : ∃ t : ℝ, β = t • α
  · obtain ⟨t, ht⟩ := h
    refine ⟨α, hαα, ?_⟩
    rw [ht, smul_dotProduct, smul_eq_mul, abs_mul, abs_of_pos hαα]
    exact mul_lt_mul_of_pos_right (hβ t ht) hαα
  · push_neg at h
    set c := (β ⬝ᵥ α) / (α ⬝ᵥ α) with hc
    set β' := β - c • α with hβ'
    have hβ'0 : β' ≠ 0 := by
      intro h0; apply h c; rw [hβ'] at h0; exact sub_eq_zero.mp h0
    have hpos := dot_self_pos hβ'0
    have hαβ' : α ⬝ᵥ β' = 0 := by
      rw [hβ', dotProduct_sub, dotProduct_smul, smul_eq_mul, hc, dotProduct_comm α β]
      field_simp; ring
    have hββ' : β ⬝ᵥ β' = β' ⬝ᵥ β' := by
      have : β = β' + c • α := by rw [hβ']; abel
      conv_lhs => rw [this]
      rw [add_dotProduct, smul_dotProduct, hαβ', smul_eq_mul, mul_zero, add_zero]
    set s := (β ⬝ᵥ α) / (β' ⬝ᵥ β') with hs
    refine ⟨α - s • β', ?_, ?_⟩
    · rw [dotProduct_sub, dotProduct_smul, hαβ', smul_eq_mul, mul_zero, sub_zero]; exact hαα
    · have h0 : β ⬝ᵥ (α - s • β') = 0 := by
        rw [dotProduct_sub, dotProduct_smul, hββ', smul_eq_mul, hs]
        field_simp; ring
      rw [h0, abs_zero, dotProduct_sub, dotProduct_smul, hαβ', smul_eq_mul, mul_zero, sub_zero]
      exact mul_pos hL hαα

lemma drift (p m m' : ℝ → ℝ) (Λ T : ℝ) (hT : 0 ≤ T) (hΛ : 0 ≤ Λ) (hp : ∀ t, HasDerivAt p 1 t)
    (hm : ∀ t, HasDerivAt m (m' t) t) (hpos : ∀ t ∈ Icc 0 T, 0 < p t)
    (hbd : ∀ t ∈ Icc 0 T, |m' t| ≤ Λ / p t ^ 2) :
    |m T - m 0| ≤ Λ * (1 / p 0 - 1 / p T) := by
  have hderiv : ∀ t ∈ Icc 0 T, HasDerivAt (fun y => Λ * (p y)⁻¹) (-(Λ / p t ^ 2)) t := by
    intro t ht
    have h1 := ((hp t).inv (ne_of_gt (hpos t ht))).const_mul Λ
    convert h1 using 1; field_simp
  have hcont : ∀ f : ℝ → ℝ, (∀ t ∈ Icc 0 T, ∃ f', HasDerivAt f f' t) → ContinuousOn f (Icc 0 T) := by
    intro f hf t ht
    obtain ⟨f', hf'⟩ := hf t ht
    exact hf'.continuousAt.continuousWithinAt
  have hint : ∀ t ∈ interior (Icc (0:ℝ) T), t ∈ Icc 0 T := fun t ht => interior_subset ht
  -- g = m + Λ/p is antitone, h = m - Λ/p is monotone
  have hg : AntitoneOn (fun t => m t + Λ * (p t)⁻¹) (Icc 0 T) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 T)
      (f' := fun t => m' t + -(Λ / p t ^ 2))
    · exact hcont _ (fun t ht => ⟨_, (hm t).add (hderiv t ht)⟩)
    · intro t ht; exact ((hm t).add (hderiv t (hint t ht))).hasDerivWithinAt
    · intro t ht
      have := hbd t (hint t ht)
      have := (abs_le.mp this).2
      linarith
  have hh : MonotoneOn (fun t => m t - Λ * (p t)⁻¹) (Icc 0 T) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc 0 T)
      (f' := fun t => m' t - -(Λ / p t ^ 2))
    · exact hcont _ (fun t ht => ⟨_, (hm t).sub (hderiv t ht)⟩)
    · intro t ht; exact ((hm t).sub (hderiv t (hint t ht))).hasDerivWithinAt
    · intro t ht
      have := hbd t (hint t ht)
      have := (abs_le.mp this).1
      linarith
  have h0 : (0:ℝ) ∈ Icc 0 T := ⟨le_refl 0, hT⟩
  have hTm : T ∈ Icc 0 T := ⟨hT, le_refl T⟩
  have a1 := hg h0 hTm hT
  have a2 := hh h0 hTm hT
  simp only at a1 a2
  rw [abs_le]; constructor
  · simp only [one_div]; nlinarith
  · simp only [one_div]; nlinarith

theorem gradflow :
    (∀ (α β : Fin 4 → ℝ) (L : ℝ), 0 < L → α ≠ 0 → (∀ t : ℝ, β = t • α → |t| < L) →
      ∃ X : Fin 4 → ℝ, 0 < α ⬝ᵥ X ∧ |β ⬝ᵥ X| < L * (α ⬝ᵥ X)) ∧
    (∀ (A : Matrix (Fin 4) (Fin 4) ℝ) (G : Fin 4 → ℝ) (Λ₁ Λ : ℝ), G ≠ 0 → 0 ≤ Λ₁ → Λ₁ < Λ →
      (∀ μ : ℝ, A.mulVec G = μ • G → |μ| ≤ Λ₁) →
      ∃ X : Fin 4 → ℝ, 0 < (eta.mulVec G) ⬝ᵥ X ∧
        |(eta.mulVec (A.mulVec G)) ⬝ᵥ X| < Λ * ((eta.mulVec G) ⬝ᵥ X)) ∧
    (∀ (p m m' : ℝ → ℝ) (Λ T : ℝ), 0 ≤ T → 0 ≤ Λ → (∀ t, HasDerivAt p 1 t) →
      (∀ t, HasDerivAt m (m' t) t) → (∀ t ∈ Icc 0 T, 0 < p t) →
      (∀ t ∈ Icc 0 T, |m' t| ≤ Λ / p t ^ 2) →
      |m T - m 0| ≤ Λ * (1 / p 0 - 1 / p T)) := by
  refine ⟨cone, ?_, drift⟩
  intro A G Λ₁ Λ hG hΛ₁ hlt hev
  refine cone _ _ Λ (by linarith) ?_ ?_
  · intro h0; apply hG
    have := eta_eta G; rw [h0] at this; simpa using this.symm
  · intro t ht
    have h2 : A.mulVec G = t • G := by
      have := congrArg eta.mulVec ht
      rw [eta_eta, Matrix.mulVec_smul, eta_eta] at this; exact this
    exact lt_of_le_of_lt (hev t h2) hlt

end GradFlow
