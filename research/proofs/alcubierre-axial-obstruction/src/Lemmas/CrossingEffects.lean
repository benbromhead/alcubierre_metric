import Lemmas.RayThrough
import Lemmas.RayFacts
import Lemmas.ProfileFacts
open Axial MeasureTheory

theorem Axial.crossing_effects {B : Profile} {X : ℝ → ℝ} (h : Pulse B X)
    (complete : ∀ y, Ray B X y → ∃ u V, CompleteLine B X y u V)
    (x w T : ℝ → ℝ) (line : CompleteLine B X x w T) (cross : Crosses B X x) :
    StrictEffect B X x w T ∧ RelativeGain B X x := by
  obtain ⟨t₀,ht₀⟩ := cross
  obtain ⟨R,hR,cut,gain⟩ := line.gain
  obtain ⟨hs,_,_,drop,_⟩ := profile_facts h
  have cd := line.smooth.1.continuous.sub h.center.continuous
  have cn : Continuous (nullRicci B X x w T) := by
    rw [funext line.contraction]
    have ct := line.smooth.2.2.continuous
    exact (continuous_const.mul ((line.smooth.2.1.continuous.comp ct).pow 2)).mul
      (hs.continuous.comp (ct.prodMk ((cd.comp ct).pow 2)))
  have neg : (∫ l, nullRicci B X x w T l) < 0 := by
    obtain ⟨l,hl⟩ := line.covers.surjective t₀
    have hl' : nullRicci B X x w T l < 0 := by
      rw [line.contraction,hl]
      exact mul_neg_of_pos_of_neg (mul_pos (by norm_num) (pow_pos (line.positive _) _)) ht₀
    rw [← neg_pos, ← integral_neg]
    exact integral_pos_of_integrable_nonneg_nonzero (x := l) cn.neg line.integrable.neg
      (fun q => neg_nonneg.mpr (line.nonpositive q)) (neg_ne_zero.mpr hl'.ne)
  let β := fun t => B (t,(x t-X t)^2+1)
  have cb : Continuous β := h.smooth.continuous.comp
    (continuous_id.prodMk ((cd.pow 2).add continuous_const))
  have ib : Integrable β := by
    apply cb.integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a := -R) (b := R))
    intro t ht
    apply abs_le.mp
    by_contra! hR'
    exact ht (cut t hR'.le _ (by positivity))
  have cx : Continuous (drift B X x) :=
    h.smooth.continuous.comp (continuous_id.prodMk (cd.pow 2))
  have gap : 0 < (∫ t, drift B X x t) - ∫ t, β t := by
    rw [← integral_sub line.finiteGain ib]
    apply integral_pos_of_integrable_nonneg_nonzero (x := t₀) (cx.sub cb) (line.finiteGain.sub ib)
    · intro t
      exact sub_nonneg.mpr ((h.anti t) (Set.mem_Ici.mpr (sq_nonneg _))
        (show 0 ≤ (x t-X t)^2+1 by positivity) (le_add_of_nonneg_right zero_le_one))
    · exact (sub_pos.mpr (drop _ _ (sq_nonneg _) ht₀)).ne'
  have pos : 0 < ∫ t, drift B X x t :=
    lt_of_le_of_lt (integral_nonneg (show 0 ≤ β from fun t => h.nonneg t _ (by positivity)))
      (sub_pos.mp gap)
  constructor
  · refine ⟨neg,pos,R,hR,cut,?_⟩
    intro a b ha hb
    exact sub_pos.mp ((gain a b ha hb).symm ▸ pos)
  refine ⟨R,_,hR,gap,cut,?_⟩
  intro C hC
  obtain ⟨m,_,hm⟩ := (isCompact_Icc (a := -R) (b := R)).exists_isMinOn
    (Set.nonempty_Icc.mpr (by linarith)) (h.center.continuous.sub cd.abs).continuousOn
  obtain ⟨y,hyR,hy⟩ := ray_through h R (X m - |x m-X m| - C - 1)
  obtain ⟨u,V,ly⟩ := complete y hy
  obtain ⟨_,mono,iy,gy⟩ := ray_facts h hy
  have bound (t : ℝ) (ht : t ∈ Set.Icc (-R) R) : y t ≤ X t - |x t-X t| - C - 1 := by
    apply (mono.monotone ht.2).trans
    rw [hyR]
    exact sub_le_sub (sub_le_sub (hm ht) le_rfl) le_rfl
  have dist (t : ℝ) (ht : t ∈ Set.Icc (-R) R) : |x t-X t| + C + 1 ≤ |y t-X t| := by
    linarith only [bound t ht, neg_le_abs (y t-X t)]
  refine ⟨y,u,V,ly,?_,?_⟩
  · intro t ht
    constructor
    · linarith only [bound t ht, neg_le_abs (x t-X t)]
    · linarith only [dist t ht]
  have low : drift B X y ≤ β := by
    intro t
    by_cases ht : t ∈ Set.Icc (-R) R
    · have sq : (x t-X t)^2+1 ≤ (y t-X t)^2 := by
        have le : |x t-X t| + 1 ≤ |y t-X t| := by linarith only [dist t ht, hC]
        have sqle := (sq_le_sq₀ (by positivity) (abs_nonneg _)).mpr le
        nlinarith only [sqle, sq_abs (x t-X t), sq_abs (y t-X t), abs_nonneg (x t-X t)]
      exact (h.anti t) (show 0 ≤ (x t-X t)^2+1 by positivity) (Set.mem_Ici.mpr (sq_nonneg _)) sq
    · have out := (lt_of_not_ge (mt abs_le.mp ht)).le
      unfold drift β
      rw [cut t out _ (sq_nonneg _), cut t out _ (by positivity)]
  intro a b ha hb p q
  linarith only [gain a b ha hb, gy R hR cut a b ha hb, integral_mono iy ib low]
