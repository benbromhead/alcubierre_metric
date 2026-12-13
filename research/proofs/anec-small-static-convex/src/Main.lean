import Mathlib

/-!
# Static members with alpha = 0: NEC + A_small force convexity; convexity + null completeness force rigidity (task #637)

Physics reading (hand bridge in local://swarm/r2/pulse.md sec. 6, not certified here):
static g = psi(X)^-2 eta, a = alpha = 0 (so e = 0), S = D^2 psi (spatial Hessian, symmetric 3x3) at a point,
q = b psi, g = 4 b mu', mu' = -R/6 - N. For k = d_t + v (v spatial; homogeneous of degree 2 in v):
psi E_kk = (2 + g) v.Sv + 4 b psi |Sv|^2 (Theorem N, static form). Literal A_small: every real eigenvalue lam_i of S satisfies
|b psi lam_i| <= c (from |b(2 psi lam_i + lam_t)| <= c and |b lam_t| <= c, halved), and |g| <= 28c/3.

Clause EIG: then NEC in every null direction forces S to be positive semidefinite: psi is convex.
Clause LINE: along a null line t -> (t, x0 + t n), f(t) = psi, f'' >= 0, and the affine parameter lam (lam' = f^-2)
unbounded in both directions (A_complete) force f' == 0.
-/

namespace StaticConvex

def ClauseEIG : Prop :=
  ∀ (S : Matrix (Fin 3) (Fin 3) ℝ) (g q c : ℝ), S.transpose = S → c < 3 / 20 → |g| ≤ 28 * c / 3 →
    (∀ (lam : ℝ) (v : Fin 3 → ℝ), v ≠ 0 → S.mulVec v = lam • v → |q * lam| ≤ c) →
    (∀ v : Fin 3 → ℝ, 0 ≤ (2 + g) * (v ⬝ᵥ S.mulVec v) + 4 * q * (S.mulVec v ⬝ᵥ S.mulVec v)) →
    ∀ v : Fin 3 → ℝ, 0 ≤ v ⬝ᵥ S.mulVec v

def ClauseLINE : Prop :=
  ∀ (f f1 f2 lam : ℝ → ℝ),
    (∀ t, HasDerivAt f (f1 t) t) → (∀ t, HasDerivAt f1 (f2 t) t) → (∀ t, 0 ≤ f2 t) →
    (∀ t, 0 < f t) → (∀ t, HasDerivAt lam ((f t)⁻¹ ^ 2) t) →
    (∀ T : ℝ, ∃ t, T ≤ lam t) → (∀ T : ℝ, ∃ t, lam t ≤ T) →
    ∀ t, f1 t = 0

theorem clauseEIG : ClauseEIG := by
  intro S g q c hT hc hg hA hNEC
  have hH : S.IsHermitian := by
    unfold Matrix.IsHermitian
    rw [Matrix.conjTranspose_eq_transpose_of_trivial, hT]
  have hc0 : 0 ≤ c := by have := abs_nonneg g; linarith
  have hev : ∀ i, 0 ≤ hH.eigenvalues i := by
    intro i
    set u := (hH.eigenvectorBasis i).ofLp with hu
    set lam := hH.eigenvalues i with hlam
    have hSu : S.mulVec u = lam • u := hH.mulVec_eigenvectorBasis i
    have huu : u ⬝ᵥ u = 1 := by
      have h1 : ‖hH.eigenvectorBasis i‖ = 1 := (hH.eigenvectorBasis).orthonormal.1 i
      have h2 : ‖hH.eigenvectorBasis i‖ ^ 2 = ∑ j, (u j) ^ 2 := by
        rw [EuclideanSpace.norm_sq_eq]
        simp [hu]
      rw [h1] at h2
      simp only [dotProduct]
      rw [show (∑ j, u j * u j) = ∑ j, (u j) ^ 2 by simp [sq]]
      linarith
    have hne : u ≠ 0 := by
      intro h0; rw [h0] at huu; simp at huu
    have hql := abs_le.mp (hA lam u hne hSu)
    have hg' := abs_le.mp hg
    have key := hNEC u
    rw [hSu] at key
    simp only [dotProduct_smul, smul_dotProduct, smul_eq_mul, huu] at key
    have hfac : 0 < 2 + g + 4 * (q * lam) := by linarith
    by_contra hneg
    push_neg at hneg
    have : lam * (2 + g + 4 * (q * lam)) < 0 := mul_neg_of_neg_of_pos hneg hfac
    nlinarith
  have hpsd : S.PosSemidef := (Matrix.IsHermitian.posSemidef_iff_eigenvalues_nonneg hH).mpr hev
  intro v
  have := hpsd.dotProduct_mulVec_nonneg v
  simpa using this

theorem pos_case (f f1 lam : ℝ → ℝ) (hf : ∀ t, HasDerivAt f (f1 t) t) (hmono : Monotone f1)
    (hpos : ∀ t, 0 < f t) (hlam : ∀ t, HasDerivAt lam ((f t)⁻¹ ^ 2) t)
    (hup : ∀ T : ℝ, ∃ t, T ≤ lam t) (t0 : ℝ) (hs : 0 < f1 t0) : False := by
  set s := f1 t0
  set A := f t0
  have hA : 0 < A := hpos t0
  -- lower linear bound
  have hlin : ∀ t, t0 ≤ t → A + s * (t - t0) ≤ f t := by
    intro t ht
    rcases eq_or_lt_of_le ht with h | h
    · subst h; simp [A]
    · obtain ⟨ξ, hξ, hξeq⟩ := exists_hasDerivAt_eq_slope f f1 h
        (fun x _ => (hf x).continuousAt.continuousWithinAt) (fun x _ => hf x)
      have h1 : s ≤ f1 ξ := hmono hξ.1.le
      rw [hξeq] at h1
      have hpos' : 0 < t - t0 := by linarith
      rw [le_div_iff₀ hpos'] at h1
      linarith
  set L : ℝ → ℝ := fun t => A + s * (t - t0) with hL
  have hLpos : ∀ t, t0 ≤ t → 0 < L t := by
    intro t ht; simp only [hL]; nlinarith
  set G : ℝ → ℝ := fun t => lam t + (s * L t)⁻¹ with hG
  have hGd : ∀ t, t0 ≤ t → HasDerivAt G ((f t)⁻¹ ^ 2 + -(s * s) / (s * L t) ^ 2) t := by
    intro t ht
    have hLd : HasDerivAt (fun t => s * L t) (s * s) t := by
      have : HasDerivAt (fun t => s * (A + s * (t - t0))) (s * (s * 1)) t := by
        apply HasDerivAt.const_mul
        apply HasDerivAt.const_add
        apply HasDerivAt.const_mul
        simpa using (hasDerivAt_id t).sub_const t0
      simpa [hL] using this
    have hne : s * L t ≠ 0 := by have := hLpos t ht; positivity
    exact (hlam t).add (hLd.inv hne)
  have hGdec : ∀ t, t0 ≤ t → G t ≤ G t0 := by
    intro t ht
    rcases eq_or_lt_of_le ht with h | h
    · subst h; exact le_rfl
    · obtain ⟨ξ, hξ, hξeq⟩ := exists_hasDerivAt_eq_slope G
        (fun t => (f t)⁻¹ ^ 2 + -(s * s) / (s * L t) ^ 2) h
        (fun x hx => (hGd x hx.1).continuousAt.continuousWithinAt)
        (fun x hx => hGd x hx.1.le)
      have hξ0 : t0 ≤ ξ := hξ.1.le
      have hLξ := hLpos ξ hξ0
      have hfξ : L ξ ≤ f ξ := hlin ξ hξ0
      have hfp := hpos ξ
      have hder : (f ξ)⁻¹ ^ 2 + -(s * s) / (s * L ξ) ^ 2 ≤ 0 := by
        have e1 : (s * s) / (s * L ξ) ^ 2 = (L ξ)⁻¹ ^ 2 := by
          field_simp
        rw [neg_div, e1]
        have : (f ξ)⁻¹ ≤ (L ξ)⁻¹ := inv_anti₀ hLξ hfξ
        have h0 : 0 ≤ (f ξ)⁻¹ := by positivity
        nlinarith
      rw [hξeq] at hder
      have hpos' : 0 < t - t0 := by linarith
      have := div_nonpos_iff.mp hder
      rcases this with ⟨_, h2⟩ | ⟨h1, _⟩
      · linarith
      · linarith
  have hlammono : Monotone lam := by
    apply monotone_of_deriv_nonneg (fun t => (hlam t).differentiableAt)
    intro t; rw [(hlam t).deriv]; positivity
  have hG0 : G t0 = lam t0 + (s * A)⁻¹ := by simp [hG, hL]
  obtain ⟨t, ht⟩ := hup (G t0 + 1)
  have hsA : 0 < (s * A)⁻¹ := by positivity
  rcases le_or_gt t0 t with h | h
  · have h1 := hGdec t h
    have h2 : 0 < (s * L t)⁻¹ := by have := hLpos t h; positivity
    have : lam t < G t := by simp only [hG]; linarith
    linarith
  · have := hlammono h.le
    linarith

theorem clauseLINE : ClauseLINE := by
  intro f f1 f2 lam hf hf1 hf2 hpos hlam hup hdown t0
  have hmono : Monotone f1 := by
    apply monotone_of_deriv_nonneg (fun t => (hf1 t).differentiableAt)
    intro t; rw [(hf1 t).deriv]; exact hf2 t
  rcases lt_trichotomy (f1 t0) 0 with hneg | hz | hpos'
  · exfalso
    -- reflect
    have hF : ∀ t, HasDerivAt (fun t => f (-t)) (-f1 (-t)) t := by
      intro t
      have h2 : HasDerivAt (fun t => f (-t)) (f1 (-t) * -1) t := (hf (-t)).comp t (hasDerivAt_neg t)
      exact h2.congr_deriv (by ring)
    have hFm : Monotone (fun t => -f1 (-t)) := by
      intro x y hxy; have := hmono (neg_le_neg hxy); linarith
    have hLam : ∀ t, HasDerivAt (fun t => -lam (-t)) ((f (-t))⁻¹ ^ 2) t := by
      intro t
      have h2 : HasDerivAt (fun t => -lam (-t)) (-((f (-t))⁻¹ ^ 2 * -1)) t :=
        ((hlam (-t)).comp t (hasDerivAt_neg t)).neg
      exact h2.congr_deriv (by ring)
    have hupR : ∀ T : ℝ, ∃ t, T ≤ -lam (-t) := by
      intro T
      obtain ⟨t', ht'⟩ := hdown (-T)
      exact ⟨-t', by simp; linarith⟩
    exact pos_case (fun t => f (-t)) (fun t => -f1 (-t)) (fun t => -lam (-t)) hF hFm
      (fun t => hpos (-t)) hLam hupR (-t0) (by simp; linarith)
  · exact hz
  · exact (pos_case f f1 lam hf hmono hpos hlam hup t0 hpos').elim

theorem static_convex : ClauseEIG ∧ ClauseLINE := ⟨clauseEIG, clauseLINE⟩

end StaticConvex
