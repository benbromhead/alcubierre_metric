import Lemmas.Base
open scoped ContDiff
open Axial

theorem Axial.profile_facts {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) :
    ContDiff ℝ ∞ (Function.uncurry (bs B)) ∧
    (∀ t s, 0 ≤ s → bs B t s ≤ 0) ∧
    (∀ t, (∀ s, 0 ≤ s → B (t,s) = 0) → ∀ s, 0 ≤ s → bs B t s = 0) ∧
    (∀ t s, 0 ≤ s → bs B t s < 0 → B (t,s+1) < B (t,s)) ∧
    (Nonuniform B → ∃ t s, 0 < s ∧ bs B t s < 0) := by
  have hd (t s : ℝ) : HasDerivAt (fun r => B (t,r)) (fderiv ℝ B (t,s) (0,1)) s :=
    (h.smooth.differentiable (by simp) (t,s)).hasFDerivAt.comp_hasDerivAt s
      ((hasDerivAt_const s t).prodMk (hasDerivAt_id' s))
  have hwithin (t s : ℝ) {S : Set ℝ} (hs : UniqueDiffWithinAt ℝ S s) :
      derivWithin (fun r => B (t,r)) S s = bs B t s :=
    ((hd t s).hasDerivWithinAt.derivWithin hs).trans (hd t s).deriv.symm
  have hsign (t s : ℝ) (hs : 0 ≤ s) : bs B t s ≤ 0 := by
    rw [← hwithin t s (uniqueDiffOn_Ici 0 s hs)]
    exact (h.anti t).derivWithin_nonpos
  have hdrop (t s : ℝ) (hs : 0 ≤ s) (hn : bs B t s < 0) : B (t,s+1) < B (t,s) := by
    by_contra! he
    have hu : s < s+1 := by linarith
    have hm : MonotoneOn (fun r => B (t,r)) (Set.Icc s (s+1)) := by
      intro a ha b hb _
      exact ((h.anti t) hs (hs.trans ha.1) ha.1).trans
        (he.trans ((h.anti t) (hs.trans hb.1) (hs.trans hu.le) hb.2))
    rw [← hwithin t s (uniqueDiffOn_Icc hu s ⟨le_rfl, hu.le⟩)] at hn
    exact hn.not_ge hm.derivWithin_nonneg
  refine ⟨?_, hsign, ?_, hdrop, ?_⟩
  · have he : Function.uncurry (bs B) = fun p => fderiv ℝ B p (0,1) :=
      funext fun p => (hd p.1 p.2).deriv
    rw [he]
    exact (h.smooth.fderiv_right (by simp)).clm_apply contDiff_const
  · intro t hz s hs
    exact (hsign t s hs).eq_or_lt.resolve_right fun hn =>
      (hdrop t s hs hn).ne ((hz _ (by linarith)).trans (hz _ hs).symm)
  · rintro ⟨t,s,hs,hne⟩
    have hp : 0 < s := hs.lt_of_ne fun e => hne (by rw [e])
    have hf : Differentiable ℝ (fun r => B (t,r)) := fun r => (hd t r).differentiableAt
    obtain ⟨r,hr,he⟩ := exists_deriv_eq_slope _ hp hf.continuous.continuousOn hf.differentiableOn
    refine ⟨t,r,hr.1,?_⟩
    unfold bs
    rw [he]
    have hlt : B (t,s) < B (t,0) := lt_of_le_of_ne ((h.anti t) (by simp) hs hs) hne
    exact div_neg_of_neg_of_pos (sub_neg.mpr hlt) (sub_pos.mpr hp)
