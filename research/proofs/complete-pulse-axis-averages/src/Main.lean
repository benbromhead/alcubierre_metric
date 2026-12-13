import Mathlib

noncomputable section
namespace Axis30

private lemma explosion (f : ℝ → ℝ) (a : ℝ) (hf : Differentiable ℝ f)
    (hp : ∀ x, a ≤ x → 0 < f x) (hg : ∀ x, a ≤ x → f x ^ 2 ≤ 8 * deriv f x) : False := by
  let g := fun x => (f x)⁻¹ + x / 8
  have dg : ∀ x, a ≤ x → HasDerivAt g (-deriv f x / f x ^ 2 + 1 / 8) x := by
    intro x hx
    exact ((hf x).hasDerivAt.inv (hp x hx).ne').add ((hasDerivAt_id' x).div_const 8)
  have anti : AntitoneOn g (Set.Ici a) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici a)
    · exact fun x hx => (dg x hx).continuousAt.continuousWithinAt
    · exact fun x hx => (dg x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      have h : a ≤ x := interior_subset hx
      rw [(dg x h).deriv, ← le_neg_iff_add_nonpos_right, div_le_iff₀ (pow_pos (hp x h) 2)]
      linarith [hg x h]
  obtain ⟨b, hb⟩ := exists_gt (max a (8 * g a))
  obtain ⟨hab, hba⟩ := max_lt_iff.mp hb
  have h := anti (Set.mem_Ici.mpr (le_refl a)) (Set.mem_Ici.mpr hab.le) hab.le
  change (f b)⁻¹ + b / 8 ≤ g a at h
  linarith [inv_pos.mpr (hp b hab.le)]

theorem obstruction (R h : ℝ → ℝ) (hc : Continuous R) (hd : Differentiable ℝ h)
    (bound : ∀ x, R x ≤ 2 * deriv h x - 2 * h x ^ 2)
    (hit : ∃ x, R x < 2 * deriv h x - 2 * h x ^ 2) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ L : ℝ, ∃ t : ℝ, L < t ∧ (∫ x in -t..t, R x) ≤ -δ := by
  let F := fun t => h t - (∫ x in (0:ℝ)..t, R x) / 2
  let M := fun t => F t - F (-t)
  have df : ∀ t, HasDerivAt F (deriv h t - R t / 2) t := by
    intro t
    exact (hd t).hasDerivAt.sub ((intervalIntegral.integral_hasDerivAt_right
      (hc.intervalIntegrable 0 t) (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt).div_const 2)
  have dm : ∀ t, HasDerivAt M (deriv h t - R t / 2 + (deriv h (-t) - R (-t) / 2)) t := by
    intro t
    convert (df t).sub ((df (-t)).comp t (hasDerivAt_id' t).neg) using 1
    · rfl
    · ring
  have sq : ∀ t, (h t - h (-t)) ^ 2 ≤ 2 * deriv M t := by
    intro t
    rw [(dm t).deriv]
    linarith [bound t, bound (-t), sq_nonneg (h t + h (-t))]
  have dif : Differentiable ℝ M := fun t => (dm t).differentiableAt
  have mono : Monotone M := monotone_of_deriv_nonneg dif fun t => by
    linarith [sq t, sq_nonneg (h t - h (-t))]
  have positive : ∃ t, 0 < M t := by
    by_contra! bad
    have zero : M = fun _ => 0 := by
      funext t
      have h₁ := bad t
      have h₂ := bad (-t)
      simp only [M, neg_neg] at h₁ h₂ ⊢
      linarith
    obtain ⟨t, ht⟩ := hit
    have eq := (dm t).deriv
    rw [zero, deriv_const] at eq
    linarith [bound (-t), sq_nonneg (h t), sq_nonneg (h (-t))]
  obtain ⟨t₀, hp⟩ := positive
  refine ⟨M t₀, hp, ?_⟩
  intro L
  by_contra! bad
  apply explosion M (max t₀ (L + 1)) dif
  · intro t ht
    exact hp.trans_le (mono (le_of_max_le_left ht))
  · intro t ht
    obtain ⟨h₀, hl⟩ := max_le_iff.mp ht
    have neg := bad t (by linarith)
    have mt := mono h₀
    have eq : M t = h t - h (-t) - (∫ x in -t..t, R x) / 2 := by
      rw [← intervalIntegral.integral_interval_sub_left (hc.intervalIntegrable 0 t)
        (hc.intervalIntegrable 0 (-t))]
      unfold M F
      ring
    have lower : M t ≤ 2 * (h t - h (-t)) := by linarith
    have up := pow_le_pow_left₀ (by linarith : 0 ≤ M t) lower 2
    linarith [sq t]

end Axis30
