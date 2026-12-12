import Lemmas.ProfileFacts
import Lemmas.RayFacts
open scoped ContDiff
open Axial MeasureTheory

theorem Axial.null_integral {B : Profile} {X x w T : ℝ → ℝ} (h : Pulse B X) (hx : Ray B X x)
    (hw : ContDiff ℝ ∞ w) (hp : ∀ t, 0 < w t) (hb : Function.Bijective T)
    (hc : ∀ l, HasDerivAt T (w (T l)) l)
    (he : ∀ l, nullRicci B X x w T l = 4 * (w (T l))^2 * bs B (T l) ((x (T l)-X (T l))^2)) :
    (∀ l, nullRicci B X x w T l ≤ 0) ∧ Integrable (nullRicci B X x w T) ∧
    (∫ l, nullRicci B X x w T l) = 4 * ∫ t, w t * bs B t ((x t-X t)^2) := by
  obtain ⟨hs,hn,hz,_⟩ := profile_facts h
  constructor
  · intro l
    rw [he]
    exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (hn _ _ (sq_nonneg _))
  let g := fun t => w t * bs B t ((x t-X t)^2)
  have cx : Continuous x := continuous_iff_continuousAt.mpr fun t => (hx t).continuousAt
  have cg : Continuous g := hw.continuous.mul (hs.continuous.comp
    (continuous_id.prodMk ((cx.sub h.center.continuous).pow 2)))
  have ig : Integrable g := by
    obtain ⟨R,_,cut⟩ := h.finite
    apply cg.integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a := -R) (b := R))
    intro t ht
    apply abs_le.mp
    by_contra! hR
    exact ht (mul_eq_zero_of_right _ (hz t (cut t hR.le) _ (sq_nonneg _)))
  have hm : StrictMono T := strictMono_of_deriv_pos fun l => by rw [(hc l).deriv]; exact hp _
  have hd : ∀ l ∈ Set.univ, HasDerivWithinAt T ((w ∘ T) l) Set.univ l :=
    fun l _ => (hc l).hasDerivWithinAt
  have hi := integrableOn_image_iff_integrableOn_deriv_smul_of_monotoneOn
    MeasurableSet.univ hd (hm.monotone.monotoneOn _) g
  have hi' := integral_image_eq_integral_deriv_smul_of_monotoneOn
    MeasurableSet.univ hd (hm.monotone.monotoneOn _) g
  rw [Set.image_univ, hb.surjective.range_eq, integrableOn_univ, integrableOn_univ] at hi
  rw [Set.image_univ, hb.surjective.range_eq, setIntegral_univ, setIntegral_univ] at hi'
  have eq : nullRicci B X x w T = fun l => 4 * ((w ∘ T) l • g (T l)) := by
    funext l
    rw [he]
    simp only [g, Function.comp_apply, smul_eq_mul]
    ring
  rw [eq, integral_const_mul, ← hi']
  exact ⟨(hi.mp ig).const_mul 4, rfl⟩
